-- provenance: Lean v4.36.0 Init/{Core,Classical}.lean and Coq 8.16.1 theories/Logic/{ClassicalFacts,ChoiceFacts}.v via port
import Lower

namespace Rsx.FromDedukti.CoqE1

open Lean Meta

private def freshConst (name : Name) : MetaM Expr := do
  let some info := (← getEnv).find? name
    | throwError "dependency: {name}"
  return .const name (← mkFreshLevelMVarsFor info)

private def coqFalse : Expr := .const `Coq.Init.Logic.False []

private def coqNot (p : Expr) : Expr :=
  mkApp (.const `Coq.Init.Logic.not []) p

private def leanFalseTo (target hLeanFalse : Expr) : MetaM Expr := do
  let u ← getLevel target
  let motive := mkLambda `h .default (.const ``False []) target
  return mkApp2 (.const ``False.rec [u]) motive hLeanFalse

private def leanNotToCoqNot (p hLeanNot : Expr) : MetaM Expr :=
  withLocalDeclD `hp p fun hp => do
    mkLambdaFVars #[hp] (← leanFalseTo coqFalse (mkApp hLeanNot hp))

private def coqEqOfLeanEq (A x y leanEq : Expr) : MetaM Expr := do
  let uA ← getLevel A
  let motive ← withLocalDeclD `z A fun z =>
    withLocalDeclD `h (mkApp3 (.const ``Eq [uA]) A x z) fun h =>
      mkLambdaFVars #[z, h] (mkApp3 (.const `Coq.Init.Logic.eq [uA]) A x z)
  let base := mkApp2 (.const `Coq.Init.Logic.eq__refl [uA]) A x
  return mkApp6 (.const ``Eq.rec [.zero, uA]) A x motive base y leanEq

private def leanEqOfCoqEq (A x y coqEq : Expr) : MetaM Expr := do
  let uA ← getLevel A
  let motive ← withLocalDeclD `z A fun z =>
    withLocalDeclD `h (mkApp3 (.const `Coq.Init.Logic.eq [uA]) A x z) fun h =>
      mkLambdaFVars #[z, h] (mkApp3 (.const ``Eq [uA]) A x z)
  let base := mkApp2 (.const ``Eq.refl [uA]) A x
  return mkApp6 (.const `Coq.Init.Logic.eq.casesOn [.zero, uA]) A x motive y coqEq base

private def elimCoqAnd (A B goal hAnd : Expr) (k : Expr → Expr → MetaM Expr) : MetaM Expr := do
  let uGoal ← getLevel goal
  let motive := mkLambda `h .default (mkApp2 (.const `Coq.Init.Logic.and []) A B) goal
  let branch ← withLocalDeclD `ha A fun ha =>
    withLocalDeclD `hb B fun hb => do
      mkLambdaFVars #[ha, hb] (← k ha hb)
  return mkApp5 (.const `Coq.Init.Logic.and.casesOn [uGoal]) A B motive hAnd branch

private def elimCoqExProp (A P propGoal hEx : Expr) (k : Expr → Expr → MetaM Expr) : MetaM Expr := do
  let uA ← getLevel A
  let motive := mkLambda `h .default (mkApp2 (.const `Coq.Init.Logic.ex [uA]) A P) propGoal
  let branch ← withLocalDeclD `x A fun x =>
    withLocalDeclD `px (mkApp P x) fun px => do
      mkLambdaFVars #[x, px] (← k x px)
  return mkApp5 (.const `Coq.Init.Logic.ex.casesOn [uA]) A P motive hEx branch

private def elimLeanOrProp (P Q propGoal hOr : Expr)
    (onL : Expr → MetaM Expr) (onR : Expr → MetaM Expr) : MetaM Expr := do
  let motive := mkLambda `h .default (mkApp2 (.const ``Or []) P Q) propGoal
  let bL ← withLocalDeclD `hl P fun hl => do mkLambdaFVars #[hl] (← onL hl)
  let bR ← withLocalDeclD `hr Q fun hr => do mkLambdaFVars #[hr] (← onR hr)
  return mkApp6 (.const ``Or.rec []) P Q motive bL bR hOr

private def choiceOfNonempty (sigTy : Expr) (buildNonempty : Expr → MetaM Expr) : MetaM Expr := do
  let uSig ← getLevel sigTy
  let neTy := mkApp (.const ``Nonempty [uSig]) sigTy
  let hNe ← buildNonempty neTy
  return mkApp2 (.const ``Classical.choice [uSig]) sigTy hNe

private def mkNonemptyIntro (sigTy val : Expr) : MetaM Expr := do
  let uSig ← getLevel sigTy
  return mkApp2 (.const ``Nonempty.intro [uSig]) sigTy val

private def choiceFromCoqEx (A P Q hEx : Expr) (extract : Expr → Expr → MetaM Expr) : MetaM Expr := do
  let uA ← getLevel A
  let sigTy := mkApp2 (.const `Coq.Init.Specif.sig [uA]) A Q
  choiceOfNonempty sigTy fun neTy =>
    elimCoqExProp A P neTy hEx fun x px => do
      let qx ← extract x px
      let exVal := mkApp4 (.const `Coq.Init.Specif.exist [uA]) A Q x qx
      mkNonemptyIntro sigTy exVal

private def sigProj1 (A Q s : Expr) : MetaM Expr := do
  let uA ← getLevel A
  let sigTy := mkApp2 (.const `Coq.Init.Specif.sig [uA]) A Q
  let motive := mkLambda `s0 .default sigTy A
  let branch ← withLocalDeclD `x A fun x =>
    withLocalDeclD `qx (mkApp Q x) fun qx =>
      mkLambdaFVars #[x, qx] x
  return mkApp5 (.const `Coq.Init.Specif.sig.casesOn [uA, uA]) A Q motive s branch

private def sigProj2 (A Q s : Expr) : MetaM Expr := do
  let uA ← getLevel A
  let sigTy := mkApp2 (.const `Coq.Init.Specif.sig [uA]) A Q
  let motive ← withLocalDeclD `s0 sigTy fun s0 => do
    mkLambdaFVars #[s0] (mkApp Q (← sigProj1 A Q s0))
  let branch ← withLocalDeclD `x A fun x =>
    withLocalDeclD `qx (mkApp Q x) fun qx =>
      mkLambdaFVars #[x, qx] qx
  return mkApp5 (.const `Coq.Init.Specif.sig.casesOn [.zero, uA]) A Q motive s branch

private def provePropExt (type : Expr) : MetaM Expr :=
  forallTelescope type fun args _ => do
    let #[P, Q, hIff] := args | throwError "axiom_shape: propositional_extensionality"
    let impPQ := mkForall `_ .default P Q
    let impQP := mkForall `_ .default Q P
    let eqProp ← freshConst `Coq.Init.Logic.eq
    let goal := mkApp3 eqProp (.sort .zero) P Q
    let body ← elimCoqAnd impPQ impQP goal hIff fun pq qp => do
      let iffVal := mkApp4 (.const ``Iff.intro []) P Q pq qp
      let leanEq := mkApp3 (.const ``propext []) P Q iffVal
      coqEqOfLeanEq (.sort .zero) P Q leanEq
    mkLambdaFVars args body

private def proveProofIrrel (type : Expr) : MetaM Expr :=
  forallTelescope type fun args _ => do
    let #[P, p1, _p2] := args | throwError "axiom_shape: proof_irrelevance"
    -- Kernel R-CIC proof irrelevance: p1 and p2 are definitionally equal in Prop.
    mkLambdaFVars args (mkApp2 (.const `Coq.Init.Logic.eq__refl [.zero]) P p1)

private def proveStreicherK (type : Expr) : MetaM Expr :=
  forallTelescope type fun args _ => do
    let #[_T, _t, _P, h, _p] := args | throwError "axiom_shape: streicherK"
    -- Target proof irrelevance makes every proof of the same equality
    -- definitionally equal to reflexivity, so the supplied proof of `P refl`
    -- is already a proof of `P p`.
    mkLambdaFVars args h

private def proveEqRectEq (type : Expr) : MetaM Expr :=
  forallTelescope type fun args _ => do
    let #[U, p, Q, x, h] := args | throwError "axiom_shape: eq_rect_eq"
    let u1 ← getLevel U
    let Qp := mkApp Q p
    let u2 ← getLevel Qp
    let eqUpp := mkApp3 (.const `Coq.Init.Logic.eq [u1]) U p p
    let reflP := mkApp2 (.const `Coq.Init.Logic.eq__refl [u1]) U p
    let hIrrel := mkApp2 (.const `Coq.Init.Logic.eq__refl [.zero]) eqUpp reflP
    let motive ← withLocalDeclD `h0 eqUpp fun h0 =>
      withLocalDeclD `he (mkApp3 (.const `Coq.Init.Logic.eq [.zero]) eqUpp reflP h0) fun he => do
        let rhs := mkApp6 (.const `Coq.Init.Logic.eq__rect [u1, u2]) U p Q x p h0
        mkLambdaFVars #[h0, he] (mkApp3 (.const `Coq.Init.Logic.eq [u2]) Qp x rhs)
    let base := mkApp2 (.const `Coq.Init.Logic.eq__refl [u2]) Qp x
    let body := mkApp6 (.const `Coq.Init.Logic.eq.casesOn [.zero, .zero]) eqUpp reflP motive h hIrrel base
    mkLambdaFVars args body

private def proveFunextDep (type : Expr) : MetaM Expr :=
  forallTelescope type fun args _ => do
    let #[A, B, f, g, h] := args | throwError "axiom_shape: functional_extensionality_dep"
    let u1 ← getLevel A
    let u2 ← withLocalDeclD `x A fun x => getLevel (mkApp B x)
    let hLean ← withLocalDeclD `x A fun x => do
      mkLambdaFVars #[x] (← leanEqOfCoqEq (mkApp B x) (mkApp f x) (mkApp g x) (mkApp h x))
    let leanEq := mkApp5 (.const ``funext [u1, u2]) A B f g hLean
    let piAB ← inferType f
    mkLambdaFVars args (← coqEqOfLeanEq piAB f g leanEq)

private def proveExtEnsemblesClean (type : Expr) : MetaM Expr :=
  forallTelescope type fun args _ => do
    let #[U, A, B, hSame] := args | throwError "axiom_shape: Extensionality_Ensembles"
    let u1 ← getLevel U
    let incTy (X Y : Expr) : MetaM Expr :=
      withLocalDeclD `x U fun x =>
        withLocalDeclD `hx (mkApp X x) fun hx =>
          mkForallFVars #[x, hx] (mkApp Y x)
    let incAB ← incTy A B
    let incBA ← incTy B A
    let ensU ← inferType A
    let uEns ← getLevel ensU
    let goal := mkApp3 (.const `Coq.Init.Logic.eq [uEns]) ensU A B
    let body ← elimCoqAnd incAB incBA goal hSame fun hab hba => do
      let hPoint ← withLocalDeclD `x U fun x => do
        let ax := mkApp A x
        let bx := mkApp B x
        let iffVal := mkApp4 (.const ``Iff.intro []) ax bx (mkApp hab x) (mkApp hba x)
        mkLambdaFVars #[x] (mkApp3 (.const ``propext []) ax bx iffVal)
      let fam := mkLambda `_ .default U (.sort .zero)
      let leanEq := mkApp5 (.const ``funext [u1, Level.succ .zero]) U fam A B hPoint
      coqEqOfLeanEq ensU A B leanEq
    mkLambdaFVars args body

private def proveExtFuncRepr (type : Expr) : MetaM Expr :=
  forallTelescope type fun args goal => do
    let #[A, B] := args | throwError "axiom_shape: extensional_function_representative"
    let u1 ← getLevel A
    let u2 ← getLevel B
    let arrAB := mkForall `_ .default A B
    let repr := mkLambda `f .default arrAB (.bvar 0)
    let reprTy := goal.getAppArgs[0]!
    let predRepr := goal.getAppArgs[1]!
    let uRepr := goal.getAppFn.constLevels![0]!
    let prf ← withLocalDeclD `f arrAB fun f => do
      let c1 ← withLocalDeclD `x A fun x =>
        mkLambdaFVars #[x] (mkApp2 (.const `Coq.Init.Logic.eq__refl [u2]) B (mkApp f x))
      let pwTy (g : Expr) : MetaM Expr :=
        withLocalDeclD `x A fun x =>
          mkForallFVars #[x] (mkApp3 (.const `Coq.Init.Logic.eq [u2]) B (mkApp f x) (mkApp g x))
      let c2 ← withLocalDeclD `g arrAB fun g => do
        withLocalDeclD `h (← pwTy g) fun h => do
          let hLean ← withLocalDeclD `x A fun x => do
            mkLambdaFVars #[x] (← leanEqOfCoqEq B (mkApp f x) (mkApp g x) (mkApp h x))
          let leanEq := mkApp5 (.const ``funext [u1, u2]) A (mkLambda `_ .default A B) f g hLean
          mkLambdaFVars #[g, h] (← coqEqOfLeanEq arrAB f g leanEq)
      let c1Ty ← inferType c1
      let c2Ty ← inferType c2
      mkLambdaFVars #[f] (mkApp4 (.const `Coq.Init.Logic.conj []) c1Ty c2Ty c1 c2)
    mkLambdaFVars args (mkApp4 (.const `Coq.Init.Logic.ex__intro [uRepr]) reprTy predRepr repr prf)

private def proveIndefDesc (type : Expr) : MetaM Expr :=
  forallTelescope type fun args _ => do
    let #[A, P, hEx] := args | throwError "axiom_shape: constructive_indefinite_description"
    let body ← choiceFromCoqEx A P P hEx (fun _ px => pure px)
    mkLambdaFVars args body

private def proveDefDesc (type : Expr) : MetaM Expr :=
  forallTelescope type fun args _ => do
    let #[A, P, hExUniq] := args | throwError "axiom_shape: constructive_definite_description"
    let uA ← getLevel A
    let uniqP := mkApp2 (.const `Coq.Init.Logic.unique [uA]) A P
    let body ← choiceFromCoqEx A uniqP P hExUniq fun x hUniq => do
      let pxTy := mkApp P x
      let restTy ← withLocalDeclD `x' A fun x' =>
        withLocalDeclD `px' (mkApp P x') fun px' =>
          mkForallFVars #[x', px'] (mkApp3 (.const `Coq.Init.Logic.eq [uA]) A x x')
      elimCoqAnd pxTy restTy pxTy hUniq (fun px _ => pure px)
    mkLambdaFVars args body

private def proveDepUniqueChoice (type : Expr) : MetaM Expr :=
  forallTelescope type fun args goal => do
    let #[A, B, R, hAll] := args | throwError "axiom_shape: dependent_unique_choice"
    let sx (x : Expr) : MetaM (Expr × Expr × Expr) := do
      let Bx := mkApp B x
      let uBx ← getLevel Bx
      let Rx ← withLocalDeclD `y Bx fun y => mkLambdaFVars #[y] (mkApp2 R x y)
      let uniqRx := mkApp2 (.const `Coq.Init.Logic.unique [uBx]) Bx Rx
      let s ← choiceFromCoqEx Bx uniqRx Rx (mkApp hAll x) fun y hUniq => do
        let ryTy := mkApp Rx y
        let restTy ← withLocalDeclD `y' Bx fun y' =>
          withLocalDeclD `ry' (mkApp Rx y') fun ry' =>
            mkForallFVars #[y', ry'] (mkApp3 (.const `Coq.Init.Logic.eq [uBx]) Bx y y')
        elimCoqAnd ryTy restTy ryTy hUniq (fun ry _ => pure ry)
      pure (Bx, Rx, s)
    let f ← withLocalDeclD `x A fun x => do
      let (Bx, Rx, s) ← sx x
      mkLambdaFVars #[x] (← sigProj1 Bx Rx s)
    let pf ← withLocalDeclD `x A fun x => do
      let (Bx, Rx, s) ← sx x
      mkLambdaFVars #[x] (← sigProj2 Bx Rx s)
    let fTy := goal.getAppArgs[0]!
    let predF := goal.getAppArgs[1]!
    let uF := goal.getAppFn.constLevels![0]!
    mkLambdaFVars args (mkApp4 (.const `Coq.Init.Logic.ex__intro [uF]) fTy predF f pf)

private def proveRelChoice (type : Expr) : MetaM Expr :=
  forallTelescope type fun args goal => do
    let #[A, B, R, hAll] := args | throwError "axiom_shape: relational_choice"
    let uB ← getLevel B
    let sx (x : Expr) : MetaM (Expr × Expr) := do
      let Rx ← withLocalDeclD `y B fun y => mkLambdaFVars #[y] (mkApp2 R x y)
      let s ← choiceFromCoqEx B Rx Rx (mkApp hAll x) (fun _ rxy => pure rxy)
      pure (Rx, s)
    let fx (x : Expr) : MetaM Expr := do
      let (Rx, s) ← sx x
      sigProj1 B Rx s
    let pfx (x : Expr) : MetaM Expr := do
      let (Rx, s) ← sx x
      sigProj2 B Rx s
    let R' ← withLocalDeclD `x A fun x =>
      withLocalDeclD `y B fun y => do
        mkLambdaFVars #[x, y] (mkApp3 (.const `Coq.Init.Logic.eq [uB]) B (← fx x) y)
    let subrel ← withLocalDeclD `x A fun x => do
      let f_x ← fx x
      let pf_x ← pfx x
      withLocalDeclD `y B fun y => do
        let eqTy := mkApp3 (.const `Coq.Init.Logic.eq [uB]) B f_x y
        withLocalDeclD `heq eqTy fun heq => do
          let motive ← withLocalDeclD `z B fun z =>
            withLocalDeclD `hz (mkApp3 (.const `Coq.Init.Logic.eq [uB]) B f_x z) fun hz =>
              mkLambdaFVars #[z, hz] (mkApp2 R x z)
          let rxy := mkApp6 (.const `Coq.Init.Logic.eq.casesOn [.zero, uB]) B f_x motive y heq pf_x
          mkLambdaFVars #[x, y, heq] rxy
    let uniqAll ← withLocalDeclD `x A fun x => do
      let f_x ← fx x
      let R'x ← withLocalDeclD `y B fun y =>
        mkLambdaFVars #[y] (mkApp3 (.const `Coq.Init.Logic.eq [uB]) B f_x y)
      let uniqPred := mkApp2 (.const `Coq.Init.Logic.unique [uB]) B R'x
      let reflFx := mkApp2 (.const `Coq.Init.Logic.eq__refl [uB]) B f_x
      let rest ← withLocalDeclD `y' B fun y' =>
        withLocalDeclD `hy' (mkApp3 (.const `Coq.Init.Logic.eq [uB]) B f_x y') fun hy' =>
          mkLambdaFVars #[y', hy'] hy'
      let c1Ty ← inferType reflFx
      let c2Ty ← inferType rest
      let uniqWitness := mkApp4 (.const `Coq.Init.Logic.conj []) c1Ty c2Ty reflFx rest
      let exVal := mkApp4 (.const `Coq.Init.Logic.ex__intro [uB]) B uniqPred f_x uniqWitness
      mkLambdaFVars #[x] exVal
    let uA ← getLevel A
    let subrelTy := mkApp4 (.const `Coq.Init.Logic.subrelation [uA, uB]) A B R' R
    let uniqAllTy ← inferType uniqAll
    let both := mkApp4 (.const `Coq.Init.Logic.conj []) subrelTy uniqAllTy subrel uniqAll
    let relTy := goal.getAppArgs[0]!
    let predRel := goal.getAppArgs[1]!
    let uRel := goal.getAppFn.constLevels![0]!
    mkLambdaFVars args (mkApp4 (.const `Coq.Init.Logic.ex__intro [uRel]) relTy predRel R' both)

private def proveClassic (type : Expr) : MetaM Expr :=
  forallTelescope type fun args goal => do
    let #[P] := args | throwError "axiom_shape: classic"
    let notP := coqNot P
    let leanNotP := mkApp (.const ``Not []) P
    let em := mkApp (.const ``Classical.em []) P
    let body ← elimLeanOrProp P leanNotP goal em
      (fun hp => pure (mkApp3 (.const `Coq.Init.Logic.or__introl []) P notP hp))
      (fun hnp => do
        let cnp ← leanNotToCoqNot P hnp
        pure (mkApp3 (.const `Coq.Init.Logic.or__intror []) P notP cnp))
    mkLambdaFVars args body

private def proveEpsilon (type : Expr) : MetaM Expr :=
  forallTelescope type fun args goal => do
    let #[A, P, hInh] := args | throwError "axiom_shape: epsilon_statement"
    let sigA := goal.getAppArgs[0]!
    let sigPred := goal.getAppArgs[1]!
    let uSigA := goal.getAppFn.constLevels![0]!
    let uA ← getLevel A
    let exAP := mkApp2 (.const `Coq.Init.Logic.ex [uA]) A P
    let leanNotEx := mkApp (.const ``Not []) exAP
    let em := mkApp (.const ``Classical.em []) exAP
    let body ← choiceOfNonempty goal fun neTy =>
      elimLeanOrProp exAP leanNotEx neTy em
        (fun hex =>
          elimCoqExProp A P neTy hex fun x px => do
            let impProof := mkLambda `h .default exAP px
            let exVal := mkApp4 (.const `Coq.Init.Specif.exist [uSigA]) sigA sigPred x impProof
            mkNonemptyIntro goal exVal)
        (fun hnex => do
          let motive := mkLambda `h .default (mkApp (.const `Coq.Init.Logic.inhabited [uA]) A) neTy
          let branch ← withLocalDeclD `a0 A fun a0 => do
            let impProof ← withLocalDeclD `hex exAP fun hex => do
              mkLambdaFVars #[hex] (← leanFalseTo (mkApp P a0) (mkApp hnex hex))
            let exVal := mkApp4 (.const `Coq.Init.Specif.exist [uSigA]) sigA sigPred a0 impProof
            mkLambdaFVars #[a0] (← mkNonemptyIntro goal exVal)
          return mkApp4 (.const `Coq.Init.Logic.inhabited.casesOn [uA]) A motive hInh branch)
    mkLambdaFVars args body

private def proveSigNotDec (type : Expr) : MetaM Expr :=
  forallTelescope type fun args goal => do
    let #[P] := args | throwError "axiom_shape: sig_not_dec"
    let notP := coqNot P
    let notNotP := coqNot notP
    let leanNotP := mkApp (.const ``Not []) P
    let em := mkApp (.const ``Classical.em []) P
    let body ← choiceOfNonempty goal fun neTy =>
      elimLeanOrProp P leanNotP neTy em
        (fun hp => do
          let hnnp ← withLocalDeclD `hnp notP fun hnp => mkLambdaFVars #[hnp] (mkApp hnp hp)
          mkNonemptyIntro goal (mkApp3 (.const `Coq.Init.Specif.left []) notNotP notP hnnp))
        (fun hnp => do
          let cnp ← leanNotToCoqNot P hnp
          mkNonemptyIntro goal (mkApp3 (.const `Coq.Init.Specif.right []) notNotP notP cnp))
    mkLambdaFVars args body

private def proveSigForallDec (type : Expr) : MetaM Expr :=
  forallTelescope type fun args goal => do
    let #[P, _hDec] := args | throwError "axiom_shape: sig_forall_dec"
    let natTy := Expr.const `Coq.Init.Datatypes.nat []
    let notPn ← withLocalDeclD `n natTy fun n => mkLambdaFVars #[n] (coqNot (mkApp P n))
    let exNot := mkApp2 (.const `Coq.Init.Logic.ex [Level.succ .zero]) natTy notPn
    let leanNotEx := mkApp (.const ``Not []) exNot
    let emEx := mkApp (.const ``Classical.em []) exNot
    let sumorA := goal.getAppArgs[0]!
    let sumorB := goal.getAppArgs[1]!
    let uSumor := goal.getAppFn.constLevels![0]!
    let sigNat := sumorA.getAppArgs[0]!
    let sigPred := sumorA.getAppArgs[1]!
    let uSig := sumorA.getAppFn.constLevels![0]!
    let body ← choiceOfNonempty goal fun neTy =>
      elimLeanOrProp exNot leanNotEx neTy emEx
        (fun hex =>
          elimCoqExProp natTy notPn neTy hex fun n hnp => do
            let sVal := mkApp4 (.const `Coq.Init.Specif.exist [uSig]) sigNat sigPred n hnp
            let lVal := mkApp3 (.const `Coq.Init.Specif.inleft [uSumor]) sumorA sumorB sVal
            mkNonemptyIntro goal lVal)
        (fun hnex => do
          let hall ← withLocalDeclD `n natTy fun n => do
            let Pn := mkApp P n
            let leanNotPn := mkApp (.const ``Not []) Pn
            let emPn := mkApp (.const ``Classical.em []) Pn
            let pnProof ← elimLeanOrProp Pn leanNotPn Pn emPn
              (fun hp => pure hp)
              (fun hnp => do
                let cnp ← leanNotToCoqNot Pn hnp
                let exWit := mkApp4 (.const `Coq.Init.Logic.ex__intro [Level.succ .zero]) natTy notPn n cnp
                leanFalseTo Pn (mkApp hnex exWit))
            mkLambdaFVars #[n] pnProof
          let rVal := mkApp3 (.const `Coq.Init.Specif.inright [uSumor]) sumorA sumorB hall
          mkNonemptyIntro goal rVal)
    mkLambdaFVars args body

private def alignedAxiomProver? (file declName : String) : Option (Expr → MetaM Expr) :=
  match file, declName with
  | "Coq__Logic__PropExtensionality", "propositional__extensionality" => some provePropExt
  | "Coq__Logic__ProofIrrelevance", "proof__irrelevance" => some proveProofIrrel
  | "matita_basics_logic", "streicherK" => some proveStreicherK
  | "Coq__Logic__Eqdep", "Eq__rect__eq__eq__rect__eq" => some proveEqRectEq
  | "Coq__Logic__FunctionalExtensionality", "functional__extensionality__dep" => some proveFunextDep
  | "Coq__Sets__Ensembles", "Extensionality__Ensembles" => some proveExtEnsemblesClean
  | "Coq__Logic__ExtensionalFunctionRepresentative", "extensional__function__representative" => some proveExtFuncRepr
  | "Coq__Logic__IndefiniteDescription", "constructive__indefinite__description" => some proveIndefDesc
  | "Coq__Logic__ClassicalEpsilon", "constructive__indefinite__description" => some proveIndefDesc
  | "Coq__Logic__Description", "constructive__definite__description" => some proveDefDesc
  | "Coq__Logic__ClassicalUniqueChoice", "dependent__unique__choice" => some proveDepUniqueChoice
  | "Coq__Logic__RelationalChoice", "relational__choice" => some proveRelChoice
  | "Coq__Logic__Classical__Prop", "classic" => some proveClassic
  | "Coq__Logic__Epsilon", "epsilon__statement" => some proveEpsilon
  | "Coq__Reals__ClassicalDedekindReals", "sig__not__dec" => some proveSigNotDec
  | "Coq__Reals__ClassicalDedekindReals", "sig__forall__dec" => some proveSigForallDec
  | _, _ => none

/-- Lower a source declaration without a body if it has a proved alignment over
`{propext, Quot.sound, Classical.choice}`; otherwise refuse by its source_axiom name. -/
def lowerAlignedAxiom (matchers : Matches) (file : String) (decl : SourceDecl)
    (bodies : TransparentBodies := {}) : MetaM Lowered := do
  match alignedAxiomProver? file decl.name with
  | some prove => lowerAxiomWithProof matchers file decl bodies prove
  | none => lowerDefinition matchers file decl bodies

end Rsx.FromDedukti.CoqE1

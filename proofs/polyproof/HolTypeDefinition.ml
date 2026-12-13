(* provenance: hol2dk@7f0da9630ea948628f9c5f49829d18df6a7073ee via export *)
open Fusion

let with_input path f =
  let input = open_in_bin path in
  Fun.protect ~finally:(fun () -> close_in input) (fun () -> f input)

let proof id =
  if id < 0 || id >= Array.length !Xproof.prf_pos then
    failwith (Printf.sprintf "missing proof index: %d" id);
  let (Proof (theorem, _) as result) = Xproof.proof_at id in
  if index_of theorem <> id then failwith "wrong proof index";
  result

type record = { witness : int; formula : term; symbol : string; ty : hol_type }

let type_definition id =
  match proof id with
  | Proof (theorem, Pdeft (witness, formula, symbol, ty))
      when hyp theorem = [] && concl theorem = formula && witness < id ->
      { witness; formula; symbol; ty }
  | _ -> failwith (Printf.sprintf "not a type-definition record: %d" id)

let read_signature base =
  with_input (base ^ ".sig") (fun input ->
    the_type_constants := List.rev (input_value input);
    the_term_constants := ("el", aty) :: List.rev (input_value input);
    the_axioms := List.rev (input_value input);
    the_definitions := List.rev (input_value input));
  Xlib.update_map_const_typ_vars_pos ();
  Xlib.update_reserved ()

let write_construction out id =
  let input = type_definition id in
  let first =
    match snd (dest_eq input.formula) with
    | Var _ -> id
    | Comb _ -> id - 1
    | _ -> failwith "invalid type-definition equation"
  in
  let abs = type_definition first in
  let rep = type_definition (first + 1) in
  if abs.witness <> rep.witness then failwith "type definitions disagree on the witness";
  let Proof (witness, _) = proof abs.witness in
  let predicate, value = dest_comb (concl witness) in
  if hyp witness <> [] || not (freesin [] predicate) then failwith "invalid type witness";
  let params = Xlib.type_vars_in_term predicate in
  let base = type_of value in
  let sort, tyname =
    match abs.ty, rep.ty with
    | Tyapp ("fun", [before; (Tyapp (name, args) as sort)]), Tyapp ("fun", [after; result])
        when before = base && result = base && sort = after && args = params &&
          List.assoc_opt name !the_type_constants = Some (List.length params) -> sort, name
    | _ -> failwith "invalid abstraction and representation types"
  in
  let check_symbol symbol =
    if List.assoc_opt symbol.symbol !the_term_constants <> Some symbol.ty then
      failwith ("symbol type differs from the signature: " ^ symbol.symbol)
  in
  check_symbol abs;
  check_symbol rep;
  let a = mk_var ("a", sort) and r = mk_var ("r", base) in
  let abs_fn = mk_const (abs.symbol, []) and rep_fn = mk_const (rep.symbol, []) in
  if abs.formula <> mk_eq (mk_comb (abs_fn, mk_comb (rep_fn, a)), a) ||
     rep.formula <> mk_eq (mk_comb (predicate, r), mk_eq (mk_comb (rep_fn, mk_comb (abs_fn, r)), r)) then
    failwith "type-definition equations differ from the recorded predicate and symbols";
  let axiom_index record = Xlib.pos_first (fun thm -> concl thm = record.formula) !the_axioms in
  let abs_axiom = axiom_index abs and rep_axiom = axiom_index rep in
  let free = frees (concl witness) in
  let default var = Xlib.mk_el (type_of var) in
  let value = vsubst (List.map (fun var -> default var, var) free) value in
  let term = Xdk.unabbrev_term params (Xlib.renaming_map params []) in
  let typ = Xdk.unabbrev_typ params in
  let type_params () = List.iter (Xdk.decl_typ_param params out) params in
  let type_lambdas () = List.iter (Xdk.typ_param params out) params in
  let predicate_name = Printf.sprintf "residua_typedef_%d_pred" first in
  let point_name = Printf.sprintf "residua_typedef_%d_point" first in
  let apply_definition name =
    Printf.fprintf out "(%s" name;
    List.iter (Printf.fprintf out " %a" typ) params;
    output_char out ')'
  in
  (* Share the predicate and point across the type and both maps. These
     definitions keep copies of the original witness out of conversion. *)
  Printf.fprintf out "def %s : " predicate_name;
  type_params ();
  Printf.fprintf out "El %a := " typ (mk_fun_ty base bool_ty);
  type_lambdas ();
  Printf.fprintf out "%a.\n" term predicate;
  Printf.fprintf out "def %s := " point_name;
  type_lambdas ();
  Printf.fprintf out "hol_typedef.point %a " typ base;
  apply_definition predicate_name;
  Printf.fprintf out " %a (lem%d" term value abs.witness;
  List.iter (Printf.fprintf out " %a" typ) (Xlib.type_vars_in_thm witness);
  List.iter (fun var -> Printf.fprintf out " %a" term (default var)) free;
  output_string out ").\n";
  let construction operation =
    Printf.fprintf out "hol_typedef.%s %a " operation typ base;
    apply_definition predicate_name;
    output_char out ' ';
    apply_definition point_name
  in
  output_string out "def "; Xdk.typ_name out tyname; output_string out " : ";
  Xdk.typ_arity out (List.length params);
  output_string out " := "; type_lambdas (); construction "make"; output_string out ".\n";
  let declaration record operation =
    output_string out "def "; Xdk.cst_name out record.symbol; output_string out " : ";
    type_params ();
    Printf.fprintf out "El %a := " typ record.ty;
    type_lambdas (); construction operation; output_string out ".\n"
  in
  declaration abs "abs";
  declaration rep "rep";
  let law record index variable operation =
    let renaming = Xlib.renaming_map params [variable] in
    let binder = Xdk.unabbrev_decl_var params renaming in
    Printf.fprintf out "thm axiom_%d : " index;
    type_params ();
    Printf.fprintf out "%a ->  Prf %a := " binder variable
      (Xdk.unabbrev_term params renaming) record.formula;
    type_lambdas ();
    Printf.fprintf out "%a => " binder variable;
    construction operation;
    Printf.fprintf out " %a.\n" (Xdk.var renaming) variable
  in
  law abs abs_axiom a "absRep";
  law rep rep_axiom r "repAbs";
  Printf.printf "HOL_TYPE_DEFINITION name=%s witness=%d records=%d,%d axioms=%d,%d\n%!"
    tyname abs.witness first (first + 1) abs_axiom rep_axiom

let catalogue () =
  let type_record theorem =
    let id = index_of theorem in
    let Proof (stored, content) = proof id in
    if stored <> theorem || hyp theorem <> [] || content <> Paxiom (concl theorem) then
      failwith (Printf.sprintf "axiom differs from the signature: %d" id);
    match id with
    | 9121 | 9221 | 68860 -> None (* ETA_AX, SELECT_AX and INFINITY_AX *)
    | _ ->
        (* The pinned exporter records the two Pdeft proofs immediately
           before it registers their formulas as two signature axioms. *)
        let record = type_definition (id - 2) in
        if record.formula <> concl theorem then
          failwith (Printf.sprintf "axiom differs from the type definition: %d" id);
        Some (id - 2)
  in
  let rec pairs = function
    | [] -> []
    | first :: second :: rest when second = first + 1 ->
        (match snd (dest_eq (type_definition first).formula) with
         | Var _ -> first :: pairs rest
         | _ -> failwith (Printf.sprintf "expected an abstraction equation: %d" first))
    | first :: _ -> failwith (Printf.sprintf "missing representation equation: %d" first)
  in
  pairs (List.filter_map type_record !the_axioms)

let () =
  if Array.length Sys.argv <> 4 then
    failwith "usage: HolTypeDefinition BASE (PDEFT_ID | --catalogue) OUTPUT.dk";
  let base = Sys.argv.(1) in
  read_signature base;
  Xproof.read_pos base;
  Xproof.init_proof_reading base;
  Fun.protect ~finally:(fun () -> close_in !Xproof.ic_prf) (fun () ->
    let ids = if Sys.argv.(2) = "--catalogue" then catalogue () else [int_of_string Sys.argv.(2)] in
    Out_channel.with_open_text Sys.argv.(3) (fun out -> List.iter (write_construction out) ids))

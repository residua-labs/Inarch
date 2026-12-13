import EsmetaIR.Value
import EsmetaIR.Syntax
import Lean.Data.PersistentHashMap
import Init.Data.List.Sort

namespace EsmetaIR

structure ExecContext where
  func : Func
  locals : List (String × Value)
  control : List Inst
  returnValue : Option Value

structure MachineFrame where
  contextId : Nat
  lhs : Var

structure ContCapture where
  locals : List (String × Value)
  callStack : List MachineFrame

structure CaptureEnvironments where
  byId : Lean.PersistentHashMap Nat (List (String × Value))
  nextId : Nat

def CaptureEnvironments.empty : CaptureEnvironments := ⟨{}, 0⟩

def CaptureEnvironments.alloc (envs : CaptureEnvironments)
    (entries : List (String × Value)) : Nat × CaptureEnvironments :=
  let id := envs.nextId
  (id, ⟨envs.byId.insert id entries, id + 1⟩)

def CaptureEnvironments.find? (envs : CaptureEnvironments) (id : Nat) : Option (List (String × Value)) :=
  envs.byId.find? id

structure IrState where
  globals : List (String × Value)
  locals : List (String × Value)
  heap : Lean.PersistentHashMap Nat Obj
  namedHeap : Lean.PersistentHashMap String Obj
  nextAddr : Nat
  nextAstNode : Nat := 0
  stdout : List IrText
  returnValue : Option Value
  captureEnvs : CaptureEnvironments
  contEnvs : List (Nat × ContCapture)
  nextContEnv : Nat
  machineCallStack : List MachineFrame
  captureContinuations : Bool
  -- Ordered observations from the pinned interpreter for this execution.
  parseReplay : Option (List ParseObservation) := none
  randomReplay : List UInt64 := []

def IrState.empty : IrState where
  globals := []
  locals := []
  heap := {}
  namedHeap := {}
  nextAddr := 0
  stdout := []
  returnValue := none
  captureEnvs := .empty
  contEnvs := []
  nextContEnv := 0
  machineCallStack := []
  captureContinuations := false

def lookupBy [BEq α] : List (α × β) -> α -> Option β
  | [], _ => none
  | (k, v) :: rest, key => if k == key then some v else lookupBy rest key

def insertBy [BEq α] : List (α × β) -> α -> β -> List (α × β)
  | [], key, value => [(key, value)]
  | (k, v) :: rest, key, value =>
    if k == key then (key, value) :: rest else (k, v) :: insertBy rest key value

def int32Wrap (x : Int) : Int :=
  let m := x % 4294967296
  let u := if m < 0 then m + 4294967296 else m
  if u >= 2147483648 then u - 4294967296 else u

def int32Unsigned (x : Int) : Nat :=
  let w := int32Wrap x
  (if w < 0 then w + 4294967296 else w).toNat

def xor32 (a b : Int) : Int :=
  let ua := int32Unsigned a
  let ub := int32Unsigned b
  let r := Nat.xor ua ub % 4294967296
  if r >= 2147483648 then (r : Int) - 4294967296 else (r : Int)

def javaStringHash (s : String) : Int :=
  let hash := s.foldl (fun (acc : UInt32) char =>
    let code := char.val
    if code <= 0xffff then acc * 31 + code
    else
      let scalar := code - 0x10000
      let high := 0xd800 + scalar / 0x400
      let low := 0xdc00 + scalar % 0x400
      (acc * 31 + high) * 31 + low) 0
  int32Wrap hash.toNat

def scalaFieldHash (s : String) : Int :=
  let h := javaStringHash s
  let u := int32Unsigned h
  xor32 h ((u / 65536 : Nat) : Int)

def scalaBucket16 (h : Int) : Nat := int32Unsigned h % 16

-- Scala's mutable.HashMap iterates by bucket, signed improved hash, then insertion order.
-- Record fields cannot be deleted. Each update checks the projected size before finding the key.
def scalaTableLen (count : Nat) : Nat :=
  let rec grow (len : Nat) (fuel : Nat) : Nat :=
    match fuel with
    | 0 => len
    | fuel + 1 =>
      let threshold := (len * 3) / 4
      if count <= threshold - 1 || count <= 11 && len == 16 then len
      else grow (len * 2) fuel
  -- len 16 holds counts 0..11 (threshold 12); each doubling adds keys up to len*3/4 - 1
  if count <= 11 then 16 else grow 32 32

def scalaBucket (len : Nat) (h : Int) : Nat := int32Unsigned h % len

def orderRecordFields (len : Nat) (fields : List (String × Value)) : List (String × Value) :=
  let ranked := fields.map fun field =>
    let hash := scalaFieldHash field.1
    ((scalaBucket len hash, hash), field)
  (ranked.mergeSort fun ((bucket, hash), _) ((otherBucket, otherHash), _) =>
    bucket < otherBucket || (bucket == otherBucket && hash <= otherHash)).map Prod.snd

def insertRecordScala (fields : List (String × Value)) (key : String) (value : Value) : Except EvalError (List (String × Value)) :=
  let count := fields.length
  let nextLen := scalaTableLen (count + 1)
  if fields.any (fun (k, _) => k == key) then
    let updated := fields.map (fun (k, v) => if k == key then (k, value) else (k, v))
    .ok (if nextLen == scalaTableLen count then updated else orderRecordFields nextLen updated)
  else
    .ok (orderRecordFields nextLen (fields ++ [(key, value)]))

def deleteBy [BEq α] : List (α × β) -> α -> List (α × β)
  | [], _ => []
  | (k, v) :: rest, key => if k == key then rest else (k, v) :: deleteBy rest key

def IrState.lookupLocal (st : IrState) (name : String) : Option Value :=
  lookupBy st.locals name

def IrState.lookupGlobal (st : IrState) (name : String) : Option Value :=
  lookupBy st.globals name

def IrState.defineLocal (st : IrState) (name : String) (value : Value) : IrState :=
  { st with locals := insertBy st.locals name value }

def IrState.assignLocal (st : IrState) (name : String) (value : Value) : IrState :=
  { st with locals := insertBy st.locals name value }

def IrState.assignGlobal (st : IrState) (name : String) (value : Value) : IrState :=
  { st with globals := insertBy st.globals name value }

private def heapOfEntries [BEq α] [Hashable α] (entries : List (α × Obj)) :
    Lean.PersistentHashMap α Obj :=
  entries.reverse.foldl (fun heap (addr, obj) => heap.insert addr obj) {}

def dynamicHeapOf (entries : List (Nat × Obj)) : Lean.PersistentHashMap Nat Obj :=
  heapOfEntries entries

def namedHeapOf (entries : List (String × Obj)) : Lean.PersistentHashMap String Obj :=
  heapOfEntries entries

def IrState.heapSize (st : IrState) : Nat :=
  st.heap.foldl (fun count _ _ => count + 1) 0

def IrState.namedHeapSize (st : IrState) : Nat :=
  st.namedHeap.foldl (fun count _ _ => count + 1) 0

def IrState.lookupHeap (st : IrState) (addr : Nat) : Option Obj :=
  st.heap.find? addr

def IrState.insertHeap (st : IrState) (addr : Nat) (obj : Obj) : IrState :=
  { st with heap := st.heap.insert addr obj }

def IrState.lookupAddress (st : IrState) : HeapAddress → Option Obj
  | .dynamic n => st.lookupHeap n
  | .named name => st.namedHeap.find? name

def IrState.insertAddress (st : IrState) (addr : HeapAddress) (obj : Obj) : IrState :=
  match addr with
  | .dynamic n => st.insertHeap n obj
  | .named name => { st with namedHeap := st.namedHeap.insert name obj }

def IrState.lookupHeapValue (st : IrState) (value : Value) : Option Obj :=
  value.heapAddress?.bind st.lookupAddress

def IrState.alloc (st : IrState) (obj : Obj) : Value × IrState :=
  let addr := st.nextAddr
  (Value.addr addr, { st with heap := st.heap.insert addr obj, nextAddr := addr + 1 })

def IrState.allocAstNode (st : IrState) : AstNodeId × IrState :=
  ({ origin := "runtime-ast", index := st.nextAstNode }, { st with nextAstNode := st.nextAstNode + 1 })

def IrState.allocCaptureEnv (st : IrState) (entries : List (String × Value)) : Nat × IrState :=
  let (captureId, envs) := st.captureEnvs.alloc entries
  (captureId, { st with captureEnvs := envs })

def IrState.lookupCaptureEnv (st : IrState) (captureId : Nat) : Option (List (String × Value)) :=
  st.captureEnvs.find? captureId

def IrState.allocContCapture (st : IrState) (capture : ContCapture) : Nat × IrState :=
  let captureId := st.nextContEnv
  (captureId, { st with contEnvs := (captureId, capture) :: st.contEnvs, nextContEnv := captureId + 1 })

def IrState.lookupContCapture (st : IrState) (captureId : Nat) : Option ContCapture :=
  lookupBy st.contEnvs captureId

end EsmetaIR

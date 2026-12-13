import Lake
open Lake DSL

package esmeta_ir_semantics

lean_lib EsmetaIR

lean_lib EsmetaIRCorpus

lean_lib R15AdmissionTokens

lean_exe irsemantics where
  root := `Main

lean_exe irHeapSnapshotReplay where
  root := `tests.IRHeapSnapshotReplay

lean_exe irAdmission where
  root := `tests.IRAdmission

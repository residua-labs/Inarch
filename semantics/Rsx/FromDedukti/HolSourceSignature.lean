import Reader

namespace Rsx.FromDedukti.HolSourceSignature

def localName (name : String) : String :=
  if !name.isEmpty && name.toList.all (fun c => c.isAlphanum || c == '_' || c == '\'') then
    "dk_" ++ name
  else
    "dkEsc_" ++ String.intercalate "_" (name.toUTF8.data.toList.map fun c => toString c.toNat)

def wrapperName (name : String) : String := "Polyproof.HolSignature." ++ localName name

def entries (commands : Array Command) : Except String (List (String × Term)) := do
  let mut entries := []
  for command in commands do
    match command with
    | .require name => throw s!"dk_hol_unresolved_module {name}"
    | .decl name _ annotation _ =>
      let some annotation := annotation | throw s!"dk_hol_missing_signature_type {name}"
      entries := (name, annotation) :: entries
    | .rule .. => pure ()
  return entries.reverse

end Rsx.FromDedukti.HolSourceSignature

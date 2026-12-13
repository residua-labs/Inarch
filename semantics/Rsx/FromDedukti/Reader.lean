-- Use Init so the reader can also run inside the R-CIC Lean boundary.

namespace Rsx.FromDedukti

inductive Term where
  | type
  | name (symbol : String)
  | app (fn arg : Term)
  | pi (binder : Option String) (domain body : Term)
  | lam (binder : String) (domain : Option Term) (body : Term)
  | letIn (binder : String) (domain value body : Term)
  deriving Inhabited, Repr, BEq

inductive Command where
  | require (module : String)
  | decl (name : String) (isTheorem : Bool) (declType value : Option Term)
  | rule (context : List (String × Option Term)) (lhs rhs : Term)
  deriving Inhabited, Repr

/-- The reader covers Dedukti's functional lambda-Pi fragment. The consumer
must check rules and declarations before their translations can be used. -/
private def nameStart (c : Char) : Bool :=
  c.isAlphanum || "_!?@".contains c

private def nameContinue (c : Char) : Bool :=
  nameStart c || c == '\''

private def symbol (cs : List Char) : List Char × List Char :=
  (cs.takeWhile nameContinue, cs.dropWhile nameContinue)

private partial def escaped (cs : List Char) (acc : List Char) :
    Except String (String × List Char) :=
  match cs with
  | '|' :: '}' :: rest => .ok (String.mk (('}' :: '|' :: acc).reverse), rest)
  | c :: rest => escaped rest (c :: acc)
  | [] => .error "dk_unclosed_identifier"

private partial def qualified (qualifiedName : String) (cs : List Char) :
    Except String (String × List Char) :=
  match cs with
  | '.' :: '{' :: '|' :: rest => do
    let (name, rest) ← escaped rest ['|', '{']
    qualified (qualifiedName ++ "." ++ name) rest
  | '.' :: c :: rest =>
    if nameStart c then
      let (name, rest) := symbol (c :: rest)
      qualified (qualifiedName ++ "." ++ String.mk name) rest
    else .ok (qualifiedName, cs)
  | _ => .ok (qualifiedName, cs)

private partial def skipComment (depth : Nat) (cs : List Char) :
    Except String (List Char) :=
  match cs with
  | '(' :: ';' :: rest => skipComment (depth + 1) rest
  | ';' :: ')' :: rest =>
    if depth == 1 then .ok rest else skipComment (depth - 1) rest
  | _ :: rest => skipComment depth rest
  | [] => .error "dk_unclosed_comment"

private def tokenStep (cs : List Char) (acc : Array String) :
    Except String (List Char × Array String) := do
  match cs with
  | [] => return ([], acc)
  | '(' :: ';' :: rest => return (← skipComment 1 rest, acc)
  | '-' :: '-' :: '>' :: rest => return (rest, acc.push "-->")
  | '-' :: '>' :: rest => return (rest, acc.push "->")
  | '=' :: '>' :: rest => return (rest, acc.push "=>")
  | ':' :: '=' :: rest => return (rest, acc.push ":=")
  | '{' :: '|' :: rest =>
    let (word, rest) ← escaped rest ['|', '{']
    let (word, rest) ← qualified word rest
    return (rest, acc.push word)
  | c :: rest =>
    if c.isWhitespace then
      return (rest, acc)
    else if nameStart c || c == '#' then
      let (word, rest) := symbol rest
      let (word, rest) ← qualified (String.mk (c :: word)) rest
      return (rest, acc.push word)
    else if "()[],:.".contains c then
      return (rest, acc.push (String.singleton c))
    else
      throw s!"dk_unexpected_character {c}"

-- Match the step result before recursing so the Lean interpreter can reuse
-- the stack frame for each token in a long exported declaration.
private partial def tokenize (cs : List Char) (acc : Array String) (limit : Option Nat := none) :
    Except String (Array String) :=
  if cs.isEmpty || limit.any (· ≤ acc.size) then .ok acc
  else
    match tokenStep cs acc with
    | .ok (rest, acc) => tokenize rest acc limit
    | .error reason => .error reason

private abbrev Parser := StateT Nat (Except String)

private def peek (tokens : Array String) (offset := 0) : Parser String := do
  return tokens[(← get) + offset]?.getD ""

private def take (tokens : Array String) : Parser String := do
  let value ← peek tokens
  if value.isEmpty then throw "dk_unexpected_eof"
  modify (· + 1)
  return value

private def expect (tokens : Array String) (expected : String) : Parser Unit := do
  let found ← take tokens
  unless found == expected do
    throw s!"dk_expected {expected}, got {found}"

private def isName (value : String) : Bool :=
  value.startsWith "{|" || (value.toList.head?.map nameStart).getD false

private def name (tokens : Array String) : Parser String := do
  let value ← take tokens
  unless isName value && value != "Type" do
    throw s!"dk_expected_name {value}"
  return value

mutual
  private partial def term (tokens : Array String) : Parser Term := do
    let first ← peek tokens
    let second ← peek tokens 1
    if first == "(" && isName second && (← peek tokens 2) == ":" then
      -- hol2dk uses a parenthesized typed binding for local definitions.
      -- A typed lambda or dependent product in parentheses has a different
      -- token after its domain, so it is parsed as an ordinary application.
      let start ← get
      expect tokens "("
      let binder ← name tokens
      expect tokens ":"
      let domain ← application tokens
      if (← peek tokens) == ":=" then
        expect tokens ":="
        let value ← term tokens
        expect tokens ")"
        expect tokens "=>"
        return .letIn binder domain value (← term tokens)
      set start
      let head ← application tokens
      arrowTail tokens head
    else if isName first && first != "Type" && second == ":" then
      let binder ← name tokens
      expect tokens ":"
      let domain ← application tokens
      match ← take tokens with
      | "->" => return .pi (some binder) domain (← term tokens)
      | "=>" => return .lam binder (some domain) (← term tokens)
      | other => throw s!"dk_expected_binder_arrow {other}"
    else if isName first && first != "Type" && second == "=>" then
      let binder ← name tokens
      expect tokens "=>"
      return .lam binder none (← term tokens)
    else
      let head ← application tokens
      arrowTail tokens head

  private partial def arrowTail (tokens : Array String) (head : Term) : Parser Term := do
    if (← peek tokens) == "->" then
      expect tokens "->"
      return .pi none head (← term tokens)
    else
      return head

  private partial def atom (tokens : Array String) : Parser Term := do
    if (← peek tokens) == "(" then
      expect tokens "("
      let inner ← term tokens
      expect tokens ")"
      return inner
    else if (← peek tokens) == "Type" then
      expect tokens "Type"
      return .type
    else
      return .name (← name tokens)

  private partial def appTail (tokens : Array String) (head : Term) : Parser Term := do
    let next ← peek tokens
    if next == "(" || isName next then
      let arg ← atom tokens
      appTail tokens (.app head arg)
    else
      return head

  private partial def application (tokens : Array String) : Parser Term := do
    appTail tokens (← atom tokens)
end

private partial def context (tokens : Array String) :
    Parser (List (String × Option Term)) := do
  let binder ← name tokens
  let domain ← if (← peek tokens) == ":" then
    expect tokens ":"
    some <$> term tokens
  else
    pure none
  if (← peek tokens) == "," then
    expect tokens ","
    return (binder, domain) :: (← context tokens)
  else
    return [(binder, domain)]

private def declarationHead (tokens : Array String) : Parser (String × String) := do
  let form ← peek tokens
  if ["def", "injective", "thm"].contains form then discard (take tokens)
  return (form, ← name tokens)

private def command (tokens : Array String) : Parser Command := do
  match ← peek tokens with
  | "#REQUIRE" =>
    expect tokens "#REQUIRE"
    return .require (← name tokens)
  | "[" =>
    expect tokens "["
    let ctx ← if (← peek tokens) == "]" then pure [] else context tokens
    expect tokens "]"
    let lhs ← term tokens
    expect tokens "-->"
    return .rule ctx lhs (← term tokens)
  | _ =>
    let (form, declared) ← declarationHead tokens
    let declType ← if (← peek tokens) == ":" then
      expect tokens ":"
      some <$> term tokens
    else pure none
    let value ← if (← peek tokens) == ":=" then
      expect tokens ":="
      some <$> term tokens
    else
      pure none
    if declType.isNone && (form != "def" || value.isNone) then
      throw s!"dk_missing_declaration_type {declared}"
    if form == "thm" && value.isNone then throw s!"dk_missing_proof {declared}"
    return .decl declared (form == "thm") declType value

private def terminatedCommand (tokens : Array String) : Parser Command := do
  let next ← command tokens
  expect tokens "."
  return next

private partial def commands (tokens : Array String) (offset : Nat) (acc : Array Command) :
    Except String (Array Command) :=
  if offset == tokens.size then .ok acc
  else
    match (terminatedCommand tokens).run offset with
    | .ok (next, offset) => commands tokens offset (acc.push next)
    | .error reason => .error s!"dk_command {acc.size + 1} token {offset}: {reason}"

def read (source : String) : Except String (Array Command) := do
  let tokens ← tokenize source.toList #[]
  commands tokens 0 #[]

/-- Index a line from a declaration-only export. Selected lines still pass
through the full `read` parser before they are used. -/
def readDeclarationName (line : String) : Except String (Option String) := do
  let tokens ← tokenize line.toList #[] (some 3)
  if tokens.isEmpty then return none
  let ((_, declared), offset) ← (declarationHead tokens).run 0
  unless tokens[offset]?.any (fun token => token == ":" || token == ":=") do
    throw "dk_partition_expected_declaration"
  return some declared

end Rsx.FromDedukti

-- provenance: Deducteam/lean2dk@471208f18c29420e25750503648469fc95d2ac8f (Apache-2.0)
-- dk/enc/{bool,nat,lvl,sublvl,normalize,enc}.dk via verbatim port (+ rule trailing dots for ByteReader and enc.let_in)
import Lean

set_option autoImplicit false

namespace Rsx.ToDedukti

def boolDk : String :=
"Bool: Type.

true: Bool.
false: Bool.

def not: Bool -> Bool.
[] not true --> false.
[] not false --> true.

def and: Bool -> Bool -> Bool.
[] and true true --> true.
[b] and false b --> false.
[b] and b false --> false.

def or: Bool -> Bool -> Bool.
[] or false false --> false.
[b] or true b --> true.
[b] or b true --> true.

def eq: Bool -> Bool -> Bool.
[] eq true true --> true.
[] eq true false --> false.
[] eq false true --> false.
[] eq false false --> true.

def ite: Bool -> Bool -> Bool -> Bool.
[b] ite true b _ --> b.
[b] ite false _ b --> b.
"

def natDk : String :=
"Nat: Type.
z: Nat.
s: Nat -> Nat.
def max: Nat -> Nat -> Nat.

[i] max i z --> i.
[i] max z i --> i.
[i, j] max (s i) (s j) --> s (max i j).

def plus: Nat -> Nat -> Nat.
[i] plus z i --> i.
[i, j] plus (s i) j --> s (plus i j).

def eq: Nat -> Nat -> bool.Bool.
[] eq z z --> bool.true.
[n] eq (s n) z --> bool.false.
[m] eq z (s m) --> bool.false.
[n, m] eq (s n) (s m) --> eq n m.

def lq: Nat -> Nat -> bool.Bool.
[] lq z z --> bool.false.
[m] lq z (s m) --> bool.true.
[m] lq (s m) z --> bool.false.
[n, m] lq (s n) (s m) --> lq n m.

def leq: Nat -> Nat -> bool.Bool.
[n] leq z n --> bool.true.
[m] leq (s m) z --> bool.false.
[n, m] leq (s n) (s m) --> leq n m.

def ite: bool.Bool -> Nat -> Nat -> Nat.
[n] ite bool.true n _ --> n.
[n] ite bool.false _ n --> n.

Set: Type.
nil: Set.
cons: Nat -> Set -> Set.

def iteset: bool.Bool -> Set -> Set -> Set.
[n] iteset bool.true n _ --> n.
[n] iteset bool.false _ n --> n.

def add: Set -> Nat -> Set.
[n] add nil n --> cons n nil.
[n, m, l] add (cons n l) m --> iteset (eq n m) (cons n l) (iteset (lq n m) (cons n (add l m)) (cons m (cons n l))).

def merge: Set -> Set -> Set.
[l] merge nil l --> l.
[l1, l2, n] merge (cons n l1) l2 --> merge l1 (add l2 n).

def in: Nat -> Set -> bool.Bool.
[] in _ nil --> bool.false.
[n, m, l] in n (cons m l) --> bool.or (eq n m) (in n l).

def subset: Set -> Set -> bool.Bool.
[] subset nil _ --> bool.true.
[n, q, l] subset (cons n q) l --> bool.and (in n l) (subset q l).

def eqset: Set -> Set -> bool.Bool.
[l1, l2] eqset l1 l2 --> bool.and (subset l1 l2) (subset l2 l1).

def leqset: Set -> Set -> bool.Bool.
[] leqset nil _ --> bool.true.
[] leqset (cons _ _) nil --> bool.false.
[n, m, l1, l2] leqset (cons n l1) (cons m l2) --> bool.or (lq n m) (bool.and (eq n m) (leqset l1 l2)).

def lqset: Set -> Set -> bool.Bool.
[l1, l2] lqset l1 l2 --> bool.and (leqset l1 l2) (bool.not (eqset l1 l2)).
"

def lvlDk : String :=
"Lvl: Type.

def z: Lvl.
def s: Lvl -> Lvl.
def max: Lvl -> Lvl -> Lvl.
def imax: Lvl -> Lvl -> Lvl.
def var: nat.Nat -> Lvl -> Lvl.
def inst: Lvl -> Lvl.

def ivar: nat.Nat -> Lvl -> Lvl.
[n, l] ivar n l --> inst (var n l).
"

def sublvlDk : String :=
"SubLvl: Type.

def a: nat.Set -> nat.Nat -> nat.Nat -> SubLvl.
def b: nat.Set -> nat.Nat -> SubLvl.

def leq: SubLvl -> SubLvl -> bool.Bool.

[] leq (b _ nat.z) (a _ _ _) --> bool.true.
[] leq (a _ _ _) (b _ _) --> bool.false.
[l1, l2, n, m] leq (b l1 n) (b l2 m) --> bool.and (nat.subset l2 l1) (nat.leq n m).

[l1, l2, n, m, x] leq (b l1 (nat.s n)) (a l2 x m) -->
  bool.and (nat.subset l2 l1) (nat.leq n m)

[l1, l2, n, m, x, y] leq (a l1 x n) (a l2 y m) -->
  bool.and (nat.subset l2 l1) (bool.and (nat.eq x y) (nat.leq n m)).

def eq: SubLvl -> SubLvl -> bool.Bool.

[l1, l2, n, m] eq (b l1 n) (b l2 m) --> bool.and (nat.eq n m) (nat.eqset l1 l2).
[l1, l2, n, m, x, y] eq (a l1 x n) (a l2 y m) -->
  bool.and (nat.eq n m) (bool.and (nat.eq x y) (nat.eqset l1 l2)).
[] eq (a _ _ _) (b _ _) --> bool.false.
[] eq (b _ _) (a _ _ _) --> bool.false.

def lq: SubLvl -> SubLvl -> bool.Bool.

[l1, l2] lq l1 l2 --> bool.and (leq l1 l2) (bool.not (eq l1 l2)).

def order: SubLvl -> SubLvl -> bool.Bool.
[] order (a _ _ _) (b _ _) --> bool.true.
[] order (b _ _) (a _ _ _) --> bool.false.
[l1, l2, n, m] order (b l1 n) (b l2 m) --> bool.or
  (nat.lqset l1 l2)
  (bool.and (nat.eqset l1 l2) (nat.leq n m)).

[l1, l2, n, m, x, y] order (a l1 x n) (a l2 y m) --> bool.or
  (nat.lqset l1 l2)
  (bool.and
    (nat.eqset l1 l2)
    (bool.and (nat.eq x y) (nat.leq n m))
  ).

Set: Type.
nil: Set.
cons: SubLvl -> Set -> Set.

def iteset: bool.Bool -> Set -> Set -> Set.
[n] iteset bool.true n _ --> n.
[n] iteset bool.false _ n --> n.

def add: Set -> SubLvl -> Set.
[n] add nil n --> cons n nil.
[n, m, l] add (cons n l) m --> iteset (eq n m) (cons n l) (iteset (order n m) (cons n (add l m)) (cons m (cons n l))).

def maxhelper: Set -> SubLvl -> Set.
[u] maxhelper nil u --> cons u nil.
[u, l, v] maxhelper (cons u l) v --> iteset (leq v u)
  (add l u)
  (iteset (leq u v)
    (add l v)
    (add (maxhelper l v) u)
  ).

def s: Set -> Set.
[] s nil --> nil.
[l1, n, q] s (cons (b l1 n) q) --> cons (b l1 (nat.s n)) (s q).
[l1, x, n, q] s (cons (a l1 x n) q) --> cons (a l1 x (nat.s n)) (maxhelper (s q) (b nat.nil (nat.s nat.z))).
"

def normalizeDk : String :=
"def maxS: sublvl.Set -> lvl.Lvl.

[l] lvl.var _ (lvl.inst l) --> l
[l] lvl.var l _ --> maxS (sublvl.cons (sublvl.a (nat.cons l nat.nil) l nat.z) sublvl.nil).

def srule: sublvl.SubLvl -> sublvl.SubLvl -> lvl.Lvl.

[l1, l2, n, m, x] srule (sublvl.a l1 x n) (sublvl.b l2 m) -->
lvl.max
  (maxS (sublvl.cons (sublvl.a (nat.merge l1 l2) x n) sublvl.nil))
  (maxS (sublvl.cons (sublvl.b l2 m) sublvl.nil)).

[l1, l2, n, m] srule (sublvl.b l1 n) (sublvl.b l2 m) -->
lvl.max
  (maxS (sublvl.cons (sublvl.b (nat.merge l1 l2) n) sublvl.nil))
  (maxS (sublvl.cons (sublvl.b l2 m) sublvl.nil)).

[l1, l2, n, m, x] srule (sublvl.b l1 n) (sublvl.a l2 x m) -->
lvl.max
  (maxS (sublvl.cons (sublvl.b (nat.merge l1 l2) n) sublvl.nil))
  (maxS (sublvl.cons (sublvl.a l2 x m) sublvl.nil)).

[l1, l2, n, m, x, y] srule (sublvl.a l1 x n) (sublvl.a l2 y m) -->
lvl.max
  (maxS (sublvl.cons (sublvl.a (nat.merge l1 l2) x n) sublvl.nil))
  (maxS (sublvl.cons (sublvl.a l2 y m) sublvl.nil)).

[] lvl.z --> maxS sublvl.nil.

[] lvl.s (maxS sublvl.nil) -->
maxS (sublvl.cons (sublvl.b nat.nil (nat.s nat.z)) sublvl.nil).
[u, q] lvl.s (maxS (sublvl.cons u q)) -->
maxS (sublvl.s (sublvl.cons u q)).

[l] lvl.max (maxS l) (maxS sublvl.nil) --> maxS l.
[u, l1, l2] lvl.max (maxS l1) (maxS (sublvl.cons u l2)) -->
  lvl.max
  (maxS (sublvl.maxhelper l1 u))
  (maxS l2).

def rulehelper: sublvl.SubLvl -> lvl.Lvl -> lvl.Lvl.
[u] rulehelper u (maxS sublvl.nil) -->
  maxS sublvl.nil.
[u, v, q] rulehelper u (maxS (sublvl.cons v q)) -->
  lvl.max (srule u v) (rulehelper u (maxS q)).

[t] lvl.imax (maxS sublvl.nil) t --> t.
[u, q, t] lvl.imax (maxS (sublvl.cons u q)) t -->
  lvl.max (rulehelper u t) (lvl.imax (maxS q) t).
"

def encDk : String :=
"#REQUIRE lvl.
#REQUIRE normalize.

Univ : lvl.Lvl -> Type.

Sort : s:lvl.Lvl -> Univ (lvl.s s).

injective El : s:lvl.Lvl -> Univ s -> Type.

Pi : s1:lvl.Lvl -> s2:lvl.Lvl -> s3:lvl.Lvl -> t:Univ s1 -> (El s1 t -> Univ s2) -> Univ s3.
[s1, s2, s3, t, f] El s3 (Pi s1 s2 _ t f) --> x:(El s1 t) -> (El s2 (f x)).

[l] El _ (Sort l) --> Univ l.

def let_in : s1:lvl.Lvl -> s2:lvl.Lvl -> a:Univ s1 -> b:Univ s2 -> El s1 a -> (El s1 a -> El s2 b) -> El s2 b.
[v, f] let_in _ _ _ _ v f --> f v.
"

def preludeFiles : Array (String × String) := #[
  ("bool.dk", boolDk),
  ("nat.dk", natDk),
  ("lvl.dk", lvlDk),
  ("sublvl.dk", sublvlDk),
  ("normalize.dk", normalizeDk),
  ("enc.dk", encDk)
]

def writePrelude (outDir : System.FilePath) : IO (Array System.FilePath) := do
  IO.FS.createDirAll outDir
  let mut paths : Array System.FilePath := #[]
  for (fname, content) in preludeFiles do
    let p := outDir / fname
    IO.FS.writeFile p content
    paths := paths.push p
  return paths

end Rsx.ToDedukti

import Mathlib.Data.Int.Basic
import Mathlib.Data.Nat.Log

def shannonCell : ℕ → ℤ × ℤ
  | 0 => (0, 0)
  | i + 1 =>
    let (x, y) := shannonCell i
    if -x < y ∧ y < x then (x, y + 1)
    else if -y < x ∧ x ≤ y then (x - 1, y)
    else if x < y ∧ y ≤ -x then (x, y - 1)
    else (x + 1, y)

def shannonAttack (i j : ℕ) : Prop :=
  let (x, y) := shannonCell i
  let (u, v) := shannonCell j
  ((x - u).natAbs, (y - v).natAbs) = (1, 2) ∨
    ((x - u).natAbs, (y - v).natAbs) = (2, 1)

def shannonBits (v : ℕ) : List Bool :=
  List.ofFn (fun i : Fin (v.log2 + 1) => v.testBit (v.log2 - i.val))

def shannonPrefix (a : ℕ → ℕ) (n : ℕ) : List Bool :=
  (List.range n).flatMap fun i => shannonBits (a i)

def shannonAllowed (a : ℕ → ℕ) (n v : ℕ) : Prop :=
  let trial := shannonPrefix a n ++ shannonBits v ++ [true]
  0 < v ∧ (∀ i : ℕ, i < n → a i ≠ v) ∧
    ∀ i j : ℕ, trial[i]? = some true → trial[j]? = some true → ¬ shannonAttack i j

def shannonStep (a : ℕ → ℕ) (n : ℕ) : Prop :=
  shannonAllowed a n (a n) ∧ ∀ v : ℕ, shannonAllowed a n v → a n ≤ v

def shannonRows : List String :=
  ["01000011", "00000001", "01001000", "11001101", "01001000", "00000001", "01001001"]

def shannonFigure (a : ℕ → ℕ) : Prop :=
  ∀ i : ℕ, i < 56 →
    let (x, y) := shannonCell i
    let row := (shannonRows[(3 - y).toNat]?).getD ""
    (-3 ≤ x ∧ x ≤ 4 ∧ -3 ≤ y ∧ y ≤ 3 ∧
    row.toList[(x + 3).toNat]? = ((shannonPrefix a 61)[i]?).map (fun b => if b then '1' else '0'))

def wishpool_target_prop : Prop :=
  ∃ a : ℕ → ℕ, a 0 = 0 ∧
    (∀ n : ℕ, 0 < n → n ≤ 60 → shannonStep a n) ∧
    (List.range 61).map a =
      [0,1,32,2,64,3,1024,16,8,68,4,6,5,48,10,128,12,18,4096,34,40,256,512,
       130,66,42,17,9,96,33,24,14,11,258,136,520,260,8192,2048,72,138,
       131072,100,528,2080,20,514,160,36,65,104,73,19,67,21,26,168,74,162,1028,288] ∧
    shannonFigure a ∧ ¬ shannonAttack 1 2 ∧
    (∀ i : ℕ, 4 ≤ i → i ≤ 7 → shannonAttack 1 i ∨ shannonAttack 2 i) ∧
    ¬ shannonAttack 1 8 ∧ ¬ shannonAttack 2 8

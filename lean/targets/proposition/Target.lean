import Mathlib

def NadlerFutureCount.IsMex (used : List Nat) (x : Nat) : Prop :=
  x ∉ used ∧ ∀ a < x, a ∈ used

def NadlerFutureCount.PaperProfile (m : Nat) (xs : List Nat) : Prop :=
  (∀ x ∈ xs, x < m) ∧
  (xs.Pairwise (· < ·) ∨ ∃ pre p last, xs = (pre ++ [p]) ++ [last] ∧
    (pre ++ [p]).Pairwise (· < ·) ∧ last < p ∧
    NadlerFutureCount.IsMex (pre ++ [p]) last)

def NadlerFutureCount.paperChild (m j : Nat) (xs : List Nat) : List Nat :=
  (if j = 0 then 0 :: xs.map (· + 1) else (xs.take j).map (· + 1) ++ [0]).takeWhile
    (fun x => x ≠ m)

def NadlerFutureCount.paperWalks (m : Nat) : Nat → List Nat → Nat
  | 0, _ => 1
  | t + 1, xs =>
    ((List.range xs.length).map
      (fun j => paperWalks m t (NadlerFutureCount.paperChild m j xs))).sum

def wishpool_target_prop : Prop :=
  ∀ (m : Nat), 0 < m → ∀ xs ys : List Nat,
    NadlerFutureCount.PaperProfile m xs → NadlerFutureCount.PaperProfile m ys →
    ((∀ t : Nat, NadlerFutureCount.paperWalks m t xs = NadlerFutureCount.paperWalks m t ys) ↔
      xs = ys)

-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Nadler.NadlerProfiles

/-- The frozen walk count agrees with the upstream walk count, by induction on the length. -/
theorem NadlerBridge.paperWalks_eq (m : Nat) (t : Nat) :
    ∀ xs : List Nat, NadlerFutureCount.paperWalks m t xs =
      D5.S3.Combinatorics.Nadler.NadlerProfiles.paperWalks m t xs := by
  induction t with
  | zero => intro xs; rfl
  | succ t ih =>
    intro xs
    simp only [NadlerFutureCount.paperWalks, D5.S3.Combinatorics.Nadler.NadlerProfiles.paperWalks, ih]
    rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro m hm xs ys hx hy
  have e := D5.S3.Combinatorics.Nadler.NadlerProfiles.paper_bounded_equivalence_iff
    (m := m) xs ys hm hx hy
  simp only [NadlerBridge.paperWalks_eq]
  constructor
  · intro h
    exact e.mp (fun t _ => h t)
  · rintro rfl t
    rfl

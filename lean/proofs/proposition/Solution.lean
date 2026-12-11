-- trureturing-ref: 2882afff00aba75d4fbf75339d3ca237942c4588
import Target
import D5.S3.Quantum.Matrix.MalkounYoungSubgroupConjectureRefutation

/-!
trureturing proves `result : ¬ claim` in `D5.S3.Quantum.Matrix.MalkounYoungSubgroupConjectureRefutation`
at the pinned commit, with an explicit 45-dimensional positive semidefinite counterexample. Its
`classPreserving` is the topic's class-preserving subgroup verbatim, and its `crossSum` (from
`MalkounSubgroupLowerBoundRefutation`) is the topic's double sum. The two sums can only differ in
the `Fintype` arguments of the index sets, which are subsingletons, so `congr!` identifies them.
The topic's proposition is then the upstream `claim` up to unfolding.
-/

theorem MalkounBridge.crossSum_eq {n : ℕ} (P Q : Subgroup (Equiv.Perm (Fin n)))
    (H : Matrix (Fin n) (Fin n) ℂ) :
    MalkounConjectureD.crossSum P Q H =
      D5.S3.Quantum.Matrix.MalkounSubgroupLowerBoundRefutation.crossSum P Q H := by
  first
  | rfl
  | (unfold MalkounConjectureD.crossSum
      D5.S3.Quantum.Matrix.MalkounSubgroupLowerBoundRefutation.crossSum
     congr! <;> rfl)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Quantum.Matrix.MalkounYoungSubgroupConjectureRefutation.result
  intro n r₁ r₂ H hH hP
  have e := h n r₁ r₂ H hH hP
  rw [MalkounBridge.crossSum_eq] at e
  exact e

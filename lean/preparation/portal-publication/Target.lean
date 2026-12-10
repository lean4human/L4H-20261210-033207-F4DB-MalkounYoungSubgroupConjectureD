import Mathlib

open scoped BigOperators ComplexOrder

/-- The full group preserving each class of the given equivalence relation. -/
noncomputable def MalkounConjectureD.classPreserving {n : ℕ} (r : Setoid (Fin n)) :
    Subgroup (Equiv.Perm (Fin n)) :=
  (MulAction.stabilizer (DomMulAct (Equiv.Perm (Fin n))) (Quotient.mk r)).unop

/-- The double sum over the two permutation groups. -/
noncomputable def MalkounConjectureD.crossSum {n : ℕ}
    (P Q : Subgroup (Equiv.Perm (Fin n))) (H : Matrix (Fin n) (Fin n) ℂ) : ℂ := by
  classical
  exact ∑ σ : P, ∑ τ : Q, ∏ i, H (σ.val i) (τ.val i)

/-- Malkoun's Conjecture D for two equivalence relations. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (r₁ r₂ : Setoid (Fin n)) (H : Matrix (Fin n) (Fin n) ℂ),
    H.IsHermitian → H.PosSemidef →
      (Nat.card ↥(MalkounConjectureD.classPreserving r₁ ⊓
        MalkounConjectureD.classPreserving r₂) : ℝ) * (∏ i, (H i i).re) ≤
        (MalkounConjectureD.crossSum (MalkounConjectureD.classPreserving r₁)
          (MalkounConjectureD.classPreserving r₂) H).re

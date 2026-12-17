import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ (f : ℕ → ℤ) (D : ℕ),
      0 < D ∧ (∀ n : ℕ, 0 < n → f n = 1 ∨ f n = -1) ∧
      ∀ a d k : ℕ, 0 < a → D ≤ d →
        let total : ℤ := ∑ j ∈ Finset.range k, f (a + j * d)
        (total.natAbs : ℝ) ≤ Real.rpow (d : ℝ) (8 + ε)

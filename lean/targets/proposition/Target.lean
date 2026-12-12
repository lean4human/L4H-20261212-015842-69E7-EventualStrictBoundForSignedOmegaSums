import Mathlib

def wishpool_target_prop : Prop :=
  ∀ a : ℝ, 2 ≤ a →
    ∃ x₀ : ℝ, ∀ x : ℝ, x₀ ≤ x →
      |Finset.sum (Finset.Icc (1 : ℕ) (Nat.floor x))
        (fun n => (-a) ^ ArithmeticFunction.cardFactors n)| <
        Real.rpow x (Real.logb 2 a)

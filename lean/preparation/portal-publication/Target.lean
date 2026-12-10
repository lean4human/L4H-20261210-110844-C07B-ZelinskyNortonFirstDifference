import Mathlib

open scoped BigOperators

/-- The least positive length whose product of the terms p/(p−1) for consecutive primes exceeds two. -/
noncomputable def zelinskyNortonLength (n : ℕ) : ℕ :=
  sInf {k : ℕ | 1 ≤ k ∧ (2 : ℝ) <
    ∏ i ∈ Finset.Ico (n - 1) (n - 1 + k),
      (Nat.nth Nat.Prime i : ℝ) / ((Nat.nth Nat.Prime i : ℝ) - 1)}

def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 0 < m → ∃ n ≥ 2,
    zelinskyNortonLength (n + 1) - zelinskyNortonLength n = m

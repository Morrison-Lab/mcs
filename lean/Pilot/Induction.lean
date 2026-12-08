import Mathlib.Algebra.BigOperators.Intervals
import Verbose.English.All

open Verbose English Verbose.NameLess

-- The first example is the Lean version of @exm-consecutive-products in
-- chapters/induction.qmd (the sum of products of neighbors); the second has
-- no counterpart in the chapter. The prose proofs there are the ones students
-- read; CI only checks that these compile.

/-- Sum of products of neighbors, without division. -/
example : ∀ n : ℕ, 3 * ∑ i ∈ Finset.range n, (i + 1) * (i + 2) = n * (n + 1) * (n + 2) := by
  Let's prove by induction that ∀ k : ℕ, 3 * ∑ i ∈ Finset.range k, (i + 1) * (i + 2) = k * (k + 1) * (k + 2)
  · -- base case: the empty sum is 0
    simp
  · -- inductive step: assume the claim for k
    intro k hk
    rw [Finset.sum_range_succ, mul_add, hk]
    ring

/-- Every natural number is smaller than the matching power of 2. -/
example : ∀ n : ℕ, n < 2 ^ n := by
  Let's prove by induction that ∀ k : ℕ, k < 2 ^ k
  · norm_num
  · intro k hk
    rw [pow_succ]
    omega

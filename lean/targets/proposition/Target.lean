import Mathlib

/-- The sum of the largest powers at most `n` of the distinct prime divisors of `n`. -/
noncomputable def erdos878PrimePowerSum (n : ℕ) : ℕ :=
  n.primeFactors.sum (fun p => p ^ Nat.log p n)

/-- The maximum sum over pairwise coprime subsets of `[2, n]` whose prime divisors
all divide `n`. The empty subset is admissible. -/
noncomputable def erdos878CoprimeSum (n : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 2 n).powerset.filter fun S =>
    (S : Set ℕ).Pairwise Nat.Coprime ∧
      ∀ a ∈ S, ∀ p : ℕ, p.Prime → p ∣ a → p ∣ n).sup (fun S => S.sum id)

/-- The proportion of the first `x` positive integers that belong to `A`. -/
noncomputable def erdos878DensityRatio (A : Set ℕ) (x : ℕ) : ℝ := by
  classical
  exact (((Finset.Icc 1 x).filter fun n => n ∈ A).card : ℝ) / (x : ℝ)

/-- The scale in Erdős's equation (2). -/
noncomputable def erdos878Scale (n : ℕ) : ℝ :=
  (n : ℝ) * Real.log (Real.log (n : ℝ))

/-- Both estimates of equation (2) hold along a single set of natural density one. -/
def wishpool_target_prop : Prop :=
  ∃ A : Set ℕ, A ⊆ {n : ℕ | 0 < n} ∧
    Filter.Tendsto (erdos878DensityRatio A) Filter.atTop (nhds (1 : ℝ)) ∧
    Filter.Tendsto
      (fun n : A => (erdos878PrimePowerSum (n : ℕ) : ℝ) / erdos878Scale (n : ℕ))
      Filter.atTop (nhds (0 : ℝ)) ∧
    ∃ c : ℝ, 0 < c ∧ ∃ N : ℕ, ∀ n ∈ A, N ≤ n →
      c * erdos878Scale n < (erdos878CoprimeSum n : ℝ)

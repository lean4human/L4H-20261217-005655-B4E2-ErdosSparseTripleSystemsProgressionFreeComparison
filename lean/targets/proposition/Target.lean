import Mathlib

open scoped Classical in
/-- The maximum edge count of a simple uniform host avoiding the given configuration. -/
noncomputable def besConfigurationExtremalNumber (n r v e : ℕ) : ℕ :=
  let possibleEdges := (Finset.univ : Finset (Fin n)).powersetCard r
  (possibleEdges.powerset.filter fun H =>
    ∀ S : Finset (Fin n), S.card = v →
      (H.filter fun edge => edge ⊆ S).card < e).sup Finset.card

open scoped Classical in
/-- The maximum size of a subset of an interval with no progression of the given length. -/
noncomputable def erdosProgressionFreeMaximum (n length : ℕ) : ℕ :=
  ((Finset.univ : Finset (Fin n)).powerset.filter fun A =>
    ¬ ∃ a step : ℕ, 0 < step ∧
      ∀ j : ℕ, j < length → ∃ x ∈ A, x.val = a + j * step).sup Finset.card

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 6 ≤ k →
    ∃ c₁ c₂ : ℝ, 0 < c₁ ∧ 0 < c₂ ∧
      ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
        let scale := (n : ℝ) * (erdosProgressionFreeMaximum n (k - 3) : ℝ)
        let ex := (besConfigurationExtremalNumber n 3 k (k - 3) : ℝ)
        c₁ * scale ≤ ex ∧ ex ≤ c₂ * scale

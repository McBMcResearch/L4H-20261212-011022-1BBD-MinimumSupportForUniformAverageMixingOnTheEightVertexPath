import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let adjacency : Matrix (Fin 8) (Fin 8) ℂ :=
    Matrix.of fun u v =>
      if u.val + 1 = v.val ∨ v.val + 1 = u.val then 1 else 0
  let feasible : Finset ℝ → (ℝ → ℝ) → Prop := fun support weight =>
    support.Nonempty ∧
      (∀ t ∈ support, 0 < weight t) ∧
      (∑ t ∈ support, weight t) = 1 ∧
      ∀ u v : Fin 8,
        (∑ t ∈ support, weight t *
          Complex.normSq (NormedSpace.exp (((t : ℂ) * Complex.I) • adjacency) u v)) =
          1 / 8
  ∃ minimum : ℕ,
    (∃ (support : Finset ℝ) (weight : ℝ → ℝ),
      feasible support weight ∧ support.card = minimum) ∧
    ∀ (support : Finset ℝ) (weight : ℝ → ℝ),
      feasible support weight → minimum ≤ support.card

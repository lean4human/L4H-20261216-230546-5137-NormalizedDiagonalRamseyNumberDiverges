import Mathlib

def wishpool_target_prop : Prop :=
  let ramsey : ℕ → ℕ := fun k =>
    sInf {n : ℕ | ∀ G : SimpleGraph (Fin n), ∃ S : Finset (Fin n),
      S.card = k ∧
        (SimpleGraph.IsClique G (↑S : Set (Fin n)) ∨
          SimpleGraph.IsClique (Gᶜ) (↑S : Set (Fin n)))}
  ∀ M : ℝ, ∃ K : ℕ, 0 < K ∧
    ∀ k : ℕ, K ≤ k →
      M < (ramsey k : ℝ) / ((k : ℝ) * Real.rpow 2 ((k : ℝ) / 2))

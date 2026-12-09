import Mathlib

open Matrix

/-- The return probability for the adjacency-matrix walk with convention exp(itA). -/
noncomputable def godsilConferenceReturnProbability {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (u : V) (t : ℝ) : ℝ :=
  ‖(NormedSpace.exp (((t : ℂ) * Complex.I) • G.adjMatrix ℂ)) u u‖ ^ 2

/-- The sharp single-graph and uniform-in-order readings of Godsil's Section 13 question. -/
def wishpool_target_prop : Prop :=
  (∀ (m : ℕ), 1 ≤ m → ∀ (V : Type) [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj],
    G.IsSRGWith (4 * m + 1) (2 * m) (m - 1) m → ∀ u : V,
    (IsSquare (4 * m + 1) →
      (∀ t : ℝ, 1 / (4 * (m : ℝ) + 1) ^ 2 ≤ godsilConferenceReturnProbability G u t) ∧
      (∃ t : ℝ, 0 < t ∧ godsilConferenceReturnProbability G u t =
        1 / (4 * (m : ℝ) + 1) ^ 2)) ∧
    (¬ IsSquare (4 * m + 1) →
      (∀ t : ℝ, 0 ≤ godsilConferenceReturnProbability G u t) ∧
      ∀ ε : ℝ, 0 < ε → ∃ t : ℝ, 0 < t ∧ godsilConferenceReturnProbability G u t < ε)) ∧
  ∀ c : ℝ, 0 < c → ∃ N : ℕ, ∀ (m : ℕ), 1 ≤ m → N ≤ 4 * m + 1 →
    ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
    G.IsSRGWith (4 * m + 1) (2 * m) (m - 1) m → ∀ u : V,
    ∃ t : ℝ, 0 < t ∧ godsilConferenceReturnProbability G u t < c

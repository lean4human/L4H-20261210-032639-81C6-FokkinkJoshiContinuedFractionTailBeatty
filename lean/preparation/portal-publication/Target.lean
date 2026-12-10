import Mathlib

/-- The metallic mean indexed by u. -/
noncomputable def fokkinkJoshiTailSlope (u : ℕ) : ℝ :=
  ((u : ℝ) + Real.sqrt ((u : ℝ) ^ 2 + 4)) / 2

/-- The offset of the asymptotic line. -/
noncomputable def fokkinkJoshiTailOffset (u : ℕ) (v : ℝ) : ℝ :=
  (v * fokkinkJoshiTailSlope u ^ 2 - fokkinkJoshiTailSlope u) /
    (fokkinkJoshiTailSlope u ^ 2 + 1)

/-- The positive-tail recurrence of Equation (14), indexed from one. -/
def fokkinkJoshiIsPositiveTail (u : ℕ) (v : ℝ) (s : ℕ → ℝ) : Prop :=
  ∀ n : ℕ, 1 ≤ n → 0 < s n ∧ s n = n * u + v + (n : ℝ) ^ 2 / s (n + 1)

/-- The two-parameter generalization on page 19 of arXiv:2507.16956v4. -/
def wishpool_target_prop : Prop :=
  ∀ (u : ℕ), 1 ≤ u → ∀ (v : ℝ) (s : ℕ → ℝ), fokkinkJoshiIsPositiveTail u v s →
    (∃ C : ℝ, ∀ n : ℕ, 1 ≤ n →
      |s n - (fokkinkJoshiTailSlope u * n + fokkinkJoshiTailOffset u v)| ≤ C / n) →
    ∀ n : ℕ, 1 ≤ n →
      ⌊s n⌋ = ⌊fokkinkJoshiTailSlope u * n + fokkinkJoshiTailOffset u v⌋

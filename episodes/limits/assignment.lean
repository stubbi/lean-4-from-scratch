-- Lean 4 from Scratch, episode M.6: Limits from the definition
-- Your turn: Prove both limits straight from the epsilon definition:
-- for every ε, find an N, as in the video. Then the two practice
-- items, with the same recipe.
-- You're done when nothing in the file is red or orange. Only the
-- challenge at the end is optional, so its sorry may stay.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

import Mathlib

theorem lim1 : ∀ ε > 0, ∃ N : ℕ,
    ∀ n ≥ N, |1 / (2 * (n : ℝ) + 1)| < ε := by
  sorry

theorem lim2 : ∀ ε > 0, ∃ N : ℕ,
    ∀ n ≥ N, |5 + 1 / ((n : ℝ) + 1) - 5| < ε := by
  sorry

-- Practice (★★): the same recipe.
example : ∀ ε > 0, ∃ N : ℕ,
    ∀ n ≥ N, |1 / ((n : ℝ) + 3)| < ε := by
  sorry

example : ∀ ε > 0, ∃ N : ℕ,
    ∀ n ≥ N, |1 / (3 * (n : ℝ) + 2)| < ε := by
  sorry

-- Challenge (optional, ★★★): here one_div_lt doesn't fit.
example : ∀ ε > 0, ∃ N : ℕ,
    ∀ n ≥ N, |2 / ((n : ℝ) + 1)| < ε := by
  sorry
























-- Hint: choose N with exists_nat_gt (1 / ε) again; for 2n + 1 you may
-- need (0 : ℝ) ≤ n, which positivity proves; in the second, first
-- prove 5 + 1 / ((n : ℝ) + 1) - 5 = 1 / ((n : ℝ) + 1) with have and
-- ring, then rw with it.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

-- Lean 4 from Scratch, episode M.3: Inequalities: linarith,
-- positivity, nlinarith
-- Your turn: Prove all six inequalities, then the two practice items.
-- Pick the tactic for each one: linarith, positivity or nlinarith.
-- When linarith needs a hint, find the square.
-- You're done when nothing in the file is red or orange. The last
-- item, the challenge, is optional, so its sorry can stay.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

import Mathlib

theorem ineq1 (x y : ℝ) (h1 : x < y) (h2 : y ≤ 3) : x < 3 := by
  sorry

theorem ineq2 (x : ℝ) : 0 < x ^ 2 + x ^ 4 + 1 := by
  sorry

theorem ineq3 (x y : ℝ) (hx : 0 < x) (hy : 0 < y) : 0 < x * y + x / y := by
  sorry

theorem ineq4 (x : ℝ) : 4 * x ≤ x ^ 2 + 4 := by
  sorry

theorem ineq5 (x y : ℝ) : x * y ≤ (x ^ 2 + y ^ 2) / 2 := by
  sorry

theorem ineq6 (x y : ℝ) (h1 : 1 ≤ x) (h2 : 1 ≤ y) : 1 ≤ x * y := by
  sorry

-- Practice (★★)
example (x : ℝ) : 6 * x ≤ x ^ 2 + 9 := by
  sorry

example (x y : ℝ) (h1 : 2 ≤ x) (h2 : 3 ≤ y) : 6 ≤ x * y := by
  sorry

-- Challenge (optional, ★★★): one square won't be enough.
example (x y z : ℝ) : x * y + y * z + z * x ≤ x ^ 2 + y ^ 2 + z ^ 2 := by
  sorry
























-- Hint: if linarith gives up, ask which square is never negative
-- here, and hand it over as sq_nonneg (...); positivity also uses
-- facts like 0 < x from your hypotheses.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

-- An example plan: the coin project from the video.
-- Every amount from 8 cents on can be paid.
theorem pay (n : Nat) (h : n ≥ 8) :
    ∃ x y, 3 * x + 5 * y = n := by
  sorry

-- 7 cents can't be paid.
theorem seven : ¬∃ x y, 3 * x + 5 * y = 7 := by
  sorry

-- Stretch goal (the Chicken McNugget theorem): for coin sizes p and q
-- with no common factor, every amount from (p - 1) * (q - 1) on can be paid.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

-- Lean 4 from Scratch, episode M.5: Algebraic structures
-- Your turn: Prove that you can cancel on the right, from the group
-- rules alone: y * x = z * x gives y = z. Then prove the two practice
-- items the same way.
-- Use rw with the group rules, as in the video. Mathlib's
-- mul_right_cancel, simp or group would do each one in one step and
-- skip the practice.
-- You're done when nothing in the file is red or orange. The
-- challenge is optional, and its sorry can stay.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

import Mathlib

theorem cancel_right {G : Type*} [Group G]
    (x y z : G) (h : y * x = z * x) : y = z := by
  sorry

-- The rules: one_mul, mul_one, inv_mul_cancel, mul_inv_cancel,
-- and mul_assoc.

-- Practice (★★)
example {G : Type*} [Group G] (x y : G) : x * (x⁻¹ * y) = y := by
  sorry

example {G : Type*} [Group G] (x y : G) : x * y * y⁻¹ = x := by
  sorry

-- Challenge (optional, ★★★): undo an inverse twice.
example {G : Type*} [Group G] (x : G) : x⁻¹⁻¹ = x := by
  sorry
























-- Hint: mirror today's proof: put a 1 after y with mul_one, and turn
-- it into x * x⁻¹ with mul_inv_cancel; in the practice, move the
-- brackets with mul_assoc first.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

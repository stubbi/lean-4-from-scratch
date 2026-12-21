-- Lean 4 from Scratch, episode 5.1: A Mathlib project and the library
-- map
-- Your turn: Find each of the five topics below in Mathlib, and
-- #check each one. Then do the practice below them.
-- You're done when each of the five has a #check line, Lean shows its
-- statement in the infoview, and nothing above the challenge is red
-- or orange. The challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

import Mathlib

-- 1. the binomial theorem
-- 2. Fermat's little theorem
-- 3. the triangle inequality
-- 4. (x + y)^2 = x^2 + 2*x*y + y^2
-- 5. a theorem you know, your choice

-- Practice (★)
-- Use the names: replace each sorry. A wrong name turns red.
example (x y : ℝ) : (x + y) ^ 2 = x ^ 2 + 2 * x * y + y ^ 2 := by
  sorry
-- Guess this one's name from the last one's.
example (x y : ℝ) : (x - y) ^ 2 = x ^ 2 - 2 * x * y + y ^ 2 := by
  sorry

-- Challenge (optional)
-- The triangle inequality for real numbers, with | | for distance
-- from 0. Find its name with exact? or Loogle.
example (x y : ℝ) : |x + y| ≤ |x| + |y| := by
  sorry
























-- Hint: guess the name from the statement first; if that fails, use
-- mathlib.org (Undergraduate maths), the Mathlib docs, exact? or
-- Loogle.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

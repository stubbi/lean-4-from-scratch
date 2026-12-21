-- Lean 4 from Scratch, episode 5.2: The square root of 2 is
-- irrational
-- Your turn: Prove that the square root of 3 is irrational. Then
-- explain, in a comment, why the same proof can't work for the square
-- root of 4. Then do the practice below it.
-- You're done when nothing above the challenge is red or orange, and
-- a comment says why the proof can't work for √4. The challenge is
-- optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

import Mathlib

theorem sqrt_three_irr : Irrational (√3) := by
  sorry

-- Practice (★★)
-- The same three steps, for 7.
theorem sqrt_seven_irr : Irrational (√7) := by
  sorry
-- For any prime p. Here hp is given, so one step is enough.
theorem sqrt_prime_irr (p : ℕ) (hp : Nat.Prime p) : Irrational (√p) := by
  sorry

-- Challenge (optional)
-- √2 + 1 is irrational too. Mathlib's Irrational.add_natCast says an
-- irrational number plus a natural number is irrational.
theorem sqrt_two_add_one : Irrational (√2 + 1) := by
  sorry
























-- Hint: the same three steps as in the video: a have for primality
-- (norm_num can prove it), Nat.Prime.irrational_sqrt, then simpa.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

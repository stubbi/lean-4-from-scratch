-- Lean 4 from Scratch, starter project: Nicomachus's theorem
-- A theorem project. Size: medium, four to six evenings.
-- Skills: def by cases on n, induction, rw, have, omega (episodes 1.2,
-- 5.2, 5.3, C.2), and ring, a new tactic explained below.
-- Your turn: the cubes 1 + 8 + 27 + ... + n^3 add up to the square of
-- 1 + 2 + 3 + ... + n. It's on Mathlib's list of 1000+ theorems
-- (episode C.1). Prove it in the four steps below.
-- You're done when nothing is red or orange and the three checks of
-- episode C.4 pass.
-- Keep your work: the playground keeps this file only in its link.
-- Copy the link, or use Save in the menu, every time you stop.
-- If you get stuck, there are hints at the bottom of this file, and
-- the solution is linked below episode C.1.

import Mathlib

-- New tactic: ring proves an equation that holds by the rules of + and
-- *, like (n + 1) ^ 2 = n ^ 2 + 2 * n + 1. It comes with Mathlib.

-- 1 + 2 + ... + n, and 1 + 8 + ... + n ^ 3, one step at a time.
def sumTo : ℕ → ℕ
  | 0 => 0
  | n + 1 => sumTo n + (n + 1)

def sumCubes : ℕ → ℕ
  | 0 => 0
  | n + 1 => sumCubes n + (n + 1) ^ 3

-- 1. A small case first: 1 + 8 + 27 = 36 = 6 ^ 2.
example : sumCubes 3 = sumTo 3 ^ 2 := by
  sorry

-- 2. Twice the sum is n * (n + 1).
theorem two_mul_sumTo (n : ℕ) : 2 * sumTo n = n * (n + 1) := by
  sorry

-- 3. Four times the cubes is (n * (n + 1)) ^ 2.
theorem four_mul_sumCubes (n : ℕ) :
    4 * sumCubes n = (n * (n + 1)) ^ 2 := by
  sorry

-- 4. Nicomachus's theorem: put 2 and 3 together.
theorem nicomachus (n : ℕ) : sumCubes n = sumTo n ^ 2 := by
  sorry
























-- Hint for 1: rfl or decide; Lean can compute both sides.
-- Hint for 2: induction n. In the step, rw [sumTo, Nat.mul_add, ih],
-- then ring.
-- Hint for 3: the same plan, with sumCubes.
-- Hint for 4: have h2 := two_mul_sumTo n and h3 := four_mul_sumCubes n.
-- Show 4 * sumCubes n = 4 * sumTo n ^ 2 first: rw [h3, ← h2], then
-- ring. From there, omega cancels the 4.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

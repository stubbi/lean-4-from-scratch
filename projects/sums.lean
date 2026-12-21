-- Lean 4 from Scratch, starter project: three sums, proved by induction
-- A theorem project. Size: small, two or three evenings.
-- Skills: def by cases on n, induction, rw, omega (episodes 1.1, 1.2,
-- 5.3), and ring, a new tactic explained below.
-- Your turn: prove the three formulas below for every n. Check each on
-- small numbers first, with the examples.
-- You're done when nothing is red or orange and the three checks of
-- episode C.4 pass. The stretch goal at the end is optional.
-- Keep your work: the playground keeps this file only in its link.
-- Copy the link, or use Save in the menu, every time you stop.
-- If you get stuck, there are hints at the bottom of this file, and
-- the solution is linked below episode C.1.

import Mathlib

-- New tactic: ring proves an equation that holds by the rules of + and
-- *, like (n + 1) * (n + 2) = n * (n + 1) + 2 * (n + 1). It comes with
-- Mathlib. Use it at the end of a step, once the facts are in place.

-- The sum 0 + 1 + 2 + ... + n, defined one step at a time.
def sumTo : ℕ → ℕ
  | 0 => 0
  | n + 1 => sumTo n + (n + 1)

-- A test first: 0 + 1 + 2 + 3 + 4 = 10.
example : sumTo 4 = 10 := by
  sorry

-- 1. Twice the sum is n * (n + 1). (Gauss's formula, without division.)
theorem two_mul_sumTo (n : ℕ) : 2 * sumTo n = n * (n + 1) := by
  sorry

-- The first n odd numbers: 1 + 3 + 5 + ... + (2n - 1).
def sumOdd : ℕ → ℕ
  | 0 => 0
  | n + 1 => sumOdd n + (2 * n + 1)

-- 2. They add up to n squared.
theorem sumOdd_eq (n : ℕ) : sumOdd n = n ^ 2 := by
  sorry

-- The powers of two: 1 + 2 + 4 + ... + 2 ^ (n - 1).
def sumPow2 : ℕ → ℕ
  | 0 => 0
  | n + 1 => sumPow2 n + 2 ^ n

-- 3. Plus one, they make the next power of two.
theorem sumPow2_eq (n : ℕ) : sumPow2 n + 1 = 2 ^ n := by
  sorry

-- Stretch goal (optional): the squares. Define sumSq yourself, in the
-- same way, and prove 6 * sumSq n = n * (n + 1) * (2 * n + 1).
























-- Hint for the test: rfl or decide; Lean can compute sumTo 4.
-- Hint for 1: induction n. In the step, rw [sumTo] unfolds sumTo (n + 1).
-- Then Nat.mul_add splits 2 * (a + b), so 2 * sumTo n appears and
-- rw [ih] can replace it. ring finishes.
-- Hint for 2: the same plan, with rw [sumOdd, ih], then ring.
-- Hint for 3: rw [sumPow2, pow_succ] turns 2 ^ (n + 1) into
-- 2 ^ n * 2. Then omega can finish with ih, treating 2 ^ n as a number.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

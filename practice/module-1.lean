-- Lean 4 from Scratch: practice set for module 1 (episodes 1.1 to 1.5)
-- Twelve mixed problems from modules 0 and 1, in no fixed order. Each one names the
-- episode it practises and has a one-line hint.
-- Use rfl, rw, exact, induction and calc, with Nat.add_comm, Nat.add_assoc and
-- Nat.zero_add. Leave out omega, simp and decide, except in the problems marked 1.5,
-- where picking one of them is the task.
-- You're done when nothing in the file is red or orange. Problem 3 starts out red.
-- The solution is linked below the video of episode 1.5.

-- 1. (0.1) Work out the left side first. Then prove it.
-- Hint: subtraction of natural numbers stops at zero; rfl computes both sides.
example : 7 - 9 + 2 = 2 := by
  sorry

-- 2. (1.1)
-- Hint: rewrite x first, then use h2 from right to left.
example (x y z : Nat) (h1 : x = y) (h2 : z = y) : x + 1 = z + 1 := by
  sorry

-- 3. (0.2) This line is broken. Read the error, then fix it.
-- Hint: rw takes its facts in square brackets.
example (x y : Nat) (h : x = y) : x + 2 = y + 2 := by
  rw h

-- 4. (1.2)
-- Hint: induction on n; in the step, move the brackets with ← Nat.add_assoc first.
theorem three_add (n : Nat) : 3 + n = n + 3 := by
  sorry

-- 5. (0.3) No n makes h true, so this theorem promises nothing.
-- Change h to h : n = (a number) that makes the claim true, then prove it.
-- Hint: which n times three gives six?
example (n : Nat) (h : n + 1 = 0) : n * 3 = 6 := by
  sorry

-- 6. (1.3)
-- Hint: exact Nat.add_comm, with your two numbers; exact checks by computing.
example (x y : Nat) : x + y = y + x + 0 := by
  sorry

-- 7. (1.5) One word.
-- Hint: a variable, a fact, and plus: whose kind of goal is that?
example (n : Nat) (h : n + 5 = 12) : n * 2 = 14 := by
  sorry

-- 8. (0.1) Work out the left side first. Then prove it.
-- Hint: dividing natural numbers rounds down; rfl computes both sides.
example : 9 / 2 + 9 / 2 = 8 := by
  sorry

-- 9. (1.4) Write it as a calc block.
-- Hint: swap x and y, regroup, then swap x and z.
theorem rotate (x y z : Nat) : x + y + z = y + (z + x) := by
  sorry

-- 10. (0.3) Lean can't prove this, because it's false. Fix the right side, then prove it.
-- Hint: 2 ^ 3 means 2 * 2 * 2.
example : 2 ^ 3 = 6 := by
  sorry

-- 11. (1.5) One word.
-- Hint: no variables at all.
example : 3 ^ 5 = 243 := by
  sorry

-- 12. (1.3 and 1.1) One line.
-- Hint: swap 1 and n with Nat.add_comm; then both sides compute to the same number.
example (n : Nat) : 1 + n + 1 = n + 2 := by
  sorry

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

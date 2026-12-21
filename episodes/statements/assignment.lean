-- Lean 4 from Scratch, episode 4.1: Does the statement say what you
-- think?
-- Your turn: Each of t1 to t4 is true, so Lean accepts it. Find the
-- gap between what it says and what its comment claims. Then state
-- and prove your own: every number above 0 is one more than some
-- number.
-- You're done when t1 to t4 each have a comment that says what they
-- really say, and nothing else above the challenge is red or orange.
-- The challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

-- "Every number is smaller than its square."
theorem t1 : ∀ n : Nat, n ≤ n * n := by
  intro n
  exact Nat.le_mul_self n

-- "Every number is within 5 of 5."
theorem t2 : ∀ n : Nat, 5 - n ≤ 5 := by
  intro n
  omega

-- "No number can be divided by zero."
theorem t3 : ∀ x : Nat, x / 0 = 0 := by
  intro x
  exact Nat.div_zero x

-- "Some number is at most every number."
theorem t4 : ∀ n : Nat, ∃ m, m ≤ n := by
  intro n
  exact ⟨0, Nat.zero_le n⟩

-- From scratch: every number above 0 is one more
-- than some number.

-- Practice (★★)
-- Show t1's gap in Lean: its claim fails at n = 1.
example : ¬ (1 < 1 * 1) := by
  sorry

-- "If n is above 0, then 1 is at most n." Lean accepts this
-- statement, but it has a typo. Find it with #check, then prove.
theorem one_le (n : Nat) (h : 0 < m) : 1 ≤ n := by
  sorry

-- Challenge (optional, ★★★): t4's claim, with ∃ first.
theorem t4_fixed : ∃ m : Nat, ∀ n, m ≤ n := by
  sorry
























-- Hint: read each statement out loud and try n = 0, n = 1 and a large
-- n. In yours, the condition goes before an if-then arrow (type \to).

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

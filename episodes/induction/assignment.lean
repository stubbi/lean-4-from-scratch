-- Lean 4 from Scratch, episode 1.2: Your first proof by induction
-- Your turn: Prove n + 0 = n. Then prove succ_add_ex by induction on
-- n, and the two practice theorems the same way.
-- Use rfl, rw and induction, as in the video. omega, simp and decide
-- are off limits here, because they would skip the practice.
-- You're done when nothing above the challenge is red or orange. The
-- challenge at the end is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

theorem add_zero_ex (n : Nat) : n + 0 = n := by
  sorry

theorem succ_add_ex (m n : Nat) :
    m + 1 + n = m + n + 1 := by
  sorry

-- Practice (★★)
theorem two_add_ex (n : Nat) : 2 + n = n + 2 := by
  sorry

theorem succ_succ_add_ex (m n : Nat) :
    m + 2 + n = m + n + 2 := by
  sorry

-- Challenge (optional)
-- Like +, Lean's * looks at the second number:
-- n * (k + 1) computes to n * k + n.
theorem zero_mul_ex (n : Nat) : 0 * n = 0 := by
  sorry
























-- Hint: the first needs one tactic from this video. For the others,
-- use induction on n. In the step, rw [← Nat.add_assoc] first moves
-- the brackets, so that ih fits.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

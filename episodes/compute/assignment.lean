-- Lean 4 from Scratch, episode 1.5: Letting Lean compute: decide,
-- norm_num, omega, simp
-- Your turn: Finish each of the six goals with one tactic: decide,
-- omega or simp. Pick the one whose kind of goal it is. Then the two
-- practice goals.
-- You're done when nothing above the challenge is red or orange. The
-- challenge at the end is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

example : 7 * 8 = 56 := by
  sorry
example (n : Nat) (h : n + 3 = 10) : n = 7 := by
  sorry
example (x y : Nat) (h : x ≤ y) : x < y + 1 := by
  sorry
example (x y : Nat) : (x + 0) * (y * 1) = x * y := by
  sorry
example (x y : Nat) (h : y = x) : x * y = y * y := by
  sorry
example : 2 ^ 8 - 1 = 255 := by
  sorry

-- Practice (★)
example (n : Nat) (h : 2 * n + 1 = 9) : n = 4 := by
  sorry
example (x : Nat) (h : x = 3) : x * 1 + 0 = 3 := by
  sorry

-- Challenge (optional): one tactic, with the right fact.
example (x y : Nat) : x * y + 0 = y * x := by
  sorry
























-- Hint: no variables: decide. Arithmetic with plus, minus and
-- comparisons, using the facts you have: omega. Cleanup, like adding
-- zero or times one, or rewriting with h: simp, or simp [h]. In the
-- challenge, simp needs a fact about swapping, as at the end of the
-- video.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

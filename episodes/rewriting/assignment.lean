-- Lean 4 from Scratch, episode 1.1: Rewriting: rfl and rw
-- Your turn: Prove the five theorems with rfl and rw; two of them
-- need the left arrow. Then do the two practice proofs.
-- Use only rfl and rw here. omega, simp and decide are off limits,
-- because they would skip the practice.
-- You're done when nothing above the challenge is red or orange. The
-- challenge at the end is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

-- * means times.
theorem ex1 : 2 * 3 + 1 = 7 := by
  sorry

theorem ex2 (x y : Nat) (h : x = y) :
    x + x = y + y := by
  sorry

theorem ex3 (x y z : Nat) (h1 : x = y) (h2 : y = z) :
    x * 3 = z * 3 := by
  sorry

theorem ex4 (x y : Nat) (h1 : y = x) (h2 : y + y = 10) :
    x + x = 10 := by
  sorry

theorem ex5 (x y z : Nat) (h1 : x = y) (h2 : z = y) (h3 : z = 6) :
    x = 6 := by
  sorry

-- Practice (★)
theorem p1 (x y : Nat) (h : y = x) : x * 2 = y * 2 := by
  sorry

theorem p2 (x y : Nat) (h1 : y = x * 2) (h2 : y = 8) :
    x * 2 = 8 := by
  sorry

-- Challenge (optional)
theorem c1 (x y z : Nat) (h1 : x + y = z) (h2 : y = 2) (h3 : z = 5) :
    x + 2 = 5 := by
  sorry
























-- Hint: read the goal after every line; rw looks for the left side of
-- the fact, and the left arrow (type \l) makes it look for the right
-- side. In the challenge, the left arrow can turn a number back into
-- a name.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

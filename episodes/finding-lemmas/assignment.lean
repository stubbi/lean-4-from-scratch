-- Lean 4 from Scratch, episode 3.1: Finding lemmas: exact?, Loogle
-- and the docs
-- Your turn: Close each of the five goals with exact and one fact
-- from Lean's library, used by name.
-- Find each name with exact?, Loogle or the docs, then write exact
-- with that name, so no exact? is left in the file. omega, simp and
-- decide are off limits here, because they would skip the practice.
-- You're done when nothing above the challenge is red or orange. The
-- challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

example (n : Nat) : 0 * n = 0 := by
  sorry

example (x y z : Nat) :
    x * y * z = x * (y * z) := by
  sorry

example (m n : Nat) (h : m < n) : m ≤ n := by
  sorry

example (x y : Nat) : x ≤ x + y := by
  sorry

example (m n : Nat) (h1 : m ≤ n) (h2 : n ≤ m) :
    m = n := by
  sorry

-- Practice (★★)
example (n : Nat) : n * 1 = n := by
  sorry

example (m n : Nat) (h : m ≤ n) : m < n + 1 := by
  sorry

-- Challenge (optional, ★★★): two facts this time, used with rw.
example (a b c : Nat) : a * (b + c) = a * c + a * b := by
  sorry
























-- Hint: guess the name from the statement, the way Nat.mul_comm reads
-- x * y = y * x. Then confirm it with exact?, Loogle or the #check
-- command.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

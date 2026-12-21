-- Lean 4 from Scratch, episode 0.2: The editor and the infoview
-- Your turn: Fix the three broken proofs, until the infoview says No
-- goals for each one. Then do the practice.
-- Every fix uses rw with the fact h, as in the video.
-- You're done when nothing in the file is red or orange. The
-- challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

-- 1. Read the error, then fix it.
example (x y : Nat) (h : x = y) : y = x := by
  rw [hh]

-- 2. Replace the sorry with a proof.
example (x y : Nat) (h : x = y) : x + 2 = y + 2 := by
  sorry

-- 3. Lean can't prove this one. Read the goal that's left,
--    then fix the statement.
example (x y : Nat) (h : x = y) : x + 1 = y := by
  rw [h]

-- Practice (★)
example (x y : Nat) (h : x = y) : y + 3 = x + 3 := by
  sorry

example (m n : Nat) (h : n = m) : m = n := by
  sorry

-- Challenge (optional, ★★): two steps. Read the goal after each.
example (x y z : Nat) (h1 : x = y) (h2 : y = z) : x = z := by
  sorry
























-- Hint: read each message first. After rw [h], look at the goal
-- that's left: if it can't be true, the statement needs fixing.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

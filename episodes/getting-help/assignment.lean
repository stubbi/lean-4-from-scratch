-- Lean 4 from Scratch, episode 3.3: Getting help: minimal examples
-- and the Lean Zulip
-- Your turn: This file has one error. Shrink it to a minimal example,
-- the shortest file that still shows that error.
-- You're done when the part above Practice can't lose another line
-- without changing the error, and the practice proofs have no sorry.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

def half (n : Nat) : Nat := n / 2

theorem half_zero : half 0 = 0 := by
  rfl

theorem three_lt (x : Nat) (h : 5 < x) : 3 < x := by
  omega

theorem add_one_le (x : Nat) : x ≤ x + 1 := by
  omega

theorem half_le (x : Nat) : half x ≤ x := by
  omega

-- Practice (★★): once your example is minimal, fix half_le,
-- the way the answer in the video fixed double. Then these two.
theorem half_add (x : Nat) : half (x + x) = x := by
  sorry

theorem half_lt (x : Nat) (h : 0 < x) : half x < x := by
  sorry
























-- Hint: delete one theorem at a time and check the error each time;
-- keep the def that the error mentions.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

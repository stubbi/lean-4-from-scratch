-- Lean 4 from Scratch, episode 4.2: Assumptions and axioms
-- Your turn: Run the #print axioms command on t1, t2 and t3, and
-- decide which ones rest on the standard axioms alone.
-- You're done when t1, t2 and t3 each have a comment with their
-- axioms, and t2_fixed and helper_fixed rest on the standard three
-- alone. The challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

axiom lt_succ' (n : Nat) : n < n + 1
theorem helper (n : Nat) : n + 0 = n := by sorry
theorem t1 (n : Nat) : n < n + 1 := by omega
theorem t2 (n : Nat) : n < n + 1 := by
  exact lt_succ' n
theorem t3 (n : Nat) : n + 0 < n + 1 := by
  rw [helper]
  omega

-- Practice (★★)
-- Prove t2's statement without the axiom. Then check with
-- #print axioms that only the standard three are left.
theorem t2_fixed (n : Nat) : n < n + 1 := by
  sorry

-- The same for helper: prove it without sorry.
theorem helper_fixed (n : Nat) : n + 0 = n := by
  sorry

-- Challenge (optional, ★★★): t4's proof has no sorry, yet
-- #print axioms t4 shows sorryAx. Where from? Fix it.
def bound : Nat := sorry
theorem t4 : bound < bound + 1 := by
  omega
























-- Hint: run the #print axioms command on each theorem. Any name
-- besides propext, Classical.choice and Quot.sound means you look
-- closer.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

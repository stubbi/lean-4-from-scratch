-- Lean 4 from Scratch, episode 1.4: Chains of equalities with calc
-- Your turn: Prove swap_last as a calc block, with rw in the steps.
-- Then the two practice theorems the same way.
-- Use calc and rw, with Nat.add_assoc, Nat.add_comm and Nat.zero_add.
-- omega, simp and decide are off limits here, because they would skip
-- the practice.
-- You're done when nothing above the challenge is red or orange. The
-- challenge at the end is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

theorem swap_last (x y z : Nat) :
    x + y + z = x + z + y := by
  sorry

-- Practice (★★)
theorem zero_first (x y : Nat) : 0 + x + y = y + x := by
  sorry

theorem left_swap (x y z : Nat) :
    x + (y + z) = y + (x + z) := by
  sorry

-- Challenge (optional)
theorem middle_swap (x y z w : Nat) :
    x + y + (z + w) = x + z + (y + w) := by
  sorry
























-- Hint: in a calc block, each line changes one thing and proves it
-- with rw: regroup with Nat.add_assoc, swap two numbers with
-- Nat.add_comm (name the two), and regroup back with ← Nat.add_assoc.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

-- Lean 4 from Scratch, episode 1.3: Addition is commutative
-- Your turn: Prove the bracket rule x + y + z = x + (y + z) by
-- induction. Then use it in the two practice proofs.
-- Prove it without Nat.add_assoc. Use rfl, rw, exact and induction,
-- as in the video; omega, simp and decide are off limits here,
-- because they would skip the practice.
-- You're done when nothing above the challenge is red or orange. The
-- challenge at the end is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

theorem add_assoc_ex (x y z : Nat) :
    x + y + z = x + (y + z) := by
  sorry

-- Practice (★★): use add_assoc_ex by its name.
theorem one_more (x y : Nat) : x + y + 1 = x + (y + 1) := by
  sorry

theorem back_again (x y z : Nat) :
    x + (y + z) = x + y + z := by
  sorry

-- Challenge (optional): add_assoc_ex and Nat.add_comm.
theorem swap_right (x y : Nat) : x + y + x = x + x + y := by
  sorry
























-- Hint: induction on z. For the step, first prove a small theorem of
-- your own, m + (n + 1) = m + n + 1, which rfl proves. Then rewrite
-- with it. In the practice, put your own numbers into add_assoc_ex,
-- as the video did with Nat.zero_add.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

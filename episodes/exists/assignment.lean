-- Lean 4 from Scratch, episode 2.4: For all, there exists: witnesses
-- and obtain
-- Your turn: Prove that if m and n are even, then m + n is even.
-- Unpack every there exists you have with obtain, as in the video.
-- You're done when nothing above the challenge is red or orange. The
-- challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

theorem even_add (m n : Nat) (hm : ∃ k, m = 2 * k)
    (hn : ∃ k, n = 2 * k) : ∃ k, m + n = 2 * k := by
  sorry

-- Practice (★★)
theorem odd_add_one : ∀ n : Nat,
    (∃ k, n = 2 * k + 1) → ∃ k, n + 1 = 2 * k := by
  sorry

theorem even_ne_seven (n : Nat) (h : ∃ k, n = 2 * k) :
    n ≠ 7 := by
  sorry

-- Challenge (optional)
theorem even_or_odd (n : Nat) :
    (∃ k, n = 2 * k) ∨ (∃ k, n = 2 * k + 1) := by
  sorry
























-- Hint: unpack hm and hn with obtain. Then name the witness for m + n
-- with refine, and let omega finish. In the practice, a for all
-- starts with intro.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

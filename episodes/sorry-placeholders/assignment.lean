-- Lean 4 from Scratch, episode C.2: Building it with sorry
-- placeholders
-- Your turn: Build your project from your plan: outline each theorem
-- with have steps, each with sorry, then fill the holes one at a
-- time. Or try it first on the example below, then do the practice.
-- This step is done when nothing above the challenge is red or
-- orange. The challenge is optional. Then run the three checks of
-- episode C.4.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

-- Keep your work: the playground keeps this file only in its link.
-- Copy the link, or use Save in the menu, every time you stop.

-- An example: the coin project from the video.
theorem pay (n : Nat) (h : n ≥ 8) :
    ∃ x y, 3 * x + 5 * y = n := by
  sorry

-- Practice (★★): outline each with have and sorry, then fill.
-- Coins of 2 and 3 cents pay every amount from 2 on.
theorem pay23 (n : Nat) (h : n ≥ 2) : ∃ x y, 2 * x + 3 * y = n := by
  sorry
-- Coins of 3 and 4 cents pay every amount from 6 on.
theorem pay34 (n : Nat) (h : n ≥ 6) : ∃ x y, 3 * x + 4 * y = n := by
  sorry

-- Challenge (optional): so 5 is the largest amount 3 and 4 can't pay.
theorem largest34 : (¬∃ x y, 3 * x + 4 * y = 5) ∧
    ∀ n, n ≥ 6 → ∃ x y, 3 * x + 4 * y = n := by
  sorry
























-- Hint: write the outline first and make it compile with sorry; then
-- fill the easiest hole, and watch the infoview for what each one
-- needs.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

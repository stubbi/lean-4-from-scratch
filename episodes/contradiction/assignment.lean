-- Lean 4 from Scratch, episode 2.3: Not, and proof by contradiction
-- Your turn: Prove both of De Morgan's laws for not, or and and.
-- You're done when nothing above the challenge is red or orange. The
-- challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

theorem de_morgan_1 (P Q : Prop) (h : ¬(P ∨ Q)) :
    ¬P ∧ ¬Q := by
  sorry

theorem de_morgan_2 (P Q : Prop) (h : ¬P ∧ ¬Q) :
    ¬(P ∨ Q) := by
  sorry

-- Practice (★★)
theorem two_two_five (P : Prop) (hp : P) (hnp : ¬P) :
    2 + 2 = 5 := by
  sorry

theorem contrapositive (P Q : Prop) (h : ¬Q → ¬P) :
    P → Q := by
  sorry

-- Challenge (optional)
theorem de_morgan_3 (P Q : Prop) (h : ¬(P ∧ Q)) :
    ¬P ∨ ¬Q := by
  sorry
























-- Hint: an and in the goal starts with constructor. Each not is an
-- arrow into False: prove it with intro, use it with apply. If you
-- can reach False but the goal says something else, start with
-- exfalso. To prove P itself, apply Classical.byContradiction.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

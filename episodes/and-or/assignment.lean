-- Lean 4 from Scratch, episode 2.2: And, or: constructor, rcases
-- Your turn: Prove the distributive law in both directions.
-- Use rcases, constructor, left, right and exact, as in the video.
-- You're done when nothing above the challenge is red or orange. The
-- challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

theorem distrib (P Q R : Prop)
    (h : P ∧ (Q ∨ R)) : (P ∧ Q) ∨ (P ∧ R) := by
  sorry

theorem distrib_back (P Q R : Prop)
    (h : (P ∧ Q) ∨ (P ∧ R)) : P ∧ (Q ∨ R) := by
  sorry

-- Practice (★★)
theorem swap_facts (n : Nat) (h : n < 10 ∧ n ≠ 3) :
    n ≠ 3 ∧ n < 10 := by
  sorry

theorem zero_or_one (n : Nat) (h : n = 0 ∨ n = 1) :
    n = 1 ∨ n = 0 := by
  sorry

-- Challenge (optional)
theorem or_regroup (P Q R : Prop) (h : (P ∨ Q) ∨ R) :
    P ∨ (Q ∨ R) := by
  sorry
























-- Hint: take h apart with rcases. When you get an or, rcases splits
-- it into two cases, and in the goal, left or right picks a side of
-- an or.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

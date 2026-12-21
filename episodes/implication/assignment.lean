-- Lean 4 from Scratch, episode 2.1: If-then: intro, exact, apply
-- Your turn: Prove the if-then statements below.
-- Use only intro, exact and apply, as in the video.
-- You're done when nothing above the challenge is red or orange. The
-- challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

theorem modus_ponens (P Q : Prop) :
    (P → Q) → P → Q := by
  sorry

theorem if_self (P : Prop) : P → P := by
  sorry

theorem if_known (P Q : Prop) (hq : Q) : P → Q := by
  sorry

theorem chain (P Q R : Prop) (hpq : P → Q) (hqr : Q → R)
    (hp : P) : R := by
  sorry

-- Practice (★)
theorem lt_chain (n : Nat) (h1 : n < 3 → n < 10)
    (h2 : n < 10 → n < 100) (h : n < 3) : n < 100 := by
  sorry

theorem two_ifs (P Q R : Prop) (h : P → Q → R) (hp : P)
    (hq : Q) : R := by
  sorry

-- Challenge (optional)
theorem swap_ifs (P Q R : Prop) :
    (P → Q → R) → Q → P → R := by
  sorry
























-- Hint: for each arrow in the goal, intro a name. Then work backwards
-- with apply, and finish with exact. If a fact has two if-parts,
-- apply leaves two goals: prove them one after the other.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

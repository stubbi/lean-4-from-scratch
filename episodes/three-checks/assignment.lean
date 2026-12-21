-- Lean 4 from Scratch, episode C.4: Three checks before it's done
-- Your turn: Paste your final project into this file and run the
-- three checks on it. The coin project below is an example. Then do
-- the practice below it.
-- You're done when your project passes all three checks and nothing
-- above the challenge is red or orange. The challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

-- For example, the coin project from episode C.2:
theorem pay (n : Nat) (h : n ≥ 8) :
    ∃ x y, 3 * x + 5 * y = n := by
  sorry

#print axioms pay

-- Practice (★): reread each statement against its comment. Fix the
-- statement, then prove it.
-- Every amount from 8 cents on can be paid.
theorem pay_from_8 (n : Nat) (h : n ≥ 8) (h2 : n < 8) :
    ∃ x y, 3 * x + 5 * y = n := by
  omega
-- 7 cents can't be paid.
theorem seven_int : ¬∃ x y : Int, 3 * x + 5 * y = 7 := by
  sorry

-- Challenge (optional): coins should count the coins in x threes and
-- y fives. Test it with #eval, fix it, then prove the example.
def coins (x y : Nat) : Nat := 3 * x + 5 * y
example : coins 2 1 = 3 := by
  sorry
























-- Hint: if sorryAx is among the axioms of your main theorem, a lemma
-- it uses still has a sorry.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

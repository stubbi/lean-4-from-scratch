-- Lean 4 from Scratch, starter project: paying with 4 and 5 cent coins
-- A theorem project. Size: small, two or three evenings.
-- Skills: have, rcases, exact with angle brackets, intro, omega
-- (episodes 2.2, 2.4 and C.2).
-- Your turn: prove the three theorems below. Outline each proof first,
-- with have and sorry, as in episode C.2, then fill the holes.
-- You're done when nothing is red or orange and the three checks of
-- episode C.4 pass. The stretch goal at the end is optional.
-- Keep your work: the playground keeps this file only in its link.
-- Copy the link, or use Save in the menu, every time you stop.
-- If you get stuck, there are hints at the bottom of this file, and
-- the solution is linked below episode C.1.

-- With coins of 4 and 5 cents, as many as you like, which amounts can
-- you pay exactly? Try 8, 9, 10, 11 and 12 on paper first.

-- 1. Every amount from 12 cents on can be paid.
theorem pay45 (n : Nat) (h : n ≥ 12) :
    ∃ x y, 4 * x + 5 * y = n := by
  sorry

-- 2. 11 cents can't be paid.
theorem eleven : ¬∃ x y, 4 * x + 5 * y = 11 := by
  sorry

-- 3. So 11 is the largest amount that can't be paid.
theorem largest : (¬∃ x y, 4 * x + 5 * y = 11) ∧
    ∀ n, n ≥ 12 → ∃ x y, 4 * x + 5 * y = n := by
  sorry

-- Stretch goal (optional): coins of 5 and 7 cents. Every amount from
-- 24 on can be paid, and 23 can't.
theorem pay57 (n : Nat) (h : n ≥ 24) :
    ∃ x y, 5 * x + 7 * y = n := by
  sorry

theorem twentythree : ¬∃ x y, 5 * x + 7 * y = 23 := by
  sorry
























-- Hint for 1: split on n % 4. Each remainder needs its own number of
-- fives: for remainder 1 it's one five (5 = 4 + 1), and so on.
-- Hint for 2: intro ⟨x, y, hxy⟩, then omega, as for seven in C.2.
-- Hint for 3: an and is a pair, so exact ⟨_, _⟩ with the two theorems
-- above. Their names are proofs you can use.
-- Hint for the stretch: split on n % 5. Remainder 1 needs three sevens.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

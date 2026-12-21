-- Lean 4 from Scratch, starter project: even and odd numbers
-- A theorem project. Size: small, two or three evenings.
-- Skills: there exists, obtain, exact with angle brackets, by_cases,
-- intro, omega (episodes 2.2, 2.4, 2.5).
-- Your turn: with your own definitions of even and odd, prove the five
-- facts below.
-- You're done when nothing is red or orange and the three checks of
-- episode C.4 pass. The stretch goal at the end is optional.
-- Keep your work: the playground keeps this file only in its link.
-- Copy the link, or use Save in the menu, every time you stop.
-- If you get stuck, there are hints at the bottom of this file, and
-- the solution is linked below episode C.1.

-- n is even when n = 2 * k for some k, and odd when n = 2 * k + 1.
def IsEven (n : Nat) : Prop := ∃ k, n = 2 * k
def IsOdd (n : Nat) : Prop := ∃ k, n = 2 * k + 1

-- 1. Ten is even.
theorem ten_even : IsEven 10 := by
  sorry

-- 2. Even plus even is even.
theorem even_add_even (m n : Nat) (hm : IsEven m) (hn : IsEven n) :
    IsEven (m + n) := by
  sorry

-- 3. Odd plus odd is even.
theorem odd_add_odd (m n : Nat) (hm : IsOdd m) (hn : IsOdd n) :
    IsEven (m + n) := by
  sorry

-- 4. Every number is even or odd.
theorem even_or_odd (n : Nat) : IsEven n ∨ IsOdd n := by
  sorry

-- 5. No number is both.
theorem not_even_and_odd (n : Nat) : ¬(IsEven n ∧ IsOdd n) := by
  sorry

-- Stretch goal (optional): n * (n + 1) is always even.
theorem mul_succ_even (n : Nat) : IsEven (n * (n + 1)) := by
  sorry
























-- Hint for 1: the witness is 5. exact ⟨5, rfl⟩, as for ten in 2.4.
-- Hint for 2: obtain the k of each, then exact ⟨_, by omega⟩ with the
-- right witness.
-- Hint for 4: by_cases h : n % 2 = 0. In each case, the witness is n / 2.
-- Hint for 5: intro ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ unpacks both, then omega.
-- Hint for the stretch: rcases even_or_odd n. If n = 2 * k, the witness
-- is k * (n + 1): rw [hk, Nat.mul_assoc]. If n = 2 * k + 1, then
-- n + 1 = 2 * (k + 1): rewrite with that, then Nat.mul_left_comm.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

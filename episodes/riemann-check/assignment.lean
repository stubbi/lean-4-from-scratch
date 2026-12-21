-- Lean 4 from Scratch, episode 5.4: How the Riemann Hypothesis proof
-- was checked
-- Your turn: Mathlib's Riemann Hypothesis lost its second fact. Say
-- what it claims now, find a number that breaks it, and prove it
-- false. Then do the practice.
-- You're done when comments 1 and 2 have answers and nothing above
-- the challenge is red or orange. The challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

import Mathlib

-- Mathlib's Riemann Hypothesis, without (_ : ¬∃ n : ℕ, s = -2 * (n + 1)):
def WeakRH : Prop :=
  ∀ (s : ℂ) (_ : riemannZeta s = 0) (_ : s ≠ 1), s.re = 1 / 2

-- 1. In words, what does WeakRH say?
-- 2. Which number s breaks it?
-- 3. Prove that WeakRH is false:
theorem weakRH_false : ¬ WeakRH := by
  sorry

-- Practice (★★): each statement lost a fact. Break it.
-- Fermat's Last Theorem without n > 2:
def WeakFermat : Prop :=
  ∀ x y z n : ℕ, x > 0 → y > 0 → z > 0 → x ^ n + y ^ n ≠ z ^ n
theorem weakFermat_false : ¬ WeakFermat := by
  sorry
-- Goldbach's conjecture without n > 2:
def WeakGoldbach : Prop :=
  ∀ n : ℕ, n % 2 = 0 → ∃ p q, Nat.Prime p ∧ Nat.Prime q ∧ p + q = n
theorem weakGoldbach_false : ¬ WeakGoldbach := by
  sorry

-- Challenge (optional): state Fermat with n ≥ 2, and break it too.
























-- Hint: the obvious zeros are -2, -4, -6 and so on. After intro h,
-- use h at -2. Mathlib's riemannZeta_neg_two_mul_nat_add_one 0 gives
-- zeta at -2 once simpa tidies it, and norm_num finishes.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

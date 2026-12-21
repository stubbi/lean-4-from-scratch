import Mathlib

def WeakRH : Prop :=
  ∀ (s : ℂ) (_ : riemannZeta s = 0) (_ : s ≠ 1), s.re = 1 / 2

-- 1. Every zero of zeta, other than 1, has real part 1/2.
-- 2. s = -2: zeta is zero there (an obvious zero), and its real part is -2.
theorem weakRH_false : ¬ WeakRH := by
  intro h
  have h0 : riemannZeta (-2) = 0 := by
    simpa using riemannZeta_neg_two_mul_nat_add_one 0
  have h2 := h (-2) h0 (by norm_num)
  norm_num at h2

-- Practice: n = 1 breaks Fermat (1 + 1 = 2), and n = 2 breaks Goldbach.
def WeakFermat : Prop :=
  ∀ x y z n : ℕ, x > 0 → y > 0 → z > 0 → x ^ n + y ^ n ≠ z ^ n
theorem weakFermat_false : ¬ WeakFermat :=
  fun h => h 1 1 2 1 (by norm_num) (by norm_num) (by norm_num) rfl

def WeakGoldbach : Prop :=
  ∀ n : ℕ, n % 2 = 0 → ∃ p q, Nat.Prime p ∧ Nat.Prime q ∧ p + q = n
theorem weakGoldbach_false : ¬ WeakGoldbach := by
  intro h
  obtain ⟨p, q, hp, hq, hpq⟩ := h 2 (by norm_num)
  have h1 := hp.two_le
  have h2 := hq.two_le
  omega

-- Challenge: 3 ^ 2 + 4 ^ 2 = 5 ^ 2 breaks it.
def Fermat2 : Prop :=
  ∀ x y z n : ℕ, x > 0 → y > 0 → z > 0 → n ≥ 2 → x ^ n + y ^ n ≠ z ^ n
theorem fermat2_false : ¬ Fermat2 :=
  fun h => h 3 4 5 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

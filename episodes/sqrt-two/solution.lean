import Mathlib

theorem sqrt_three_irr : Irrational (√3) := by
  have hp : Nat.Prime 3 := by norm_num
  have h := hp.irrational_sqrt
  simpa using h

-- √4 = 2 is a fraction (2 / 1), so the statement Irrational (√4) is false.
-- The proof breaks at its first step: 4 is not prime, so `have hp : Nat.Prime 4` cannot be proved.

-- Practice
theorem sqrt_seven_irr : Irrational (√7) := by
  have hp : Nat.Prime 7 := by norm_num
  have h := hp.irrational_sqrt
  simpa using h

theorem sqrt_prime_irr (p : ℕ) (hp : Nat.Prime p) : Irrational (√p) := by
  exact hp.irrational_sqrt

-- Challenge
theorem sqrt_two_add_one : Irrational (√2 + 1) := by
  have h := irrational_sqrt_two.add_natCast 1
  simpa using h

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

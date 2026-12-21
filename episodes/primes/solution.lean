import Mathlib
open Nat

theorem euclid_lt (n : ℕ) : ∃ p, n < p ∧ p.Prime := by
  have hn : 0 < n ! := factorial_pos n
  set p := minFac (n ! + 1)
  have pp : p.Prime := minFac_prime (by omega)
  refine ⟨p, ?_, pp⟩
  by_contra! h
  have h1 : p ∣ n ! := dvd_factorial pp.pos h
  have h2 : p ∣ n ! + 1 := minFac_dvd _
  exact pp.not_dvd_one ((Nat.dvd_add_right h1).1 h2)

example (p n : ℕ) (pp : p.Prime) (h1 : p ∣ 2 * n)
    (h2 : p ∣ 2 * n + 1) : False := by
  exact pp.not_dvd_one ((Nat.dvd_add_right h1).1 h2)

example (n : ℕ) : 3 ∣ (n + 3) ! := by
  exact dvd_factorial (by norm_num) (by omega)

example (n : ℕ) : n < minFac (n ! + 1) := by
  have hn : 0 < n ! := factorial_pos n
  have pp : (minFac (n ! + 1)).Prime := minFac_prime (by omega)
  by_contra! h
  have h1 : minFac (n ! + 1) ∣ n ! := dvd_factorial pp.pos h
  have h2 : minFac (n ! + 1) ∣ n ! + 1 := minFac_dvd _
  exact pp.not_dvd_one ((Nat.dvd_add_right h1).1 h2)

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

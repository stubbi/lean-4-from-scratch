import Mathlib

theorem by_hand (xs ys : List ℕ) :
    (xs ++ ys).length = ys.length + xs.length := by
  rw [List.length_append, Nat.add_comm]
-- Relies on two named lemmas, List.length_append and Nat.add_comm.

theorem by_machine (xs ys : List ℕ) :
    (xs ++ ys).length = ys.length + xs.length := by
  simp only [List.length_append]
  omega
-- Relies on List.length_append, then omega's arithmetic.
-- #print axioms by_machine lists only Lean's standard axioms.

theorem nil_first (xs : List ℕ) : ([] ++ xs).length = xs.length := by
  simp only [List.nil_append]

theorem five (x : ℕ) (h : x + 3 = 8) : x = 5 := by
  omega

-- #eval ([1] ++ [2]).reverse gives [2, 1], but
-- #eval [1].reverse ++ [2].reverse gives [1, 2]: the order swaps.
theorem rev (xs ys : List ℕ) :
    (xs ++ ys).reverse = ys.reverse ++ xs.reverse := by
  simp

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

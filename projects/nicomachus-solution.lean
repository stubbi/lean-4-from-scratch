-- Lean 4 from Scratch, starter project: Nicomachus's theorem
-- The solution. Try the project yourself first.

import Mathlib

def sumTo : ℕ → ℕ
  | 0 => 0
  | n + 1 => sumTo n + (n + 1)

def sumCubes : ℕ → ℕ
  | 0 => 0
  | n + 1 => sumCubes n + (n + 1) ^ 3

example : sumCubes 3 = sumTo 3 ^ 2 := by
  rfl

theorem two_mul_sumTo (n : ℕ) : 2 * sumTo n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumTo, Nat.mul_add, ih]
    ring

theorem four_mul_sumCubes (n : ℕ) :
    4 * sumCubes n = (n * (n + 1)) ^ 2 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumCubes, Nat.mul_add, ih]
    ring

theorem nicomachus (n : ℕ) : sumCubes n = sumTo n ^ 2 := by
  have h2 := two_mul_sumTo n
  have h3 := four_mul_sumCubes n
  have h4 : 4 * sumCubes n = 4 * sumTo n ^ 2 := by
    rw [h3, ← h2]
    ring
  omega

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

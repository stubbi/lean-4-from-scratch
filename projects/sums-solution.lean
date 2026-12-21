-- Lean 4 from Scratch, starter project: three sums, proved by induction
-- The solution. Try the project yourself first.

import Mathlib

def sumTo : ℕ → ℕ
  | 0 => 0
  | n + 1 => sumTo n + (n + 1)

example : sumTo 4 = 10 := by
  rfl

theorem two_mul_sumTo (n : ℕ) : 2 * sumTo n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumTo, Nat.mul_add, ih]
    ring

def sumOdd : ℕ → ℕ
  | 0 => 0
  | n + 1 => sumOdd n + (2 * n + 1)

theorem sumOdd_eq (n : ℕ) : sumOdd n = n ^ 2 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumOdd, ih]
    ring

def sumPow2 : ℕ → ℕ
  | 0 => 0
  | n + 1 => sumPow2 n + 2 ^ n

theorem sumPow2_eq (n : ℕ) : sumPow2 n + 1 = 2 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumPow2, pow_succ]
    omega

-- Stretch goal: the squares.
def sumSq : ℕ → ℕ
  | 0 => 0
  | n + 1 => sumSq n + (n + 1) ^ 2

theorem six_mul_sumSq (n : ℕ) :
    6 * sumSq n = n * (n + 1) * (2 * n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumSq, Nat.mul_add, ih]
    ring

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

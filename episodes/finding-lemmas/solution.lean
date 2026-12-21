-- Each goal is closed by one fact from core Lean (all in Init, no imports needed).
example (n : Nat) : 0 * n = 0 := by
  exact Nat.zero_mul n

example (x y z : Nat) :
    x * y * z = x * (y * z) := by
  exact Nat.mul_assoc x y z

example (m n : Nat) (h : m < n) : m ≤ n := by
  exact Nat.le_of_lt h

example (x y : Nat) : x ≤ x + y := by
  exact Nat.le_add_right x y

example (m n : Nat) (h1 : m ≤ n) (h2 : n ≤ m) :
    m = n := by
  exact Nat.le_antisymm h1 h2

-- Practice
example (n : Nat) : n * 1 = n := by
  exact Nat.mul_one n

example (m n : Nat) (h : m ≤ n) : m < n + 1 := by
  exact Nat.lt_succ_of_le h

-- Challenge: Nat.mul_add opens the brackets, then Nat.add_comm swaps the two sums.
example (a b c : Nat) : a * (b + c) = a * c + a * b := by
  rw [Nat.mul_add]
  rw [Nat.add_comm]

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

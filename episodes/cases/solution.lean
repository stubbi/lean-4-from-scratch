def myMax (m n : Nat) : Nat :=
  if m ≤ n then n else m

theorem le_myMax_right (m n : Nat) :
    n ≤ myMax m n := by
  unfold myMax
  by_cases h : m ≤ n
  rw [ite_eq_left h]
  exact Nat.le_refl n
  rw [ite_eq_right h]
  omega

def myMin (m n : Nat) : Nat :=
  if m ≤ n then m else n

theorem myMin_le_right (m n : Nat) :
    myMin m n ≤ n := by
  unfold myMin
  by_cases h : m ≤ n
  rw [ite_eq_left h]
  exact h
  rw [ite_eq_right h]
  exact Nat.le_refl n

-- Practice
theorem not_or_of (P Q : Prop) (h : P → Q) : ¬P ∨ Q := by
  by_cases hp : P
  right
  exact h hp
  left
  exact hp

def cap (n : Nat) : Nat :=
  if n ≤ 10 then n else 10

theorem cap_le (n : Nat) : cap n ≤ 10 := by
  unfold cap
  by_cases h : n ≤ 10
  rw [ite_eq_left h]
  exact h
  rw [ite_eq_right h]
  exact Nat.le_refl 10

-- Challenge
theorem myMax_comm (m n : Nat) : myMax m n = myMax n m := by
  unfold myMax
  by_cases h1 : m ≤ n
  by_cases h2 : n ≤ m
  rw [ite_eq_left h1, ite_eq_left h2]
  omega
  rw [ite_eq_left h1, ite_eq_right h2]
  by_cases h2 : n ≤ m
  rw [ite_eq_right h1, ite_eq_left h2]
  rw [ite_eq_right h1, ite_eq_right h2]
  omega

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

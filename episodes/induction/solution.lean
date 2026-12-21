theorem add_zero_ex (n : Nat) : n + 0 = n := by
  rfl

theorem succ_add_ex (m n : Nat) :
    m + 1 + n = m + n + 1 := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [← Nat.add_assoc]
    rw [ih]
    rw [← Nat.add_assoc]

-- Practice (★★)
theorem two_add_ex (n : Nat) : 2 + n = n + 2 := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [← Nat.add_assoc]
    rw [ih]

theorem succ_succ_add_ex (m n : Nat) :
    m + 2 + n = m + n + 2 := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [← Nat.add_assoc]
    rw [ih]
    rw [← Nat.add_assoc]

-- Challenge (optional)
-- In the step, 0 * (k + 1) computes to 0 * k + 0, which is 0 * k.
-- So the goal is already ih, and exact accepts it.
theorem zero_mul_ex (n : Nat) : 0 * n = 0 := by
  induction n with
  | zero => rfl
  | succ k ih => exact ih

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

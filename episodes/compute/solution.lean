example : 7 * 8 = 56 := by
  decide
example (n : Nat) (h : n + 3 = 10) : n = 7 := by
  omega
example (x y : Nat) (h : x ≤ y) : x < y + 1 := by
  omega
example (x y : Nat) : (x + 0) * (y * 1) = x * y := by
  simp
example (x y : Nat) (h : y = x) : x * y = y * y := by
  simp [h]
example : 2 ^ 8 - 1 = 255 := by
  decide

-- Practice (★)
example (n : Nat) (h : 2 * n + 1 = 9) : n = 4 := by
  omega
example (x : Nat) (h : x = 3) : x * 1 + 0 = 3 := by
  simp [h]

-- Challenge (optional): one tactic, with the right fact.
-- Swapping isn't on simp's list, so hand it Nat.mul_comm.
example (x y : Nat) : x * y + 0 = y * x := by
  simp [Nat.mul_comm]

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

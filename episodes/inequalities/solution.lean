import Mathlib

theorem ineq1 (x y : ℝ) (h1 : x < y) (h2 : y ≤ 3) : x < 3 := by
  linarith

theorem ineq2 (x : ℝ) : 0 < x ^ 2 + x ^ 4 + 1 := by
  positivity

theorem ineq3 (x y : ℝ) (hx : 0 < x) (hy : 0 < y) : 0 < x * y + x / y := by
  positivity

theorem ineq4 (x : ℝ) : 4 * x ≤ x ^ 2 + 4 := by
  linarith [sq_nonneg (x - 2)]

theorem ineq5 (x y : ℝ) : x * y ≤ (x ^ 2 + y ^ 2) / 2 := by
  linarith [sq_nonneg (x - y)]

theorem ineq6 (x y : ℝ) (h1 : 1 ≤ x) (h2 : 1 ≤ y) : 1 ≤ x * y := by
  nlinarith

example (x : ℝ) : 6 * x ≤ x ^ 2 + 9 := by
  linarith [sq_nonneg (x - 3)]

example (x y : ℝ) (h1 : 2 ≤ x) (h2 : 3 ≤ y) : 6 ≤ x * y := by
  nlinarith

example (x y z : ℝ) : x * y + y * z + z * x ≤ x ^ 2 + y ^ 2 + z ^ 2 := by
  linarith [sq_nonneg (x - y), sq_nonneg (y - z), sq_nonneg (z - x)]

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

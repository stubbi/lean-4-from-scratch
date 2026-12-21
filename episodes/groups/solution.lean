import Mathlib

theorem cancel_right {G : Type*} [Group G]
    (x y z : G) (h : y * x = z * x) : y = z := by
  rw [← mul_one y, ← mul_inv_cancel x, ← mul_assoc, h]
  rw [mul_assoc, mul_inv_cancel, mul_one]

example {G : Type*} [Group G] (x y : G) : x * (x⁻¹ * y) = y := by
  rw [← mul_assoc, mul_inv_cancel, one_mul]

example {G : Type*} [Group G] (x y : G) : x * y * y⁻¹ = x := by
  rw [mul_assoc, mul_inv_cancel, mul_one]

example {G : Type*} [Group G] (x : G) : x⁻¹⁻¹ = x := by
  rw [← mul_one x⁻¹⁻¹, ← inv_mul_cancel x, ← mul_assoc, inv_mul_cancel, one_mul]

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

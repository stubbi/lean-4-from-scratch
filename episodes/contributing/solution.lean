import Mathlib

-- Its Mathlib name is mul_nonneg: 0 ≤ a → 0 ≤ b → 0 ≤ a * b.
theorem name_me (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ x * y := by
  exact mul_nonneg hx hy

-- Review: 1. The name reads the statement in snake_case, with sq for
-- squared and pos for "0 <": sq_add_sq_add_two_pos. 2. Spaces go on
-- both sides of colons and operators. 3. by goes at the end of the
-- statement, never on a line of its own.
theorem sq_add_sq_add_two_pos (x y : ℝ) : 0 < x ^ 2 + y ^ 2 + 2 := by
  positivity

example (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) : 0 ≤ x + y := by
  exact add_nonneg hx hy

example (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) : 0 ≤ x / y := by
  exact div_nonneg hx hy

-- sub_nonneg says 0 ≤ a - b ↔ b ≤ a.
example (x y : ℝ) (h : x ≤ y) : 0 ≤ y - x := by
  exact sub_nonneg.2 h

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

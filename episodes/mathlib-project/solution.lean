import Mathlib

-- 1. the binomial theorem
#check add_pow
-- 2. Fermat's little theorem
#check ZMod.pow_card_sub_one_eq_one
-- 3. the triangle inequality
#check norm_add_le
-- 4. (x + y)^2 = x^2 + 2*x*y + y^2
#check add_sq
-- 5. your choice, for example
#check intermediate_value_Icc

-- Practice
example (x y : ℝ) : (x + y) ^ 2 = x ^ 2 + 2 * x * y + y ^ 2 := by
  exact add_sq x y
example (x y : ℝ) : (x - y) ^ 2 = x ^ 2 - 2 * x * y + y ^ 2 := by
  exact sub_sq x y

-- Challenge
example (x y : ℝ) : |x + y| ≤ |x| + |y| := by
  exact abs_add_le x y

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

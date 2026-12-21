import Mathlib

theorem cast_sub_real (m n : ℕ) (h : m ≤ n) :
    ((n - m : ℕ) : ℝ) = n - m := by
  rw [Nat.cast_sub h]

-- Practice (★★)
example (m n : ℕ) (h : m + 1 ≤ n) : (m : ℝ) + 1 ≤ n := by
  exact_mod_cast h

example (n : ℕ) (h : 3 ≤ n) : ((n - 3 : ℕ) : ℝ) + 3 = n := by
  norm_cast
  omega

-- Challenge (optional)
theorem not_always :
    ¬ ∀ m n : ℕ, ((n - m : ℕ) : ℤ) = (n - m : ℤ) := by
  intro h
  have h52 := h 5 2
  norm_num at h52

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

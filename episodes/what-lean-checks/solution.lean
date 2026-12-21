-- e: no natural number n meets n = n + 1, so e promises nothing.
-- d and f say something real: every n > 3 is not 0, and
-- 2 * n = 6 holds only for n = 3.
theorem d (n : Nat) (h : n > 3) : n ≠ 0 := by
  omega

theorem e (n : Nat) (h : n = n + 1) : n = 5 := by
  omega

theorem f (n : Nat) (h : 2 * n = 6) : n = 3 := by
  omega

example (n : Nat) (h : n = n + 1) : 0 = 1 := by
  omega

-- Practice: no natural number is below 0, so g promises nothing.
-- k is real: n + 2 = 5 holds only for n = 3.
theorem g (n : Nat) (h : n < 0) : n = 7 := by
  omega

theorem k (n : Nat) (h : n + 2 = 5) : n = 3 := by
  omega

example (n : Nat) (h : n < 0) : 0 = 1 := by
  omega

-- Challenge: one answer. n + 1 = 6 holds for n = 5, and only then.
theorem e2 (n : Nat) (h : n + 1 = 6) : n = 5 := by
  omega

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

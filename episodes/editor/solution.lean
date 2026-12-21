-- 1. The fact is called h, not hh.
example (x y : Nat) (h : x = y) : y = x := by
  rw [h]

-- 2.
example (x y : Nat) (h : x = y) : x + 2 = y + 2 := by
  rw [h]

-- 3. After rw [h], the goal was y + 1 = y, which is false.
--    The statement needed y + 1 on the right.
example (x y : Nat) (h : x = y) : x + 1 = y + 1 := by
  rw [h]

-- Practice
example (x y : Nat) (h : x = y) : y + 3 = x + 3 := by
  rw [h]

-- rw [h] replaces n with m: the goal becomes m = m.
example (m n : Nat) (h : n = m) : m = n := by
  rw [h]

-- Challenge: after rw [h1], the goal is y = z.
example (x y z : Nat) (h1 : x = y) (h2 : y = z) : x = z := by
  rw [h1]
  rw [h2]

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

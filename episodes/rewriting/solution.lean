-- * means times.
theorem ex1 : 2 * 3 + 1 = 7 := by
  rfl

theorem ex2 (x y : Nat) (h : x = y) :
    x + x = y + y := by
  rw [h]

theorem ex3 (x y z : Nat) (h1 : x = y) (h2 : y = z) :
    x * 3 = z * 3 := by
  rw [h1]
  rw [h2]

theorem ex4 (x y : Nat) (h1 : y = x) (h2 : y + y = 10) :
    x + x = 10 := by
  rw [← h1]
  rw [h2]

theorem ex5 (x y z : Nat) (h1 : x = y) (h2 : z = y) (h3 : z = 6) :
    x = 6 := by
  rw [h1]
  rw [← h2]
  rw [h3]

-- Practice (★)
theorem p1 (x y : Nat) (h : y = x) : x * 2 = y * 2 := by
  rw [h]

theorem p2 (x y : Nat) (h1 : y = x * 2) (h2 : y = 8) :
    x * 2 = 8 := by
  rw [← h1]
  rw [h2]

-- Challenge (optional)
-- The left arrow turns the 2 back into y, and then h1 fits.
theorem c1 (x y z : Nat) (h1 : x + y = z) (h2 : y = 2) (h3 : z = 5) :
    x + 2 = 5 := by
  rw [← h2]
  rw [h1]
  rw [h3]

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

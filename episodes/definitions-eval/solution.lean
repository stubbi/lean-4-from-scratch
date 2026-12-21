def triple (n : Nat) : Nat := 3 * n
def perimeter (w h : Nat) : Nat := 2 * (w + h)
def minutes (hrs mins : Nat) : Nat := 60 * hrs + mins
example : triple 4 = 12 := by decide
example : perimeter 3 5 = 16 := by decide
example : minutes 2 15 = 135 := by decide

-- Practice
def cube (n : Nat) : Nat := n * n * n
example : cube 3 = 27 := by decide
-- Division comes before addition: bracket the sum.
def average3 (x y z : Nat) : Nat := (x + y + z) / 3
example : average3 3 6 9 = 6 := by decide

-- Challenge
-- 9 / 5 is 1 on natural numbers, so multiply first, then divide.
def fahrenheit (c : Nat) : Nat := c * 9 / 5 + 32
example : fahrenheit 100 = 212 := by decide
example : fahrenheit 25 = 77 := by decide

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

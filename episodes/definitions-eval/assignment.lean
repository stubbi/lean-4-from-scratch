-- Lean 4 from Scratch, episode P.1: Writing and running functions
-- Your turn: Write triple, the perimeter of a rectangle, and minutes
-- from hours and minutes: replace each sorry with the function's
-- body, so that the tests pass. Then do the practice below them.
-- You're done when nothing above the challenge is red or orange. The
-- challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

def triple (n : Nat) : Nat := sorry
def perimeter (w h : Nat) : Nat := sorry
def minutes (hrs mins : Nat) : Nat := sorry
example : triple 4 = 12 := by decide
example : perimeter 3 5 = 16 := by decide
example : minutes 2 15 = 135 := by decide

-- Practice (★)
-- Write cube: a number times itself, three times.
def cube (n : Nat) : Nat := sorry
example : cube 3 = 27 := by decide
-- This should average three numbers. Its test fails: fix the def.
def average3 (x y z : Nat) : Nat := x + y + z / 3
example : average3 3 6 9 = 6 := by decide

-- Challenge (optional)
-- Celsius to Fahrenheit: nine fifths of c, plus 32.
def fahrenheit (c : Nat) : Nat := sorry
example : fahrenheit 100 = 212 := by decide
example : fahrenheit 25 = 77 := by decide
























-- Hint: a test like example : triple 4 = 12 := by decide passes once
-- triple 4 computes to 12. For average3, read x + y + z / 3 the way
-- Lean does: division comes first.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

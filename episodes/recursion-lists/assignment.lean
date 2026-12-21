-- Lean 4 from Scratch, episode P.2: Recursion on lists
-- Your turn: Write length and sum yourself, without looking back,
-- then product: the product of a list. Give each function one line
-- per shape of the list, so that the tests pass. Then do the practice
-- below them.
-- You're done when nothing above the challenge is red or orange. The
-- challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

-- In each def, delete := sorry and write one line per shape, as in the video.
def len : List Nat → Nat := sorry
def sum : List Nat → Nat := sorry
def product : List Nat → Nat := sorry
example : len [7, 7, 7] = 3 := by decide
example : sum [1, 2, 3, 4] = 10 := by decide
example : product [2, 3, 4] = 24 := by decide

-- Practice (★)
-- Double every number in a list.
def doubleAll : List Nat → List Nat := sorry
example : doubleAll [1, 2, 3] = [2, 4, 6] := by decide
-- Add up the squares of the numbers in a list.
def sumSquares : List Nat → Nat := sorry
example : sumSquares [1, 2, 3] = 14 := by decide

-- Challenge (optional)
-- Add the numbers in pairs. A last number without a partner is dropped.
-- A pattern can name two elements at once: x :: y :: rest.
def pairSums : List Nat → List Nat := sorry
example : pairSums [1, 2, 3, 4] = [3, 7] := by decide
example : pairSums [5, 6, 7] = [11] := by decide
























-- Hint: one line for [] and one for x :: xs; the product of the empty
-- list is 1, so that multiplying by it changes nothing.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

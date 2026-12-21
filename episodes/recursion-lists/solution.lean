def len : List Nat → Nat
  | [] => 0
  | _ :: xs => 1 + len xs

def sum : List Nat → Nat
  | [] => 0
  | x :: xs => x + sum xs

def product : List Nat → Nat
  | [] => 1
  | x :: xs => x * product xs

example : len [7, 7, 7] = 3 := by decide
example : sum [1, 2, 3, 4] = 10 := by decide
example : product [2, 3, 4] = 24 := by decide

-- Practice
def doubleAll : List Nat → List Nat
  | [] => []
  | x :: xs => 2 * x :: doubleAll xs

example : doubleAll [1, 2, 3] = [2, 4, 6] := by decide

def sumSquares : List Nat → Nat
  | [] => 0
  | x :: xs => x * x + sumSquares xs

example : sumSquares [1, 2, 3] = 14 := by decide

-- Challenge: the first line takes two elements; the second covers
-- the empty list and a list with one element.
def pairSums : List Nat → List Nat
  | x :: y :: rest => (x + y) :: pairSums rest
  | _ => []

example : pairSums [1, 2, 3, 4] = [3, 7] := by decide
example : pairSums [5, 6, 7] = [11] := by decide

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

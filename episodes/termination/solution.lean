def halve (n : Nat) : List Nat :=
  if n = 0 then []
  else n :: halve (n / 2)

def logb (b n : Nat) : Nat :=
  if n < b ∨ b < 2 then 0
  else 1 + logb b (n / b)
termination_by n
decreasing_by exact Nat.div_lt_self (by omega) (by omega)

-- #eval halve 20 gives [20, 10, 5, 2, 1]
-- #eval logb 10 1234 gives 3

-- Practice
def digits (n : Nat) : List Nat :=
  if n < 10 then [n]
  else (n % 10) :: digits (n / 10)

def toBase (b n : Nat) : List Nat :=
  if n < b ∨ b < 2 then [n]
  else (n % b) :: toBase b (n / b)
termination_by n
decreasing_by exact Nat.div_lt_self (by omega) (by omega)

-- #eval digits 1234 gives [4, 3, 2, 1]
-- #eval toBase 2 6 gives [0, 1, 1]

-- Challenge: neither list gets shorter at every call, but the two
-- lengths together do.
def interleave (xs ys : List Nat) : List Nat :=
  match xs with
  | [] => ys
  | x :: rest => x :: interleave ys rest
termination_by xs.length + ys.length

-- #eval interleave [1, 3, 5] [2, 4, 6] gives [1, 2, 3, 4, 5, 6]

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

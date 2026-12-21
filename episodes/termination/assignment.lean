-- Lean 4 from Scratch, episode P.4: Why Lean asks for termination
-- Your turn: Repair both definitions, halve and logb, so that Lean
-- accepts them. Then do the practice below them.
-- Keep them as def: partial def would skip the termination check,
-- which is the practice here.
-- You're done when nothing above the challenge is red. The challenge
-- is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

def halve (n : Nat) : List Nat :=
  n :: halve (n / 2)

-- From Lean's library: Nat.div_lt_self : 0 < n → 1 < k → n / k < n
def logb (b n : Nat) : Nat :=
  if n < b ∨ b < 2 then 0
  else 1 + logb b (n / b)

-- Practice (★★)
-- The digits of n, last digit first. Lean refuses it: repair it.
def digits (n : Nat) : List Nat :=
  (n % 10) :: digits (n / 10)

-- n written in base b, last digit first. Repair it as you did logb.
def toBase (b n : Nat) : List Nat :=
  if n < b ∨ b < 2 then [n]
  else (n % b) :: toBase b (n / b)

-- Challenge (optional)
-- Take turns between two lists. Lean finds no measure: give it one.
def interleave (xs ys : List Nat) : List Nat :=
  match xs with
  | [] => ys
  | x :: rest => x :: interleave ys rest
























-- Hint: halve and digits need a stop, like countdown; logb and toBase
-- need termination_by n, then a decreasing_by proof with
-- Nat.div_lt_self, whose two conditions omega can prove.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

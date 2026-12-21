-- Lean 4 from Scratch: tactic sheet for the optional module P, Verified
-- programs (episodes P.1 to P.6).
-- Each entry says what it does, in the words of the episode that teaches
-- it, then shows an example that Lean accepts. Put the cursor inside an
-- example to see its goal in the infoview, then change it and see what
-- Lean says.

-- TACTICS

-- show (episode P.3)
-- writes the goal in a form you choose; Lean checks it is the same goal
example : (fun x => x + 1) 2 = 3 := by
  show 2 + 1 = 3
  rfl

-- WRITING DEFINITIONS AND STATEMENTS

-- example (episode P.1)
-- a claim without a name: here, a test
example : 3 * 4 = 12 := by
  decide

-- structure (episode P.3)
-- makes a new type with named fields
structure Point where
  x : Nat
  y : Nat
  deriving Repr

-- deriving Repr (episode P.3)
-- gives Lean a way to print values of the type
#eval ({ x := 1, y := 2 } : Point)   -- shows { x := 1, y := 2 }

-- termination_by (episode P.4)
-- names the number that gets smaller at every recursive call
def countdown (n : Nat) : List Nat :=
  if n = 0 then [] else n :: countdown (n - 1)
termination_by n

-- decreasing_by (episode P.4)
-- gives the proof that it gets smaller
def gcd' (m n : Nat) : Nat :=
  if n = 0 then m else gcd' n (m % n)
termination_by n
decreasing_by exact Nat.mod_lt m (by omega)

-- partial (episode P.4)
-- skips the termination check: the function runs, but proofs can't look
-- inside it
partial def firstAbove (n k : Nat) : Nat :=
  if k > n then k else firstAbove n (k + 7)

-- inductive (episode P.5)
-- defines a property by rules (constructors)
inductive Small : Nat → Prop
  | zero : Small 0
  | one : Small 1

-- SYMBOLS AND SYNTAX

-- := (episode P.1)
-- is defined as
def triple (n : Nat) : Nat := 3 * n
example : triple 4 = 12 := by decide

-- String (episode P.1)
-- the type of text, written in double quotes
#eval "Lean" ++ " 4"   -- shows "Lean 4"

-- _ (episode P.2)
-- a pattern for a value we don't need
def isEmpty : List Nat → Bool
  | [] => true
  | _ => false

-- FACTS AND DEFINITIONS FROM THE LIBRARY

-- Nat.mod_lt (episode P.4)
-- x % y < y when 0 < y: a remainder is smaller than the divisor
example (x y : Nat) (h : 0 < y) : x % y < y :=
  Nat.mod_lt x h

-- List.Perm (episode P.5)
-- two lists with the same elements, in any order (core Lean)
example : [1, 2, 3].Perm [3, 1, 2] := by
  decide

-- Nat.sub_self (episode P.6)
-- n - n = 0
example (n : Nat) : n - n = 0 :=
  Nat.sub_self n

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

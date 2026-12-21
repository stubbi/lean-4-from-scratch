-- Lean 4 from Scratch: tactic sheet for module 1, Equations (episodes 1.1
-- to 1.5).
-- Each entry says what it does, in the words of the episode that teaches
-- it, then shows an example that Lean accepts. Put the cursor inside an
-- example to see its goal in the infoview, then change it and see what
-- Lean says.
-- This sheet starts with import Mathlib, because some entries come from
-- Mathlib; the first check takes a few seconds.

import Mathlib

-- TACTICS

-- rfl (episode 1.1)
-- proves an equation when Lean computes both sides and gets the same
-- thing; it never reads the hypotheses
example : 2 + 3 = 5 := by
  rfl

-- rw (episode 1.1)
-- rewrite: finds the left side of an equation in the goal and writes the
-- right side, then closes the goal if both sides are the same
example (x y : Nat) (h : x = y) : x + 1 = y + 1 := by
  rw [h]

-- induction (episode 1.2)
-- splits a statement about every n into a base case and a step
theorem zero_add_again (n : Nat) : 0 + n = n := by
  induction n with
  | zero => rfl
  | succ k ih => rw [← Nat.add_assoc, ih]

-- exact (episode 1.2)
-- closes the goal with a proof you already have
example (a b : Nat) (h : a + 0 = b) : a + 0 = b := by
  exact h

-- calc (episode 1.4)
-- a chain of equalities, one link per line, each link with its own proof
example (a b c : Nat) (h1 : a = b) (h2 : b = c) : a = c := by
  calc a = b := h1
    _ = c := h2

-- simp (episode 1.5)
-- rewrites the goal with a list of known facts until nothing changes;
-- simp [h] adds h to the list
example (x y : Nat) (h : x = y) : x + 0 = y * 1 := by
  simp [h]

-- norm_num (episode 1.5)
-- Mathlib's tactic for numbers: fractions, real numbers, powers
example : (1 : ℚ) / 2 + 1 / 3 = 5 / 6 := by
  norm_num

-- SYMBOLS AND SYNTAX

-- ← (episode 1.1)
-- in rw [← h]: use h from right to left (find its right side, write its
-- left side)
example (x y : Nat) (h : x = y) : y + 1 = x + 1 := by
  rw [← h]

-- FACTS AND DEFINITIONS FROM THE LIBRARY

-- Nat.add_assoc (episode 1.2)
-- (x + y) + z = x + (y + z): brackets can move
example (x y z : Nat) : (x + y) + z = x + (y + z) :=
  Nat.add_assoc x y z

-- Nat.zero_add (episode 1.3)
-- 0 + n = n, the theorem of episode 1.2, in Lean's library
example (n : Nat) : 0 + n = n :=
  Nat.zero_add n

-- Nat.add_comm (episode 1.3)
-- n + m = m + n, in Lean's library
example (n m : Nat) : n + m = m + n :=
  Nat.add_comm n m

-- Nat.mul_comm (episode 1.5)
-- n * m = m * n: multiplication can swap
example (n m : Nat) : n * m = m * n :=
  Nat.mul_comm n m

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

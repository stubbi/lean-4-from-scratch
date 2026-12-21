-- Lean 4 from Scratch: tactic sheet for module 5, Lean for real (episodes
-- 5.1 to 5.4).
-- Each entry says what it does, in the words of the episode that teaches
-- it, then shows an example that Lean accepts. Put the cursor inside an
-- example to see its goal in the infoview, then change it and see what
-- Lean says.
-- This sheet starts with import Mathlib, because some entries come from
-- Mathlib; the first check takes a few seconds.

import Mathlib

-- TACTICS

-- simpa (episode 5.2)
-- simplifies a fact and the goal the same way, then closes the goal with
-- the fact
example (x : Nat) (h : x + 0 = 5) : x = 5 := by
  simpa using h

-- have (episode 5.2)
-- proves a fact along the way, names it, and keeps it above the turnstile
example (n : Nat) (h : n > 3) : n ≠ 0 := by
  have h2 : n > 0 := by omega
  omega

-- WRITING DEFINITIONS AND STATEMENTS

-- import Mathlib (episode 5.1)
-- loads all of Mathlib into the file
-- import Mathlib    (the first line of a file; it can't come after other code)

-- SYMBOLS AND SYNTAX

-- :: (episode 5.3)
-- x :: xs is the list with x in front of xs
example : 1 :: [2, 3] = [1, 2, 3] :=
  rfl

-- ++ (episode 5.3)
-- joins two lists
example : [1, 2] ++ [3] = [1, 2, 3] :=
  rfl

-- ℂ (episode 5.4)
-- the complex numbers
example : Complex.I ^ 2 = -1 :=
  Complex.I_sq

-- FACTS AND DEFINITIONS FROM THE LIBRARY

-- Nat.exists_infinite_primes (episode 5.1)
-- for every n there is a prime p with n ≤ p
example (n : ℕ) : ∃ p, n ≤ p ∧ p.Prime :=
  Nat.exists_infinite_primes n

-- Nat.Prime.two_le (episode 5.1)
-- every prime p is at least 2
example (p : ℕ) (hp : p.Prime) : 2 ≤ p :=
  hp.two_le

-- intermediate_value_Icc (episode 5.1)
-- Mathlib's intermediate value theorem (linked from Undergraduate maths)
#check intermediate_value_Icc   -- shows the theorem's full statement

-- Nat.Prime.odd_of_ne_two (episode 5.1)
-- a prime p other than 2 is odd
example (p : ℕ) (hp : p.Prime) (h : p ≠ 2) : Odd p :=
  hp.odd_of_ne_two h

-- irrational_sqrt_two (episode 5.1)
-- the square root of 2 is irrational
example : Irrational (Real.sqrt 2) :=
  irrational_sqrt_two

-- Irrational (episode 5.2)
-- x is not equal to any rational number: x ∉ Set.range ((↑) : ℚ → ℝ)
example : Irrational (Real.sqrt 3) :=
  Nat.prime_three.irrational_sqrt

-- Nat.prime_two (episode 5.2)
-- Mathlib's proof that 2 is prime
example : Nat.Prime 2 :=
  Nat.prime_two

-- Nat.prime_two.irrational_sqrt (episode 5.2)
-- Nat.Prime.irrational_sqrt applied to Nat.prime_two: √2 is irrational
example : Irrational (Real.sqrt 2) := by
  simpa using Nat.prime_two.irrational_sqrt

-- Nat.Prime (episode 5.2)
-- p is a prime number
example : Nat.Prime 7 := by
  norm_num

-- Nat.Prime.irrational_sqrt (episode 5.2)
-- for a prime p, √p is irrational
example (p : ℕ) (hp : p.Prime) : Irrational (Real.sqrt p) :=
  hp.irrational_sqrt

-- RiemannHypothesis (episode 5.4)
-- Mathlib's definition: every zero of ζ other than -2, -4, ... (and s ≠
-- 1) has real part 1/2
#check RiemannHypothesis   -- shows: RiemannHypothesis : Prop

-- OUTSIDE LEAN FILES (in a terminal or another program)

-- lake new my_project math (episode 5.1): creates a project that depends
-- on Mathlib
-- lake update (episode 5.1): fetches the project's dependencies (Mathlib)
-- and, for Mathlib, its cache
-- lake exe cache get (episode 5.1): downloads Mathlib's files already
-- compiled, so your computer does not compile the library
-- Challenge.lean (episode 5.4): the file that states the theorem with
-- sorry, importing only the statements
-- Main.lean (episode 5.4): the file in the repository with the real proof
-- of riemannHypothesis
-- comparator (episode 5.4): a tool that checks that a proof proves
-- exactly the given statements, uses only the permitted axioms, and is
-- accepted by Lean's kernel

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

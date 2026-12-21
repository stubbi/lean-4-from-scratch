-- Lean 4 from Scratch: tactic sheet for module 3, Getting unstuck
-- (episodes 3.1 to 3.3).
-- Each entry says what it does, in the words of the episode that teaches
-- it, then shows an example that Lean accepts. Put the cursor inside an
-- example to see its goal in the infoview, then change it and see what
-- Lean says.

-- TACTICS

-- exact? (episode 3.1)
-- asks Lean to search its library for one fact that closes the goal
example (n : Nat) : 0 * n = 0 := by
  exact?   -- suggests: exact Nat.zero_mul n

-- COMMANDS THAT ASK LEAN SOMETHING

-- #check (episode 3.1)
-- shows a fact's statement in the infoview
#check Nat.add_comm   -- shows: Nat.add_comm (n m : Nat) : n + m = m + n

-- WRITING DEFINITIONS AND STATEMENTS

-- def (episode 3.3)
-- defines a function: double n is n + n
def double (n : Nat) : Nat := n + n
example : double 3 = 6 := rfl

-- FACTS AND DEFINITIONS FROM THE LIBRARY

-- Nat.le_of_lt (episode 3.1)
-- n < m → n ≤ m
example (n m : Nat) (h : n < m) : n ≤ m :=
  Nat.le_of_lt h

-- Nat.mul_add (episode 3.1)
-- n * (m + k) = n * m + n * k
example (n m k : Nat) : n * (m + k) = n * m + n * k :=
  Nat.mul_add n m k

-- Nat.zero_mul (episode 3.1)
-- 0 * n = 0
example (n : Nat) : 0 * n = 0 :=
  Nat.zero_mul n

-- Nat.mul_one (episode 3.1)
-- n * 1 = n
example (n : Nat) : n * 1 = n :=
  Nat.mul_one n

-- Nat.one_mul (episode 3.1)
-- 1 * n = n
example (n : Nat) : 1 * n = n :=
  Nat.one_mul n

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

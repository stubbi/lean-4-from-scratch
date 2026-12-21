-- Lean 4 from Scratch: tactic sheet for module 2, Logic (episodes 2.1 to
-- 2.5).
-- Each entry says what it does, in the words of the episode that teaches
-- it, then shows an example that Lean accepts. Put the cursor inside an
-- example to see its goal in the infoview, then change it and see what
-- Lean says.
-- This sheet starts with import Mathlib, because some entries come from
-- Mathlib; the first check takes a few seconds.

import Mathlib

-- TACTICS

-- intro (episode 2.1)
-- to prove if P then Q: assume P, as a named fact, and prove Q
example (P Q : Prop) (hq : Q) : P → Q := by
  intro hp
  exact hq

-- apply (episode 2.1)
-- uses an if-then backwards: to prove Q with hpq : P → Q, prove P
example (P Q : Prop) (hpq : P → Q) (hp : P) : Q := by
  apply hpq
  exact hp

-- rcases (episode 2.2)
-- opens a hypothesis: an and into its two proofs, an or into two cases
example (P Q : Prop) (h : P ∧ Q) : Q := by
  rcases h with ⟨hp, hq⟩
  exact hq

-- constructor (episode 2.2)
-- builds an and: one goal for each side
example (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q := by
  constructor
  exact hp
  exact hq

-- left (episode 2.2)
-- proves an or by proving its left side
example (P Q : Prop) (hp : P) : P ∨ Q := by
  left
  exact hp

-- right (episode 2.2)
-- proves an or by proving its right side
example (P Q : Prop) (hq : Q) : P ∨ Q := by
  right
  exact hq

-- exfalso (episode 2.3)
-- changes any goal into False
example (P : Prop) (hp : P) (hnp : ¬P) : 2 + 2 = 5 := by
  exfalso
  exact hnp hp

-- by_contra (episode 2.3)
-- Mathlib's shortcut for apply Classical.byContradiction and intro (not
-- in core Lean)
example (P : Prop) (h : ¬¬P) : P := by
  by_contra hnp
  exact h hnp

-- obtain (episode 2.4)
-- unpacks a there exists: the witness and its fact get names
example (h : ∃ k : Nat, k > 3) : ∃ k : Nat, k > 2 := by
  obtain ⟨k, hk⟩ := h
  exact ⟨k, by omega⟩

-- use (episode 2.4)
-- Mathlib's tactic for giving a witness (not in core Lean)
example : ∃ k : Nat, 10 = 2 * k := by
  use 5

-- refine (episode 2.4)
-- like exact, but ?_ leaves a hole that becomes the next goal
example : ∃ k : Nat, 10 = 2 * k := by
  refine ⟨5, ?_⟩
  rfl

-- by_cases (episode 2.5)
-- splits the proof in two: one case where the condition holds, one where
-- it doesn't
example (n : Nat) : n ≤ 5 ∨ 5 < n := by
  by_cases h : n ≤ 5
  left
  exact h
  right
  omega

-- unfold (episode 2.5)
-- replaces a defined name with its definition
def myMax (m n : Nat) : Nat := if m ≤ n then n else m
example : myMax 3 7 = 7 := by
  unfold myMax
  decide

-- SYMBOLS AND SYNTAX

-- ⟨hp, hq⟩ (episode 2.2)
-- build a pair of proofs in one step (or name the pieces in rcases)
example (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q := by
  exact ⟨hp, hq⟩

-- FACTS AND DEFINITIONS FROM THE LIBRARY

-- Classical.byContradiction (episode 2.3)
-- (¬P → False) → P: to prove P, show that ¬P leads to False
example (P : Prop) (h : ¬¬P) : P := by
  apply Classical.byContradiction
  intro hnp
  exact h hnp

-- ite_eq_left (episode 2.5)
-- c → (if c then t else e) = t
example (m n : Nat) (h : m ≤ n) : myMax m n = n := by
  unfold myMax
  rw [ite_eq_left h]

-- ite_eq_right (episode 2.5)
-- ¬c → (if c then t else e) = e
example (m n : Nat) (h : ¬m ≤ n) : myMax m n = m := by
  unfold myMax
  rw [ite_eq_right h]

-- Nat.le_refl (episode 2.5)
-- every natural number is at most itself: n ≤ n
example (n : Nat) : n ≤ n :=
  Nat.le_refl n

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

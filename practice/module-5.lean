-- Lean 4 from Scratch: practice set for module 5 (episodes 5.1 to 5.4)
-- Twelve problems, mixed: seven from module 5 and five from earlier
-- modules. Each says which episode it practises, and has a one-line
-- hint. Try it without the hint first.
-- Rules: anything from the course, and anything in Mathlib.
-- You're done when nothing in the file is red or orange.
-- The solution is linked below the video of episode 5.4.

import Mathlib

-- 1. (5.1) For every n, there's a prime at least n. Use Mathlib's name.
-- Hint: it's the theorem from the first lines of episode 5.1.
example (n : ℕ) : ∃ p, n ≤ p ∧ Nat.Prime p := by
  sorry

-- 2. (2.4) There's a natural number whose square is 49.
-- Hint: give the number and its proof in angle brackets, ⟨_, _⟩.
example : ∃ n : ℕ, n * n = 49 := by
  sorry

-- 3. (5.2) The square root of 7 is irrational.
-- Hint: the three steps of 5.2: have hp, hp.irrational_sqrt, simpa.
example : Irrational (√7) := by
  sorry

-- 4. (1.5) A remainder of 3 when dividing by 4 means odd.
-- Hint: one tactic from episode 1.5 handles remainders.
example (n : ℕ) (h : n % 4 = 3) : n % 2 = 1 := by
  sorry

def double : List ℕ → List ℕ
  | [] => []
  | x :: xs => 2 * x :: double xs

-- 5. (5.3) double keeps the length of a list.
-- Hint: induction xs, then simp with the definition of double and ih.
theorem length_double (xs : List ℕ) : (double xs).length = xs.length := by
  sorry

-- 6. (2.2) Swap the two sides of an and.
-- Hint: rcases h with ⟨h1, h2⟩, then constructor, and one exact each.
example (n : ℕ) (h : n < 3 ∧ n ≠ 0) : n ≠ 0 ∧ n < 3 := by
  sorry

-- 7. (5.1, 5.2) Every prime is at least 2. Guess Mathlib's name.
-- Hint: it reads like the statement; use it with dot notation on hp.
example (p : ℕ) (hp : Nat.Prime p) : 2 ≤ p := by
  sorry

-- 8. (2.3) From P and not P, anything follows, even 2 + 2 = 5.
-- Hint: exfalso turns the goal into False; then use hnp on hp.
example (P : Prop) (hp : P) (hnp : ¬P) : 2 + 2 = 5 := by
  sorry

def addUp : List ℕ → ℕ
  | [] => 0
  | x :: xs => x + addUp xs

-- 9. (5.3) Doubling every number doubles the total.
-- Hint: the plan of 5.3: induction, simp [double, addUp, ih], omega.
theorem addUp_double (xs : List ℕ) : addUp (double xs) = 2 * addUp xs := by
  sorry

-- 10. (5.4) Someone removed a fact (n ≥ 3) from this statement. Find a
-- number that breaks it, and prove it's false.
def Claim : Prop := ∀ n : ℕ, n ^ 2 ≥ 2 * n + 1
-- Hint: intro h, apply h to a small number, then norm_num at it.
theorem claim_false : ¬ Claim := by
  sorry

-- 11. (1.4) A chain of equalities.
-- Hint: calc in three steps: rw [h1], then rw [h2], then omega.
example (x y z : ℕ) (h1 : x = y + 1) (h2 : y = z + 1) : x = z + 2 := by
  sorry

-- 12. (5.2, 2.4) There's an irrational number between 1 and 2.
-- Hint: ⟨√2, _, _⟩. For the bounds, Mathlib's Real.lt_sqrt and
-- Real.sqrt_lt' turn them into 1 < 2 and 2 < 4; norm_num finishes.
example : ∃ x : ℝ, Irrational x ∧ 1 < x ∧ x < 2 := by
  sorry

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

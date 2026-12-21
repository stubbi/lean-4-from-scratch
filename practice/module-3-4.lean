-- Lean 4 from Scratch: practice set for modules 3 and 4 (episodes 3.1 to 4.4)
-- Thirteen problems, mixed: eight from modules 3 and 4, five from
-- earlier modules. Each says which episode it practises, and has a
-- one-line hint. Try it without the hint first.
-- Rules: anything from the course. No Mathlib needed.
-- Problems 4 and 13 are broken on purpose: read the message first.
-- You're done when nothing in the file is red or orange, and each
-- question in a comment has a one-line answer below it.
-- The solution is linked below the video of episode 4.4.

-- 1. (3.1) Find the library fact, and use it by name with exact.
-- Hint: guess the name from the statement, then check it with #check.
example (a b : Nat) : a + b - b = a := by
  sorry

-- 2. (1.1) Two rewrites in a row.
-- Hint: rw with h1, read the new goal, then rw with h2.
example (a b c : Nat) (h1 : a = b) (h2 : b = c) :
    a + 1 = c + 1 := by
  sorry

-- 3. (4.1) Claim: "every number is less than its double."
-- The theorem below says something weaker. Show that the claim
-- fails at n = 0 by proving the example under it.
theorem le_double : ∀ n : Nat, n ≤ 2 * n := by
  intro n
  omega
-- Hint: decide computes small statements like this one.
example : ¬ (0 < 2 * 0) := by
  sorry

-- 4. (3.2) This proof fails. Read the message, then repair it.
-- Hint: each exact has to match the goal on top; which one is it?
example (p q : Prop) (hp : p) (hq : q) : p ∧ q := by
  constructor
  exact hq
  exact hp

-- 5. (2.4) Some number times 3 is 21.
-- Hint: give the number and its proof in angle brackets, ⟨_, _⟩.
example : ∃ k : Nat, 3 * k = 21 := by
  sorry

-- 6. (4.2) Which axioms does small_five rest on? Answer in a
-- comment, then prove the same statement without big.
axiom big (n : Nat) : n < 1000
theorem small_five : 5 < 1000 := big 5
-- Hint: #print axioms small_five; decide proves the new one.
theorem small_five' : 5 < 1000 := by
  sorry

-- 7. (3.3) Omega fails here on its own.
-- Hint: omega can't see inside triple, so unfold it first.
def triple (n : Nat) : Nat := 3 * n
example (x : Nat) : x ≤ triple x := by
  sorry

-- 8. (2.2) Swap an and into an or.
-- Hint: take h apart with rcases, then pick a side with left or right.
example (P Q : Prop) (h : P ∧ Q) : Q ∨ P := by
  sorry

-- 9. (4.3) Lean accepts odd_trap. Which trap is it? Show it by
-- proving False from the same two assumptions.
theorem odd_trap (n : Nat) (h1 : n % 2 = 0) (h2 : n % 2 = 1) :
    n = 42 := by omega
-- Hint: no number has both remainders, and omega knows it.
example (n : Nat) (h1 : n % 2 = 0) (h2 : n % 2 = 1) : False := by
  sorry

-- 10. (1.5) One tactic does all of this arithmetic.
-- Hint: the tactic from episode 1.5 for + and * with variables.
example (n : Nat) (h : 2 * n + 1 = 11) : n = 5 := by
  sorry

-- 11. (4.1) Claim: "if a ≤ b, then a ≤ b + 1." Lean accepts the
-- statement, but it has a typo. Find it, fix it, then prove it.
-- Hint: #check shows a variable in curly brackets you didn't write.
theorem le_add_one' (a b : Nat) (h : a ≤ c) : a ≤ b + 1 := by
  sorry

-- 12. (2.3) If P holds, then not P can't hold.
-- Hint: ¬¬P is an arrow: intro the ¬P, then use it on hp.
example (P : Prop) (hp : P) : ¬¬P := by
  sorry

-- 13. (4.4) An AI wrote this. Task: isZero n is true exactly when
-- n is 0. Which step of the routine fails? Fix the definition, so
-- that both theorems below hold.
def isZero (n : Nat) : Bool := n * 0 == 0
theorem isZero_zero : isZero 0 = true := by rfl
-- Hint: step 2; #eval isZero 5 shows what the definition does.
theorem isZero_five : isZero 5 = false := by
  rfl

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

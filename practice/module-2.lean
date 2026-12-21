-- Lean 4 from Scratch: practice set for module 2 (episodes 2.1 to 2.5)
-- Thirteen problems, mixed: eight from module 2 and five from module 1.
-- Each says which episode it practises, and has a one-line hint.
-- Try it without the hint first.
-- Rules: use the tactics the hint names. omega or simp would solve some
-- of the module 1 problems at once and skip the practice.
-- You're done when nothing in the file is red or orange.
-- The solution is linked below the video of episode 2.5.

-- 1. (2.2) Swap the two halves of an and.
-- Hint: open h with rcases, then build the pair the other way round.
example (x : Nat) (h : x = 4 ∧ 0 < x) : 0 < x ∧ x = 4 := by
  sorry

-- 2. (1.1) Rewrite y back into x.
-- Hint: rw [← h] turns y into x, and then h2 is exactly the goal.
example (x y : Nat) (h : x = y) (h2 : x + 1 = 7) : y + 1 = 7 := by
  sorry

-- 3. (2.4) There's a number that three times gives 21.
-- Hint: give the witness and rfl in angle brackets.
example : ∃ n : Nat, 3 * n = 21 := by
  sorry

-- 4. (2.3) Prove a not.
-- Hint: intro hp. Then h hp is a not Q, and hq is Q.
example (P Q : Prop) (h : P → ¬Q) (hq : Q) : ¬P := by
  sorry

-- 5. (1.2) Two plus n is n plus two, for every n.
-- Hint: induction on n. In the step, rw [← Nat.add_assoc], then rw [ih].
theorem two_add (n : Nat) : 2 + n = n + 2 := by
  sorry

-- 6. (2.5) A definition with an if.
-- Hint: unfold, by_cases h : n ≤ 3, then rewrite the if in each case.
def atLeast3 (n : Nat) : Nat :=
  if n ≤ 3 then 3 else n

example (n : Nat) : 3 ≤ atLeast3 n := by
  sorry

-- 7. (1.5) Pick the tactic.
-- Hint: arithmetic that uses a fact you have.
example (x : Nat) (h : x + 5 = 12) : x = 7 := by
  sorry

-- 8. (2.1) Two arrows in the goal.
-- Hint: intro two names, then work backwards with apply.
example (P Q R : Prop) (hqr : Q → R) : (P → Q) → P → R := by
  sorry

-- 9. (2.4) A multiple of three plus three is a multiple of three.
-- Hint: obtain the witness from h, name a new one with refine, then omega.
example (n : Nat) (h : ∃ k, n = 3 * k) : ∃ k, n + 3 = 3 * k := by
  sorry

-- 10. (1.4) A calc block in two steps.
-- Hint: first swap the sum with rw [Nat.add_comm], then use h.
example (x y : Nat) (h : y + x = 10) : x + y = 10 := by
  sorry

-- 11. (2.2) An or, and something you have in both cases.
-- Hint: rcases splits the or. In each case, pick a side and build a pair.
example (P Q R : Prop) (h : P ∨ Q) (hr : R) : (P ∧ R) ∨ (Q ∧ R) := by
  sorry

-- 12. (2.3) If not P gives P, then P.
-- Hint: apply Classical.byContradiction, intro hn, then use h hn and hn.
example (P : Prop) (h : ¬P → P) : P := by
  sorry

-- 13. (1.3) Move a sum to the front.
-- Hint: rw [Nat.add_comm z (x + y)], then move the brackets with Nat.add_assoc.
example (x y z : Nat) : x + (y + z) = z + (x + y) := by
  sorry

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

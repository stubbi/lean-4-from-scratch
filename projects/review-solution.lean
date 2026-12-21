-- Lean 4 from Scratch, starter project: review an AI's proofs
-- The solution. Try the project yourself first.

-- Task A: if n is greater than 5, then n * n is greater than 25.
-- Verdict A: step one, the statement. The AI added h2 : n < 3, and no n
-- is both greater than 5 and less than 3, so the theorem says nothing.
-- omega proved it from the two contradicting assumptions.
theorem taskA_fixed (n : Nat) (h : n > 5) : n * n > 25 := by
  have h6 : 6 * 6 ≤ n * n := Nat.mul_le_mul h h
  omega

-- Task B: the list [1, 2, 3] is sorted.
-- Verdict B: step two, the definition. Sorted used "or" where it needs
-- "and", so it also held for [3, 1, 2]: 3 ≤ 1 fails, but the rest of the
-- list is sorted. The fixed definition uses ∧.
def Sorted : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: rest => x ≤ y ∧ Sorted (y :: rest)

theorem taskB : Sorted [1, 2, 3] := by
  simp [Sorted]

theorem not_sorted_312 : ¬ Sorted [3, 1, 2] := by
  simp [Sorted]

-- Task C: every amount from 8 cents on can be paid.
-- Verdict C: step three, #print axioms. taskC depended on the axiom
-- mod3_cases, which the AI added instead of proving it. Here it is,
-- proved, so taskC rests on the standard axioms only.
theorem mod3_cases (n : Nat) : n % 3 = 0 ∨ n % 3 = 1 ∨ n % 3 = 2 := by
  omega

theorem taskC (n : Nat) (h : n ≥ 8) : ∃ x y, 3 * x + 5 * y = n := by
  rcases mod3_cases n with h0 | h1 | h2
  · exact ⟨n / 3, 0, by omega⟩
  · exact ⟨(n - 10) / 3, 2, by omega⟩
  · exact ⟨(n - 5) / 3, 1, by omega⟩

-- Task D: for every list xs, xs ++ [] = xs and [] ++ xs = xs.
-- Verdict D: step four, sorry. taskD itself had no warning, but it used
-- the lemma append_nil', which was proved with sorry, and #print axioms
-- taskD showed sorryAx.
theorem append_nil' (xs : List Nat) : xs ++ [] = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => rw [List.cons_append, ih]

theorem taskD (xs : List Nat) : xs ++ [] = xs ∧ [] ++ xs = xs := by
  exact ⟨append_nil' xs, rfl⟩

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

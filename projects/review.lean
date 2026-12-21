-- Lean 4 from Scratch, starter project: review an AI's proofs
-- A review project. Size: medium, four to six evenings.
-- Skills: the five steps of episode 4.4 (read the statement, check the
-- definitions, #print axioms, look for sorry, run it yourself), and
-- the proofs of modules 1, 2 and 5.
-- Your turn: an AI was given the four tasks below, and Lean accepts
-- every answer, apart from one sorry warning. Run the five steps on
-- each one. Write your verdict in the comment: which step fails, and
-- why. Then fix it: write the statement the task asked for, and prove it.
-- You're done when each verdict is written, each fix is proved, and
-- nothing is red or orange. Then run the three checks of episode C.4.
-- Keep your work: the playground keeps this file only in its link.
-- Copy the link, or use Save in the menu, every time you stop.
-- If you get stuck, there are hints at the bottom of this file, and
-- the solution is linked below episode C.1.

-- Task A: if n is greater than 5, then n * n is greater than 25.
theorem taskA (n : Nat) (h1 : n > 5) (h2 : n < 3) : n * n > 25 := by
  omega
-- Verdict A:
theorem taskA_fixed : True := by
  sorry -- replace True with the statement the task asked for

-- Task B: the list [1, 2, 3] is sorted.
def Sorted : List Nat → Prop
  | [] => True
  | [_] => True
  | x :: y :: rest => x ≤ y ∨ Sorted (y :: rest)

theorem taskB : Sorted [1, 2, 3] := by
  simp [Sorted]
-- Verdict B:
-- Fix: change Sorted above, then prove taskB again, and prove that
-- [3, 1, 2] is not sorted.

-- Task C: every amount from 8 cents on can be paid with 3 and 5 cent
-- coins.
axiom mod3_cases (n : Nat) : n % 3 = 0 ∨ n % 3 = 1 ∨ n % 3 = 2

theorem taskC (n : Nat) (h : n ≥ 8) : ∃ x y, 3 * x + 5 * y = n := by
  rcases mod3_cases n with h0 | h1 | h2
  · exact ⟨n / 3, 0, by omega⟩
  · exact ⟨(n - 10) / 3, 2, by omega⟩
  · exact ⟨(n - 5) / 3, 1, by omega⟩
-- Verdict C:

-- Task D: for every list xs, xs ++ [] = xs and [] ++ xs = xs.
theorem append_nil' (xs : List Nat) : xs ++ [] = xs := by
  sorry

theorem taskD (xs : List Nat) : xs ++ [] = xs ∧ [] ++ xs = xs := by
  exact ⟨append_nil' xs, rfl⟩
-- Verdict D:
























-- Hint for A: read the assumptions. Can n be greater than 5 and less
-- than 3? The fix: Nat.mul_le_mul h h gives 6 * 6 ≤ n * n, and omega
-- does the rest.
-- Hint for B: test the definition on a list that isn't sorted, as in
-- step two of episode 4.4: example : Sorted [3, 1, 2] := by simp [Sorted]
-- Hint for C: run #print axioms taskC. Then replace the axiom with a
-- theorem of the same name, proved by omega.
-- Hint for D: the orange warning is on a lemma, and taskD uses it.
-- #print axioms taskD shows sorryAx. Prove the lemma by induction on
-- xs, or find Lean's own name for it with exact?.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

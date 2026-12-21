-- Each statement is true, so Lean accepts it, but none says what its claim says.

-- t1: ≤ allows equal. At n = 0 and n = 1, n * n isn't bigger than n.
theorem t1 : ∀ n : Nat, n ≤ n * n := by
  intro n
  exact Nat.le_mul_self n

-- t2: 5 - n stops at 0, so n = 100 passes too.
theorem t2 : ∀ n : Nat, 5 - n ≤ 5 := by
  intro n
  omega

-- t3: in Lean, x / 0 is 0, so t3 states the opposite of its claim.
theorem t3 : ∀ x : Nat, x / 0 = 0 := by
  intro x
  exact Nat.div_zero x

-- t4: ∀ comes first, so m may depend on n. The claim needs ∃ first.
theorem t4 : ∀ n : Nat, ∃ m, m ≤ n := by
  intro n
  exact ⟨0, Nat.zero_le n⟩

-- From scratch:
theorem pred_exists : ∀ n : Nat, 0 < n → ∃ m, m + 1 = n := by
  intro n h
  refine ⟨n - 1, ?_⟩
  omega

-- Practice
example : ¬ (1 < 1 * 1) := by
  decide

-- #check one_le shows {m : Nat}: the typo m became a new variable.
theorem one_le (n : Nat) (h : 0 < n) : 1 ≤ n := by
  omega

-- Challenge: one m, 0, is at most every n.
theorem t4_fixed : ∃ m : Nat, ∀ n, m ≤ n := by
  refine ⟨0, ?_⟩
  intro n
  exact Nat.zero_le n

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

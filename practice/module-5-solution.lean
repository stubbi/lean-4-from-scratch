-- Lean 4 from Scratch: practice set for module 5, the solutions.
-- Try each problem yourself first.

import Mathlib

-- 1. (5.1)
example (n : ℕ) : ∃ p, n ≤ p ∧ Nat.Prime p := by
  exact Nat.exists_infinite_primes n

-- 2. (2.4)
example : ∃ n : ℕ, n * n = 49 := by
  exact ⟨7, rfl⟩

-- 3. (5.2)
example : Irrational (√7) := by
  have hp : Nat.Prime 7 := by norm_num
  have h := hp.irrational_sqrt
  simpa using h

-- 4. (1.5)
example (n : ℕ) (h : n % 4 = 3) : n % 2 = 1 := by
  omega

def double : List ℕ → List ℕ
  | [] => []
  | x :: xs => 2 * x :: double xs

-- 5. (5.3)
theorem length_double (xs : List ℕ) : (double xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [double, ih]

-- 6. (2.2)
example (n : ℕ) (h : n < 3 ∧ n ≠ 0) : n ≠ 0 ∧ n < 3 := by
  rcases h with ⟨h1, h2⟩
  constructor
  exact h2
  exact h1

-- 7. (5.1, 5.2)
example (p : ℕ) (hp : Nat.Prime p) : 2 ≤ p := by
  exact hp.two_le

-- 8. (2.3)
example (P : Prop) (hp : P) (hnp : ¬P) : 2 + 2 = 5 := by
  exfalso
  exact hnp hp

def addUp : List ℕ → ℕ
  | [] => 0
  | x :: xs => x + addUp xs

-- 9. (5.3)
theorem addUp_double (xs : List ℕ) : addUp (double xs) = 2 * addUp xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [double, addUp, ih]
    omega

-- 10. (5.4) n = 1 breaks it: 1 ^ 2 = 1, and 2 * 1 + 1 = 3. (So do 0 and 2.)
def Claim : Prop := ∀ n : ℕ, n ^ 2 ≥ 2 * n + 1

theorem claim_false : ¬ Claim := by
  intro h
  have h1 := h 1
  norm_num at h1

-- 11. (1.4)
example (x y z : ℕ) (h1 : x = y + 1) (h2 : y = z + 1) : x = z + 2 := by
  calc x = y + 1 := by rw [h1]
    _ = z + 1 + 1 := by rw [h2]
    _ = z + 2 := by omega

-- 12. (5.2, 2.4)
example : ∃ x : ℝ, Irrational x ∧ 1 < x ∧ x < 2 := by
  refine ⟨√2, ?_, ?_, ?_⟩
  · exact irrational_sqrt_two
  · rw [Real.lt_sqrt (by norm_num)]
    norm_num
  · rw [Real.sqrt_lt' (by norm_num)]
    norm_num

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

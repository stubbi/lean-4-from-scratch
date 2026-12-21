-- Lean 4 from Scratch: practice set for module 2, the solutions.
-- Try each problem yourself first. Other proofs can be right too:
-- if Lean accepts yours and it uses the tactics the hint names, it counts.

-- 1. (2.2)
example (x : Nat) (h : x = 4 ∧ 0 < x) : 0 < x ∧ x = 4 := by
  rcases h with ⟨h1, h2⟩
  exact ⟨h2, h1⟩

-- 2. (1.1)
example (x y : Nat) (h : x = y) (h2 : x + 1 = 7) : y + 1 = 7 := by
  rw [← h]
  exact h2

-- 3. (2.4)
example : ∃ n : Nat, 3 * n = 21 := by
  exact ⟨7, rfl⟩

-- 4. (2.3)
example (P Q : Prop) (h : P → ¬Q) (hq : Q) : ¬P := by
  intro hp
  exact h hp hq

-- 5. (1.2)
theorem two_add (n : Nat) : 2 + n = n + 2 := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [← Nat.add_assoc]
    rw [ih]

-- 6. (2.5)
def atLeast3 (n : Nat) : Nat :=
  if n ≤ 3 then 3 else n

example (n : Nat) : 3 ≤ atLeast3 n := by
  unfold atLeast3
  by_cases h : n ≤ 3
  rw [ite_eq_left h]
  exact Nat.le_refl 3
  rw [ite_eq_right h]
  omega

-- 7. (1.5)
example (x : Nat) (h : x + 5 = 12) : x = 7 := by
  omega

-- 8. (2.1)
example (P Q R : Prop) (hqr : Q → R) : (P → Q) → P → R := by
  intro hpq hp
  apply hqr
  apply hpq
  exact hp

-- 9. (2.4)
example (n : Nat) (h : ∃ k, n = 3 * k) : ∃ k, n + 3 = 3 * k := by
  obtain ⟨k, hk⟩ := h
  refine ⟨k + 1, ?_⟩
  omega

-- 10. (1.4)
example (x y : Nat) (h : y + x = 10) : x + y = 10 := by
  calc x + y
      = y + x := by rw [Nat.add_comm]
    _ = 10 := by rw [h]

-- 11. (2.2)
example (P Q R : Prop) (h : P ∨ Q) (hr : R) : (P ∧ R) ∨ (Q ∧ R) := by
  rcases h with hp | hq
  left
  exact ⟨hp, hr⟩
  right
  exact ⟨hq, hr⟩

-- 12. (2.3)
example (P : Prop) (h : ¬P → P) : P := by
  apply Classical.byContradiction
  intro hn
  exact hn (h hn)

-- 13. (1.3)
example (x y z : Nat) : x + (y + z) = z + (x + y) := by
  rw [Nat.add_comm z (x + y)]
  rw [Nat.add_assoc]

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

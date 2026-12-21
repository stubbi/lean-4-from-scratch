-- Lean 4 from Scratch: practice set for modules 3 and 4, solutions
-- Other proofs can work too. Each one here uses only what the
-- course has shown by episode 4.4.

-- 1. (3.1) The name reads like the statement: add, then sub, cancels.
example (a b : Nat) : a + b - b = a := by
  exact Nat.add_sub_cancel a b

-- 2. (1.1)
example (a b c : Nat) (h1 : a = b) (h2 : b = c) :
    a + 1 = c + 1 := by
  rw [h1]
  rw [h2]

-- 3. (4.1) ≤ allows equal: at n = 0, 2 * 0 is 0, not bigger than 0.
theorem le_double : ∀ n : Nat, n ≤ 2 * n := by
  intro n
  omega
example : ¬ (0 < 2 * 0) := by
  decide

-- 4. (3.2) Type mismatch: the first goal is p, and hq proves q.
example (p q : Prop) (hp : p) (hq : q) : p ∧ q := by
  constructor
  exact hp
  exact hq

-- 5. (2.4)
example : ∃ k : Nat, 3 * k = 21 := by
  exact ⟨7, rfl⟩

-- 6. (4.2) 'small_five' depends on axioms: [big]. big is an axiom
-- someone added, and it's false (1000 < 1000 would follow), so
-- small_five isn't proven. Without it:
axiom big (n : Nat) : n < 1000
theorem small_five : 5 < 1000 := big 5
theorem small_five' : 5 < 1000 := by
  decide

-- 7. (3.3)
def triple (n : Nat) : Nat := 3 * n
example (x : Nat) : x ≤ triple x := by
  unfold triple
  omega

-- 8. (2.2)
example (P Q : Prop) (h : P ∧ Q) : Q ∨ P := by
  rcases h with ⟨hp, hq⟩
  left
  exact hq

-- 9. (4.3) Assumptions that can never hold: no number is even and
-- odd, so the theorem is about no numbers at all.
theorem odd_trap (n : Nat) (h1 : n % 2 = 0) (h2 : n % 2 = 1) :
    n = 42 := by omega
example (n : Nat) (h1 : n % 2 = 0) (h2 : n % 2 = 1) : False := by
  omega

-- 10. (1.5)
example (n : Nat) (h : 2 * n + 1 = 11) : n = 5 := by
  omega

-- 11. (4.1) #check shows le_add_one' {c : Nat} (a b : Nat) (h : a ≤ c) :
-- a ≤ b + 1. The typo c became a new variable. With b:
theorem le_add_one' (a b : Nat) (h : a ≤ b) : a ≤ b + 1 := by
  omega

-- 12. (2.3)
example (P : Prop) (hp : P) : ¬¬P := by
  intro hnp
  exact hnp hp

-- 13. (4.4) Step 2, the definitions: n * 0 is always 0, so isZero
-- is true for every n, and isZero_zero says nothing.
-- #eval isZero 5 gives true.
def isZero (n : Nat) : Bool := n == 0
theorem isZero_zero : isZero 0 = true := by rfl
theorem isZero_five : isZero 5 = false := by
  rfl

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

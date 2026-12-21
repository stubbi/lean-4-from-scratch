-- Repaired. Each comment says what was wrong.

-- Invented name: Lean says Unknown constant. exact? finds Nat.mul_add.
theorem add_two_p (p q n : Nat)
    (h : ∃ x y, p * x + q * y = n) :
    ∃ x y, p * x + q * y = n + 2 * p := by
  obtain ⟨x, y, hxy⟩ := h
  have h2 : p * (x + 2) = p * x + p * 2 := by
    exact Nat.mul_add p x 2
  exact ⟨x + 2, y, by omega⟩

-- Lean 3 (begin, end, commas), rewritten in Lean 4.
theorem ten : ∃ x y, 3 * x + 5 * y = 10 := by
  exact ⟨0, 2, by omega⟩

-- Changed statement: it said n + 3. The task says n + 5,
-- so one more 5 cent coin.
theorem add_five (n : Nat)
    (h : ∃ x y, 3 * x + 5 * y = n) :
    ∃ x y, 3 * x + 5 * y = n + 5 := by
  obtain ⟨x, y, hxy⟩ := h
  exact ⟨x, y + 1, by omega⟩

-- Invented name, and exact? finds nothing for this shape.
-- Two rewrites from episode 3.1's lemmas do it.
theorem add_k_p (p q n k : Nat)
    (h : ∃ x y, p * x + q * y = n) :
    ∃ x y, p * x + q * y = n + k * p := by
  obtain ⟨x, y, hxy⟩ := h
  have hk : p * (x + k) = p * x + k * p := by
    rw [Nat.mul_add, Nat.mul_comm p k]
  exact ⟨x + k, y, by omega⟩

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

theorem even_add (m n : Nat) (hm : ∃ k, m = 2 * k)
    (hn : ∃ k, n = 2 * k) : ∃ k, m + n = 2 * k := by
  obtain ⟨x, hx⟩ := hm
  obtain ⟨y, hy⟩ := hn
  refine ⟨x + y, ?_⟩
  omega

-- Practice
theorem odd_add_one : ∀ n : Nat,
    (∃ k, n = 2 * k + 1) → ∃ k, n + 1 = 2 * k := by
  intro n h
  obtain ⟨k, hk⟩ := h
  refine ⟨k + 1, ?_⟩
  omega

theorem even_ne_seven (n : Nat) (h : ∃ k, n = 2 * k) :
    n ≠ 7 := by
  obtain ⟨k, hk⟩ := h
  omega

-- Challenge
theorem even_or_odd (n : Nat) :
    (∃ k, n = 2 * k) ∨ (∃ k, n = 2 * k + 1) := by
  induction n with
  | zero =>
    left
    exact ⟨0, rfl⟩
  | succ m ih =>
    rcases ih with h | h
    right
    obtain ⟨k, hk⟩ := h
    refine ⟨k, ?_⟩
    omega
    left
    obtain ⟨k, hk⟩ := h
    refine ⟨k + 1, ?_⟩
    omega

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

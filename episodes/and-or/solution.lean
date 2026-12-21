theorem distrib (P Q R : Prop)
    (h : P ∧ (Q ∨ R)) : (P ∧ Q) ∨ (P ∧ R) := by
  rcases h with ⟨hp, hqr⟩
  rcases hqr with hq | hr
  left
  exact ⟨hp, hq⟩
  right
  exact ⟨hp, hr⟩

theorem distrib_back (P Q R : Prop)
    (h : (P ∧ Q) ∨ (P ∧ R)) : P ∧ (Q ∨ R) := by
  rcases h with hpq | hpr
  rcases hpq with ⟨hp, hq⟩
  constructor
  exact hp
  left
  exact hq
  rcases hpr with ⟨hp, hr⟩
  constructor
  exact hp
  right
  exact hr

-- Practice
theorem swap_facts (n : Nat) (h : n < 10 ∧ n ≠ 3) :
    n ≠ 3 ∧ n < 10 := by
  rcases h with ⟨h1, h2⟩
  exact ⟨h2, h1⟩

theorem zero_or_one (n : Nat) (h : n = 0 ∨ n = 1) :
    n = 1 ∨ n = 0 := by
  rcases h with h0 | h1
  right
  exact h0
  left
  exact h1

-- Challenge
theorem or_regroup (P Q R : Prop) (h : (P ∨ Q) ∨ R) :
    P ∨ (Q ∨ R) := by
  rcases h with hpq | hr
  rcases hpq with hp | hq
  left
  exact hp
  right
  left
  exact hq
  right
  right
  exact hr

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

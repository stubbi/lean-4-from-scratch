import Mathlib

theorem lim1 : ∀ ε > 0, ∃ N : ℕ,
    ∀ n ≥ N, |1 / (2 * (n : ℝ) + 1)| < ε := by
  intro ε hε
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
  use N
  intro n hn
  have h : (N : ℝ) ≤ n := by exact_mod_cast hn
  have h0 : (0 : ℝ) ≤ n := by positivity
  rw [abs_of_pos (by positivity)]
  rw [one_div_lt (by positivity) hε]
  linarith

theorem lim2 : ∀ ε > 0, ∃ N : ℕ,
    ∀ n ≥ N, |5 + 1 / ((n : ℝ) + 1) - 5| < ε := by
  intro ε hε
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
  use N
  intro n hn
  have h : (N : ℝ) ≤ n := by exact_mod_cast hn
  have e : 5 + 1 / ((n : ℝ) + 1) - 5 = 1 / ((n : ℝ) + 1) := by ring
  rw [e, abs_of_pos (by positivity)]
  rw [one_div_lt (by positivity) hε]
  linarith

example : ∀ ε > 0, ∃ N : ℕ,
    ∀ n ≥ N, |1 / ((n : ℝ) + 3)| < ε := by
  intro ε hε
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
  use N
  intro n hn
  have h : (N : ℝ) ≤ n := by exact_mod_cast hn
  rw [abs_of_pos (by positivity)]
  rw [one_div_lt (by positivity) hε]
  linarith

example : ∀ ε > 0, ∃ N : ℕ,
    ∀ n ≥ N, |1 / (3 * (n : ℝ) + 2)| < ε := by
  intro ε hε
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
  use N
  intro n hn
  have h : (N : ℝ) ≤ n := by exact_mod_cast hn
  have h0 : (0 : ℝ) ≤ n := by positivity
  rw [abs_of_pos (by positivity)]
  rw [one_div_lt (by positivity) hε]
  linarith

example : ∀ ε > 0, ∃ N : ℕ,
    ∀ n ≥ N, |2 / ((n : ℝ) + 1)| < ε := by
  intro ε hε
  obtain ⟨N, hN⟩ := exists_nat_gt (2 / ε)
  use N
  intro n hn
  have h : (N : ℝ) ≤ n := by exact_mod_cast hn
  rw [abs_of_pos (by positivity)]
  rw [div_lt_iff₀ (by positivity)]
  rw [div_lt_iff₀ hε] at hN
  nlinarith

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

-- Lean 4 from Scratch, starter project: paying with 4 and 5 cent coins
-- The solution. Try the project yourself first.

-- 1. Every amount from 12 cents on can be paid.
theorem pay45 (n : Nat) (h : n ≥ 12) :
    ∃ x y, 4 * x + 5 * y = n := by
  have hr : n % 4 = 0 ∨ n % 4 = 1 ∨ n % 4 = 2 ∨ n % 4 = 3 := by
    omega
  rcases hr with h0 | h1 | h2 | h3
  · exact ⟨n / 4, 0, by omega⟩
  · exact ⟨(n - 5) / 4, 1, by omega⟩
  · exact ⟨(n - 10) / 4, 2, by omega⟩
  · exact ⟨(n - 15) / 4, 3, by omega⟩

-- 2. 11 cents can't be paid.
theorem eleven : ¬∃ x y, 4 * x + 5 * y = 11 := by
  intro ⟨x, y, hxy⟩
  omega

-- 3. So 11 is the largest amount that can't be paid.
theorem largest : (¬∃ x y, 4 * x + 5 * y = 11) ∧
    ∀ n, n ≥ 12 → ∃ x y, 4 * x + 5 * y = n := by
  exact ⟨eleven, pay45⟩

-- Stretch goal: coins of 5 and 7 cents.
theorem pay57 (n : Nat) (h : n ≥ 24) :
    ∃ x y, 5 * x + 7 * y = n := by
  have hr : n % 5 = 0 ∨ n % 5 = 1 ∨ n % 5 = 2 ∨ n % 5 = 3 ∨ n % 5 = 4 := by
    omega
  rcases hr with h0 | h1 | h2 | h3 | h4
  · exact ⟨n / 5, 0, by omega⟩
  · exact ⟨(n - 21) / 5, 3, by omega⟩
  · exact ⟨(n - 7) / 5, 1, by omega⟩
  · exact ⟨(n - 28) / 5, 4, by omega⟩
  · exact ⟨(n - 14) / 5, 2, by omega⟩

theorem twentythree : ¬∃ x y, 5 * x + 7 * y = 23 := by
  intro ⟨x, y, hxy⟩
  omega

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

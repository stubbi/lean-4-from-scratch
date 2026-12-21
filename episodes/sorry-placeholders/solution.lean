-- Example: the coin project from the video, complete.
-- Every amount from 8 cents on can be paid.
theorem pay (n : Nat) (h : n ≥ 8) :
    ∃ x y, 3 * x + 5 * y = n := by
  have hr : n % 3 = 0 ∨ n % 3 = 1 ∨ n % 3 = 2 := by
    omega
  rcases hr with h0 | h1 | h2
  · exact ⟨n / 3, 0, by omega⟩
  · exact ⟨(n - 10) / 3, 2, by omega⟩
  · exact ⟨(n - 5) / 3, 1, by omega⟩

-- 7 cents can't be paid.
theorem seven : ¬∃ x y, 3 * x + 5 * y = 7 := by
  intro ⟨x, y, hxy⟩
  omega

-- Practice
theorem pay23 (n : Nat) (h : n ≥ 2) : ∃ x y, 2 * x + 3 * y = n := by
  have hr : n % 2 = 0 ∨ n % 2 = 1 := by
    omega
  rcases hr with h0 | h1
  · exact ⟨n / 2, 0, by omega⟩
  · exact ⟨(n - 3) / 2, 1, by omega⟩

theorem pay34 (n : Nat) (h : n ≥ 6) : ∃ x y, 3 * x + 4 * y = n := by
  have hr : n % 3 = 0 ∨ n % 3 = 1 ∨ n % 3 = 2 := by
    omega
  rcases hr with h0 | h1 | h2
  · exact ⟨n / 3, 0, by omega⟩
  · exact ⟨(n - 4) / 3, 1, by omega⟩
  · exact ⟨(n - 8) / 3, 2, by omega⟩

-- Challenge
theorem largest34 : (¬∃ x y, 3 * x + 4 * y = 5) ∧
    ∀ n, n ≥ 6 → ∃ x y, 3 * x + 4 * y = n := by
  constructor
  · intro ⟨x, y, hxy⟩
    omega
  · exact pay34

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

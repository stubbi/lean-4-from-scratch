-- Lean 4 from Scratch, starter project: even and odd numbers
-- The solution. Try the project yourself first.

def IsEven (n : Nat) : Prop := ∃ k, n = 2 * k
def IsOdd (n : Nat) : Prop := ∃ k, n = 2 * k + 1

theorem ten_even : IsEven 10 := by
  exact ⟨5, rfl⟩

theorem even_add_even (m n : Nat) (hm : IsEven m) (hn : IsEven n) :
    IsEven (m + n) := by
  obtain ⟨a, ha⟩ := hm
  obtain ⟨b, hb⟩ := hn
  exact ⟨a + b, by omega⟩

theorem odd_add_odd (m n : Nat) (hm : IsOdd m) (hn : IsOdd n) :
    IsEven (m + n) := by
  obtain ⟨a, ha⟩ := hm
  obtain ⟨b, hb⟩ := hn
  exact ⟨a + b + 1, by omega⟩

theorem even_or_odd (n : Nat) : IsEven n ∨ IsOdd n := by
  by_cases h : n % 2 = 0
  · left
    exact ⟨n / 2, by omega⟩
  · right
    exact ⟨n / 2, by omega⟩

theorem not_even_and_odd (n : Nat) : ¬(IsEven n ∧ IsOdd n) := by
  intro ⟨⟨a, ha⟩, ⟨b, hb⟩⟩
  omega

-- Stretch goal.
theorem mul_succ_even (n : Nat) : IsEven (n * (n + 1)) := by
  rcases even_or_odd n with ⟨k, hk⟩ | ⟨k, hk⟩
  · exact ⟨k * (n + 1), by rw [hk, Nat.mul_assoc]⟩
  · refine ⟨n * (k + 1), ?_⟩
    rw [show n + 1 = 2 * (k + 1) by omega, Nat.mul_left_comm]

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

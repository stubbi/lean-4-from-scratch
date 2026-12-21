-- Example: the coin project from the video, with all three checks passing.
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

#print axioms pay
#print axioms seven

-- Practice. pay_from_8 assumed n < 8 as well, so it said nothing.
theorem pay_from_8 (n : Nat) (h : n ≥ 8) :
    ∃ x y, 3 * x + 5 * y = n := by
  exact pay n h
-- With integers, 7 = 3 * (-1) + 5 * 2, so seven_int was false.
-- x and y must be natural numbers, as in seven above.
theorem seven_nat : ¬∃ x y : Nat, 3 * x + 5 * y = 7 := by
  intro ⟨x, y, hxy⟩
  omega

-- Challenge: #eval coins 2 1 gave 11, the amount. The count is x + y.
def coins (x y : Nat) : Nat := x + y
example : coins 2 1 = 3 := by
  rfl

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

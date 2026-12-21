-- Lean 4 from Scratch, episode C.3: Working with an AI on your
-- project
-- Your turn: Check each answer against its task line, and #check
-- every name it uses. Then repair it.
-- Keep only what Lean accepts and you understand.
-- You're done when each theorem proves its task, with nothing red or
-- orange. The challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

-- Example answers, written for this course in the style of an AI.

-- Task: if you can pay n, you can pay n + 2 * p.
theorem add_two_p (p q n : Nat)
    (h : ∃ x y, p * x + q * y = n) :
    ∃ x y, p * x + q * y = n + 2 * p := by
  obtain ⟨x, y, hxy⟩ := h
  have h2 : p * (x + 2) = p * x + p * 2 := by
    exact Nat.mul_add_two p x
  exact ⟨x + 2, y, by omega⟩

-- Practice (★★)
-- Task: 10 cents can be paid with 3 and 5 cent coins.
theorem ten : ∃ x y, 3 * x + 5 * y = 10 :=
begin
  existsi [0, 2],
  refl,
end

-- Task: if you can pay n, you can pay n + 5.
theorem add_five (n : Nat)
    (h : ∃ x y, 3 * x + 5 * y = n) :
    ∃ x y, 3 * x + 5 * y = n + 3 := by
  obtain ⟨x, y, hxy⟩ := h
  exact ⟨x + 1, y, by omega⟩

-- Challenge (optional, ★★★)
-- Task: if you can pay n, you can pay n + k * p.
theorem add_k_p (p q n k : Nat)
    (h : ∃ x y, p * x + q * y = n) :
    ∃ x y, p * x + q * y = n + k * p := by
  obtain ⟨x, y, hxy⟩ := h
  have hk : p * (x + k) = p * x + k * p := by
    exact Nat.mul_add_comm p x k
  exact ⟨x + k, y, by omega⟩
























-- Hint: Lean 3 code and invented names turn red, and a changed
-- statement doesn't, so read each statement against its task.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

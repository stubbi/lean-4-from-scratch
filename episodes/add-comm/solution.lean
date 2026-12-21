-- The second rule of addition. rfl proves it, because Lean computes it.
theorem add_succ_ex (m n : Nat) : m + (n + 1) = m + n + 1 := by
  rfl

theorem add_assoc_ex (x y z : Nat) :
    x + y + z = x + (y + z) := by
  induction z with
  | zero => rfl
  | succ k ih =>
    rw [add_succ_ex, ih]
    rfl

-- Practice (★★): use add_assoc_ex by its name.
theorem one_more (x y : Nat) : x + y + 1 = x + (y + 1) := by
  exact add_assoc_ex x y 1

theorem back_again (x y z : Nat) :
    x + (y + z) = x + y + z := by
  rw [add_assoc_ex]

-- Challenge (optional): add_assoc_ex and Nat.add_comm.
theorem swap_right (x y : Nat) : x + y + x = x + x + y := by
  rw [add_assoc_ex]
  rw [Nat.add_comm y x]
  rw [← add_assoc_ex]

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

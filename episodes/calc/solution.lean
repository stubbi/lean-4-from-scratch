theorem swap_last (x y z : Nat) :
    x + y + z = x + z + y := by
  calc x + y + z
      = x + (y + z) := by rw [Nat.add_assoc]
    _ = x + (z + y) := by rw [Nat.add_comm y z]
    _ = x + z + y   := by rw [← Nat.add_assoc]

-- Practice (★★)
theorem zero_first (x y : Nat) : 0 + x + y = y + x := by
  calc 0 + x + y
      = x + y := by rw [Nat.zero_add]
    _ = y + x := by rw [Nat.add_comm]

theorem left_swap (x y z : Nat) :
    x + (y + z) = y + (x + z) := by
  calc x + (y + z)
      = x + y + z   := by rw [← Nat.add_assoc]
    _ = y + x + z   := by rw [Nat.add_comm x y]
    _ = y + (x + z) := by rw [Nat.add_assoc]

-- Challenge (optional)
theorem middle_swap (x y z w : Nat) :
    x + y + (z + w) = x + z + (y + w) := by
  calc x + y + (z + w)
      = x + (y + (z + w)) := by rw [Nat.add_assoc]
    _ = x + (y + z + w)   := by rw [← Nat.add_assoc y z w]
    _ = x + (z + y + w)   := by rw [Nat.add_comm y z]
    _ = x + (z + (y + w)) := by rw [Nat.add_assoc z y w]
    _ = x + z + (y + w)   := by rw [← Nat.add_assoc]

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

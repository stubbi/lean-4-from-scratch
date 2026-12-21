-- Lean 4 from Scratch: solutions to the practice set for module 1

-- 1. (0.1) 7 - 9 is 0 for natural numbers, so the left side is 0 + 2.
example : 7 - 9 + 2 = 2 := by
  rfl

-- 2. (1.1)
example (x y z : Nat) (h1 : x = y) (h2 : z = y) : x + 1 = z + 1 := by
  rw [h1]
  rw [← h2]

-- 3. (0.2) The error was "unexpected identifier; expected '['".
example (x y : Nat) (h : x = y) : x + 2 = y + 2 := by
  rw [h]

-- 4. (1.2)
theorem three_add (n : Nat) : 3 + n = n + 3 := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [← Nat.add_assoc]
    rw [ih]

-- 5. (0.3) Only n = 2 gives n * 3 = 6.
example (n : Nat) (h : n = 2) : n * 3 = 6 := by
  rw [h]

-- 6. (1.3) x + y = y + x + 0 computes to x + y = y + x.
example (x y : Nat) : x + y = y + x + 0 := by
  exact Nat.add_comm x y

-- 7. (1.5)
example (n : Nat) (h : n + 5 = 12) : n * 2 = 14 := by
  omega

-- 8. (0.1) 9 / 2 is 4, and 4 + 4 is 8.
example : 9 / 2 + 9 / 2 = 8 := by
  rfl

-- 9. (1.4)
theorem rotate (x y z : Nat) : x + y + z = y + (z + x) := by
  calc x + y + z
      = y + x + z   := by rw [Nat.add_comm x y]
    _ = y + (x + z) := by rw [Nat.add_assoc]
    _ = y + (z + x) := by rw [Nat.add_comm x z]

-- 10. (0.3) 2 * 2 * 2 is 8.
example : 2 ^ 3 = 8 := by
  rfl

-- 11. (1.5)
example : 3 ^ 5 = 243 := by
  decide

-- 12. (1.3 and 1.1) After the swap, both sides compute to n + 2, so rw closes the goal.
example (n : Nat) : 1 + n + 1 = n + 2 := by
  rw [Nat.add_comm 1 n]

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

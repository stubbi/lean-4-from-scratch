structure Rect where
  width : Nat
  height : Nat

def Rect.turn : Rect → Rect
  | ⟨w, h⟩ => ⟨h, w⟩

def Rect.perimeter (r : Rect) : Nat :=
  2 * (r.width + r.height)

theorem perimeter_turn (r : Rect) :
    r.turn.perimeter = r.perimeter := by
  show 2 * (r.height + r.width) = 2 * (r.width + r.height)
  omega

-- Practice
theorem turn_width (r : Rect) : r.turn.width = r.height := by
  rfl

def Rect.double (r : Rect) : Rect := ⟨2 * r.width, 2 * r.height⟩

theorem perimeter_double (r : Rect) :
    r.double.perimeter = 2 * r.perimeter := by
  show 2 * (2 * r.width + 2 * r.height) = 2 * (2 * (r.width + r.height))
  omega

-- Challenge: Nat.mul_mul_mul_comm regroups a * b * (c * d)
-- as a * c * (b * d), and 2 * 2 computes to 4.
def Rect.area (r : Rect) : Nat := r.width * r.height

theorem area_double (r : Rect) : r.double.area = 4 * r.area := by
  show 2 * r.width * (2 * r.height) = 4 * (r.width * r.height)
  rw [Nat.mul_mul_mul_comm]

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

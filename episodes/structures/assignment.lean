-- Lean 4 from Scratch, episode P.3: Structures and pattern matching
-- Your turn: Prove that turning a rectangle keeps its perimeter. Then
-- do the practice below it.
-- You're done when nothing above the challenge is red or orange. The
-- challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

structure Rect where
  width : Nat
  height : Nat

def Rect.turn : Rect → Rect
  | ⟨w, h⟩ => ⟨h, w⟩

def Rect.perimeter (r : Rect) : Nat :=
  2 * (r.width + r.height)

theorem perimeter_turn (r : Rect) :
    r.turn.perimeter = r.perimeter := by
  sorry

-- Practice (★★)
-- Turning makes the old height the new width.
theorem turn_width (r : Rect) : r.turn.width = r.height := by
  sorry

-- Doubling both sides doubles the perimeter.
def Rect.double (r : Rect) : Rect := ⟨2 * r.width, 2 * r.height⟩

theorem perimeter_double (r : Rect) :
    r.double.perimeter = 2 * r.perimeter := by
  sorry

-- Challenge (optional)
-- Doubling both sides makes the area four times as big. omega treats
-- a product of two unknowns as one unknown number, so find a lemma.
def Rect.area (r : Rect) : Nat := r.width * r.height

theorem area_double (r : Rect) : r.double.area = 4 * r.area := by
  sorry
























-- Hint: with show, write out what each side computes to, in r.width
-- and r.height, then omega. For the challenge, Loogle or exact? can
-- find Nat.mul_mul_mul_comm.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

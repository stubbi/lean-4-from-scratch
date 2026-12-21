-- One repair for each; other repairs can work too.
example (x y : Nat) (hxy : x = y) :
    x + 1 = y + 1 := by
  rw [hxy]

example (x y : Nat) (h : y = x) : x = y := by
  rw [h]

example (p q : Prop) (hp : p) (hq : q) :
    q ∧ p := by
  constructor
  exact hq
  exact hp

example (x y z : Nat) (h1 : x = y) (h2 : y = z) :
    x = z := by
  rw [h1]
  rw [h2]

example (n : Nat) : n + 0 = n := by
  rfl

-- Practice
-- Unknown constant: the name is Nat.add_comm, with two m's.
example (a b : Nat) : a + b = b + a := by
  exact Nat.add_comm a b

-- Lean 4 writes by, not begin and end, puts the fact
-- in square brackets, and needs no comma.
example (x y : Nat) (h : x = y) : y = x := by
  rw [h]

-- Challenge: the comma ends the proof early. Lean says so, and
-- then the second goal is left unsolved. Delete the comma.
example (p q : Prop) (hp : p) (hq : q) : p ∧ q := by
  constructor
  exact hp
  exact hq

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

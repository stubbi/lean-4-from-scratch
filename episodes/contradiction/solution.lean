theorem de_morgan_1 (P Q : Prop) (h : ¬(P ∨ Q)) :
    ¬P ∧ ¬Q := by
  constructor
  intro hp
  apply h
  left
  exact hp
  intro hq
  apply h
  right
  exact hq

theorem de_morgan_2 (P Q : Prop) (h : ¬P ∧ ¬Q) :
    ¬(P ∨ Q) := by
  intro hpq
  rcases h with ⟨hnp, hnq⟩
  rcases hpq with hp | hq
  exact hnp hp
  exact hnq hq

-- Practice
theorem two_two_five (P : Prop) (hp : P) (hnp : ¬P) :
    2 + 2 = 5 := by
  exfalso
  exact hnp hp

theorem contrapositive (P Q : Prop) (h : ¬Q → ¬P) :
    P → Q := by
  intro hp
  apply Classical.byContradiction
  intro hnq
  exact h hnq hp

-- Challenge
theorem de_morgan_3 (P Q : Prop) (h : ¬(P ∧ Q)) :
    ¬P ∨ ¬Q := by
  apply Classical.byContradiction
  intro h1
  apply h
  constructor
  apply Classical.byContradiction
  intro hnp
  apply h1
  left
  exact hnp
  apply Classical.byContradiction
  intro hnq
  apply h1
  right
  exact hnq

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

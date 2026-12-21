theorem modus_ponens (P Q : Prop) :
    (P → Q) → P → Q := by
  intro hpq hp
  apply hpq
  exact hp

theorem if_self (P : Prop) : P → P := by
  intro hp
  exact hp

theorem if_known (P Q : Prop) (hq : Q) : P → Q := by
  intro hp
  exact hq

theorem chain (P Q R : Prop) (hpq : P → Q) (hqr : Q → R)
    (hp : P) : R := by
  apply hqr
  apply hpq
  exact hp

-- Practice
theorem lt_chain (n : Nat) (h1 : n < 3 → n < 10)
    (h2 : n < 10 → n < 100) (h : n < 3) : n < 100 := by
  apply h2
  apply h1
  exact h

theorem two_ifs (P Q R : Prop) (h : P → Q → R) (hp : P)
    (hq : Q) : R := by
  apply h
  exact hp
  exact hq

-- Challenge
theorem swap_ifs (P Q R : Prop) :
    (P → Q → R) → Q → P → R := by
  intro h hq hp
  apply h
  exact hp
  exact hq

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

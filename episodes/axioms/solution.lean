-- t1: 't1' depends on axioms: [propext, Classical.choice, Quot.sound]. Standard axioms only: proven.
-- t2: 't2' depends on axioms: [lt_succ']. It rests on an axiom someone added: not proven.
-- t3: 't3' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]. The sorry sits in helper: not proven.

-- Practice: no added axiom, no sorry.
theorem t2_fixed (n : Nat) : n < n + 1 := by
  omega

theorem helper_fixed (n : Nat) : n + 0 = n := by
  rfl

#print axioms t2_fixed
#print axioms helper_fixed

-- Challenge: the sorry is in the definition of bound, and t4 uses bound.
-- #print axioms follows every name a proof uses. With a real value, it's gone.
def bound : Nat := 10
theorem t4 : bound < bound + 1 := by
  omega

#print axioms t4

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

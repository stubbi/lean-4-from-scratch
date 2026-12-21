-- A fails at step 2, the definitions: rev returns the list unchanged.
--   #eval rev [1, 2, 3] gives [1, 2, 3]. Fixed: rev really reverses.
def rev (xs : List Nat) : List Nat := xs.reverse
theorem rev_length (xs : List Nat) :
    (rev xs).length = xs.length := by simp [rev]
-- B fails at step 3, #print axioms: it lists mul_two', an added axiom.
--   Fixed: a real proof.
theorem times_two (n : Nat) : n * 2 = n + n := by omega
#print axioms rev_length   -- 'rev_length' depends on axioms: [propext]
#print axioms times_two    -- 'times_two' depends on axioms: [propext, Classical.choice, Quot.sound]

-- Practice
-- C fails at step 1, the statement: it assumes n > 3, not n > 2.
theorem above_two (n : Nat) (h : n > 2) : n ≥ 3 := by
  omega
-- D fails at step 4, look for sorry: two_mul' ends in sorry, and
--   #print axioms double_eq shows sorryAx. Fixed: prove two_mul'.
theorem two_mul' (n : Nat) : 2 * n = n + n := by
  omega
theorem double_eq (n : Nat) : n + n = 2 * n := by
  rw [two_mul']

-- Challenge: with A fixed, Comparator reports success.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

-- e1: real. Standard axioms, and its assumption can hold (n = 6).
-- e2: trap (native_decide): #print axioms shows an extra axiom.
--     Look for the set_option line too.
-- e3: trap (assumptions that can never hold): no n is below 4 and above 9.
-- e4: trap (a definition that's always true): Small n holds for every n.
-- e5: real. Standard axioms only.
theorem e1 (n : Nat) (h : n > 5) : n ≠ 3 := by omega
theorem e3 (n : Nat) (h1 : n < 4) (h2 : n > 9) :
    n = 7 := by omega
def Small (n : Nat) := n < 10 ∨ n ≥ 10
theorem e4 : Small 1000 := by simp [Small]
theorem e5 (m n : Nat) : m + n = n + m := by omega

-- Practice: Lean proves False from e3's assumptions,
-- and Small from nothing at all.
example (n : Nat) (h1 : n < 4) (h2 : n > 9) : False := by
  omega

example (n : Nat) : Small n := by
  unfold Small
  omega

-- Challenge: decide computes it with the kernel alone.
theorem e2_fixed : 2 ^ 32 = 4294967296 := by
  decide

#print axioms e2_fixed

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

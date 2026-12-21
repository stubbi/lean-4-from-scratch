-- Lean 4 from Scratch, episode 4.3: Traps that look like proofs
-- Your turn: Sort the five proofs below into real ones and traps, and
-- name each trap.
-- You're done when each theorem has a comment that says real or trap,
-- and which trap, and the two practice proofs have no sorry. The
-- challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

theorem e1 (n : Nat) (h : n > 5) : n ≠ 3 := by omega
set_option trustEvalAsAxioms true in
theorem e2 : 2 ^ 32 = 4294967296 := by native_decide
theorem e3 (n : Nat) (h1 : n < 4) (h2 : n > 9) :
    n = 7 := by omega
def Small (n : Nat) := n < 10 ∨ n ≥ 10
theorem e4 : Small 1000 := by simp [Small]
theorem e5 (m n : Nat) : m + n = n + m := by omega

-- Practice (★★)
-- Show that e3's assumptions can never hold: prove False.
example (n : Nat) (h1 : n < 4) (h2 : n > 9) : False := by
  sorry

-- Show that Small says nothing: it holds for every n.
example (n : Nat) : Small n := by
  sorry

-- Challenge (optional, ★★★): prove e2's statement with decide,
-- then check with #print axioms that it needs no extra axiom.
theorem e2_fixed : 2 ^ 32 = 4294967296 := by
  sorry
























-- Hint: run the #print axioms command on each; for the assumptions,
-- try to prove False; read every definition.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

-- Lean 4 from Scratch, episode 2.5: Splitting into cases: by_cases
-- Your turn: Prove both theorems by cases: n is at most myMax m n,
-- and myMin m n is at most n.
-- Split with by_cases in every proof, as in the video.
-- You're done when nothing above the challenge is red or orange. The
-- challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

def myMax (m n : Nat) : Nat :=
  if m ≤ n then n else m

theorem le_myMax_right (m n : Nat) :
    n ≤ myMax m n := by
  sorry

def myMin (m n : Nat) : Nat :=
  if m ≤ n then m else n

theorem myMin_le_right (m n : Nat) :
    myMin m n ≤ n := by
  sorry

-- Practice (★★)
theorem not_or_of (P Q : Prop) (h : P → Q) : ¬P ∨ Q := by
  sorry

def cap (n : Nat) : Nat :=
  if n ≤ 10 then n else 10

theorem cap_le (n : Nat) : cap n ≤ 10 := by
  sorry

-- Challenge (optional)
theorem myMax_comm (m n : Nat) : myMax m n = myMax n m := by
  sorry
























-- Hint: unfold the definition, then by_cases on the if's condition.
-- In each case, rewrite the if away with ite_eq_left h or
-- ite_eq_right h, then finish with a fact you have.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

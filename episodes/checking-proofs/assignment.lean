-- Lean 4 from Scratch, episode 4.4: Checking a proof you didn't write
-- Your turn: Run the five-step routine on proofs A and B. Write down
-- which step fails and why, then fix each one so it proves its task.
-- You're done when each of A to D has a comment that names the step
-- that fails and why, and its fixed version passes all five steps.
-- The challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

-- A. Task: reversing a list keeps its length.
def rev (xs : List Nat) : List Nat := xs
theorem rev_length (xs : List Nat) :
    (rev xs).length = xs.length := by rfl
-- B. Task: n * 2 = n + n, for every n.
axiom mul_two' (n : Nat) : n * 2 = n + n
theorem times_two (n : Nat) : n * 2 = n + n := by
  rw [mul_two']

-- Practice (★★)
-- C. Task: every number above 2 is at least 3.
theorem above_two (n : Nat) (h : n > 3) : n ≥ 3 := by
  omega
-- D. Task: n + n = 2 * n, for every n.
theorem two_mul' (n : Nat) : 2 * n = n + n := by sorry
theorem double_eq (n : Nat) : n + n = 2 * n := by
  rw [two_mul']

-- Challenge (optional, ★★★): step five with Comparator. Fix A,
-- click "Can I Trust This Proof?", paste these three lines as
-- the Challenge, then press Run Verification.
--   def rev (xs : List Nat) : List Nat := xs.reverse
--   theorem rev_length (xs : List Nat) :
--       (rev xs).length = xs.length := by sorry
























-- Hint: run all five steps on both, in order, and test every
-- definition on a small example.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

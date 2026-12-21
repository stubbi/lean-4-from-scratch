-- Lean 4 from Scratch, episode 5.3: Proving facts about your own code
-- Your turn: Prove len_append: len (xs ++ ys) = len xs + len ys, for
-- every pair of lists xs and ys. Then do the practice below it.
-- You're done when nothing above the challenge is red or orange. The
-- challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

import Mathlib

def len : List ℕ → ℕ
  | [] => 0
  | _ :: xs => len xs + 1

theorem len_append (xs ys : List ℕ) :
    len (xs ++ ys) = len xs + len ys := by
  sorry

-- Practice (★★)
def double : List ℕ → List ℕ
  | [] => []
  | x :: xs => 2 * x :: double xs

-- double keeps the length.
theorem len_double (xs : List ℕ) : len (double xs) = len xs := by
  sorry
-- One more element at the end. Use len_append.
theorem len_snoc (xs : List ℕ) (x : ℕ) : len (xs ++ [x]) = len xs + 1 := by
  sorry

-- Challenge (optional): reverse a list, and prove it keeps the length.
def rev : List ℕ → List ℕ
  | [] => []
  | x :: xs => rev xs ++ [x]

theorem len_rev (xs : List ℕ) : len (rev xs) = len xs := by
  sorry
























-- Hint: the same plan as in the video: induction on xs, then simp
-- with the definition of len, and with ih in the step case. If
-- arithmetic is left, omega may help.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

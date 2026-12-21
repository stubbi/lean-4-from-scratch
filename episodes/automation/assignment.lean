-- Lean 4 from Scratch, episode M.7: Automation: grind, simp?, try?
-- Your turn: Prove the same statement twice: by_hand with rw, and
-- by_machine with automation such as `grind`, `simp?` or `try?`.
-- Under each proof, say in a comment what it relies on. Then do the
-- practice: let `simp?` or `try?` find each proof, and keep what it
-- suggests.
-- You're done when nothing in the file is red or orange and by_hand
-- and by_machine each have their comment. The challenge is optional:
-- its sorry may stay.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

import Mathlib

theorem by_hand (xs ys : List ℕ) :
    (xs ++ ys).length = ys.length + xs.length := by
  sorry

theorem by_machine (xs ys : List ℕ) :
    (xs ++ ys).length = ys.length + xs.length := by
  sorry

-- Practice (★★)
theorem nil_first (xs : List ℕ) : ([] ++ xs).length = xs.length := by
  sorry

theorem five (x : ℕ) (h : x + 3 = 8) : x = 5 := by
  sorry

-- Challenge (optional): this statement is false. Find out why, then
-- fix the statement and prove it. xs.reverse is xs backwards.
theorem rev (xs ys : List ℕ) :
    (xs ++ ys).reverse = xs.reverse ++ ys.reverse := by
  sorry
























-- Hint: by hand, rewrite with List.length_append, then with
-- Nat.add_comm; by machine, ask simp? or try?, then judge what it
-- hands you; for the challenge, evaluate both sides on two short
-- lists.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

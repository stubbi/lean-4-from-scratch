-- Lean 4 from Scratch, episode M.8: Contributing to Mathlib
-- Your turn: Guess name_me's Mathlib name, and prove it in one line:
-- exact, that name, hx and hy. Then review the pull request in the
-- file: write in comments what breaks Mathlib's rules, and fix it.
-- Last, the practice: two more names to guess.
-- Keep the name name_me: Mathlib already has this lemma, so Lean
-- would refuse a second one with its name. Guess before you look:
-- exact? and positivity would skip the practice. Write the review
-- comments yourself, without an AI tool, as Mathlib asks of every
-- review.
-- You're done when nothing in the file is red or orange and your
-- review comments say what you changed and why. The challenge is
-- optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

import Mathlib

theorem name_me (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ x * y := by
  sorry

-- A pull request to review. Lean accepts it, but it breaks three of
-- Mathlib's rules. Write them down as comments, then fix them.
theorem SquaresPlusTwo (x y:ℝ):0<x^2+y^2+2
  := by
  positivity

-- Practice (★★): guess each name, then prove it with exact.
example (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) : 0 ≤ x + y := by
  sorry

example (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) : 0 ≤ x / y := by
  sorry

-- Challenge (optional, ★★★): this name is an if and only if, so it
-- needs .2 at the end, the way M.4 used .1.
example (x y : ℝ) (h : x ≤ y) : 0 ≤ y - x := by
  sorry
























-- Hint: zero at most a product: the words are nonneg and mul; for the
-- review, check the name, the spaces and where by goes.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

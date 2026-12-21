-- Lean 4 from Scratch, episode P.6: From tests to theorems
-- Your turn: Solve three Exercism tasks: Leap, Reverse List and
-- Hamming. Write each def (in rev and hamming, delete := sorry and
-- write one line per shape), then prove the theorem below it. Then do
-- the practice.
-- You're done when nothing above the challenge is red or orange, and
-- the practice has its two theorems. The challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

-- Leap: divisible by 4, except century years, unless divisible by 400.
-- On Bool: == is equal, != not equal, && and, || or.
def isLeap (y : Nat) : Bool := sorry
theorem leap_of_400 (y : Nat) (h : y % 400 = 0) :
    isLeap y = true := by sorry

-- Reverse List: your own reverse agrees with List.reverse.
def rev : List Nat → List Nat := sorry
theorem rev_eq (xs : List Nat) :
    rev xs = xs.reverse := by sorry

-- Hamming: count the positions where two lists differ.
-- A def can match two lists: | x :: xs, y :: ys => ...
def hamming : List Nat → List Nat → Nat := sorry
theorem hamming_self (xs : List Nat) :
    hamming xs xs = 0 := by sorry

-- Practice (★★): write the theorem behind each pair of tests.
-- isLeap 2023 = false, and isLeap 1999 = false
-- hamming [1, 2] [] = 0, and hamming [5] [] = 0

-- Challenge (optional)
theorem hamming_comm (xs ys : List Nat) :
    hamming xs ys = hamming ys xs := by sorry
























-- Hint: Leap: get y % 4 = 0 from h with omega, then simp [isLeap, h,
-- h4]. Reverse List and Hamming: induction on the list, then simp
-- with the definition and ih. For hamming_comm, induction xs
-- generalizing ys.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

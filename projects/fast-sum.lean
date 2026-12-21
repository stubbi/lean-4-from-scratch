-- Lean 4 from Scratch, starter project: a faster sum, proved the same
-- A program project. Size: medium, four to six evenings.
-- Skills: def on lists, induction on lists, rw with your own
-- definitions, omega (episodes 1.1, 5.3, C.2), and one new idea,
-- generalizing, explained in the hints.
-- Your turn: addUp from episode 5.3 adds up a list from the back. A
-- faster version keeps a running total as it goes. Test both, then
-- prove that they always agree.
-- You're done when nothing is red or orange and the three checks of
-- episode C.4 pass. The stretch goal at the end is optional.
-- Keep your work: the playground keeps this file only in its link.
-- Copy the link, or use Save in the menu, every time you stop.
-- If you get stuck, there are hints at the bottom of this file, and
-- the solution is linked below episode C.1.

-- addUp, as in episode 5.3.
def addUp : List Nat → Nat
  | [] => 0
  | x :: xs => x + addUp xs

-- The faster version: acc is the total so far.
def addUpAcc : List Nat → Nat → Nat
  | [], acc => acc
  | x :: xs, acc => addUpAcc xs (acc + x)

def fastAddUp (xs : List Nat) : Nat := addUpAcc xs 0

-- Tests, written as theorems.
example : addUp [3, 1, 4] = 8 := by
  sorry

example : fastAddUp [3, 1, 4] = 8 := by
  sorry

-- 1. The key fact: with a total acc so far, addUpAcc gives acc plus
-- the sum of the rest.
theorem addUpAcc_eq (xs : List Nat) (acc : Nat) :
    addUpAcc xs acc = acc + addUp xs := by
  sorry

-- 2. So the fast version always agrees with addUp.
theorem fastAddUp_eq (xs : List Nat) : fastAddUp xs = addUp xs := by
  sorry

-- Stretch goal (optional): do the same for length. Write lenAcc with a
-- running count, and prove lenAcc xs 0 = xs.length.
























-- Hint for the tests: rfl. Lean can compute both sides.
-- Hint for 1: acc changes in the step (acc + x), so the induction must
-- work for every acc. Write induction xs generalizing acc with ...
-- In the step, rw [addUpAcc, addUp, ih] unfolds both sides and uses ih
-- for acc + x. omega does the rest.
-- Hint for 2: unfold fastAddUp, then rw [addUpAcc_eq]. What's left is
-- 0 + addUp xs = addUp xs, for omega.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

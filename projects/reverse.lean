-- Lean 4 from Scratch, starter project: your own reverse
-- A program project. Size: medium, four to six evenings.
-- Skills: def on lists, induction on lists, simp with your own
-- definitions (episodes 1.2, 5.3, C.2). The stretch goal needs one new
-- idea, generalizing, explained in the hints.
-- Your turn: rev below reverses a list. Test it, then prove three
-- things it should do, for every list.
-- You're done when nothing is red or orange and the three checks of
-- episode C.4 pass. The stretch goal at the end is optional.
-- Keep your work: the playground keeps this file only in its link.
-- Copy the link, or use Save in the menu, every time you stop.
-- If you get stuck, there are hints at the bottom of this file, and
-- the solution is linked below episode C.1.

-- The empty list reversed is empty. For x in front of xs: reverse xs,
-- then put x at the end.
def rev : List Nat → List Nat
  | [] => []
  | x :: xs => rev xs ++ [x]

-- A test, written as a theorem.
example : rev [1, 2, 3] = [3, 2, 1] := by
  sorry

-- 1. Reversing keeps the length.
theorem length_rev (xs : List Nat) : (rev xs).length = xs.length := by
  sorry

-- 2. Reversing a joined list reverses the order of the parts.
theorem rev_append (xs ys : List Nat) :
    rev (xs ++ ys) = rev ys ++ rev xs := by
  sorry

-- 3. Reversing twice gives the list back.
theorem rev_rev (xs : List Nat) : rev (rev xs) = xs := by
  sorry

-- Stretch goal (optional): rev joins lists again and again, which is
-- slow for long lists. revAcc carries the reversed part as it goes.
-- Prove that it gives the same answer.
def revAcc : List Nat → List Nat → List Nat
  | [], acc => acc
  | x :: xs, acc => revAcc xs (x :: acc)

theorem revAcc_eq (xs acc : List Nat) : revAcc xs acc = rev xs ++ acc := by
  sorry
























-- Hint for the test: rfl. Lean can compute both sides.
-- Hint for 1: induction xs, then simp [rev, ih] in the step.
-- Hint for 2: induction on xs, the first list, because ++ looks at the
-- first list (episode 5.3). simp [rev, ih] knows that ++ can be
-- regrouped.
-- Hint for 3: induction xs. In the step, simp needs rev_append too:
-- simp [rev, rev_append, ih].
-- Hint for the stretch: acc changes in the step, so the induction must
-- work for every acc. Write induction xs generalizing acc with ...
-- Then simp [revAcc, rev, ih].

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

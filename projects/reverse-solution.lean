-- Lean 4 from Scratch, starter project: your own reverse
-- The solution. Try the project yourself first.

def rev : List Nat → List Nat
  | [] => []
  | x :: xs => rev xs ++ [x]

example : rev [1, 2, 3] = [3, 2, 1] := by
  rfl

theorem length_rev (xs : List Nat) : (rev xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [rev, ih]

theorem rev_append (xs ys : List Nat) :
    rev (xs ++ ys) = rev ys ++ rev xs := by
  induction xs with
  | nil => simp [rev]
  | cons x xs ih => simp [rev, ih]

theorem rev_rev (xs : List Nat) : rev (rev xs) = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [rev, rev_append, ih]

-- Stretch goal.
def revAcc : List Nat → List Nat → List Nat
  | [], acc => acc
  | x :: xs, acc => revAcc xs (x :: acc)

theorem revAcc_eq (xs acc : List Nat) : revAcc xs acc = rev xs ++ acc := by
  induction xs generalizing acc with
  | nil => simp [revAcc, rev]
  | cons x xs ih => simp [revAcc, rev, ih]

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

-- Lean 4 from Scratch, starter project: a faster sum, proved the same
-- The solution. Try the project yourself first.

def addUp : List Nat → Nat
  | [] => 0
  | x :: xs => x + addUp xs

def addUpAcc : List Nat → Nat → Nat
  | [], acc => acc
  | x :: xs, acc => addUpAcc xs (acc + x)

def fastAddUp (xs : List Nat) : Nat := addUpAcc xs 0

example : addUp [3, 1, 4] = 8 := by
  rfl

example : fastAddUp [3, 1, 4] = 8 := by
  rfl

theorem addUpAcc_eq (xs : List Nat) (acc : Nat) :
    addUpAcc xs acc = acc + addUp xs := by
  induction xs generalizing acc with
  | nil => rfl
  | cons x xs ih =>
    rw [addUpAcc, addUp, ih]
    omega

theorem fastAddUp_eq (xs : List Nat) : fastAddUp xs = addUp xs := by
  unfold fastAddUp
  rw [addUpAcc_eq]
  omega

-- Stretch goal.
def lenAcc : List Nat → Nat → Nat
  | [], acc => acc
  | _ :: xs, acc => lenAcc xs (acc + 1)

theorem lenAcc_eq (xs : List Nat) (acc : Nat) :
    lenAcc xs acc = acc + xs.length := by
  induction xs generalizing acc with
  | nil => rfl
  | cons x xs ih =>
    rw [lenAcc, List.length_cons, ih]
    omega

theorem lenAcc_zero (xs : List Nat) : lenAcc xs 0 = xs.length := by
  rw [lenAcc_eq]
  omega

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

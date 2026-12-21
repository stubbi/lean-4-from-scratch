def isLeap (y : Nat) : Bool :=
  y % 4 == 0 && (y % 100 != 0 || y % 400 == 0)

example : isLeap 2000 = true := by decide
example : isLeap 1900 = false := by decide

theorem leap_of_400 (y : Nat) (h : y % 400 = 0) :
    isLeap y = true := by
  have h4 : y % 4 = 0 := by omega
  simp [isLeap, h, h4]

def rev : List Nat → List Nat
  | [] => []
  | x :: xs => rev xs ++ [x]

example : rev [1, 2, 3] = [3, 2, 1] := by decide

theorem rev_eq (xs : List Nat) :
    rev xs = xs.reverse := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [rev, ih]

def hamming : List Nat → List Nat → Nat
  | x :: xs, y :: ys => (if x = y then 0 else 1) + hamming xs ys
  | _, _ => 0

example : hamming [1, 2, 3] [1, 5, 3] = 1 := by decide

theorem hamming_self (xs : List Nat) :
    hamming xs xs = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [hamming, ih]

-- Practice: replace the numbers by variables. The tests become
-- conditions (y % 4 ≠ 0) or patterns (any list xs).
theorem not_leap (y : Nat) (h : y % 4 ≠ 0) :
    isLeap y = false := by
  simp [isLeap, h]

theorem hamming_nil (xs : List Nat) :
    hamming xs [] = 0 := by
  cases xs <;> rfl

-- Challenge: ys must change at every step, so generalize it.
theorem hamming_comm (xs ys : List Nat) :
    hamming xs ys = hamming ys xs := by
  induction xs generalizing ys with
  | nil => cases ys <;> rfl
  | cons x xs ih =>
    cases ys with
    | nil => rfl
    | cons y ys => simp [hamming, ih, eq_comm]

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

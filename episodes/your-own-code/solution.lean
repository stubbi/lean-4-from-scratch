import Mathlib

def len : List ℕ → ℕ
  | [] => 0
  | _ :: xs => len xs + 1

theorem len_append (xs ys : List ℕ) :
    len (xs ++ ys) = len xs + len ys := by
  induction xs with
  | nil => simp [len]
  | cons x xs ih =>
    simp [len, ih]
    omega

-- Practice
def double : List ℕ → List ℕ
  | [] => []
  | x :: xs => 2 * x :: double xs

theorem len_double (xs : List ℕ) : len (double xs) = len xs := by
  induction xs with
  | nil => simp [double, len]
  | cons x xs ih => simp [double, len, ih]

theorem len_snoc (xs : List ℕ) (x : ℕ) : len (xs ++ [x]) = len xs + 1 := by
  rw [len_append]
  simp [len]

-- Challenge
def rev : List ℕ → List ℕ
  | [] => []
  | x :: xs => rev xs ++ [x]

theorem len_rev (xs : List ℕ) : len (rev xs) = len xs := by
  induction xs with
  | nil => simp [rev, len]
  | cons x xs ih => simp [rev, len_append, len, ih]

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

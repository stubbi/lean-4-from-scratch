def ins (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys =>
    if x ≤ y then x :: y :: ys
    else y :: ins x ys

def sort : List Nat → List Nat
  | [] => []
  | x :: xs => ins x (sort xs)

theorem ins_perm (x : Nat) (ys : List Nat) :
    List.Perm (ins x ys) (x :: ys) := by
  induction ys with
  | nil => exact List.Perm.cons x List.Perm.nil
  | cons y ys ih =>
    by_cases hxy : x ≤ y
    · simp [ins, hxy]
    · simp [ins, hxy]
      exact List.Perm.trans (List.Perm.cons y ih) (List.Perm.swap x y ys)

theorem sort_perm (xs : List Nat) :
    List.Perm (sort xs) xs := by
  induction xs with
  | nil => exact List.Perm.nil
  | cons x xs ih =>
    exact List.Perm.trans (ins_perm x (sort xs)) (List.Perm.cons x ih)

-- Practice
example (x y z : Nat) : List.Perm [x, y, z] [y, x, z] := by
  exact List.Perm.swap y x [z]

theorem ins_length (x : Nat) (ys : List Nat) :
    (ins x ys).length = ys.length + 1 := by
  induction ys with
  | nil => rfl
  | cons y ys ih =>
    by_cases hxy : x ≤ y
    · simp [ins, hxy]
    · simp [ins, hxy, ih]

-- Challenge: the lemma about one step does the work.
theorem sort_length (xs : List Nat) :
    (sort xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [sort, ins_length, ih]

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

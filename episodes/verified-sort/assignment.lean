-- Lean 4 from Scratch, episode P.5: A verified sorting function
-- Your turn: Prove the permutation half of a correct sort: first that
-- ins x ys is a permutation of x :: ys, then that sort xs is a
-- permutation of xs. Then do the practice below them.
-- You're done when nothing above the challenge is red or orange. The
-- challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

def ins (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys =>
    if x ≤ y then x :: y :: ys
    else y :: ins x ys

def sort : List Nat → List Nat
  | [] => []
  | x :: xs => ins x (sort xs)

-- Rules: List.Perm.nil, List.Perm.cons x h, List.Perm.swap x y l,
-- and List.Perm.trans h₁ h₂ chains two permutations.
theorem ins_perm (x : Nat) (ys : List Nat) :
    List.Perm (ins x ys) (x :: ys) := by
  sorry

theorem sort_perm (xs : List Nat) :
    List.Perm (sort xs) xs := by
  sorry

-- Practice (★★)
example (x y z : Nat) : List.Perm [x, y, z] [y, x, z] := by
  sorry

theorem ins_length (x : Nat) (ys : List Nat) :
    (ins x ys).length = ys.length + 1 := by
  sorry

-- Challenge (optional)
theorem sort_length (xs : List Nat) :
    (sort xs).length = xs.length := by
  sorry
























-- Hint: same shape as ins_sorted: induction ys, by_cases hxy : x ≤ y,
-- simp [ins, hxy]; in the hard case, chain List.Perm.cons y ih with
-- List.Perm.swap x y ys using List.Perm.trans. ins_length has the
-- same shape.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

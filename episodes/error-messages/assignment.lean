-- Lean 4 from Scratch, episode 3.2: Reading error messages
-- Your turn: Each of the five proofs fails. Read its message first,
-- then repair the proof.
-- You're done when nothing above the challenge is red or orange. The
-- challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

example (x y : Nat) (hxy : x = y) :
    x + 1 = y + 1 := by
  rw [hx]

example (x y : Nat) (h : y = x) : x = y := by
  exact h

example (p q : Prop) (hp : p) (hq : q) :
    q ∧ p := by
  constructor
  exact hq

example (x y z : Nat) (h1 : x = y) (h2 : y = z) :
    x = z := by
  rw [h2]

example (n : Nat) : n + 0 = n := by
  rfl
  rfl

-- Practice (★★)
example (a b : Nat) : a + b = b + a := by
  exact Nat.add_com a b

-- This proof uses Lean 3's syntax. Write it in Lean 4.
example (x y : Nat) (h : x = y) : y = x :=
begin
  rw h,
end

-- Challenge (optional, ★★★): two messages, one cause.
example (p q : Prop) (hp : p) (hq : q) : p ∧ q := by
  constructor
  exact hp,
  exact hq
























-- Hint: read the first line of each message. For the failed rewrite,
-- ask which side of the equation rw looks for.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

-- Lean 4 from Scratch, episode 0.3: What Lean checks, and what it
-- doesn't
-- Your turn: Lean accepts the three theorems d, e and f. In one of
-- them, the assumption h can never hold. Find it, then check your
-- pick below.
-- Each check is one change: write an assumption in place of n = 0,
-- and omega in place of sorry.
-- You're done when your checks show no red and no orange, and you can
-- say why no number meets that assumption. The challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

theorem d (n : Nat) (h : n > 3) : n ≠ 0 := by
  omega

theorem e (n : Nat) (h : n = n + 1) : n = 5 := by
  omega

theorem f (n : Nat) (h : 2 * n = 6) : n = 3 := by
  omega

-- Check: if omega proves 0 = 1 from it, it can never hold.
example (n : Nat) (h : n = 0) : 0 = 1 := by
  sorry

-- Practice (★): which assumption here can never hold?
theorem g (n : Nat) (h : n < 0) : n = 7 := by
  omega

theorem k (n : Nat) (h : n + 2 = 5) : n = 3 := by
  omega

example (n : Nat) (h : n = 0) : 0 = 1 := by
  sorry

-- Challenge (optional, ★★): change this assumption so the
-- theorem says something real, and Lean still accepts it.
theorem e2 (n : Nat) (h : n = n + 1) : n = 5 := by
  omega
























-- Hint: for each theorem, ask which numbers n make the assumption h
-- true. If none do, that's your pick.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

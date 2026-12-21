-- Lean 4 from Scratch, episode M.2: Numbers of different types: casts
-- Your turn: Prove cast_sub_real, today's lemma in the real numbers.
-- Then do the two practice proofs, which take the arrows off. The
-- challenge asks you to prove that the two lines from the start of
-- the video are not equal in general.
-- You're done when the main task and both practice proofs have
-- nothing red or orange. The challenge is optional.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

import Mathlib

theorem cast_sub_real (m n : ℕ) (h : m ≤ n) :
    ((n - m : ℕ) : ℝ) = n - m := by
  sorry

-- Practice (★★)
example (m n : ℕ) (h : m + 1 ≤ n) : (m : ℝ) + 1 ≤ n := by
  sorry

example (n : ℕ) (h : 3 ≤ n) : ((n - 3 : ℕ) : ℝ) + 3 = n := by
  sorry

-- Challenge (optional)
theorem not_always :
    ¬ ∀ m n : ℕ, ((n - m : ℕ) : ℤ) = (n - m : ℤ) := by
  sorry
























-- Hint: For cast_sub_real, use Nat.cast_sub with h. The practice
-- proofs take the arrows off first, as in the video. For the
-- challenge, start with intro h, then try h on the two numbers from
-- the start of the video.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

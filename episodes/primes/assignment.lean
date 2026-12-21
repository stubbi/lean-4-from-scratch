-- Lean 4 from Scratch, episode M.4: Number theory: infinitely many
-- primes
-- Your turn: Fill the three sorries, to prove that there's always a
-- prime strictly bigger than n. Then prove the two practice items.
-- You're done when nothing in the file is red or orange. The
-- challenge is optional: leave its sorry if you skip it.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

import Mathlib
open Nat

theorem euclid_lt (n : ℕ) : ∃ p, n < p ∧ p.Prime := by
  have hn : 0 < n ! := factorial_pos n
  set p := minFac (n ! + 1)
  have pp : p.Prime := sorry
  refine ⟨p, ?_, pp⟩
  by_contra! h
  have h1 : p ∣ n ! := sorry
  have h2 : p ∣ n ! + 1 := minFac_dvd _
  exact sorry

-- Practice (★★)
example (p n : ℕ) (pp : p.Prime) (h1 : p ∣ 2 * n)
    (h2 : p ∣ 2 * n + 1) : False := by
  sorry

example (n : ℕ) : 3 ∣ (n + 3) ! := by
  sorry

-- Challenge (optional, ★★★): today's idea, with no skeleton.
example (n : ℕ) : n < minFac (n ! + 1) := by
  sorry
























-- Hint: follow today's proof: by_contra! now gives h : p ≤ n, so
-- dvd_factorial takes h directly; dvd_factorial needs 0 < m and m ≤
-- n, and norm_num and omega prove those.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

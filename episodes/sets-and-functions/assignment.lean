-- Lean 4 from Scratch, episode M.1: Sets and functions
-- Your turn: Prove both equalities of sets: for a surjective f, the
-- image of the preimage of t is t; for an injective f, the preimage
-- of the image of s is s. Then prove the two practice items.
-- You're done when nothing in the file is red or orange. The
-- challenge at the end is optional: its sorry may stay.
-- If you get stuck, there is a hint at the bottom of this file, and
-- the solution is linked below the video.

import Mathlib

-- Function.Surjective f: every y has an x with f x = y.
-- Function.Injective f: from f x = f y, it follows that x = y.
theorem image_preimage_of_surj (f : ℕ → ℕ)
    (hf : Function.Surjective f) (t : Set ℕ) :
    f '' (f ⁻¹' t) = t := by
  sorry

theorem preimage_image_of_inj (f : ℕ → ℕ)
    (hf : Function.Injective f) (s : Set ℕ) :
    f ⁻¹' (f '' s) = s := by
  sorry

-- Practice (★★): a bigger set has a bigger image and preimage.
example (f : ℕ → ℕ) (s t : Set ℕ) (h : s ⊆ t) :
    f '' s ⊆ f '' t := by
  sorry

example (f : ℕ → ℕ) (s t : Set ℕ) (h : s ⊆ t) :
    f ⁻¹' s ⊆ f ⁻¹' t := by
  sorry

-- Challenge (optional, ★★★): s ∩ t holds what s and t share.
example (f : ℕ → ℕ) (hf : Function.Injective f) (s t : Set ℕ) :
    f '' s ∩ f '' t ⊆ f '' (s ∩ t) := by
  sorry
























-- Hint: start both equalities with ext, then constructor for the two
-- directions; Set.mem_image and Set.mem_preimage say what membership
-- means, and hf y hands you an x with f x = y.

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

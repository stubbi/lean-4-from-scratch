import Mathlib

theorem image_preimage_of_surj (f : ℕ → ℕ)
    (hf : Function.Surjective f) (t : Set ℕ) :
    f '' (f ⁻¹' t) = t := by
  ext y
  constructor
  · intro hy
    rw [Set.mem_image] at hy
    obtain ⟨x, hx, hxy⟩ := hy
    rw [← hxy]
    exact hx
  · intro hy
    obtain ⟨x, hx⟩ := hf y
    rw [← hx] at hy
    rw [← hx]
    exact ⟨x, hy, rfl⟩

theorem preimage_image_of_inj (f : ℕ → ℕ)
    (hf : Function.Injective f) (s : Set ℕ) :
    f ⁻¹' (f '' s) = s := by
  ext x
  constructor
  · intro hx
    rw [Set.mem_preimage, Set.mem_image] at hx
    obtain ⟨y, hy, hfy⟩ := hx
    rw [← hf hfy]
    exact hy
  · intro hx
    rw [Set.mem_preimage]
    exact ⟨x, hx, rfl⟩

example (f : ℕ → ℕ) (s t : Set ℕ) (h : s ⊆ t) :
    f '' s ⊆ f '' t := by
  intro y hy
  rw [Set.mem_image] at hy
  obtain ⟨x, hx, hxy⟩ := hy
  exact ⟨x, h hx, hxy⟩

example (f : ℕ → ℕ) (s t : Set ℕ) (h : s ⊆ t) :
    f ⁻¹' s ⊆ f ⁻¹' t := by
  intro x hx
  rw [Set.mem_preimage] at hx
  rw [Set.mem_preimage]
  exact h hx

example (f : ℕ → ℕ) (hf : Function.Injective f) (s t : Set ℕ) :
    f '' s ∩ f '' t ⊆ f '' (s ∩ t) := by
  intro y hy
  obtain ⟨⟨x, hx, hxy⟩, ⟨z, hz, hzy⟩⟩ := hy
  have hxz : x = z := hf (by rw [hxy, hzy])
  rw [← hxz] at hz
  exact ⟨x, ⟨hx, hz⟩, hxy⟩

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

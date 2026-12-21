-- Lean 4 from Scratch: tactic sheet for the optional module M,
-- Mathematics with Mathlib (episodes M.1 to M.8).
-- Each entry says what it does, in the words of the episode that teaches
-- it, then shows an example that Lean accepts. Put the cursor inside an
-- example to see its goal in the infoview, then change it and see what
-- Lean says.
-- This sheet starts with import Mathlib, because some entries come from
-- Mathlib; the first check takes a few seconds.

import Mathlib

-- TACTICS

-- ext (episode M.1)
-- two sets are equal when they have the same elements
example (s t : Set ℕ) (h : ∀ x, x ∈ s ↔ x ∈ t) : s = t := by
  ext x
  exact h x

-- push_cast (episode M.2)
-- moves every cast arrow down onto the letters, where that is always safe
example (m n : ℕ) : ((m + 2 * n : ℕ) : ℝ) = m + 2 * n := by
  push_cast
  ring

-- exact_mod_cast (episode M.2)
-- takes the cast arrows off the fact and the goal, then uses exact
example (n : ℕ) (h : 3 < n) : (3 : ℝ) < n := by
  exact_mod_cast h

-- norm_cast (episode M.2)
-- takes the cast arrows off the goal, back to the natural numbers where
-- it can
example (m n : ℕ) (h : m < n) : (m : ℝ) < n := by
  norm_cast

-- linarith (episode M.3)
-- proves an inequality by adding up the facts you have, each times a
-- positive number
example (x y : ℝ) (h1 : x < y) (h2 : y < 3) : x < 3 := by
  linarith

-- positivity (episode M.3)
-- proves 0 < e, 0 ≤ e or e ≠ 0 from the shape of e
example (x : ℝ) : 0 < x ^ 2 + 1 := by
  positivity

-- nlinarith (episode M.3)
-- multiplies pairs of facts, adds the products, then runs linarith
example (x y : ℝ) : 2 * x * y ≤ x ^ 2 + y ^ 2 := by
  nlinarith [sq_nonneg (x - y)]

-- set (episode M.4)
-- gives an expression a name, and shows the name in the goal
example (n : ℕ) : 0 < Nat.factorial n + 1 := by
  set m := Nat.factorial n with hm
  omega

-- ring (episode M.5)
-- proves identities that follow from the commutative ring rules
example (a b : ℤ) : (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2 := by
  ring

-- grind (episode M.7)
-- assumes the goal is false and combines facts, equalities, arithmetic
-- and case splits until it finds a contradiction
example (a b : Nat) (h1 : a = b) (h2 : b = 3) : a + 1 = 4 := by
  grind

-- try? (episode M.7)
-- runs a batch of tactics on the goal, checks each, and lists the proofs
-- that worked
example (xs ys : List Nat) : (xs ++ ys).length = ys.length + xs.length := by
  try?   -- shows a list of proofs that work, each one checked

-- FACTS AND DEFINITIONS FROM THE LIBRARY

-- Set.mem_image (episode M.1)
-- y ∈ f '' s ↔ ∃ x ∈ s, f x = y
example (f : ℕ → ℕ) (s : Set ℕ) (y : ℕ) : y ∈ f '' s ↔ ∃ x ∈ s, f x = y :=
  Set.mem_image f s y

-- Set.mem_preimage (episode M.1)
-- x ∈ f ⁻¹' t ↔ f x ∈ t
example (f : ℕ → ℕ) (t : Set ℕ) (x : ℕ) : x ∈ f ⁻¹' t ↔ f x ∈ t := by
  rw [Set.mem_preimage]

-- Nat.cast_sub (episode M.2)
-- Nat.cast_sub (h : m ≤ n) : ↑(n - m) = ↑n - ↑m, a lemma from Mathlib
example (n : ℕ) (h : 2 ≤ n) : ((n - 2 : ℕ) : ℝ) = n - 2 := by
  rw [Nat.cast_sub h]
  norm_num

-- sq_nonneg (episode M.3)
-- 0 ≤ x ^ 2: a square is never negative
example (x : ℝ) : 0 ≤ x ^ 2 :=
  sq_nonneg x

-- Nat.factorial_pos (episode M.4)
-- 0 < n !
example (n : ℕ) : 0 < Nat.factorial n :=
  Nat.factorial_pos n

-- Nat.minFac (episode M.4)
-- the smallest prime factor of a number other than 1
#eval Nat.minFac 15   -- shows 3

-- Nat.minFac_prime (episode M.4)
-- m ≠ 1 → (minFac m).Prime
example (n : ℕ) (h : n ≠ 1) : (Nat.minFac n).Prime :=
  Nat.minFac_prime h

-- Nat.dvd_factorial (episode M.4)
-- 0 < m → m ≤ n → m ∣ n !
example (m n : ℕ) (h1 : 0 < m) (h2 : m ≤ n) : m ∣ Nat.factorial n :=
  Nat.dvd_factorial h1 h2

-- Nat.Prime.pos (episode M.4)
-- pp.pos : 0 < p, since p is prime
example (p : ℕ) (hp : p.Prime) : 0 < p :=
  hp.pos

-- LT.lt.le (episode M.4)
-- h.le turns p < n into p ≤ n
example (p n : Nat) (h : p < n) : p ≤ n :=
  h.le

-- Nat.minFac_dvd (episode M.4)
-- minFac m ∣ m
example (n : ℕ) : Nat.minFac n ∣ n :=
  Nat.minFac_dvd n

-- Nat.dvd_add_right (episode M.4)
-- k ∣ m → (k ∣ m + n ↔ k ∣ n)
example (k m n : ℕ) (h : k ∣ m) : k ∣ m + n ↔ k ∣ n :=
  Nat.dvd_add_right h

-- Nat.Prime.not_dvd_one (episode M.4)
-- a prime does not divide 1
example (p : ℕ) (hp : p.Prime) : ¬p ∣ 1 :=
  hp.not_dvd_one

-- mul_left_cancel (episode M.5)
-- x * y = x * z → y = z
example {G : Type} [Group G] (x y z : G) (h : x * y = x * z) : y = z :=
  mul_left_cancel h

-- one_mul (episode M.5)
-- 1 * x = x
example {G : Type} [Group G] (x : G) : 1 * x = x :=
  one_mul x

-- inv_mul_cancel (episode M.5)
-- x⁻¹ * x = 1
example {G : Type} [Group G] (x : G) : x⁻¹ * x = 1 :=
  inv_mul_cancel x

-- mul_assoc (episode M.5)
-- x * y * z = x * (y * z)
example {G : Type} [Group G] (x y z : G) : x * y * z = x * (y * z) :=
  mul_assoc x y z

-- inv_mul_cancel_left (episode M.5)
-- x⁻¹ * (x * y) = y
example {G : Type} [Group G] (x y : G) : x⁻¹ * (x * y) = y :=
  inv_mul_cancel_left x y

-- tendsto_one_div_add_atTop_nhds_zero_nat (episode M.6)
-- Mathlib's lemma: 1 / (n + 1) tends to 0
example : Filter.Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 1)) Filter.atTop (nhds 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat

-- Metric.tendsto_atTop (episode M.6)
-- Tendsto u atTop (nhds a) ↔ ∀ ε > 0, ∃ N, ∀ n ≥ N, dist (u n) a < ε
example (u : ℕ → ℝ) (h : ∀ ε > 0, ∃ N, ∀ n ≥ N, dist (u n) 0 < ε) :
    Filter.Tendsto u Filter.atTop (nhds 0) := by
  rw [Metric.tendsto_atTop]
  exact h

-- exists_nat_gt (episode M.6)
-- for every real x there is a whole number n with x < n
example (x : ℝ) : ∃ n : ℕ, x < n :=
  exists_nat_gt x

-- Real.dist_0_eq_abs (episode M.6)
-- dist x 0 = |x|
example (x : ℝ) : dist x 0 = |x| :=
  Real.dist_0_eq_abs x

-- abs_of_pos (episode M.6)
-- 0 < x → |x| = x
example (x : ℝ) (h : 0 < x) : |x| = x :=
  abs_of_pos h

-- one_div_lt (episode M.6)
-- for 0 < x, 0 < y: 1 / x < y ↔ 1 / y < x
example (x y : ℝ) (hx : 0 < x) (hy : 0 < y) : 1 / x < y ↔ 1 / y < x :=
  one_div_lt hx hy

-- List.length_append (episode M.7)
-- (as ++ bs).length = as.length + bs.length
example (as bs : List Nat) : (as ++ bs).length = as.length + bs.length := by
  rw [List.length_append]

-- Nat.add_left_cancel_iff (episode M.7)
-- n + m = n + k ↔ m = k
example (n m k : Nat) : n + m = n + k ↔ m = k := by
  rw [Nat.add_left_cancel_iff]

-- List.append_nil (episode M.7)
-- as ++ [] = as
example (as : List Nat) : as ++ [] = as := by
  rw [List.append_nil]

-- mul_pos (episode M.8)
-- 0 < x → 0 < y → 0 < x * y
example (x y : ℝ) (hx : 0 < x) (hy : 0 < y) : 0 < x * y :=
  mul_pos hx hy

-- div_pos (episode M.8)
-- 0 < x → 0 < y → 0 < x / y
example (x y : ℝ) (hx : 0 < x) (hy : 0 < y) : 0 < x / y :=
  div_pos hx hy

-- A.Nonempty (episode M.8)
-- A has at least one element
example : ({1, 2} : Set ℕ).Nonempty :=
  ⟨1, by simp⟩

-- A.Finite (episode M.8)
-- A has finitely many elements
example : ({1, 2} : Set ℕ).Finite :=
  Set.toFinite _

-- A.ncard (episode M.8)
-- the number of elements of A
example : ({1, 2} : Set ℕ).ncard = 2 :=
  Set.ncard_pair (by norm_num)

-- Nat.card (episode M.8)
-- the number of elements, as a natural number
example : Nat.card (Fin 3) = 3 := by
  simp

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

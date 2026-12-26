-- The proof printed on the back of the shirt "There are infinitely many primes".
-- To check it yourself, open this link in a browser:
-- https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fshirts%2Fprimes.lean
import Mathlib

/-- There are infinitely many primes (Euclid, Elements IX.20): above every n there is another one. -/
theorem infinitely_many_primes
    (n : ℕ) : ∃ p > n, p.Prime := by
  let p := (n.factorial + 1).minFac
  have hp : p.Prime := by
    apply Nat.minFac_prime
    simp [n.factorial_ne_zero]
  refine ⟨p, ?_, hp⟩
  by_contra h
  have h1 : p ∣ n.factorial :=
    hp.dvd_factorial.2 (not_lt.1 h)
  have h2 : p ∣ n.factorial + 1 :=
    Nat.minFac_dvd _
  exact hp.not_dvd_one <|
    (Nat.dvd_add_right h1).1 h2

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

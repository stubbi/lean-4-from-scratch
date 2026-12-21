-- Lean 4 from Scratch: tactic sheet for module C, The final project
-- (episodes C.1 to C.4).
-- Each entry says what it does, in the words of the episode that teaches
-- it, then shows an example that Lean accepts. Put the cursor inside an
-- example to see its goal in the infoview, then change it and see what
-- Lean says.

-- FACTS AND DEFINITIONS FROM THE LIBRARY

-- Nat.mul_succ (episode C.3)
-- n * m.succ = n * m + n, where m.succ is m + 1; it comes with Lean
example (n m : Nat) : n * (m + 1) = n * m + n :=
  Nat.mul_succ n m

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

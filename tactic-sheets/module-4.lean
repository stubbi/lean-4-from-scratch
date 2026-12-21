-- Lean 4 from Scratch: tactic sheet for module 4, Checking proofs,
-- including AI-written ones (episodes 4.1 to 4.4).
-- Each entry says what it does, in the words of the episode that teaches
-- it, then shows an example that Lean accepts. Put the cursor inside an
-- example to see its goal in the infoview, then change it and see what
-- Lean says.

-- TACTICS

-- native_decide (episode 4.3)
-- computes the answer in compiled code; the kernel doesn't check it, so
-- Lean adds an axiom
set_option trustEvalAsAxioms true in   -- recent Lean asks for this line first
example : 2 ^ 32 = 4294967296 := by native_decide

-- COMMANDS THAT ASK LEAN SOMETHING

-- #print axioms (episode 4.2)
-- lists every axiom a proof depends on, through every lemma it uses
theorem two_add_two : 2 + 2 = 4 := by decide
#print axioms two_add_two   -- shows: 'two_add_two' does not depend on any axioms

-- WRITING DEFINITIONS AND STATEMENTS

-- axiom (episode 4.2)
-- adds a statement that Lean accepts without proof, and without a warning
axiom oops : 1 = 2            -- accepted without a proof and without a warning
example : 1 = 2 := oops        -- so this "proof" is accepted too

-- FACTS AND DEFINITIONS FROM THE LIBRARY

-- Nat.lt_add_one (episode 4.1)
-- n < n + 1
example (n : Nat) : n < n + 1 :=
  Nat.lt_add_one n

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

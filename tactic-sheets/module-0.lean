-- Lean 4 from Scratch: tactic sheet for module 0, Getting started
-- (episodes 0.0 to 0.3).
-- Each entry says what it does, in the words of the episode that teaches
-- it, then shows an example that Lean accepts. Put the cursor inside an
-- example to see its goal in the infoview, then change it and see what
-- Lean says.

-- TACTICS

-- omega (episode 0.3)
-- a tactic that proves facts about whole numbers with plus, minus and
-- less-than
example (n : Nat) (h : n + 3 = 10) : n = 7 := by
  omega

-- decide (episode 0.3)
-- makes Lean compute whether a small concrete statement is true
example : 2 + 2 ≠ 5 := by
  decide

-- COMMANDS THAT ASK LEAN SOMETHING

-- #eval (episode 0.1)
-- asks Lean to compute an expression and show the result
#eval 2 ^ 10   -- shows 1024
#eval 7 / 2    -- shows 3: division of whole numbers rounds down

-- WRITING DEFINITIONS AND STATEMENTS

-- sorry (episode 0.2)
-- a placeholder that skips a proof and leaves a warning
-- example (n : Nat) : n + 0 = n := by sorry
-- Lean accepts the line with a warning: declaration uses `sorry`

-- OUTSIDE LEAN FILES (in a terminal or another program)

-- elan (episode 0.1): installs Lean, and the right Lean version for each
-- project

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

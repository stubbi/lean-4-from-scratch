-- A minimal example of the error: it runs in an empty file and fails the same way.
-- Everything else in the file was unrelated, but the def has to stay.
--
--   def half (n : Nat) : Nat := n / 2
--
--   theorem half_le (x : Nat) : half x ≤ x := by
--     omega
--
-- And once someone answers, the fix (unfold, so omega sees x / 2):
def half (n : Nat) : Nat := n / 2

theorem half_le (x : Nat) : half x ≤ x := by
  unfold half
  omega

-- Practice: the same fix works for both.
theorem half_add (x : Nat) : half (x + x) = x := by
  unfold half
  omega

theorem half_lt (x : Nat) (h : 0 < x) : half x < x := by
  unfold half
  omega

-- SPDX-FileCopyrightText: 2026 Jannes Stubbemann
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

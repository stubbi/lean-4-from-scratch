# Lean 4 from Scratch

[![Check the Lean files](https://github.com/stubbi/lean-4-from-scratch/actions/workflows/check.yml/badge.svg)](https://github.com/stubbi/lean-4-from-scratch/actions/workflows/check.yml) [![License: MITNC-1.0](https://img.shields.io/badge/License-MITNC--1.0-blue.svg)](LICENSE)

A free video course on the Lean 4 proof assistant, for people who have never used Lean or written code. The core is 29 short episodes, about 3 hours 20 minutes in all, ending with a final project of your own; two optional modules follow it.

This repository holds every Lean file of the course: each episode's assignment and solution, the practice sets, a tactic sheet per module and the starter projects for the final project. Every file opens in the Lean playground in your browser, with nothing to install.

**Start here:** watch episode 0.0 ([video](https://youtu.be/MEQdw1MiUic?list=PLDYDbr2AVILY)), then the [course playlist](https://www.youtube.com/playlist?list=PLDYDbr2AVILY), and open the first assignment, episode 0.1: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Finstall%2Fassignment.lean).

## Who it is for

Maths students, programmers, people who want to check AI-written proofs, and teachers. No Lean or programming needed. Everyone starts with the core; then:

- for mathematics, the optional module Mathematics with Mathlib;
- for software, the optional module Verified programs;
- for teaching, [TEACHERS.md](TEACHERS.md), the whole course on one page.

## How it works

Each episode teaches one idea, and from episode 0.1 on each one ends with an assignment. Click **open in the playground**: the file loads from this repository into live.lean-lang.org, Lean checks it as you type, and you are done when nothing in the file is red or orange. The solution is next to it. The playground keeps its "Can I Trust This Proof?" button greyed out for a file loaded this way until you edit the text.

## How it was made

The scripts and proofs were drafted with AI (Claude) and reviewed by Jannes Stubbemann. The presenter in the videos is an AI avatar of Jannes. Every proof was checked by Lean.

## The course

### Module 0: Getting started

| Episode | Video | Assignment | Solution |
|---|---|---|---|
| 0.0 Why learn Lean now | [watch](https://youtu.be/MEQdw1MiUic?list=PLDYDbr2AVILY) | none: the course's front door |  |
| 0.1 Run Lean in your browser (or on your computer) | [watch](https://youtu.be/_oSUtTF1MSw?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Finstall%2Fassignment.lean) · [file](episodes/install/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Finstall%2Fsolution.lean) · [file](episodes/install/solution.lean) |
| 0.2 The editor and the infoview | [watch](https://youtu.be/cR1mL9bxxDY?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Feditor%2Fassignment.lean) · [file](episodes/editor/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Feditor%2Fsolution.lean) · [file](episodes/editor/solution.lean) |
| 0.3 What Lean checks in a proof | [watch](https://youtu.be/nO_2n9iNCjc?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fwhat-lean-checks%2Fassignment.lean) · [file](episodes/what-lean-checks/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fwhat-lean-checks%2Fsolution.lean) · [file](episodes/what-lean-checks/solution.lean) |

Tactic sheet: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-0.lean) · [file](tactic-sheets/module-0.lean).

### Module 1: Equations

| Episode | Video | Assignment | Solution |
|---|---|---|---|
| 1.1 Rewriting: rfl and rw | [watch](https://youtu.be/3h0bQ82-iBk?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Frewriting%2Fassignment.lean) · [file](episodes/rewriting/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Frewriting%2Fsolution.lean) · [file](episodes/rewriting/solution.lean) |
| 1.2 Your first proof by induction | [watch](https://youtu.be/QMNrSX711gs?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Finduction%2Fassignment.lean) · [file](episodes/induction/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Finduction%2Fsolution.lean) · [file](episodes/induction/solution.lean) |
| 1.3 Addition is commutative | [watch](https://youtu.be/ak-YdXaAApQ?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fadd-comm%2Fassignment.lean) · [file](episodes/add-comm/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fadd-comm%2Fsolution.lean) · [file](episodes/add-comm/solution.lean) |
| 1.4 Chains of equalities with calc | [watch](https://youtu.be/eGvK-Ba34qM?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fcalc%2Fassignment.lean) · [file](episodes/calc/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fcalc%2Fsolution.lean) · [file](episodes/calc/solution.lean) |
| 1.5 Letting Lean compute: decide, norm_num, omega, simp | [watch](https://youtu.be/gaji60b7TQo?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fcompute%2Fassignment.lean) · [file](episodes/compute/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fcompute%2Fsolution.lean) · [file](episodes/compute/solution.lean) |

Practice set: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fpractice%2Fmodule-1.lean) · [file](practice/module-1.lean); its solutions: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fpractice%2Fmodule-1-solution.lean) · [file](practice/module-1-solution.lean). Tactic sheet: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-1.lean) · [file](tactic-sheets/module-1.lean).

### Module 2: Logic

| Episode | Video | Assignment | Solution |
|---|---|---|---|
| 2.1 If-then: intro, exact, apply | [watch](https://youtu.be/uzNz-hvxlVA?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fimplication%2Fassignment.lean) · [file](episodes/implication/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fimplication%2Fsolution.lean) · [file](episodes/implication/solution.lean) |
| 2.2 And, or: constructor, rcases | [watch](https://youtu.be/R4z1cxrAjGc?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fand-or%2Fassignment.lean) · [file](episodes/and-or/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fand-or%2Fsolution.lean) · [file](episodes/and-or/solution.lean) |
| 2.3 Not, and proof by contradiction | [watch](https://youtu.be/nlyreTDU4FE?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fcontradiction%2Fassignment.lean) · [file](episodes/contradiction/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fcontradiction%2Fsolution.lean) · [file](episodes/contradiction/solution.lean) |
| 2.4 For all, there exists: witnesses and obtain | [watch](https://youtu.be/aYvkXxGWmFQ?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fexists%2Fassignment.lean) · [file](episodes/exists/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fexists%2Fsolution.lean) · [file](episodes/exists/solution.lean) |
| 2.5 Splitting into cases: by_cases | [watch](https://youtu.be/0xPP_2yDGes?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fcases%2Fassignment.lean) · [file](episodes/cases/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fcases%2Fsolution.lean) · [file](episodes/cases/solution.lean) |

Practice set: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fpractice%2Fmodule-2.lean) · [file](practice/module-2.lean); its solutions: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fpractice%2Fmodule-2-solution.lean) · [file](practice/module-2-solution.lean). Tactic sheet: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-2.lean) · [file](tactic-sheets/module-2.lean).

### Module 3: Getting unstuck

| Episode | Video | Assignment | Solution |
|---|---|---|---|
| 3.1 Finding lemmas: exact?, Loogle and the docs | [watch](https://youtu.be/TX6Vmwpeu9Y?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Ffinding-lemmas%2Fassignment.lean) · [file](episodes/finding-lemmas/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Ffinding-lemmas%2Fsolution.lean) · [file](episodes/finding-lemmas/solution.lean) |
| 3.2 Reading error messages | [watch](https://youtu.be/wRQlJuzEBZM?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Ferror-messages%2Fassignment.lean) · [file](episodes/error-messages/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Ferror-messages%2Fsolution.lean) · [file](episodes/error-messages/solution.lean) |
| 3.3 Getting help: minimal examples and the Lean Zulip | [watch](https://youtu.be/tPxSS2KVD50?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fgetting-help%2Fassignment.lean) · [file](episodes/getting-help/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fgetting-help%2Fsolution.lean) · [file](episodes/getting-help/solution.lean) |

Tactic sheet: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-3.lean) · [file](tactic-sheets/module-3.lean).

### Module 4: Checking proofs, including AI-written ones

| Episode | Video | Assignment | Solution |
|---|---|---|---|
| 4.1 Does the statement say what you think? | [watch](https://youtu.be/OqoQ6s2RL_k?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fstatements%2Fassignment.lean) · [file](episodes/statements/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fstatements%2Fsolution.lean) · [file](episodes/statements/solution.lean) |
| 4.2 Assumptions and axioms | [watch](https://youtu.be/DMWhw9wzIX8?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Faxioms%2Fassignment.lean) · [file](episodes/axioms/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Faxioms%2Fsolution.lean) · [file](episodes/axioms/solution.lean) |
| 4.3 Traps that look like proofs | [watch](https://youtu.be/39nim-KgEjs?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Ftraps%2Fassignment.lean) · [file](episodes/traps/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Ftraps%2Fsolution.lean) · [file](episodes/traps/solution.lean) |
| 4.4 Checking a proof you didn't write | [watch](https://youtu.be/bbgYjuzhTeE?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fchecking-proofs%2Fassignment.lean) · [file](episodes/checking-proofs/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fchecking-proofs%2Fsolution.lean) · [file](episodes/checking-proofs/solution.lean) |

Practice set: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fpractice%2Fmodule-3-4.lean) · [file](practice/module-3-4.lean); its solutions: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fpractice%2Fmodule-3-4-solution.lean) · [file](practice/module-3-4-solution.lean). Tactic sheet: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-4.lean) · [file](tactic-sheets/module-4.lean).

### Module 5: Lean for real

| Episode | Video | Assignment | Solution |
|---|---|---|---|
| 5.1 A Mathlib project and the library map | [watch](https://youtu.be/DsaDfIR-5wo?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fmathlib-project%2Fassignment.lean) · [file](episodes/mathlib-project/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fmathlib-project%2Fsolution.lean) · [file](episodes/mathlib-project/solution.lean) |
| 5.2 The square root of 2 is irrational | [watch](https://youtu.be/Rf-izidgHqU?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fsqrt-two%2Fassignment.lean) · [file](episodes/sqrt-two/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fsqrt-two%2Fsolution.lean) · [file](episodes/sqrt-two/solution.lean) |
| 5.3 Proving facts about your own code | [watch](https://youtu.be/igQj8ec1Dbg?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fyour-own-code%2Fassignment.lean) · [file](episodes/your-own-code/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fyour-own-code%2Fsolution.lean) · [file](episodes/your-own-code/solution.lean) |
| 5.4 How the Riemann Hypothesis proof was checked | [watch](https://youtu.be/JKLnPnNmShY?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Friemann-check%2Fassignment.lean) · [file](episodes/riemann-check/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Friemann-check%2Fsolution.lean) · [file](episodes/riemann-check/solution.lean) |

Practice set: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fpractice%2Fmodule-5.lean) · [file](practice/module-5.lean); its solutions: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fpractice%2Fmodule-5-solution.lean) · [file](practice/module-5-solution.lean). Tactic sheet: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-5.lean) · [file](tactic-sheets/module-5.lean).

### The final project

| Episode | Video | Assignment | Solution |
|---|---|---|---|
| C.1 Choosing your final project | [watch](https://youtu.be/Bv6nhf-UW5M?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Ffinal-project%2Fassignment.lean) · [file](episodes/final-project/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Ffinal-project%2Fsolution.lean) · [file](episodes/final-project/solution.lean) |
| C.2 Building it with sorry placeholders | [watch](https://youtu.be/dhY8bXLQOUI?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fsorry-placeholders%2Fassignment.lean) · [file](episodes/sorry-placeholders/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fsorry-placeholders%2Fsolution.lean) · [file](episodes/sorry-placeholders/solution.lean) |
| C.3 Working with an AI on your project | [watch](https://youtu.be/XM7t5vj6MLU?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fai-assistant%2Fassignment.lean) · [file](episodes/ai-assistant/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fai-assistant%2Fsolution.lean) · [file](episodes/ai-assistant/solution.lean) |
| C.4 Three checks before it's done | [watch](https://youtu.be/MCF2xtDu0yA?list=PLDYDbr2AVILY) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fthree-checks%2Fassignment.lean) · [file](episodes/three-checks/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fthree-checks%2Fsolution.lean) · [file](episodes/three-checks/solution.lean) |

Tactic sheet: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-C.lean) · [file](tactic-sheets/module-C.lean).

Starter projects for the final project, each with its solution:

| Project | Starter | Solution |
|---|---|---|
| paying with 4 and 5 cent coins | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fprojects%2Fcoins-4-5.lean) · [file](projects/coins-4-5.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fprojects%2Fcoins-4-5-solution.lean) · [file](projects/coins-4-5-solution.lean) |
| even and odd numbers | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fprojects%2Feven-odd.lean) · [file](projects/even-odd.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fprojects%2Feven-odd-solution.lean) · [file](projects/even-odd-solution.lean) |
| a faster sum, proved the same | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fprojects%2Ffast-sum.lean) · [file](projects/fast-sum.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fprojects%2Ffast-sum-solution.lean) · [file](projects/fast-sum-solution.lean) |
| Nicomachus's theorem | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fprojects%2Fnicomachus.lean) · [file](projects/nicomachus.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fprojects%2Fnicomachus-solution.lean) · [file](projects/nicomachus-solution.lean) |
| your own reverse | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fprojects%2Freverse.lean) · [file](projects/reverse.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fprojects%2Freverse-solution.lean) · [file](projects/reverse-solution.lean) |
| review an AI's proofs | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fprojects%2Freview.lean) · [file](projects/review.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fprojects%2Freview-solution.lean) · [file](projects/review-solution.lean) |
| three sums, proved by induction | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fprojects%2Fsums.lean) · [file](projects/sums.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fprojects%2Fsums-solution.lean) · [file](projects/sums-solution.lean) |

### Optional module: Mathematics with Mathlib

| Episode | Video | Assignment | Solution |
|---|---|---|---|
| M.1 Sets and functions |  | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fsets-and-functions%2Fassignment.lean) · [file](episodes/sets-and-functions/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fsets-and-functions%2Fsolution.lean) · [file](episodes/sets-and-functions/solution.lean) |
| M.2 Numbers of different types: casts |  | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fcasts%2Fassignment.lean) · [file](episodes/casts/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fcasts%2Fsolution.lean) · [file](episodes/casts/solution.lean) |
| M.3 Inequalities: linarith, positivity, nlinarith |  | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Finequalities%2Fassignment.lean) · [file](episodes/inequalities/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Finequalities%2Fsolution.lean) · [file](episodes/inequalities/solution.lean) |
| M.4 Number theory: infinitely many primes |  | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fprimes%2Fassignment.lean) · [file](episodes/primes/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fprimes%2Fsolution.lean) · [file](episodes/primes/solution.lean) |
| M.5 Groups and rings |  | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fgroups%2Fassignment.lean) · [file](episodes/groups/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fgroups%2Fsolution.lean) · [file](episodes/groups/solution.lean) |
| M.6 Limits from the definition |  | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Flimits%2Fassignment.lean) · [file](episodes/limits/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Flimits%2Fsolution.lean) · [file](episodes/limits/solution.lean) |
| M.7 Automation: grind, simp?, try? |  | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fautomation%2Fassignment.lean) · [file](episodes/automation/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fautomation%2Fsolution.lean) · [file](episodes/automation/solution.lean) |
| M.8 Contributing to Mathlib |  | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fcontributing%2Fassignment.lean) · [file](episodes/contributing/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fcontributing%2Fsolution.lean) · [file](episodes/contributing/solution.lean) |

Tactic sheet: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-M.lean) · [file](tactic-sheets/module-M.lean).

### Optional module: Verified programs

| Episode | Video | Assignment | Solution |
|---|---|---|---|
| P.1 Writing and running functions |  | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fdefinitions-eval%2Fassignment.lean) · [file](episodes/definitions-eval/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fdefinitions-eval%2Fsolution.lean) · [file](episodes/definitions-eval/solution.lean) |
| P.2 Recursion on lists |  | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Frecursion-lists%2Fassignment.lean) · [file](episodes/recursion-lists/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Frecursion-lists%2Fsolution.lean) · [file](episodes/recursion-lists/solution.lean) |
| P.3 Structures and pattern matching |  | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fstructures%2Fassignment.lean) · [file](episodes/structures/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fstructures%2Fsolution.lean) · [file](episodes/structures/solution.lean) |
| P.4 Why Lean asks for termination |  | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Ftermination%2Fassignment.lean) · [file](episodes/termination/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Ftermination%2Fsolution.lean) · [file](episodes/termination/solution.lean) |
| P.5 A verified sorting function |  | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fverified-sort%2Fassignment.lean) · [file](episodes/verified-sort/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Fverified-sort%2Fsolution.lean) · [file](episodes/verified-sort/solution.lean) |
| P.6 From tests to theorems |  | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Ftests-to-theorems%2Fassignment.lean) · [file](episodes/tests-to-theorems/assignment.lean) | [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Fepisodes%2Ftests-to-theorems%2Fsolution.lean) · [file](episodes/tests-to-theorems/solution.lean) |

Tactic sheet: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-P.lean) · [file](tactic-sheets/module-P.lean).

## Tactic sheets

One Lean file per module: every tactic, command and library fact the module teaches, what it does, the episode that teaches it, and a short example that Lean accepts.

- Module 0, Getting started: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-0.lean) · [file](tactic-sheets/module-0.lean)
- Module 1, Equations: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-1.lean) · [file](tactic-sheets/module-1.lean)
- Module 2, Logic: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-2.lean) · [file](tactic-sheets/module-2.lean)
- Module 3, Getting unstuck: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-3.lean) · [file](tactic-sheets/module-3.lean)
- Module 4, Checking proofs, including AI-written ones: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-4.lean) · [file](tactic-sheets/module-4.lean)
- Module 5, Lean for real: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-5.lean) · [file](tactic-sheets/module-5.lean)
- Module C, The final project: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-C.lean) · [file](tactic-sheets/module-C.lean)
- Module M, Mathematics with Mathlib: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-M.lean) · [file](tactic-sheets/module-M.lean)
- Module P, Verified programs: [open in the playground](https://live.lean-lang.org/#url=https%3A%2F%2Fraw.githubusercontent.com%2Fstubbi%2Flean-4-from-scratch%2Fmain%2Ftactic-sheets%2Fmodule-P.lean) · [file](tactic-sheets/module-P.lean)

## Working on your own computer

The playground needs nothing installed. To work locally instead:

1. Install Lean with elan, as [lean-lang.org/install](https://lean-lang.org/install/) describes, and the Lean 4 extension for VS Code.
2. Clone this repository and download Mathlib's compiled files, so that Lean doesn't have to build Mathlib:

   ```sh
   git clone https://github.com/stubbi/lean-4-from-scratch.git
   cd lean-4-from-scratch
   lake exe cache get
   ```

3. Open the folder in VS Code and open any `.lean` file. The project is pinned to Lean `v4.38.0-rc2`, the version the playground ran when these files were last checked, and to Mathlib's release for it (tag `v4.38.0-rc2`). The playground itself follows Mathlib's newest version, so now and then a message can differ.

## Questions and mistakes

- A question about an episode or an assignment, a mistake in a video or a file, or a file that doesn't run in the playground: [open an issue](https://github.com/stubbi/lean-4-from-scratch/issues/new/choose) and pick the form that fits.
- Questions about Lean beyond the course: the [Lean Zulip chat](https://leanprover.zulipchat.com), channel #new members (episode 3.3 shows how to ask there).

## Corrections

Mistakes found after an episode is published are listed in [ERRATA.md](ERRATA.md), and at the top of the episode's description on YouTube.

## Licence

The Lean files and texts in this repository are under the MIT + NO CLAUDE License (MITNC-1.0): [LICENSE](LICENSE). What it means for learners and teachers:

- Everyone gets the MIT terms except Anthropic, PBC, its affiliates and those acting for them, the licence's "Excluded Party" (Section 2(a)).
- It is source-available, not open source in the sense of the Open Source Initiative, whose Open Source Definition rules out a licence that excludes a person or group (criterion 5).
- A copy must keep the notice and the exclusion. Section 1: "The above copyright notice, this permission notice, and Section 2 (NO CLAUDE EXCLUSION) shall be included in all copies or substantial portions of the Work."
- You may use any tool for your own work. Section 2(c): "Nothing in Section 2 restricts independent third-party licensees from using the Work with their own chosen tools or services for their own non-Anthropic purposes".
- The videos on YouTube are not covered by this licence.

CODE_OF_CONDUCT.md is the Contributor Covenant 3.0, stewarded by the Organization for Ethical Source, under CC BY-SA 4.0, as its Attribution section says.

## Credits

- [Lean 4](https://lean-lang.org) and the [Lean FRO](https://lean-lang.org/fro/), which works on it.
- The [Lean playground](https://live.lean-lang.org), where every file of the course opens; it runs [lean4web](https://github.com/leanprover-community/lean4web).
- [Mathlib](https://github.com/leanprover-community/mathlib4), the Lean community's library of mathematics.
- [lean-action](https://github.com/leanprover/lean-action), which sets up Lean and Mathlib for this repository's checks.

An independent course. Not affiliated with or endorsed by the Lean FRO. The Lean name and logo are trademarks of Lean FRO.

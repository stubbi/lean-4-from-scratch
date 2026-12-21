# Contributing

Thank you for helping. The most useful things you can send:

- **A mistake** in a video or a file, or **a file that doesn't run** in the playground: [open an issue](https://github.com/stubbi/lean-4-from-scratch/issues/new/choose) and pick its form. Say where (episode and time, or file and line) and what Lean shows.
- **A question** about an episode or an assignment: the question form. Questions often show where an episode needs a clearer step.
- **A fix as a pull request**: welcome for a wrong comment, a typo or a file that no longer runs.

## How this repository is made

The files here are generated from the course's own sources, the same ones the videos and the playground links in their descriptions come from. A merged fix is carried into those sources, so the next generated version keeps it. Two rules follow from that:

- File paths never change, because published links point at them.
- The line numbers of an assignment match its playground link, so the copyright and licence lines are the last two lines of every `.lean` file.

## Checks

Every push and pull request runs [.github/workflows/check.yml](.github/workflows/check.yml): it sets up Lean and Mathlib's compiled files with lean-action, then runs each `.lean` file with `lake env lean`. Solutions and tactic sheets must give no error and no warning; assignments give exactly the messages listed for them in [.github/expected-messages.json](.github/expected-messages.json) (a file to repair has its errors on purpose). To run one file yourself: `lake env lean episodes/rewriting/assignment.lean`.

## Conduct and licence

Everyone taking part follows the [Code of Conduct](CODE_OF_CONDUCT.md). By sending a contribution you agree that it is published under this repository's licence, the MIT + NO CLAUDE License (MITNC-1.0) ([LICENSE](LICENSE)).

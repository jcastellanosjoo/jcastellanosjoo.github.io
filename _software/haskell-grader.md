---
title: "haskell-grader"
excerpt: "A Haskell application for automatically evaluating student
assignments in CS 357: Declarative Programming at UNM.
[Code](https://github.com/typesAreSpaces/haskell-grader)"
collection: software
tags:
- Teaching
- Verification
order: 4
---

[Source code](https://github.com/typesAreSpaces/haskell-grader).

## Dependencies

- stack
- ghcup (needed for macOS)

On macOS, install these packages using the `brew` package manager.

## Build

From the project root, run:

    stack build

## Usage

1.  Write a test case in `testcase.hs` using the `Problem` data structure defined in `src/Grader.hs`.

2.  To evaluate a single submission, `submission.hs`, run:

<!-- -->

    ./scripts/grader <PATH-TO-HASKELL-GRADER> testcase.hs submission.hs feedback with-errors <ENABLE-OVERWRITE>

To evaluate multiple submissions in the `submissions` directory, run:

    ./scripts/grader <PATH-TO-HASKELL-GRADER> testcase.hs submissions feedback with-errors <ENABLE-OVERWRITE>

`feedback` and `with-errors` are the directories where feedback and copies of faulty submissions are stored. `<ENABLE-OVERWRITE>` is a variable that allows the grader to
overwrite existing feedback files by setting it to `1`. To disable overwriting, use `0`.

## Acknowledgements

The following projects inspired this work:

- [haskell-autograder](https://github.com/danalizieors/haskell-autograder):
  - Color support was adapted from this project.
  - The overall design is similar, but scores are assigned to individual tests rather than problems.
  - Whereas haskell-autograder uses string comparisons to test submissions, this project uses the [hint](https://github.com/haskell-hint/hint) library to evaluate Haskell code.
- [haskelltester](https://github.com/sweirich/haskelltester).


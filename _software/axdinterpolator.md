---
title: "AXDInterpolator"
excerpt: "This project implements an interpolation algorithm proposed in
FoSSaCS 2021 using the Z3 API. Users can choose Z3, MathSAT, or SMTInterpol
as the interpolation engine. The tool returns formulas in SMTLIB2 format
for use with compatible model checkers and invariant generators.
[Code](https://github.com/typesAreSpaces/AXDInterpolator)
![](/images/axdinterpolator.png)"
collection: software
tags:
- Formal Methods
- Verification
order: 3
---

[Source code](https://github.com/typesAreSpaces/AXDInterpolator).

This project implements an interpolation algorithm for the theory of arrays extended with the diff operator and equipped with an index theory $$T_I$$. The approach computes a reduction from the $$AXDiff(T_I)$$
theory
to the theory of $$EUF + T_I$$ and calls an interpolation engine to
process the reduced formula. The software currently supports `iZ3` and `Mathsat` as interpolation engines.

## Building the project

Initialize the required `z3` dependencies by running the following command from the project root:

    git submodule update --init --remote dependencies/z3-interp-plus

To use the `MATHSAT` SMT solver, create a symbolic link in the `bin` directory:

    ln -s <mathsat-path> ./bin/mathsat

From the project root, run:

    make bin/axd_interpolator

If the build succeeds, the *axd_interpolator* executable will be in the *bin* directory.

## Setting up the input formula

Encode input formulas in a `SMTLIB2` file in the `./tests/smt2-files` directory. For functions in the extended language—diff, length, empty_array, and undefined—append a string identifying the range type of the associated array. This convention ensures compatibility with the implementation’s internal language. For example:

    (declare-fun diffInt ((Array Int Int) (Array Int Int)) Int)
    (declare-fun lengthArrayIntInt ((Array Int (Array Int Int))) Int)
    (declare-fun empty_arrayArrayIntInt () (Array Int (Array Int Int))

The rest of the SMTLIB2 file should contain two assertions: the first encodes the A-part, and the second encodes the B-part.

## Using the implementation

The *axd_interpolator* executable takes four arguments:

- The first argument specifies the theory to be used. Currently, the
  implementation supports the quantifier-free fragment of the following
  theories: total order, integer difference logic, unit two-variable-per-inequality (UTVPI), and linear arithmetic logic. The user should
  specify `QF_TO` to use the total order logic, `QF_IDL` for integer
  difference logic, `QF_UTVPI` for UTVPI, and `QF_LIA` for the linear
  arithmetic logic option.
- The second argument specifies the path to the input smt2 file.
- The third argument selects the interpolation engine: 0, 1, or 2.
  - Option 0 uses `Z3`
  - Option 1 uses `MATHSAT`
  - Option 2 uses `SMTINTERPOL`
- The fourth argument bounds the number of iterations of the implementation’s main loop.

For example, run:

    ./bin/axd_interpolator QF_TO ./tests/smt2-files/maxdiff_paper_example.smt2 1 100

### Note

On macOS, prefix the command with `DYLD_LIBRARY_PATH=./lib`:

    DYLD_LIBRARY_PATH=./lib ./bin/axd_interpolator QF_TO ./tests/smt2-files/maxdiff_paper_example.smt2 1 100

The `axd_interpolator` executable writes one of the following results to standard output:

- If the formula is unsatisfiable, then it outputs *Unsatisfiable:*
  followed by the interpolant obtained.
- If the formula is satisfiable, then the implementation outputs either
  *Satisfiable:* or *Unknown:*. The latter occurs when the internal variable `num_attempts` reaches 0.

## Replicating SMT 2021 submission results

A benchmarking script reproduces the tables reported in our SMT 2021 submission. It requires:

- Python 3
- A symbolic link to a MathSAT executable, as described above.
- Git with LFS support (git-lfs), or a direct download of the raw `files.zip` file
  from
  https://github.com/typesAreSpaces/AXDInterpolator/blob/master/tests/verification-files/files.zip.
  If you download `files.zip` directly, move it to the `tests/verification-files` directory.

To run the benchmarking script:

1.  Unzip the verification files in tests/verification-files with
    `unzip files.zip`
2.  `cd` into tests/benchmark/scripts and execute the script
    `./SMT-2021-submission-results.sh`
3.  The script outputs a LaTeX-compatible table.


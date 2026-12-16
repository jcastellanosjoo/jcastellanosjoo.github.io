---
title: "StrictlyPositiveCert"
excerpt: "A Maple package for computing certificates of strictly positive
multivariate polynomials in Archimedean quadratic modules.
[Code](https://github.com/typesAreSpaces/StrictlyPositiveCert)
![](/images/strictly-positive-cert.png)"
collection: software
tags:
- Computer Algebra
- Certificate Computation
- Quadratic Modules
order: 5
---

[Source code](https://github.com/typesAreSpaces/StrictlyPositiveCert).

`StrictlyPositiveCert` implements Algorithm 4 from (Shang et al. 2027). It computes certificates for multivariate polynomials that are strictly positive on basic semialgebraic sets whose defining polynomials generate Archimedean quadratic modules.

## Installation

Run `make` from the project root to produce the Maple library file `StrictlyPositiveCert.mla`. Then, load the
`StrictlyPositiveCert` package by
adding the following two lines at the beginning of your Maple file:

    libname := libname, "<PATH-TO-STRICTLYPOSITIVECERT>/StrictlyPositiveCert.mla":
    with(StrictlyPositiveCert):

## Usage and examples

The `spCertificate` command takes the following inputs:

- `f`: The input polynomial
- `basis`: A list of polynomial generators in the variable `x`
- `x`: The variable of the univariate polynomial ring

The `tests` directory contains benchmarks and examples reported in
(Shang et al. 2027).

For a simple example, run:

    libname := libname, "../StrictlyPositiveCert.mla":
    with(StrictlyPositiveCert);

    spCertificates(x+1, [-x^2], x);

The output is

    > libname := libname, "../StrictlyPositiveCert.mla":
    > with(StrictlyPositiveCert);
                                                            [bound_info, dot_product, findEps, spCertificates]


    > spCertificates(x+1, [-x^2], x);
                                                                                         2
                                                                          [x + 1 + 9/10 x , 9/10]

We can verify that $$x+1 = (x+1+\frac{9}{10}x^2 + \frac{9}{10} \dot (-x^2))$$
and
$$x+1+\frac{9}{10}x^2 = (\frac{1}{2}x+1)^2+\frac{13}{20}x^2$$

## References


Shang, Weifeng, Jose Abel Castellanos Joo, Chenqi Mou, and Deepak Kapur. 2027. "Computing Certificates of Strictly Positive Polynomials in Archimedean Quadratic Modules." *Journal of Symbolic Computation* 141 (July): 102644. <https://doi.org/10.1016/j.jsc.2026.102644>.


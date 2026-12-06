---
title: "BasicLemma"
excerpt: "A Maple package for computing Bézout-like polynomials for coprime,
nonnegative polynomials over compact semialgebraic sets.
[Code](https://github.com/typesAreSpaces/BasicLemma)
![](/images/basic-lemma.png)"
collection: software
tags:
- Computer Algebra
- Certificate Computation
- Real Algebraic Geometry
order: 6
---

[Source code](https://github.com/typesAreSpaces/BasicLemma).

The package `BasicLemma` implements the algorithm from Lemma 2.1 of
(Kuhlmann et al. 2005).

## Installation

Run `make` from the project root to produce the Maple library file `BasicLemma.mla`. Then, load the `BasicLemma` package by
adding the following two lines at the beginning of your Maple file:

    libname := libname, "<PATH-TO-BasicLemma>/BasicLemma.mla":
    with(BasicLemma):

## Usage and examples

The `lift` command takes the following inputs:

- `f`: The first input polynomial
- `g`: The second input polynomial
- `basis`: A list of polynomials
- `x`: The variable of the univariate polynomial ring

The output of `lift` is a pair of polynomials, `sigma` and `tau`, such that
$$sigma * f + tau * g = 1$$ and both `sigma` and `tau` are nonnegative over the semialgebraic set associated with `basis`. See the `tests` directory for examples.

For a simple example, run:

    libname := libname, "../BasicLemma.mla":
    with(BasicLemma):

    sigma, tau := lift((x+1)^3, -(x-1)^3, [-(x+1)*(x-1)], x);

The output is

    > libname := libname, "../BasicLemma.mla":
    > with(BasicLemma);
                                       [lift]


    > sigma, tau := lift((x+1)^3, -(x-1)^3, [-(x+1)*(x-1)], x);
    memory used=4.7MB, alloc=8.3MB, time=0.09
    memory used=42.4MB, alloc=45.3MB, time=0.24
                                2                       2
            sigma, tau := 3/16 x  - 9/16 x + 1/2, 3/16 x  + 9/16 x + 1/2

We can verify that
$$(\frac{3}{16}x^2 - \frac{9}{16}x + \frac{1}{2}) \dot (x + 1)^3 + (\frac{3}{16}x^2 + \frac{9}{16}x + \frac{1}{2}) \dot (-(x - 1)^3) = 1 $$
and both $$\frac{3}{16}x^2 - \frac{9}{16}x + \frac{1}{2}$$ and
$$\frac{3}{16}x^2 + \frac{9}{16}x + \frac{1}{2}$$ are nonnegative over the interval
$$[-1, 1]$$ because these polynomials are nonnegative over $$\mathbb{R}$$.

## References


Kuhlmann, S., M. Marshall, and N. Schwartz. 2005. *Positivity, Sums of Squares and the Multi-Dimensional Moment Problem II*. 5 (4): 583--606. <https://doi.org/10.1515/advg.2005.5.4.583>.


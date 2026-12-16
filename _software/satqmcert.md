---
title: "SatQMCert"
excerpt: "A Maple package for computing membership certificates in
Archimedean saturated quadratic modules using a fully symbolic algorithm.
[Code](https://github.com/typesAreSpaces/SatQMCert)
![](/images/sat-qm-cert.png)"
collection: software
tags:
- Computer Algebra
- Certificate Computation
- Real Algebraic Geometry
order: 7
---

[Source code](https://github.com/typesAreSpaces/SatQMCert).

The `SatQMCert` package implements the algorithm in (Castellanos Joo and Kapur 2026) for computing membership certificates in saturated quadratic modules. The algorithm is fully symbolic and does not rely on numerical algorithms to obtain certificates.

## Dependencies

- [BasicLemma](https://github.com/typesAreSpaces/BasicLemma):
  This Maple package implements the algorithm from Lemma 2.1 of (Kuhlmann
  et al. 2005).
- [StrictlyPositiveCert](https://github.com/typesAreSpaces/StrictlyPositiveCert):
  This Maple package implements Algorithm 4 from (Shang et al. 2027), which computes certificates for strictly positive polynomials in Archimedean quadratic modules.
- (Optional) [RealCertify](https://gricad-gitlab.univ-grenoble-alpes.fr/magronv/RealCertify):
  `RealCertify` is a Maple package that also computes certificates of strictly positive polynomials over Archimedean quadratic modules. It can be used instead of `StrictlyPositiveCert` and is used in some comparison benchmarks.

## Installation

Run `make` from the project root to produce the Maple library file `SatQMCert.mla`. Then, load the `SatQMCert` package by
adding the following two lines at the beginning of your Maple file:

    libname := libname, "<PATH-TO-SATQMCERT>/SatQMCert.mla":
    with(SatQMCert):

## Usage and examples

The `certInQM` command takes the following inputs:

- `f`: The input polynomial
- `nat`: The set of natural generators associated with the original generators
- `a_0`: The minimum point of the semialgebraic set associated with the original generators
- `b_k`: The maximum point of the semialgebraic set associated with the original generators
- `x`: The variable of the univariate polynomial ring

See the `tests` directory for examples.

## References


Kuhlmann, S., M. Marshall, and N. Schwartz. 2005. *Positivity, Sums of Squares and the Multi-Dimensional Moment Problem II*. 5 (4): 583--606. <https://doi.org/10.1515/advg.2005.5.4.583>.

Shang, Weifeng, Jose Abel Castellanos Joo, Chenqi Mou, and Deepak Kapur. 2027. "Computing Certificates of Strictly Positive Polynomials in Archimedean Quadratic Modules." *Journal of Symbolic Computation* 141 (July): 102644. <https://doi.org/10.1016/j.jsc.2026.102644>.





Castellanos Joo, Jose Abel, and Deepak Kapur. 2026. *Computing Certificates in Archimedean Univariate Saturated Quadratic Modules*. <https://arxiv.org/abs/2605.18980>.






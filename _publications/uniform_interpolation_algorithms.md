---
title: "Implementation of Uniform Interpolation Algorithms"
collection: publications
category: theses
permalink: /publication/uniform_interpolation_algorithms
excerpt:
date: 2021-05-1
venue: 'UNM Digital Repository'
paperurl: 'https://digitalrepository.unm.edu/cs_etds/110/'
citation: 'Castellanos Joo, Jose A.. "Implementation of Uniform
Interpolation Algorithms." (2021).
https://digitalrepository.unm.edu/cs_etds/110'
---
This thesis studies algorithms for uniform interpolation in quantifier-free equality with uninterpreted functions (EUF) and unit two-variable-per-inequality (UTVPI) logic, as well as theoretical aspects of combining these theories. It implements algorithms originally proposed in (Kapur 2017).

Many interpolation algorithms use refutational proofs (Fuchs et al. 2009; McMillan 2011; McMillan 2004). Kapur's approach instead uses quantifier-elimination heuristics to construct a uniform interpolant from one of the two formulas in the interpolation problem. This approach makes it possible to study the complexity of the resulting algorithms and compare them with refutational approaches, whose performance depends on the efficiency of SMT solvers.

Not every formula in the combined theory of EUF and UTVPI has a uniform interpolant (Calvanese et al. 2020). The thesis therefore implements an algorithm for a fragment in which uniform interpolants are guaranteed to exist. It also implements a Nelson–Oppen interpolation framework (Yorsh and Musuvathi 2005) to combine the uniform interpolation algorithms described in the preceding sections.

The implementation uses Z3 (Moura and Bjørner 2008) for parsing and satisfiability checking in the combination component. Minor changes to Z3's enode data structure allow formulas to be labeled and distinguished efficiently, including their A-part and B-part. The project can be integrated into Z3 through its plug-in module to extend its verification capabilities.

The main results are:

- An implementation of Kapur's uniform interpolation algorithms for EUF and UTVPI.
- A modification and implementation of Phase III of Kapur's EUF algorithm, with an application to membership testing for conjunctions of Horn clauses.
- Experimental results demonstrating uniform interpolants and measuring the performance of the implementations.
- A partially sound uniform interpolation algorithm for the combined theory of EUF and UTVPI, proved correct for a suitable fragment.

## References

Calvanese, Diego, Silvio Ghilardi, Alessandro Gianola, Marco Montali,
and Andrey Rivkin. 2020. "Combined Covers and Beth Definability." In
*Automated Reasoning*, edited by Nicolas Peltier and Viorica
Sofronie-Stokkermans. Springer International Publishing.



Fuchs, Alexander, Amit Goel, Jim Grundy, Sava Krstić, and Cesare
Tinelli. 2009. "Ground Interpolation for the Theory of Equality." In
*Tools and Algorithms for the Construction and Analysis of Systems*,
edited by Stefan Kowalewski and Anna Philippou. Springer Berlin
Heidelberg.



Kapur, Deepak. 2017. "A New Algorithm for Computing (Strongest)
Interpolants over Quantifier-Free Theory of Equality over Uninterpreted
Symbols." *Manuscript*.



McMillan, K. L. 2004. "An Interpolating Theorem Prover." In *Tools and
Algorithms for the Construction and Analysis of Systems*, edited by Kurt
Jensen and Andreas Podelski. Springer Berlin Heidelberg.



McMillan, Kenneth. 2011. "Interpolants from Z3 Proofs." *Formal Methods
in Computer-Aided Design*, Formal Methods in Computer-Aided Design
Editions.
<https://www.microsoft.com/en-us/research/publication/interpolants-from-z3-proofs/>.



Moura, Leonardo de, and Nikolaj Bjørner. 2008. "Z3: An Efficient SMT
Solver." In *Tools and Algorithms for the Construction and Analysis of
Systems*, edited by C. R. Ramakrishnan and Jakob Rehof. Springer Berlin
Heidelberg.



Yorsh, Greta, and Madanlal Musuvathi. 2005. "A Combination Method for
Generating Interpolants." In *Automated Deduction -- CADE-20*, edited by
Robert Nieuwenhuis. Springer Berlin Heidelberg.




---
title: "$$AXD$$Interpolator A Tool for Computing Interpolants for Arrays with MaxDiff"
collection: talks
type: "Talk"
permalink: /talks/axdinterpolator
venue: "19th International Workshop on Satisfiability Modulo Theories"
date: 2021-07-18
location: "Online"
slidesurl: '/files/smt21-paper15-full-presentation.pdf'
videourl: 'https://www.youtube.com/watch?v=Hq7IJZXZQbw'
---
Several approaches to quantifier-free interpolation for theories of arrays extend the language with a binary function that Skolemizes the extensionality principle.

In FoSSaCS 2021, the last three authors studied an extension of McCarthy's theory of extensional arrays with a maxdiff operation. This paper describes an implementation of that interpolation algorithm using the Z3 API. Users can choose Z3, MathSAT, or SMTInterpol as the interpolation engine.

The tool returns a formula in SMTLIB2 format, making it compatible with model checkers and invariant generators that use this format. We compare our algorithm with state-of-the-art interpolation engines. Some examples show that our tool handles formulas in this theory that other solvers cannot. Experiments on unsatisfiable formulas extracted with the UAutomizer model checker demonstrate the feasibility of the tool. These experiments use C programs from the ReachSafety-Arrays and MemSafety-Arrays tracks of SV-COMP.

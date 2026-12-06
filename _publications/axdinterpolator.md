---
title: "$$AXD$$Interpolator: A Tool for Computing Interpolants for Arrays with MaxDiff"
collection: publications
category: conferences
permalink: /publication/axdinterpolator
excerpt:
date: 2021-07-18
venue: '19th International Workshop on Satisfiability Modulo Theories co-located with 33rd International Conference on Computer Aided Verification (CAV 2021)'
slidesurl: '/files/smt21-paper15-full-presentation.pdf'
paperurl: 'https://ceur-ws.org/Vol-2908/paper15.pdf'
citation: 'J. Castellanos Joo, S. Ghilardi, A. Gianola, and D. Kapur, “AXDInterpolator: A tool for computing interpolants for arrays with maxdiff”, in 19th International Workshop on Satisfiability Modulo Theories co-located with 33rd International Conference on Computer Aided Verification (CAV 2021), CEUR-WS.org, vol. 2908, 2021, pp. 40–52.'
---
Several approaches to quantifier-free interpolation for theories of arrays extend the language with a binary function that Skolemizes the extensionality principle. In FoSSaCS 2021, the last three authors studied an extension of McCarthy's theory of extensional arrays with a maxdiff operation. This paper describes an implementation of that interpolation algorithm using the Z3 API. Users can choose iZ3, MathSAT, or SMTInterpol as the interpolation engine. The tool returns a formula in SMTLIB2 format, making it compatible with model checkers and invariant generators that use this format. We compare our algorithm with state-of-the-art interpolation engines. Experiments on unsatisfiable formulas extracted with the UAutomizer model checker demonstrate the feasibility of the tool. These experiments use C programs from the ReachSafety-Arrays and MemSafety-Arrays tracks of SV-COMP.

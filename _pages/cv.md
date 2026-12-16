---
layout: archive
title: "CV"
permalink: /cv/
author_profile: true
redirect_from:
  - /resume
  - /resume-json
---

{% include base_path %}

<p><a href="{{ base_path }}/files/cv/cv.pdf" class="btn btn--primary">Download CV as PDF</a></p>

## Education

- **Ph.D. in Computer Science**, University of New Mexico, 2020–2026. Advisor was Prof. Deepak Kapur. [Dissertation]({{ '/publication/computing_certificates_archimedean_qm_univariate' | relative_url }})
- **M.S. in Computer Science**, University of New Mexico, 2016–2020. Advisor was Prof. Deepak Kapur. [Thesis]({{ '/publication/uniform_interpolation_algorithms' | relative_url }})
- **B.S. in Electronics Engineering**, Universidad de las Américas Puebla, 2010–2015. Advisor was Prof. Mauricio Javier Osorio Galindo. [Thesis]({{ '/publication/revisitando_c1' | relative_url }})

## Research Experience

- **Postdoctoral Researcher**, University of New Mexico, Fall 2026–Present. Research on the formal verification of hybrid and quantum systems with Prof. Pavithra Prabhakar.
- **Research Assistant**, University of New Mexico, Fall 2020–Spring 2026. Studied symbolic computation for program analysis and membership certificates in Archimedean quadratic modules with Prof. Deepak Kapur.
- **Research Intern**, Microsoft Research, Summer 2019. Developed a verification engine prototype in $$F^{*}$$ for Bosque, with Mark Marron as mentor.
- **Research Student**, Universidad de las Américas Puebla, 2015–2017. Worked on paraconsistent logics and generated models with clasp, advised by Prof. Mauricio J. Osorio Galindo.
- **Intern**, Universidad de las Américas Puebla, Summer 2015. Implemented graph algorithms to compute Freeman centrality measures for the Innova4D recommendation system with Prof. Ofelia Cervantes Gutierrez.

## Skills

- Imperative: C/C++, Java, Go, Julia, Rust
- Scripting and build tools: Python, Bash, Make
- Functional: Haskell, OCaml, Scala
- Verification: Z3, MathSAT, SMTInterpol, $$F^{*}$$, Prover9, Mace4, Lean
- Symbolic computation: Mathematica, Maple, Macaulay2, Singular
- Document typesetting: $$\LaTeX$$, Pandoc, Madoko, Markdown, Org
- Web development: HTML, CSS, JavaScript, TypeScript, Jekyll

## Publications
  <ul>{% for post in site.publications reversed %}
    {% include archive-single-cv.html %}
  {% endfor %}</ul>
  
## Talks
  <ul>{% for post in site.talks reversed %}
    {% include archive-single-talk-cv.html  %}
  {% endfor %}</ul>

## Teaching and Mentorship

[Teaching experience at the University of New Mexico]({{ '/teaching/' | relative_url }}).

- **Rajesh Upadhayaya**, Ph.D. student, University of New Mexico, Fall 2026–Present. Review his work and discuss formal methods techniques for AI explainability.
- **Brandon Hidalgo**, undergraduate, University of New Mexico, Fall 2024–Spring 2025. Helped him use Singular as he built a Java-based Jupyter notebook interface for a package implementing a [published algorithm](https://dl.acm.org/doi/10.1145/1993886.1993918).
- **Abigail Pribisova**, undergraduate, University of New Mexico, Fall 2022–Spring 2023. Mentored her on implementing an interpolation algorithm for [contiguous arrays with a max diff operator](https://dl.acm.org/doi/pdf/10.1145/3587161). The project produced a [working prototype](https://github.com/typesAreSpaces/AXDInterpolator/tree/caxd-extension) and a poster she presented at the [18th Annual Computer Science Student Conference](https://www.cs.unm.edu/~csgsa/cssc-2023.html).

## Refereeing

### Journals

- Reviewer, [*Theory of Computing Systems*](https://link.springer.com/journal/224), 2026.

### Conferences and workshops

- Subreviewer, [33rd International Conference on Tools and Algorithms for the Construction and Analysis of Systems (TACAS)](https://etaps.org/2027/conferences/tacas/), 2027.
- Reviewer, 13th Latin American Workshop on New Methods of Reasoning, 2020.
- Reviewer, 35th International Conference on Logic Programming, 2019.
- Program committee member, 11th Latin American Workshop on New Methods of Reasoning, 2018.
- Reviewer, 14th Annual Computer Science Student Conference, 2018.
- Reviewer, 17th Latin American Symposium on Mathematical Logic, 2017.
- Reviewer, 10th Latin American Workshop on Logic/Languages, Algorithms and New Methods of Reasoning, 2016.
- Reviewer, 8th Mexican Congress on Artificial Intelligence, 2016.
- Reviewer, 12th International Colloquium on Theoretical Aspects of Computing, 2015.

## Service

- **Graduate Student Representative**, CS Advisory Board, University of New Mexico, 2021–2023. Participated in discussions about department priorities and proposals concerning undergraduate and graduate education, research, and the department’s role within the university.
- **Treasurer**, CS Graduate Student Association, University of New Mexico, 2017–2018. Developed the website for UNM’s 2018 Computer Science Student Conference and tracked internal requisitions.
- **Founding Member**, Clique Student Organization, Universidad de las Américas Puebla, 2014–2015. Helped students develop programming skills for competitions such as the ACM International Collegiate Programming Contest (ICPC).

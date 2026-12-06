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
* Ph.D. in Computer Science, University of New Mexico, 2026
* M.S. in Computer Science, University of New Mexico, 2020
* B.S. in Electronics Engineering, Universidad de las Americas Puebla, 2015
  
## Skills
- Imperative: C/C++, Java, Go, Julia, Rust
- Scripting: Python, Bash, Makefile
- Functional: Haskell, OCaml, Scala
- Verification: Z3, MathSAT, SMTInterpol, $$F^{*}$$, Prover9, Mace4, Lean
- Symbolic/Algebraic: Mathematica, Maple, Macaulay2, Singular
- Document typesetting: $$\LaTeX$$, Pandoc, Madoko, Markdown, Org
- Web design: HTML, CSS, JavaScript, TypeScript, Jekyll

## Publications
  <ul>{% for post in site.publications reversed %}
    {% include archive-single-cv.html %}
  {% endfor %}</ul>
  
## Talks
  <ul>{% for post in site.talks reversed %}
    {% include archive-single-talk-cv.html  %}
  {% endfor %}</ul>

<!--
## Teaching
  <ul>{% for post in site.teaching reversed %}
    {% include archive-single-cv.html %}
  {% endfor %}</ul>
-->
  
## Service and leadership
- CS Advisory Board, University of New Mexico, Graduate Student Representative,
    2021–2023
    - Participated in discussions about departmental affairs, proposed initiatives for graduate and undergraduate students, research, and the department’s role within the university.
- CS Graduate Student Association, University of New Mexico, Treasurer, 2017–2018
    - Developed the website for the 2018 Computer Science Student Conference at UNM and tracked internal requisitions.
- Clique Student Organization, Universidad de las Américas Puebla, Founding
    Member, 2014–2015
    - Helped establish an organization where students could develop programming skills
      for competitions such as the ACM ICPC.

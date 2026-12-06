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
* Ph.D in Computer Science, University of New Mexico, 2026
* M.S. in Computer Science, University of New Mexico, 2020
* B.S. in Electronics Engineering, Universidad de las Americas Puebla, 2015
  
## Skills
- Imperative: C/C++, Java, Go, Julia, Rust
- Scripting: Python, Bash, Makefile
- Functional: Haskell, Ocaml, Scala
- Verification: Z3, Mathsat, SMTInterpol, $$F^{*}$$, Prover9, Mace4, Lean
- Symbolic/Algebraic: Mathematica, Maple, Macaulay2, Singular
- Document typesetting: $$\LaTeX$$, Pandoc, Madoko, Markdown, Org
- Web design: HTML, CSS, Javascript, Typescript, Jekyll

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
    2021 - 2023
    - Participated in discussions about the state of the department and proposals of new initiatives regarding graduate and undergraduate matters, as well as research and the position of the department within the university.
- CS Graduate Student Association, University of New Mexico, Treasurer, 2017-
    2018
    - Developed website for the Computer Science Student Conference 2018 at UNM and keep track of internal requisitions.
- Clique Student Organization, Universidad de las Am\'ericas Puebla, Founder
    Member, 2014 - 2015
    - This organization provided students an environment to develop 
  programming skills for programming competitions like the ACM ICPC.

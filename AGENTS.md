# Repository Guidelines

## Project Overview
This repository is an NC State dissertation/thesis LaTeX project. The primary document entry point is `StudentName-dissertation.tex`, which pulls in front matter from `front.tex`, package and PDF metadata settings from `optional.tex`, chapter files from `Chapter-*`, and appendices from `Appendix-*`.

## Repository Layout
- `StudentName-dissertation.tex`: main manuscript entry point and include order.
- `front.tex`: abstract, copyright, title page, biography, and TOC/list pages.
- `optional.tex`: optional packages, font selection, and PDF metadata.
- `Chapter-*/Chapter-*.tex`: chapter content.
- `Appendix-*/Appendix-*.tex`: appendix content.
- `ncsuthesis.cls`, `*.sty`, `apalike.bst`: local class/style support files.
- `Chapter-1/figs/`: example figure assets used by Chapter 1.

## Build Notes
Preferred manual build sequence:

```bash
pdflatex StudentName-dissertation
bibtex StudentName-dissertation
pdflatex StudentName-dissertation
pdflatex StudentName-dissertation
```

There is also a `Makefile` and `SConstruct`, but both currently reference `YourName-thesis` rather than `StudentName-dissertation`. Update those filenames before relying on `make` or `scons`.

## Editing Guidance
- Keep the `\include{...}` structure in `StudentName-dissertation.tex` unless you are intentionally changing chapter order.
- Replace placeholder metadata in `StudentName-dissertation.tex`, `front.tex`, and `optional.tex` before final submission.
- Treat generated artifacts such as `StudentName-dissertation.pdf` and `StudentNamethesis.run.xml` as build outputs unless there is a deliberate reason to edit or preserve them.
- Store chapter-specific figures alongside the chapter that uses them when practical.

## Verification
After substantive edits, rerun the full LaTeX build sequence and check the output PDF for formatting, bibliography, and front-matter issues.

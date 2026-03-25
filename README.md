# NC State ETD Template Refresh

This repository is an NC State dissertation/thesis LaTeX template centered on
the legacy main file `StudentName-dissertation.tex`. It has been updated to
address ETD guidance that changed after the older 2023-era template refresh,
while keeping the original template usable as a fallback.

This repository is an unofficial community-maintained template update. It is
not officially sponsored by, endorsed by, or maintained by North Carolina
State University, the Graduate School, or the Electronic Theses and
Dissertations (ETD) website/team. Users should always confirm final submission
requirements against current official NCSU guidance.

The repository now supports two workflows:

- `StudentName-dissertation-accessible.tex`
  This is the primary build path for final submission. It targets accessible,
  tagged PDF output using `LuaLaTeX` and TeX Live 2025.
- `StudentName-dissertation.tex`
  This is the legacy fallback path. It preserves the older `pdfLaTeX` workflow
  and most of the original template styling.

Compiler summary:

- Use `StudentName-dissertation-accessible.tex` with the `LuaLaTeX` compiler.
- Use `StudentName-dissertation.tex` with the `pdfLaTeX` compiler.

## What Changed

The following ETD-related updates are included in this repository:

- Added the required Authorship Statement to the front matter after the List of
  Figures and before Chapter 1.
- Added a dedicated accessible build path based on current Overleaf and LaTeX
  tagged-PDF guidance.
- Preserved the existing template margins and retained the `0.5in` footer/page
  number positioning adjustment in the class file.
- Corrected the title-page wording so `degree of` is lowercase, matching ETD
  review expectations.
- Updated build helpers so the repository can build both the accessible and
  legacy variants using the correct main file names.
- Added accessibility helper macros for images and tables so authors can mark
  content up without rewriting the template structure.

## Changes From The Original Template

Relative to the repository's original initial commit, this refresh changes or
adds the following template pieces:

- `front.tex`
  Added the Authorship Statement directly to the front matter after the List of
  Figures.
- `ncsuthesis.cls`
  Preserved the current overall margins, retained the `0.5in` footer/page
  number positioning adjustment, corrected the title-page phrase `degree of` to
  lowercase, added an `authorshipstatement` environment, and added
  accessible-path conditionals so the accessible build can avoid incompatible
  TOC/list formatting behavior.
- `StudentName-dissertation.tex`
  Kept the legacy entrypoint, switched preamble loading to `\input{optional}`,
  and added no-op compatibility macros for accessible images and tables so the
  same source can still compile under the legacy path.
- `StudentName-dissertation-accessible.tex`
  Added as a new primary accessible entrypoint using `\DocumentMetadata` and
  `LuaLaTeX`.
- `optional-accessible.tex`
  Added as a new accessible preamble for the tagged-PDF workflow based on
  TeX Live 2025 guidance.
- `Chapter-1/Chapter-1.tex`
  Updated the sample figure usage to demonstrate the accessibility helper macro
  with placeholder alt text.
- `Makefile`
  Replaced the outdated `YourName-thesis` targets, added separate `legacy` and
  `accessible` workflows, and made the accessible build the default target.
- `SConstruct`
  Replaced the outdated target name, added explicit legacy and accessible build
  commands, and made the accessible build the default target.
- `.gitignore`
  Added repository-specific ignores for LaTeX build products, generated PDFs,
  local zip exports, and editor/OS noise.
- `README.md`
  Added detailed public-facing documentation for the updated ETD workflow,
  accessibility implementation, author responsibilities, and verification
  steps.

The net effect is:

- a new primary accessible `LuaLaTeX` path for final ETD submission
- a preserved legacy `pdfLaTeX` fallback path
- front matter updated for current authorship requirements
- title-page wording corrected to match ETD capitalization expectations
- page numbering adjusted without expanding the scope into broader margin
  changes
- documentation expanded enough for public release and advisor review

## Build Workflows

### Primary accessible build

Use this path for the final ETD PDF when accessibility is required.

Requirements:

- Overleaf or local TeX installation using TeX Live 2025
- `LuaLaTeX`

Manual build:

```bash
lualatex StudentName-dissertation-accessible
bibtex StudentName-dissertation-accessible
lualatex StudentName-dissertation-accessible
lualatex StudentName-dissertation-accessible
```

Make target:

```bash
make accessible
```

Overleaf settings:

- Main file: `StudentName-dissertation-accessible.tex`
- Compiler: `LuaLaTeX`
- TeX Live version: 2025

### Legacy fallback build

Use this only when the accessible build is not yet available or when you need
to compare against the older template behavior.

Manual build:

```bash
pdflatex StudentName-dissertation
bibtex StudentName-dissertation
pdflatex StudentName-dissertation
pdflatex StudentName-dissertation
```

Make target:

```bash
make legacy
```

## Accessibility Implementation

The accessible build follows the current Overleaf guidance for tagged PDFs:

- `\DocumentMetadata` is declared before `\documentclass`
- `tagging=on`
- `tagging-setup={math/setup=mathml-SE}`
- `pdfstandard=ua-2`
- `lang=en-US`
- `LuaLaTeX` is used so MathML structure-element tagging is available
- `unicode-math` is loaded so mathematical characters map cleanly to Unicode

The accessible build intentionally keeps the implementation narrow. It does not
attempt to redesign the thesis format, change margins, or change the overall
ETD page layout. It only adds the mechanics needed for a tagged PDF workflow
and removes styling behavior that is currently incompatible with tagged PDF.

## Styling Differences Between Paths

The legacy path keeps the older decorative chapter styling and the original
table-of-contents/list formatting stack.

The accessible path may differ slightly in these areas because some packages
used by the older template are not currently reliable for tagged PDF output.
In particular:

- `fncychap` remains in the legacy path
- `tocloft`-specific formatting is bypassed in the accessible path

These differences are limited to the accessible build path. The legacy build is
left available for comparison and fallback use.

### Why the accessible build may look different

This styling change was not made because NCSU explicitly requires a plainer
visual design. It was made as a conservative compatibility decision for tagged
PDF output.

The current Overleaf accessibility guidance says authors should compare their
package list against the LaTeX Tagged PDF Project compatibility status and be
cautious with packages that alter document structure or create complex layouts.

The current LaTeX Tagged PDF Project status page lists:

- `fncychap` as currently incompatible
- `tocloft` as currently incompatible
- `sectsty` as partially compatible

Because the original template uses these packages to control chapter and
contents/list appearance, the accessible path bypasses the most problematic
pieces by default. That choice was intended to reduce the risk of producing a
tagged PDF that looks correct visually but fails accessibility structure checks.

If future validation shows that the legacy styling can be preserved while still
passing the accessibility checks required for final submission, the accessible
path can be relaxed accordingly.

Sources:

- Overleaf accessibility guidance:
  <https://docs.overleaf.com/writing-and-editing/creating-accessible-pdfs>
- LaTeX Tagged PDF Project package compatibility status:
  <https://latex3.github.io/tagging-project/tagging-status/>

## Authorship Statement

NCSU now requires an Authorship Statement in the preliminary pages after the
lists and before Chapter 1. This repository now places that content directly in
`front.tex`.

Authors should replace the placeholder text with dissertation-specific content
covering:

- chapter-by-chapter authorship and contribution statements
- publication, adaptation, or copyright-permission notes where applicable
- generative-AI disclosure

The default placeholder block is intentionally generic so it can be adapted for
dissertations, theses, and committee-specific expectations.

## Accessibility Macros For Authors

The template provides lightweight helper macros so authors can add the metadata
required by the accessible build while keeping the legacy build compatible.

### Images with alt text

```latex
\ncsuincludegraphics[width=\textwidth]{Meaningful description of the figure}{path/to/figure.png}
```

Use this for figures that convey content and therefore need alternative text.

### Decorative images

```latex
\ncsuartifactgraphics[width=\textwidth]{path/to/decorative-image.png}
```

Use this only when the image is decorative and should be ignored by screen
readers.

### Images that represent a single character

```latex
\ncsuactualtextgraphics[width=1em]{B}{path/to/image.png}
```

Use this when the image is effectively a picture of one Unicode character.

### Data tables

Before a data table, identify the header row or rows:

```latex
\ncsutableheaderrows{1}
\begin{tabular}{lr}
Item & Quantity \\
\hline
Widgets & 42 \\
Gadgets & 13
\end{tabular}
```

### Presentation tables

For layout-only tables, mark the table as presentation:

```latex
\ncsupresentationtable
\begin{tabular}{cc}
...
\end{tabular}
```

## Author Responsibilities

The template can only provide the technical foundation for an accessible PDF.
Authors are still responsible for the accessibility of the document content.

Authors should:

- replace all placeholder alt text with meaningful figure descriptions
- avoid using manual formatting to fake headings
- use standard sectioning commands such as `\chapter`, `\section`, and
  `\subsection`
- keep table structure simple and identify header rows
- avoid unnecessary forced line breaks such as `\\` used only for appearance
- fix all LaTeX errors before treating the PDF as submission-ready
- review the final PDF with accessibility tools and manual inspection

## Verification Checklist

Before treating the repository changes as ready to commit or publish, verify the
following in Overleaf or a local TeX Live 2025 installation:

- `StudentName-dissertation-accessible.tex` compiles successfully with
  `LuaLaTeX`
- `StudentName-dissertation.tex` still compiles with `pdfLaTeX`
- the Authorship Statement appears after the List of Figures
- the page number/footer placement still matches the intended `0.5in`
  positioning
- figures using the helper macros compile correctly
- the PDF includes tags and document metadata
- bibliography, TOC, LoT, and LoF still render correctly

Recommended follow-up checks:

- inspect the accessible PDF in Acrobat or another tag-aware PDF tool
- run PAC, Acrobat accessibility checks, veraPDF, or comparable validators
- perform NCSU's manual accessibility review before submission

## Files Most Relevant To This Refresh

- `StudentName-dissertation.tex`
  Legacy fallback entrypoint
- `StudentName-dissertation-accessible.tex`
  Primary accessible entrypoint
- `front.tex`
  Front matter including the Authorship Statement
- `optional.tex`
  Legacy optional package stack
- `optional-accessible.tex`
  Accessible optional package stack
- `ncsuthesis.cls`
  Core class file including page-number placement and accessible-path
  conditional behavior
- `Makefile`
- `SConstruct`

## Notes For Public Release

If this repository is published publicly, the README should be read as
implementation guidance for the template itself, not as a guarantee that every
dissertation built from it will automatically satisfy accessibility review.

The accessible path provides the current best-effort LaTeX workflow based on:

- current NCSU ETD authorship/accessibility requirements
- current Overleaf accessible PDF documentation
- current LaTeX tagged-PDF package compatibility guidance

Template users still need to supply accurate content, descriptions, and final
manual review.

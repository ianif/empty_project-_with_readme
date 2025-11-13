# Thesis Template (LaTeX)

This repository contains a LaTeX thesis skeleton aligned with the task’s technical specifications. It includes front matter, chapters, appendices, APA 7 references via `biblatex`/`biber`, glossary/acronyms, and a build/packaging workflow.

## Structure
- thesis/main.tex — entry point
- thesis/preamble.tex — packages, metadata, numbering (roman front matter, arabic body)
- thesis/frontmatter/* — title page, abstract, acknowledgments, acronyms
- thesis/chapters/* — chapter skeletons
- thesis/appendices/* — PHQ-9/PHQ-8, BFI-2-XS, consent, availability
- thesis/figures/* — example TikZ figure
- thesis/references.bib — normalized references
- .latexmkrc, Makefile — continuous build with error-as-fail semantics and packaging

## Build
Requirements: TeX Live (2022+), `biber`, `latexmk`.

- Build PDF: `make pdf`
- Watch and rebuild continuously: `make watch`
- Clean: `make clean`

Outputs are placed in `thesis/out/`.

## Validation / Lint
- Undefined refs/citations fail the build via `.latexmkrc`. Inspect `thesis/out/main.log`.
- Search for TODO/TBD/FIXME/??: `make lint`
- Manually check PDF metadata and embedded fonts: `make check` (uses `pdfinfo`/`pdffonts` if available).

## Packaging
- Create submission ZIP: `make zip` (includes sources and README, excludes build artifacts).

## Notes
- Replace placeholders: thesis title/author, advisor, IRB ID, repository URL.
- Ensure all figures are vector or high-resolution; include alt text in captions using the `\\alt{...}` macro where appropriate.
- Maintain consistent terminology: US English, “depression risk,” PHQ-9/PHQ-8, Big Five, BFI-2-XS, AUC/PR-AUC/F1/ECE.


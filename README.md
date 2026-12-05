# HKUST CSE PQE Report & Thesis LaTeX Template

A clean, modular LaTeX template primarily designed for **HKUST Department of Computer Science and Engineering (CSE) PhD students** drafting their **PhD Qualifying Examination (PQE) report** (also compatible with standard HKUST MPhil/PhD theses and other departments/program offices).

Formatted to comply with the **2026 HKUST CSE PQE report format requirements**, and adapted from [`Cheedoong/hkust-latex-thesis`](https://github.com/Cheedoong/hkust-latex-thesis).

> **Note:** Formatting rules may evolve over time—please double-check the latest official CSE PQE guidelines before final submission.

## Key Features

- **Tailored for HKUST CSE PhD PQE (`\documentclass[PQE]{ustthesis}`)**:
  - Follows the **2026 HKUST CSE PQE format** out of the box.
  - Defaults the title-page submission line to `"A PhD Qualifying Examination Report Submitted to"`.
  - Places the **Abstract** immediately after the **Title Page**.
  - Automatically omits the **Copyright notice**, **Authorization Page**, **Signature Page**, and **Acknowledgments** page that are only needed for final thesis submission.
- **Full HKUST Thesis compatibility**: Remove `[PQE]` (`\documentclass{ustthesis}`) to restore all standard HKUST MPhil/PhD thesis front-matter pages.
- **Built-in `[ProgramOffice]` option**: Combine as `\documentclass[PQE,ProgramOffice]{ustthesis}` (or `\documentclass[ProgramOffice]{ustthesis}`) for interdisciplinary programs that use `<Name> Program Office` and `Associate Director` instead of `Department of <Name>` and `Head of Department`.
- **Clean typography & layout**: Palatino serif body text, Euler math (`eulervm`), Helvetica sans-serif, Courier monospace, `microtype`, clickable `hyperref` links, and clean A4 geometry.
- **Modular structure with ready-to-compile examples**: Separated `preamble.tex`, chapter-by-chapter files under `chapters/`, and working examples of figures, subfigures (`subcaption`), `booktabs`/`multirow` tables, definitions/theorems/proofs, algorithms, equations, and BibTeX citations.
- **Overleaf & local ready**: Compiles cleanly with `pdflatex` + `bibtex` (via Overleaf, `latexmk`, or `make`).

## Directory Structure

```text
.
├── main.tex                    # Main entry point (metadata & chapter order)
├── preamble.tex                # Packages, page geometry, fonts, and macros
├── ustthesis.cls               # HKUST document class ([PQE] & [ProgramOffice])
├── references.bib              # BibTeX bibliography database
├── chapters/
│   ├── abstract.tex            # Abstract (placed right after Title Page)
│   ├── acknowledgments.tex     # Acknowledgments (omitted in [PQE] mode)
│   ├── chap1-introduction.tex  # Chapter 1: Introduction
│   ├── chap2-preliminaries.tex # Chapter 2: Preliminaries & Problem Definition
│   ├── chap3-methodology.tex   # Chapter 3: Taxonomy / Methodology
│   ├── chap4-evaluation.tex    # Chapter 4: Evaluation Protocols
│   ├── chap5-challenges.tex    # Chapter 5: Challenges & Future Directions
│   └── chap6-conclusion.tex    # Chapter 6: Conclusion
├── figures/
│   └── example-diagram.pdf     # Placeholder vector figure (replace with yours)
├── Makefile                    # Convenience build targets (`make`, `make clean`)
└── .latexmkrc                  # Default latexmk config (pdflatex + bibtex)
```

## Quick Start

### Option 1: Overleaf (Recommended for Students)

1. Download this repository as a ZIP (or import directly from GitHub in Overleaf).
2. Upload the ZIP to Overleaf (`New Project` -> `Upload Project`).
3. Ensure the compiler is set to **pdfLaTeX** (default) and the main document is `main.tex`.
4. Edit your metadata in `main.tex` and start writing in `chapters/`.

### Option 2: Local Compilation (macOS / Linux / Windows)

Make sure you have a full TeX distribution installed (e.g., TeX Live / MacTeX / MiKTeX).

```bash
# Build main.pdf (uses latexmk if installed, otherwise pdflatex + bibtex)
make

# Or run latexmk directly
latexmk -pdf main.tex

# Remove auxiliary build files
make clean

# Remove auxiliary files and main.pdf
make distclean
```

## Customization Guide

1. **Edit Metadata (`main.tex`)**: Update `\title`, `\author`, `\degree` (`\PhD` or `\MPhil`), `\subject`, `\department`, `\advisor`, `\depthead`, and `\defencedate{YYYY}{MM}{DD}`.
2. **Customize Title-Page Wording (Optional)**: In `[PQE]` mode, the title page defaults to `"A PhD Qualifying Examination Report Submitted to"` (and `"A Thesis Submitted to"` in standard thesis mode). To override it, uncomment `\documenttype{...}` in `main.tex`:
   ```latex
   \documenttype{A Thesis Submitted to}
   ```
3. **Switch Between PQE Report and Thesis Mode**:
   - PQE report: `\documentclass[PQE]{ustthesis}`
   - Standard HKUST thesis: `\documentclass{ustthesis}`
   - Program Office (e.g., BDT / AI / Interdisciplinary): `\documentclass[PQE,ProgramOffice]{ustthesis}`
4. **Adjust Margins (`preamble.tex`)**: Defaults to A4 with `left=40mm, right=25mm, top=25mm, bottom=25mm` (standard HKUST binding margin). For symmetric margins in an electronic-only PQE report, uncomment the alternative `geometry` line in `preamble.tex`.
5. **List of Figures / Tables**: Uncomment `\listoffigures` and/or `\listoftables` in `main.tex` if desired.
6. **Figures**: Place `.pdf`, `.png`, or `.jpg` figures under `figures/` and include them with `\includegraphics[width=0.9\textwidth]{figures/your-figure}`.

## Acknowledgments & Upstream Credits

This template is adapted from and builds upon the work of earlier HKUST LaTeX thesis template maintainers:

- [`Cheedoong/hkust-latex-thesis`](https://github.com/Cheedoong/hkust-latex-thesis) — Direct upstream template ("A Better HKUST LaTeX Thesis Template") introducing Palatino/Euler typography and 2009 HKUST guideline updates.
- [`wenbinf/hkust-mphil-thesis`](https://github.com/wenbinf/hkust-mphil-thesis) — Upstream parent repository by Wenbin Fang.
- [`hou-dao/HKUSTthesis`](https://github.com/hou-dao/HKUSTthesis) and [`fcyu/HKUST_PhD_thesis_Latex`](https://github.com/fcyu/HKUST_PhD_thesis_Latex) — Referenced by upstream `Cheedoong/hkust-latex-thesis`.
- **HKUST `ustthesis.cls` original authors**: Kam-Fai Chan (`v1.0`–`v2.1`), Alan Zhuang (`v2.2`), Chee-Wai Yeung (`ustthesis.sty`), and earlier Duke/Wisconsin LaTeX thesis style contributors.

> **Note on Licensing**: Upstream repositories (`Cheedoong/hkust-latex-thesis`, `wenbinf/hkust-mphil-thesis`) and `ustthesis.cls` do not specify an explicit open-source license; copyright for `ustthesis.cls` remains with its original authors. The PQE adaptations, modular chapter placeholders, and documentation in this template are shared for academic use by HKUST students.

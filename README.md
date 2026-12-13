# respirometry

A Claude skill for mitochondrial bioenergetics data: Oroboros O2k runs, Seahorse plates, ATP production and P/O assays, taken from raw export through normalization, QC, statistics and publication figures.

The reason it exists is that a respirometry number depends as much on the denominator and the QC as on the biology. A 40% difference in JO2 can come entirely from a protein assay or one chamber with a bad seal, so the skill does normalization and QC before interpretation, every time, and reports both.

## What it does

1. Establishes the platform, preparation, the SUIT protocol actually run, the normalizer and what n really is (animals, not chambers).
2. Normalizes to the field's units and keeps raw alongside normalized, flagging the things that quietly wreck a dataset — background correction, protein assay provenance, mixed normalizers across panels.
3. Runs QC and reports what failed: outer membrane integrity, coupling, oxygen limitation, chamber and day effects, whether marked intervals were actually at steady state.
4. Uses a model that respects chambers-within-animal and repeated states rather than a grid of t-tests.
5. Plots in a consistent publication style and supplies the values a Methods section needs.

DatLab `.DLD` files are a proprietary binary format that neither Python nor R can read. The skill says so and asks for the DatLab mark export rather than pretending otherwise.

## Contents

- `SKILL.md`
- `references/suit-and-qc.md` — coupling-state vocabulary (LEAK / OXPHOS / ET / ROX), substrate steps, flux control ratios, RCR, P/O, the QC tests and what a Methods section has to report
- `assets/jo2_plot_template.R` — the JO2 figure as a working template: `theme_prism`, mean ± SEM bars with points over them via `geom_beeswarm`, states dodged by group, dashed separators, plotmath *J*O₂ axis label. Reports dropped rows instead of discarding them silently

## Requirements

- R with tidyverse, readxl, ggprism, ggbeeswarm, ggpubr for the plot template
- `xlsx` skill for reading exports
- Companion skills, not bundled: `lgtm`, `beep-boop-not`; `manuscript-prep` writes the Methods section this skill supplies values for

## A warning about the bundled reference

`references/suit-and-qc.md` was written from memory and is dated. Concentrations, thresholds and QC criteria are marked as prompts to check, not authority — verify against the Oroboros MiPNet protocols and the lab's own SOP.

## Status

Built from working O2k analyses rather than tested end to end. The R template is bracket-balanced but hasn't been run, since R isn't installed on the machine it was written on.

## License

Copyright (C) 2026 Stephen Decker

Licensed under the GNU General Public License v3.0. See [LICENSE](LICENSE).

You may use, modify and redistribute this, including commercially. Derivative
works must carry the same license and keep this notice, so the credit and the
freedoms travel together.

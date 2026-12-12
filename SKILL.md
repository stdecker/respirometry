---
name: respirometry
description: Analyze high-resolution respirometry and mitochondrial bioenergetics data - Oroboros O2k/DatLab runs, Seahorse plates, ATP production assays, P/O ratios, flux control ratios - from raw export through normalization, QC, statistics and publication plots. Use whenever the user mentions O2k, DatLab, .DLD files, JO2, respirometry, SUIT protocols, oxygen flux, leak or OXPHOS respiration, RCR, flux control ratios, P/O, Seahorse, OCR, ECAR, or asks to analyze, normalize, QC or plot mitochondrial respiration or ATP production data, even if they only say "here's my O2k data, what does it look like?". Also use when writing the respirometry Methods section of a manuscript, because the normalization and QC decisions have to be reported.
---

# respirometry

Analyze mitochondrial bioenergetics data and get it to the point where it can go in a figure or a Methods section. Stephen's main platform is the Oroboros O2k (DatLab), in permeabilized tissue and isolated mitochondria, typically kidney and skeletal muscle, with ATP production and P/O work alongside.

Follow `lgtm` (change what was asked, report what matters, keep it short) and `beep-boop-not` for any prose.

The thing that makes respirometry easy to get wrong is that the number depends as much on the denominator and the QC as on the biology. A 40% difference in JO2 can come entirely from a protein assay or from one chamber with a leaky seal. So normalization and QC come before interpretation, every time, and both get reported.

## Step 1: Find out what you've got

Before touching numbers, establish:

- **Platform and file type.** DatLab `.DLD` is a proprietary binary — you can't read it directly, and neither can Python or R. The analysis has to run on what DatLab exported (usually an `.xlsx` or `.csv` of marked steady-state rates, or a full time-series export). If only `.DLD` files exist, say so and ask for the export rather than guessing; DatLab exports marks via **File > Export > Marks to Text/Excel**.
- **Preparation.** Permeabilized fibers or tissue, isolated mitochondria, intact cells, or homogenate. This decides which QC tests apply and what the units mean.
- **The SUIT protocol actually run**, in order, with the substrate, uncoupler and inhibitor at each step. Don't assume a standard protocol — ask or read it off the marks. Stephen's kidney and muscle work has used PGM → PGMD → PGMDS → FCCP sequences, but the states vary by experiment and the mark names in the export are the ground truth.
- **The normalizer**: protein (BCA), wet weight, CS activity, cell count, mtDNA. Which one, and where those values live.
- **Design**: n, what n *is* (animals, not chambers — two chambers from one animal are not n = 2), groups, cohorts, sex, whether runs were blinded or randomized across chambers and days.

`references/suit-and-qc.md` has the state definitions, the derived ratios and the QC criteria worth checking. Read it when you get to Steps 2 and 3.

## Step 2: Normalize, and say what you did

Compute flux in the units the field expects — for O2k work, pmol O₂·s⁻¹·mg protein⁻¹ — and carry the raw and normalized values side by side so the normalization can be checked or redone.

Things that quietly wreck a dataset here:

- **Background/instrumental correction.** O2k flux needs the instrumental background correction applied; whether DatLab already applied it depends on how the run was set up. Check rather than assume, because an uncorrected LEAK rate is wrong by a larger fraction than an uncorrected OXPHOS rate.
- **The protein assay.** BCA on a detergent-free fiber prep, standards run on the same plate, dilutions within the linear range. If protein came from a different plate or day than the respirometry, note it.
- **Chamber volume and any additions** that changed it.
- **One normalizer per figure.** Switching between protein and wet weight across panels makes the figure unreadable.

Flux control ratios (internally normalized to a reference state) are worth computing alongside the absolute flux, because they separate "fewer mitochondria" from "worse mitochondria". A difference in absolute JO2 that disappears in the FCR is a content difference, not a quality difference — that distinction is usually the point of the experiment, and it belongs in the Results.

## Step 3: QC before interpretation

Run these and report what failed, not just what passed:

- **Outer membrane integrity** (cytochrome c response) for permeabilized preps and isolated mitochondria.
- **Coupling**: the LEAK/OXPHOS relationship, or RCR where that's the convention in use. A prep with poor coupling at baseline can't support claims about substrate-specific differences.
- **Oxygen limitation.** Flux measured in a falling O₂ range near the diffusion limit is not comparable to flux measured at high O₂, and permeabilized fibers are the usual offender.
- **Chamber and day effects.** Plot by chamber and by run date before plotting by group. If chamber or day explains more variance than group, that's the finding, and it has to be dealt with before anything else.
- **Steady state.** A mark placed on a drifting trace gives a rate that depends on where the mark went. Where the time-series export is available, check that marked intervals are actually flat.

Exclusions get a stated rule, applied to all groups, decided from QC and not from the outcome. Write the rule down with the n lost per group, because that goes in the Methods and a reviewer will ask.

## Step 4: Statistics

Chambers within an animal, and repeated states within a chamber, are not independent. A two-way design across states and groups is the usual structure, so use a model that respects it (mixed model with animal as a random effect, or a repeated-measures ANOVA) rather than a grid of t-tests across states.

Say what the error bars are, report precise P values rather than thresholds, and give the effect with its direction and magnitude in the units of the measurement. If the comparison the user wants isn't supported by the design — n of 3, or one cohort — say so plainly once and carry on with the analysis.

## Step 5: Plots

Stephen's house style for these figures, taken from his existing R analyses: `theme_prism()` with `scale_fill_prism()`, mean ± SEM bars with black outlines, individual points over the bars via `geom_beeswarm`, states on the x axis dodged by group, dashed vertical separators between states, y axis expanded from zero with explicit breaks, and the axis label as a plotmath expression (*J*O₂, pmol O₂/sec/mg protein). `assets/jo2_plot_template.R` is that figure as a working template — start from it rather than rebuilding it.

Two notes on it. Faceting by cohort next to the combined panel is a useful diagnostic and usually not the final figure. And `stat_compare_means` draws a convenient default comparison that often isn't the model you actually fit in Step 4 — if the reported statistic and the plotted statistic differ, fix the plot to match the model.

If the target journal asks for SD rather than SEM (APS journals do), switch it there and say so, since it changes how the figure reads.

## Step 6: Hand off

Report in this order: what the data are, what normalization was applied, what QC found and what was excluded under which rule, the result with its statistics, and then the figures and the files written. Flag anything that needs a value you didn't have.

For the Methods section, the respirometry paragraph needs the instrument and software version, the medium, temperature, chamber volume, the SUIT protocol in order with concentrations, the background correction, the normalizer and its assay, the QC criteria and exclusions, and how n was defined. `manuscript-prep` writes the section; this skill supplies those values.

## Other platforms

Seahorse work differs in the places that matter: OCR and ECAR rather than O₂ flux, per-well normalization, plate and edge effects, and injection-strategy parameters (basal, ATP-linked, maximal, non-mitochondrial, spare capacity) computed from assay intervals rather than marks. The order here still holds — establish the design, normalize, QC, model, plot — but don't carry O2k QC tests or units across. ATP production assays bring their own standard curve and linearity checks, and P/O requires the ADP addition to be known precisely, so check that before computing it.

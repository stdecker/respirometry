# SUIT states, derived ratios and QC

**Written from memory on 2026-12-11 and not verified against primary sources.** Treat every concentration, threshold and criterion below as a prompt to check, not as the authority. Verify against the Oroboros MiPNet protocols (`https://wiki.oroboros.at/`, and the MiPNet PDFs in Box under `PhD Files/LayecLab/O2K/`), the Gnaiger *Mitochondrial Pathways and Respiratory Control* blue book, and the lab's own SOP (`Box/FunaiLab/Protocols/Protocols from Funai Lab/SOP for running an O2K Experiment.docx`). When you confirm an item, replace it here with the source and date.

## Coupling states

The terminology matters because reviewers in this field are strict about it.

| State | What it is | How it's reached |
|---|---|---|
| LEAK | Respiration compensating proton leak, no ADP phosphorylation | Substrates without ADP, or with an ATP synthase inhibitor (oligomycin) |
| OXPHOS (P) | Coupled respiration at saturating ADP | Substrates + saturating ADP |
| ET / maximal uncoupled (E) | Noncoupled electron transfer capacity | Stepwise uncoupler titration (FCCP or CCCP) to peak flux |
| ROX | Residual oxygen consumption, non-mitochondrial | After inhibiting the pathway (rotenone + antimycin A, or antimycin A alone) |

ROX is subtracted from the other states before ratios are computed. Whether DatLab has already done this depends on the run setup — check.

"State 3" and "state 4" are the older isolated-mitochondria vocabulary and don't map cleanly onto permeabilized-tissue work. Use LEAK/OXPHOS/ET for anything new, and if a prior dataset used the old terms, say which is which rather than silently converting.

## Pathway control (substrate steps)

The common additions, in roughly the order they're titrated. Concentrations vary by protocol and preparation — read them off the run, don't assume.

- **Pyruvate + glutamate + malate (PGM)**: NADH-linked (Complex I) substrates
- **+ ADP (PGMD)**: moves from LEAK to OXPHOS on the CI pathway
- **+ Succinate (PGMDS)**: adds the Complex II pathway, giving convergent CI+CII electron input
- **+ FCCP**, titrated stepwise to peak: ET capacity
- **Rotenone**: inhibits CI, isolating the CII contribution
- **Antimycin A**: inhibits CIII, giving ROX
- **Cytochrome c**: integrity test, not a pathway step (below)
- **Ascorbate + TMPD**: Complex IV, measured separately because of chemical background

Palmitoylcarnitine and octanoylcarnitine steps appear in fatty-acid oxidation protocols and need malate present to sustain flux.

## Derived values

**Flux control ratio (FCR)**: a state's flux divided by a common reference state in the same chamber, usually ET capacity. Internally normalized, so it's independent of mitochondrial content and of the protein assay. Report alongside absolute flux, not instead of it.

**Respiratory control ratio (RCR)**: OXPHOS divided by LEAK. Sensitive to prep quality. A low RCR usually means a damaged prep rather than interesting biology.

**LEAK control ratio**: LEAK divided by ET capacity. A rise here with no change in ET is the signature usually read as increased uncoupling.

**Excess E-P capacity**: how much ET capacity exceeds OXPHOS capacity, i.e. the extent to which the phosphorylation system limits flux.

**P/O ratio**: ATP produced per oxygen atom consumed. Requires a precisely known ADP addition and a flux measured over the linear ADP-consuming interval. The theoretical maxima differ by pathway (CI-linked higher than CII-linked), so compare P/O only within a pathway. Small errors in the ADP bolus translate directly into the ratio, so the ADP stock concentration should be verified rather than assumed.

## QC criteria

**Outer membrane integrity (cytochrome c test).** Added exogenous cytochrome c should produce little or no flux increase in an intact prep; a substantial increase means ruptured outer membranes. The acceptable increase is prep- and lab-specific — set the threshold from the lab's own historical runs and apply it to all groups. A failing prep can't support substrate- or pathway-specific claims.

**Oxygen dependence.** Permeabilized fibers develop diffusion limitation as chamber O₂ falls. Protocols commonly hyperoxygenate for this reason. Compare flux measured in comparable O₂ ranges, and treat a rate measured near the limit as suspect.

**Chamber background.** The instrumental background correction (sensor consumption and back-diffusion) is calibrated per chamber and matters most at low flux — meaning LEAK states and ROX, where an uncorrected background is a large fraction of the signal.

**Steady state.** A mark on a drifting interval gives a rate determined by mark placement. Where the time-series export exists, confirm marked intervals are flat; where it doesn't, note that mark placement couldn't be checked.

**Chamber and day.** With two chambers and multi-day runs, chamber and run date are nuisance variables that often carry real variance. Plot by both before plotting by group.

**Blebbistatin** is used in permeabilized fiber work to prevent contraction; if it was omitted, mechanical artifacts are a candidate explanation for high variance.

## Reporting

What a respirometry Methods section needs, and what reviewers ask for when it's missing:

- instrument and software version (O2k model, DatLab version)
- respiration medium (e.g. MiR05) and its composition or reference, temperature, chamber volume
- preparation: permeabilization agent and concentration, tissue mass or protein per chamber
- the SUIT protocol in order, with final chamber concentrations
- whether instrumental background and ROX corrections were applied
- the normalizer and the assay behind it
- QC tests, their criteria, and exclusions with n lost per group
- how n was defined, and how chambers were assigned across groups and days

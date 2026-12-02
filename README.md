# Transcriptomic Profiling of Granulosa Cells in Polycystic Ovary Syndrome

**Status:** In progress — dataset verification and analysis workflow setup.

## Research question

Which gene-expression patterns and biological pathways are associated with polycystic ovary syndrome (PCOS) in human ovarian granulosa cells, and do the observed associations differ between the normal-weight and obese groups represented in this study?

## Dataset

- **GEO accession:** [GSE80432](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE80432)
- **Organism:** *Homo sapiens*
- **Sample type:** Ovarian granulosa cells
- **Technology:** Expression profiling by microarray
- **Platform:** [GPL6244 — Affymetrix Human Gene 1.0 ST Array](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GPL6244)
- **Samples:** 16
- **Study design:** Four groups, with four samples per group: normal-weight non-PCOS, normal-weight PCOS, obese non-PCOS, and obese PCOS.

The GEO record describes participants who underwent IVF or ICSI. The dataset therefore represents granulosa-cell samples collected in an assisted-reproduction setting, not an unselected population of all people with PCOS.

## Planned comparisons

1. PCOS vs non-PCOS within the normal-weight group.
2. PCOS vs non-PCOS within the obese group.
3. If supported by the verified metadata and model diagnostics, an exploratory model including PCOS status, weight category, and their interaction.

The interaction asks whether the PCOS-associated expression difference varies by weight category. With four samples per group, estimates will be imprecise and interaction results will be treated cautiously.

## Planned workflow

1. Verify sample annotations, group labels, and available processed/raw data from GEO.
2. Inspect metadata and expression distributions; document quality-control decisions.
3. Prepare platform-specific probe annotation and an analysis-ready expression matrix.
4. Perform differential-expression analysis using an appropriate linear-model workflow (planned: **limma**), after confirming data format and preprocessing.
5. Apply multiple-testing correction and report effect sizes alongside adjusted p-values.
6. Explore relevant biological processes and pathways.
7. Interpret findings in the context of granulosa-cell biology and the study population.

## Repository structure

- `data/raw/` — source data downloaded from GEO (large source files may be linked rather than committed)
- `data/processed/` — documented, analysis-ready data products
- `scripts/` — reproducible R scripts
- `results/tables/` — analysis tables
- `results/figures/` — generated figures
- `references/` — papers and data-source notes
- `notebook/` — research log and decisions

## Reproducibility

The analysis will be performed in R. Script versions, package information, data provenance, sample exclusions, and analysis parameters will be recorded. No results will be reported until the corresponding analysis has been run and checked.

## Important limitations

- Small sample size: four samples per design cell.
- Granulosa-cell expression does not represent every tissue involved in PCOS.
- Participants were recruited in an IVF/ICSI context, which limits generalisability.
- The study's weight-category definitions and sample annotations will be checked against the original GEO record and publication before analysis.
- Differential expression and enrichment are exploratory associations; they do not establish causation, provide a clinical diagnosis, or validate a diagnostic test.

## Data source

NCBI Gene Expression Omnibus: [GSE80432](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE80432).

## Author

MSc Biotechnology student — independent learning and research portfolio project.

# Technical Efficiency Estimation Across ESS Waves (2011–2022)

Stochastic frontier estimation of smallholder technical efficiency (TE) using
five waves of the Ethiopia Socioeconomic Survey (ESS), part of the World
Bank's LSMS-ISA panel.

## Overview

This repository builds a harmonized panel dataset spanning **ESS Waves 1–5
(2011/12 – 2021/22)** and estimates Battese-Coelli (1992/1995) stochastic
frontier models using Stata's `sfpanel` package to recover farm-level and
time-varying technical efficiency scores.

## Data

- **Source:** [LSMS-ISA Ethiopia Socioeconomic Survey](https://microdata.worldbank.org/index.php/catalog/lsms), World Bank
- **Waves used:** 2011–12, 2013–14, 2015–16, 2018–19, 2021–22
- **Access:** Public, registration required via the World Bank Microdata
  Library. Raw survey files are **not included** in this repository — see
  `docs/data_access.md` for instructions on obtaining and placing them in
  `data/raw/`.

## Repository structure

```
.
├── do/                     # All Stata do-files, run in sequence
│   ├── 00_master.do        # Runs the full pipeline end-to-end
│   ├── 01_clean_wave*.do   # Per-wave cleaning and harmonization
│   ├── 02_build_panel.do   # Appends waves into a balanced/unbalanced panel
│   ├── 03_construct_vars.do# Constructs frontier inputs/outputs, controls
│   └── 04_sfa_estimation.do# Battese-Coelli SFA models, TE score extraction
├── data/
│   ├── raw/                # Untouched source files (gitignored)
│   └── processed/          # Cleaned/derived .dta files (gitignored)
├── output/
│   ├── tables/              # Regression and summary output
│   └── figures/              # TE distribution plots, trends over waves
├── docs/
│   └── data_access.md        # How to obtain and place LSMS-ISA data
└── README.md
```

## Requirements

- Stata 17+ (tested on Stata 18)
- User-written package: [`sfpanel`](https://ideas.repec.org/c/boc/bocode/s458553.html) (install via `ssc install sfpanel`)

## Reproducing the analysis

```stata
do do/00_master.do
```

This runs cleaning → panel construction → variable construction → SFA
estimation in sequence, writing all intermediate files to `data/processed/`
and final output to `output/`.

## Method

Technical efficiency is estimated via a translog stochastic production
frontier following Battese & Coelli (1992, 1995), allowing efficiency to
vary over time and be explained by farm/household-level covariates.

## Citation

If you use this code, please cite the accompanying paper (citation to be
added upon publication).

## License

MIT — see `LICENSE`.

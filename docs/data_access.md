# Accessing the LSMS-ISA Ethiopia Socioeconomic Survey (ESS) Data

This project uses public microdata from the World Bank's Living Standards
Measurement Study – Integrated Surveys on Agriculture (LSMS-ISA), Ethiopia
Socioeconomic Survey (ESS).

## Steps

1. Register for an account at the [World Bank Microdata Library](https://microdata.worldbank.org/index.php/catalog/lsms).
2. Search for "Ethiopia Socioeconomic Survey" and select the wave(s) needed:
   - ESS Wave 1 (2011–12)
   - ESS Wave 2 (2013–14)
   - ESS Wave 3 (2015–16)
   - ESS Wave 4 (2018–19)
   - ESS Wave 5 (2021–22)
3. Download the household, post-planting, and post-harvest agriculture
   modules for each wave.
4. Place the raw `.dta`/`.csv` files under `data/raw/wave1/`, `data/raw/wave2/`,
   etc., matching the paths referenced in `do/01_clean_wave*.do`.

## Note

Raw data files are excluded from version control via `.gitignore`. Anyone
cloning this repository will need to complete the steps above before running
`do/00_master.do`.

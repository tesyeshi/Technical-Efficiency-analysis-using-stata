*-----------------------------------------------------------------------
* 00_master.do
* Runs the full TE estimation pipeline end-to-end
*-----------------------------------------------------------------------

clear all
set more off
version 18

*---------------------------------------------
* Global paths (edit these for your machine)
*---------------------------------------------
global root      "`c(pwd)'"
global raw       "$root/data/raw"
global processed "$root/data/processed"
global doo       "$root/do"
global tables    "$root/output/tables"
global figures   "$root/output/figures"

*---------------------------------------------
* Clean stale intermediate files before running
* (avoids silently reusing outdated .dta files)
*---------------------------------------------
local stale_files: dir "$processed" files "*.dta"
foreach f of local stale_files {
    erase "$processed/`f'"
}

*---------------------------------------------
* Sequential pipeline — one wave block at a time
*---------------------------------------------
do "$doo/01_clean_wave1.do"
do "$doo/01_clean_wave2.do"
do "$doo/01_clean_wave3.do"
do "$doo/01_clean_wave4.do"
do "$doo/01_clean_wave5.do"

do "$doo/02_build_panel.do"
do "$doo/03_construct_vars.do"
do "$doo/04_sfa_estimation.do"

display as result "Pipeline complete. See $tables and $figures for output."

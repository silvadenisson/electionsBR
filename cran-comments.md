## R CMD check results

0 errors | 0 warnings | 1 note

* `Days since last update: 2` — This is a quick patch release (0.6.1) to fix a bug introduced in 0.6.0 where calling `elections_tse(..., type = "electoral_violations")` failed due to an invalid `encoding` argument mapping and column class mismatches when binding multi-state files.

## Test environments

* local macOS install, R 4.x.x
* win-builder (devel)

## Summary of changes

* Fixed argument mapping in `elections_tse()` when calling `type = "electoral_violations"`.
* Forced character column types (`col_types = readr::cols(.default = "c")`) and `fill = TRUE` in `juntaDados()` for `electoral_violations()` to prevent class attribute mismatches across states.
* Updated `inst/CITATION` with the official CRAN DOI (`10.32614/CRAN.package.electionsBR`).
## R CMD check results

0 errors | 0 warnings | 0 notes

## Test environments

* local macOS install, R 4.x.x
* win-builder (devel, R 2026-12-10 r91053 ucrt)
* win-builder (release, R 4.6.2)

## Summary of changes

* Added `campaign_finances()`, `polls()`, `poll_sponsors()`, and `electoral_violations()` to download and clean TSE datasets.
* Updated `elections_tse()` with the `type_finances` parameter and support for the new functions.
* Extended election year coverage up to 2026.
* Updated `inst/CITATION` and fixed outdated URLs in documentation and vignettes.

## Reverse dependencies

All changes are additive (new functions) and preserve backward compatibility for existing functions; no reverse dependencies are broken.
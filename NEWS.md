# electionsBR 0.6.0

## New features

* Added `campaign_finances()` to download and clean candidate campaign finance records (*prestação de contas de campanha*), supporting `"revenues"`, `"original_donors"`, `"contracted_expenses"`, and `"paid_expenses"` via the `type_finances` argument.
* Added `polls()` to download and clean registered electoral poll data (*pesquisas eleitorais*) from TSE.
* Added `poll_sponsors()` to download and clean data on electoral poll sponsors and payers (*pagantes e contratantes de pesquisas*).
* Added `electoral_violations()` to download and clean data on reported electoral violations and misconduct (*denúncias de ilícitos eleitorais*).
* Updated `elections_tse()` to support `"campaign_finances"`, `"polls"`, `"poll_sponsors"`, and `"electoral_violations"`, including the new `type_finances` parameter.
* Extended historical data coverage to include the 2026 Brazilian general elections across relevant functions.

## Documentation and metadata

* Updated `inst/CITATION` to include the Zenodo DOI.
* Improved `roxygen2` documentation across functions to clarify biennial election series (1996–2026) and parameter requirements.
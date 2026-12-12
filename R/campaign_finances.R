#' Download data on campaign finances in Brazil
#'
#' \code{campaign_finances()} downloads and cleans data on candidate campaign
#' revenues and expenses from Brazil's Superior Electoral Court (TSE).
#'
#' @param year Integer. Election year, ranging from 2018 to 2026 in 2-year
#'   intervals (even years). Federal elections occur every four years from
#'   2018 to 2026, and municipal elections occur every four years from 2016 to
#'   2024.
#' @param type_finances Character. Type of financial record to download. Valid options are
#'   \code{"revenues"} (receitas de candidatos), \code{"original_donors"}
#'   (doadores originários), \code{"contracted_expenses"} (despesas contratadas),
#'   and \code{"paid_expenses"} (despesas pagas). Defaults to \code{"revenues"}.
#' @param uf Character vector. Federation Unit acronym (defaults to \code{"all"}).
#' @param br_archive Logical. In the TSE's data repository, some results can be
#'   obtained for the whole country within a single file by setting this argument
#'   to \code{TRUE} (may not work for some elections and, in others, it recovers
#'   only data for presidential elections).
#' @param encoding Character. Data original encoding (defaults to \code{"latin1"}).
#'   This can be changed to avoid errors when \code{ascii = TRUE}.
#' @param temp Logical. If \code{TRUE}, keeps the temporary compressed file for
#'   future use (recommended).
#' @param readme_pdf Logical. If \code{TRUE}, saves the original TSE README PDF
#'   file for the selected \code{type} in the working directory.
#'
#' @details If export is set to \code{TRUE}, the downloaded data is saved as
#'   \code{.dta} and \code{.sav} files in the current directory.
#'
#' @return \code{campaign_finances()} returns a \code{tibble}.
#'
#' @import utils
#' @importFrom magrittr "%>%"
#' @export
#' @examples
#' \dontrun{
#' df <- campaign_finances(2026, type = "revenues", uf = "SP")
#' }
campaign_finances <- function(year,
                              type_finances = c("revenues", "original_donors", 
                                                "contracted_expenses", "paid_expenses"),
                              uf = "all",
                              br_archive = FALSE,
                              encoding = "latin1",
                              temp = TRUE,
                              readme_pdf = FALSE) {
  
  # Input tests
  type_finances <- match.arg(type_finances)
  test_encoding(encoding)
  test_year(year)
  uf <- test_uf(uf)
  test_br(br_archive)
  
  if (year < 2018) stop("Not available. Please use years from 2018 onwards.\n", call. = FALSE)
  
  filenames <- paste0("prestacao_de_contas_eleitorais_candidatos_", year, ".zip")
  dados <- file.path(tempdir(), filenames)
  url <- "https://cdn.tse.jus.br/estatistica/sead/odsele/prestacao_contas/%s"
  
  # Downloads the data
  download_unzip(url, dados, filenames, year)
  
  # Remove temp file
  if (!temp) {
    unlink(dados)
  }
  
  # Cleans the data
  setwd(as.character(year))
  banco <- juntaDadosAccounts(uf, encoding, br_archive, type_finances = type_finances)
  
  if (readme_pdf) {
    pdf_pattern <- switch(
      type_finances,
      "revenues"            = "leiame_receitas-candidatos\\.pdf$",
      "original_donors"     = "leiame_receitas-candidatos-doador-originario\\.pdf$",
      "contracted_expenses" = "leiame_despesas-contratadas-candidatos\\.pdf$",
      "paid_expenses"       = "leiame_despesas-pagas-candidatos\\.pdf$"
    )
    pdfs <- Sys.glob("*.pdf")
    target_pdf <- pdfs[grepl(pdf_pattern, pdfs)]
    
    if (length(target_pdf) > 0) {
      file.rename(
        target_pdf[1],
        file.path("..", paste0("readme_campaign_finances_", type_finances, "_", year, ".pdf"))
      )
    }
  }
  
  setwd("..")
  unlink(as.character(year), recursive = TRUE)
  
  message("Done.\n")
  return(banco)
}
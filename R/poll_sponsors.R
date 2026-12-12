#' Download data on electoral poll sponsors in Brazil
#'
#' \code{poll_sponsors()} downloads and cleans data on the sponsors and payers
#' of registered electoral polls from Brazil's Superior Electoral Court (TSE).
#'
#' @param year Integer. Election year, ranging from 2012 to 2026 in 2-year
#'   intervals (even years). Federal elections occur every four years from
#'   2014 to 2026, and municipal elections occur every four years from 2012 to
#'   2024.
#'   
#' @param uf Federation Unit acronym (\code{character vector}).
#' 
#' @param br_archive In the TSE's data repository, some results can be obtained for the whole country by loading a single
#' within a single file by setting this argument to \code{TRUE} (may not work in for some elections and, in 
#' other, it recovers only electoral data for presidential elections, absent in other files).
#'
#'
#' @param encoding Data original encoding (defaults to 'Latin-1'). This can be changed to avoid errors
#' when \code{ascii = TRUE}.
#'  
#' @param temp (\code{logical}). If \code{TRUE}, keep the temporary compressed file for future use (recommended)
#' 
#' @param readme_pdf original readme
#'
#' @details If export is set to \code{TRUE}, the downloaded data is saved as .dta and .sav
#'  files in the current directory.
#'
#' @return \code{poll_sponsors()} returns a \code{data.frame}.
#'
#' @import utils
#' @importFrom magrittr "%>%"
#' @examples
#' \dontrun{
#' df <- poll_sponsors(2026)
#' }

poll_sponsors <- function(year, uf = "all",
                                  br_archive = FALSE, 
                                  encoding = "latin1", 
                                  temp = TRUE,
                              readme_pdf = FALSE){
  
  # Input tests
  test_encoding(encoding)
  test_year(year)
  uf <- test_uf(uf)
  test_br(br_archive)
  
  if(year < 2012) stop("Not disponible. Please, only from 2012.\n")
    
  filenames  <- paste0("pesquisa_contratante_", year, ".zip")
  dados <- paste0(file.path(tempdir()), filenames)
  url <- "h: https://cdn.tse.jus.br/estatistica/sead/odsele/pesquisa_eleitoral/%s"
  
  # Downloads the data
  download_unzip(url, dados, filenames, year)
  
  # remover temp file
  if(temp == FALSE){
    unlink(dados)
  }
    
    # Cleans the data
    setwd(as.character(year))
    banco <- juntaDados(uf, encoding, br_archive)
    setwd("..")
    if(readme_pdf){
      file.rename(paste0(year ,"/leiame.pdf"), paste0("readme_poll_sponsors_", year,".pdf"))
    }
    unlink(as.character(year), recursive = T)
    
    message("Done.\n")
    return(banco)
} 

  

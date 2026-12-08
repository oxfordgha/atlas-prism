#'
#' Create Seychelles policy store on server for RAG
#' 
#' @param chunks
#' @param location
#' @param model
#' @param overwrite
#' 
#' @returns
#' 
#' @author Ernest Guevarra
#' 
#' @examples
#' 
#' @export
#' 

create_document_store <- function(chunks, location, model, overwrite = FALSE) {
  ## Shutdown any existing connection to prism_store ----
  if (file.exists(location)) {
    duckdb::duckdb_shutdown(drv = duckdb::duckdb(dbdir = location))
  }

  ## Shutdown created connection to prism store on exit ----
  on.exit(duckdb::duckdb_shutdown(drv = duckdb::duckdb(dbdir = location)))

  ## If document store doesn't exist or overwrite ----
  if (overwrite | !file.exists(location)) {
    prism_store <- ragnar::ragnar_store_create(
      location = location,
      embed = function(x) ragnar::embed_ollama(
        x = x, base_url = Sys.getenv("OLLAMA_BASE_URL"), 
        model = model
      ),
      overwrite = overwrite,
      name = "prism-store",
      title = "PRISM Literature Review Store"
    )

    lapply(
      X = chunks,
      FUN = function(x) ragnar::ragnar_store_insert(
        store = prism_store, chunks = x
      )
    )
  } else {
    ## If policy store exists and do not overwrite ----
    if (file.exists(location) & !overwrite) {
      prism_store <- ragnar::ragnar_store_connect(
        location = location, read_only = FALSE
      )

      lapply(
        X = chunks,
        FUN = function(x) ragnar::ragnar_store_update(
          store = prism_store, chunks = x
        )
      )
    }
  }

  ## Build store index ----
  ragnar::ragnar_store_build_index(store = prism_store)

  ## Return path to prism-store.duckdb ----
  location
}

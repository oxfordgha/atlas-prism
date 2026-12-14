#'
#' Query PRISM knowledge store regarding country setting
#' 
#' 

query_prism_store <- function(query, store_path, retriever, top_k = 10) {
  ## Shutdown any existing connection to prism_store ----
  duckdb::duckdb_shutdown(
    drv = duckdb::duckdb(dbdir = store_path)
  )
  
  ## Close connection on exit ----
  on.exit(
    duckdb::duckdb_shutdown(
      drv = duckdb::duckdb(dbdir = store_path)
    )
  )

  prism_store <- ragnar::ragnar_store_connect(
    location = store_path, read_only = FALSE
  )

  ragnar::ragnar_register_tool_retrieve(
    chat = retriever, store = prism_store,
    store_description = "PRISM Literature Review Store",
    top_k = top_k
  )

  retriever$chat(query)
}

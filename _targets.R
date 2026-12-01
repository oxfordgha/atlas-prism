# General Targets Workflow Template --------------------------------------------


## Load libraries and custom functions ----
suppressPackageStartupMessages(source("packages.R"))
for (f in list.files(here::here("R"), full.names = TRUE)) source (f)


## LLM targets ----
llm_targets <- tar_plan(
  ### Local gemma model for vision and thinking ----
  local_gemma_model = "gemma4:31b",

  ### Local gemma model for embedding ----
  local_gemma_embedding_model = "embeddinggemma-2:740m"
)


## Data targets ----
data_targets <- tar_plan(
  ### Zotero group ID for atlas-prism ----
  zotero_prism_id = "6782509",

  ### Retrieve ATLAS-PRISM items metadata ----
  tar_target(
    name = zotero_prism_metadata,
    command = zotero_get_item_meta(zotero_group_id = zotero_prism_id)
  ),

  ### Get ATLAS-PRISM items key ----
  tar_target(
    name = zotero_prism_download_keys,
    command = zotero_get_download_keys(metadata = zotero_prism_metadata)
  ),

  ### Download article PDFs ----
  tar_target(
    name = zotero_prism_downloads,
    command = zotero_download_item(
      zotero_group_id = zotero_prism_id,
      zotero_download_key = zotero_prism_download_keys,
      directory = "data-raw"
    ),
    pattern = map(zotero_prism_download_keys),
    format = "file"
  )
)


## Text extraction targets ----
text_targets <- tar_plan(

)


## Processing targets ----
processing_targets <- tar_plan(
  
)


## Analysis targets ----
analysis_targets <- tar_plan(
  
)


## Output targets ----
output_targets <- tar_plan(
  
)


## Reporting targets ----
report_targets <- tar_plan(
  
)


## Deploy targets ----
deploy_targets <- tar_plan(
  
)


## List targets ----
all_targets()

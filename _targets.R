# General Targets Workflow Template --------------------------------------------


## Load libraries and custom functions ----
suppressPackageStartupMessages(source("packages.R"))
for (f in list.files(here::here("R"), full.names = TRUE)) source (f)


## LLM targets ----
llm_targets <- tar_plan(
  ### Local gemma model for vision and thinking ----
  local_gemma_model = "gemma4:31b",

  ### Local gemma model for embedding ----
  local_gemma_embedding_model = "embeddinggemma-2:740m",

  ### Prompt for text extraction ----
  tar_target(
    name = text_extraction_prompt,
    command = ellmer::interpolate_file("prompts/text_extraction_prompt.md"),
    cue = tar_cue("always")
  ),

  ### Prompt for text to markdown format ----
  tar_target(
    name = format_to_markdown_prompt,
    command = ellmer::interpolate_file("prompts/format_to_markdown_prompt.md"),
    cue = tar_cue("always")
  ),

  ### Prompt for relevant data extraction ----
  tar_target(
    name = text_retrieval_prompt,
    command = ellmer::interpolate_file("prompts/text_retrieval_prompt.md"),
    cue = tar_cue("always")
  ),

  ### Prompt for relevant data extraction ----
  tar_target(
    name = data_extraction_prompt,
    command = ellmer::interpolate_file("prompts/data_extraction_prompt.md"),
    cue = tar_cue("always")
  ),

  ### Create gemma extractor ----
  tar_target(
    name = gemma_extractor,
    command = ellmer::chat_ollama(
      system_prompt = text_extraction_prompt, 
      model = local_gemma_model,
      params = params(reasoning_effort = "none"),
      echo = "none"
    )
  ),

  ### Create gemma markdown formatter ----
  tar_target(
    name = gemma_formatter,
    command = ellmer::chat_ollama(
      system_prompt = format_to_markdown_prompt, 
      model = local_gemma_model,
      params = params(reasoning_effort = "none"),
      echo = "none"
    )
  ),

  ### Create gemma retriever ----
  tar_target(
    name = gemma_retriever,
    command = ellmer::chat_ollama(
      system_prompt = text_retrieval_prompt,
      model = local_gemma_model,
      params = params(reasoning_effort = "none"),
      echo = "none"
    )
  ),

  ### Create gemma data extractor ----
  tar_target(
    name = gemma_data_extractor,
    command = ellmer::chat_ollama(
      system_prompt = data_extraction_prompt,
      model = local_gemma_model,
      params = params(reasoning_effort = "none"),
      echo = "none"
    )
  )
)


## Data targets ----
data_targets <- tar_plan(
  ### Zotero group ID for atlas-prism ----
  zotero_prism_id = "6782509",

  ### Retrieve ATLAS-PRISM items metadata ----
  tar_target(
    name = zotero_prism_metadata,
    command = zotero_get_item_meta(zotero_group_id = zotero_prism_id),
    cue = tar_cue("thorough")
  ),

  ### Get ATLAS-PRISM items key ----
  tar_target(
    name = zotero_prism_download_keys,
    command = zotero_get_download_keys(metadata = zotero_prism_metadata)
  ),

  ### Get ATLAS-PRISM items title ----
  tar_target(
    name = zotero_prism_download_titles,
    command = zotero_get_title(metadata = zotero_prism_metadata)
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
  ### Extract text from downloads ----
  tar_target(
    name = study_text,
    command = extract_text(
      file_name = zotero_prism_downloads, file_type = "word",
      extractor = gemma_extractor
    ),
    pattern = map(zotero_prism_downloads),
    iteration = "list"
  ),

  ### Format text with markdown ----
  tar_target(
    name = study_markdown,
    command = format_text_to_markdown(
      text = study_text, formatter = gemma_formatter
    ),
    pattern = map(study_text),
    iteration = "list"
  ),

  ### Create study markdown file ----
  tar_target(
    name = study_markdown_file,
    command = create_markdown_doc(
      markdown_text = study_markdown,
      study_file = zotero_prism_downloads,
      directory = "data/studies"
    ),
    pattern = map(study_markdown, zotero_prism_downloads)
  )
)


## Retrieval-augmented generation (RAG) targets ----
rag_targets <- tar_plan(
  ### Specify PRISM store location ----
  prism_store_location = "prism-store.duckdb",

  ### Add origin to study markdowns ----
  tar_target(
    name = study_markdown_origins,
    command = create_markdown_ragnar(
      text = study_markdown, study_file = zotero_prism_downloads
    ),
    pattern = map(study_markdown, zotero_prism_downloads),
    iteration = "list"
  ),

  ### Chunk up study markdowns ----
  tar_target(
    name = study_markdown_chunks,
    command = ragnar::markdown_chunk(
      md = study_markdown_origins, segment_by_heading_levels = 1
    ),
    pattern = map(study_markdown_origins),
    iteration = "list"
  ),

  ### Create PRISM store and insert markdown chunks to PRISM store ----
  tar_target(
    name = prism_store,
    command = create_document_store(
      chunks = study_markdown_chunks, location = prism_store_location,
      model = local_gemma_embedding_model, overwrite = FALSE
    ),
    format = "file"
  ),

  ### Country query prompt ----
  tar_target(
    name = query_country_prompt,
    command = ellmer::interpolate_file(
      path = "prompts/query_country_prompt.md",
      study_title = zotero_prism_download_titles
    )
  ),

  ### Country query retrieval ----
  tar_target(
    name = query_country_response,
    command = query_prism_store(
      query = query_country_prompt, retriever = gemma_retriever,
      store_path = prism_store_location, top_k = 10
    ),
    pattern = map(query_country_prompt),
    iteration = "list"
  ),

  ### Performance query prompt ----
  tar_target(
    name = query_performance_prompt,
    command = ellmer::interpolate_file(
      path = "prompts/query_performance_prompt.md",
      study_title = zotero_prism_download_titles
    )
  ),

  ### Performance query retrieval ----
  tar_target(
    name = query_performance_response,
    command = query_prism_store(
      query = query_performance_prompt, retriever = gemma_retriever,
      store_path = prism_store_location, top_k = 10
    ),
    pattern = map(query_performance_prompt),
    iteration = "list"
  ),

  ### Digital or technological tool query prompt ----
  tar_target(
    name = query_digital_tool_prompt,
    command = ellmer::interpolate_file(
      path = "prompts/query_digital_tool_prompt.md",
      study_title = zotero_prism_download_titles
    )
  ),

  ### Digital or technological tool query retrieval ----
  tar_target(
    name = query_digital_tool_response,
    command = query_prism_store(
      query = query_digital_tool_prompt, retriever = gemma_retriever,
      store_path = prism_store_location, top_k = 10
    ),
    pattern = map(query_digital_tool_prompt),
    iteration = "list"
  ),

  ### SWOT query prompt ----
  tar_target(
    name = query_swot_prompt,
    command = ellmer::interpolate_file(
      path = "prompts/query_swot_prompt.md",
      study_title = zotero_prism_download_titles
    )
  ),

  ### SWOT query retrieval ----
  tar_target(
    name = query_swot_response,
    command = query_prism_store(
      query = query_swot_prompt, retriever = gemma_retriever,
      store_path = prism_store_location, top_k = 10
    ),
    pattern = map(query_swot_prompt),
    iteration = "list"
  ),

  ### Concatenate the responses ----
  tar_target(
    name = query_responses,
    command = concatenate_query_response(
      title = zotero_prism_download_titles,
      country = query_country_response,
      tools = query_digital_tool_response,
      performance = query_performance_response,
      swot = query_swot_response
    ),
    pattern = map(
      zotero_prism_download_titles,
      query_country_response, query_digital_tool_response,
      query_performance_response, query_swot_response
    ),
    iteration = "list"
  ),

  ### Extracted data structure ----
  tar_target(
    name = data_extraction_type,
    command = create_data_extraction_type()
  ),

  ### Extract structured data from summaries ----
  tar_target(
    name = study_review_data,
    command = extract_data(
      data_extractor = gemma_data_extractor,
      study_summary = query_responses,
      type = data_extraction_type
    ),
    pattern = map(query_responses)
  ),

  ### Flatten study review data ----
  tar_target(
    name = study_review_data_flattened,
    command = flatten_review_data(
      review_data = study_review_data,
      study_title = zotero_prism_download_titles
    )
  )
)


## Analysis targets ----
analysis_targets <- tar_plan(
  
)


## Output targets ----
output_targets <- tar_plan(
  ### Create study summaries ----
  tar_target(
    name = study_extraction_summaries,
    command = create_markdown_doc(
      markdown_text = query_responses,
      study_file = zotero_prism_downloads,
      directory = "outputs/summaries"
    ),
    pattern = map(query_responses, zotero_prism_downloads),
    format = "file"
  ),

  ### Output flattened review data to CSV ----
  tar_target(
    name = study_review_data_flattened_csv,
    command = output_to_csv(
      df = study_review_data_flattened,
      file_path = "data/study_review_data.xlsx"
    ),
    format = "file"
  ),

  ### Output flattened review data to XLSX ----
  tar_target(
    name = study_review_data_flattened_xlsx,
    command = output_to_xlsx(
      df = study_review_data_flattened, 
      file_path = "data/study_review_data.xlsx"
    ),
    format = "file"
  )
)


## Reporting targets ----
report_targets <- tar_plan(
  
)


## Deploy targets ----
deploy_targets <- tar_plan(
  
)


## List targets ----
all_targets()

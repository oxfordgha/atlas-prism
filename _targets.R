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
  ),

  ### Create gemma PICO extractor ----
  tar_target(
    name = gemma_pico_extractor,
    command = ellmer::chat_ollama(
      system_prompt = study_pico_summary_prompt,
      model = local_gemma_model,
      params = params(reasoning_effort = "none"),
      echo = "none"
    )
  ),

  ### Create gemma literature reviewer ----
  tar_target(
    name = gemma_literature_reviewer,
    command = ellmer::chat_ollama(
      system_prompt = study_literature_review_prompt,
      model = local_gemma_model,
      params = params(reasoning_effort = "none"),
      echo = "none"
    )
  )
)


## Data targets ----
data_targets <- tar_plan(
  ### Zotero group ID for atlas-prism ----
  zotero_prism_id = Sys.getenv("ZOTERO_PRISM_ID", "6782509"),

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

  ### Create PRISM store and insert markdown chunks to local PRISM store ----
  tar_target(
    name = prism_store_local,
    command = create_document_store_local(
      chunks = study_markdown_chunks, 
      location = "prism-store-local.duckdb",
      model = local_gemma_embedding_model, 
      overwrite = FALSE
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

  ### Type of study query prompt ----
  tar_target(
    name = query_study_prompt,
    command = ellmer::interpolate_file(
      path = "prompts/query_study_prompt.md",
      study_title = zotero_prism_download_titles
    )
  ),

  ### Type of study retrieval ----
  tar_target(
    name = query_study_responses,
    command = query_prism_store(
      query = query_study_prompt, retriever = gemma_retriever,
      store_path = prism_store_location, top_k = 20
    ),
    pattern = map(query_study_prompt),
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
  ### Themes codebook data structure ----
  tar_target(
    name = themes_creation_type,
    command = create_themes_type()
  ),

  ### Thematic analysis topics ----
  tar_target(
    name = thematic_analysis_topics,
    command = c(
      "digital_tools_name",
      "digital_tools_provider",
      "digital_tools_method",
      "digital_tools_cost",
      "digital_tools_training",
      "performance_teacher_parameters",
      "performance_teacher_results",
      "performance_student_parameters",
      "performance_student_results",
      "swot_strengths",
      "swot_weaknesses",
      "swot_opportunities",
      "swot_threats"
    )
  ),

  ### Thematic analysis - digital tools - prompts ----
  tar_target(
    name = tool_theme_prompt_file,
    command = "prompts/tool_theme_prompt.md",
    format = "file"
  ),

  tar_target(
    name = tool_coding_prompt_file,
    command = "prompts/tool_coding_prompt.md",
    format = "file"
  ),
  ### Thematic analysis - digital tools provider - prompts ----
  tar_target(
    name = tool_provider_theme_prompt_file,
    command = "prompts/tool_provider_theme_prompt.md",
    format = "file"
  ),

  tar_target(
    name = tool_provider_coding_prompt_file,
    command = "prompts/tool_provider_coding_prompt.md",
    format = "file"
  ),

  ### Thematic analysis - digital tools method - prompts ----
  tar_target(
    name = tool_method_theme_prompt_file,
    command = "prompts/tool_method_theme_prompt.md",
    format = "file"
  ),

  tar_target(
    name = tool_method_coding_prompt_file,
    command = "prompts/tool_method_coding_prompt.md",
    format = "file"
  ),
  ### Summary analysis - digital tools costs - prompts ----
  tar_target(
    name = tool_cost_summary_prompt_file,
    command = "prompts/tool_cost_summary_prompt.md",
    format = "file"
  ),

  ### Thematic analysis - digital tools training - prompts ----
  tar_target(
    name = tool_training_theme_prompt_file,
    command = "prompts/tool_training_theme_prompt.md",
    format = "file"
  ),

  tar_target(
    name = tool_training_coding_prompt_file,
    command = "prompts/tool_training_coding_prompt.md",
    format = "file"
  ),

  ### Thematic analysis - teacher performance parameters - prompts ----
  tar_target(
    name = performance_teacher_parameters_theme_prompt_file,
    command = "prompts/performance_teacher_parameters_theme_prompt.md",
    format = "file"
  ),

  tar_target(
    name = performance_teacher_parameters_coding_prompt_file,
    command = "prompts/performance_teacher_parameters_coding_prompt.md",
    format = "file"
  ),

  ### Thematic analysis - teacher performance results - prompts ----
  tar_target(
    name = performance_teacher_results_theme_prompt_file,
    command = "prompts/performance_teacher_results_theme_prompt.md",
    format = "file"
  ),

  tar_target(
    name = performance_teacher_results_coding_prompt_file,
    command = "prompts/performance_teacher_results_coding_prompt.md",
    format = "file"
  ),

  ### Thematic analysis - student performance parameters - prompts ----
  tar_target(
    name = performance_student_parameters_theme_prompt_file,
    command = "prompts/performance_student_parameters_theme_prompt.md",
    format = "file"
  ),

  tar_target(
    name = performance_student_parameters_coding_prompt_file,
    command = "prompts/performance_student_parameters_coding_prompt.md",
    format = "file"
  ),

  ### Thematic analysis - student performance results - prompts ----
  tar_target(
    name = performance_student_results_theme_prompt_file,
    command = "prompts/performance_student_results_theme_prompt.md",
    format = "file"
  ),

  tar_target(
    name = performance_student_results_coding_prompt_file,
    command = "prompts/performance_student_results_coding_prompt.md",
    format = "file"
  ),

  ### Thematic analysis - SWOT strengths - prompts ----
  tar_target(
    name = swot_strengths_theme_prompt_file,
    command = "prompts/swot_strengths_theme_prompt.md",
    format = "file"
  ),

  tar_target(
    name = swot_strengths_coding_prompt_file,
    command = "prompts/swot_strengths_coding_prompt.md",
    format = "file"
  ),

  ### Thematic analysis - SWOT weaknesses - prompts ----
  tar_target(
    name = swot_weaknesses_theme_prompt_file,
    command = "prompts/swot_weaknesses_theme_prompt.md",
    format = "file"
  ),

  tar_target(
    name = swot_weaknesses_coding_prompt_file,
    command = "prompts/swot_weaknesses_coding_prompt.md",
    format = "file"
  ),

  ### Thematic analysis - SWOT opportunities - prompts ----
  tar_target(
    name = swot_opportunities_theme_prompt_file,
    command = "prompts/swot_opportunities_theme_prompt.md",
    format = "file"
  ),

  tar_target(
    name = swot_opportunities_coding_prompt_file,
    command = "prompts/swot_opportunities_coding_prompt.md",
    format = "file"
  ),

  ### Thematic analysis - SWOT threats - prompts ----
  tar_target(
    name = swot_threats_theme_prompt_file,
    command = "prompts/swot_threats_theme_prompt.md",
    format = "file"
  ),

  tar_target(
    name = swot_threats_coding_prompt_file,
    command = "prompts/swot_threats_coding_prompt.md",
    format = "file"
  ),

  ### Thematic analysis theme discovery prompts ----
  tar_target(
    name = theme_prompt_files,
    command = c(
      tool_theme_prompt_file,
      tool_provider_theme_prompt_file,
      tool_method_theme_prompt_file,
      tool_cost_summary_prompt_file,
      tool_training_theme_prompt_file,
      performance_teacher_parameters_theme_prompt_file,
      performance_teacher_results_theme_prompt_file,
      performance_student_parameters_theme_prompt_file,
      performance_student_results_theme_prompt_file,
      swot_strengths_theme_prompt_file,
      swot_weaknesses_theme_prompt_file,
      swot_opportunities_theme_prompt_file,
      swot_threats_theme_prompt_file
    )
  ),

  ### Thematic analysis coding prompts ----
  tar_target(
    name = coding_prompt_files,
    command = c(
      tool_coding_prompt_file,
      tool_provider_coding_prompt_file,
      tool_method_coding_prompt_file,
      tool_cost_summary_prompt_file,
      tool_training_coding_prompt_file,
      performance_teacher_parameters_coding_prompt_file,
      performance_teacher_results_coding_prompt_file,
      performance_student_parameters_coding_prompt_file,
      performance_student_results_coding_prompt_file,
      swot_strengths_coding_prompt_file,
      swot_weaknesses_coding_prompt_file,
      swot_opportunities_coding_prompt_file,
      swot_threats_coding_prompt_file
    )
  ),

  ### Find themes ----
  tar_target(
    name = study_thematic_analysis_themes,
    command = find_themes(
      review_data = study_review_data_flattened,
      topic = thematic_analysis_topics,
      prompt_path = theme_prompt_files,
      type = themes_creation_type,
      model = local_gemma_model
    ),
    pattern = map(thematic_analysis_topics, theme_prompt_files),
    iteration = "list"
  ),

  ### Code themes ----
  tar_target(
    name = study_thematic_analysis_codes,
    command = code_themes(
      review_data = study_review_data_flattened,
      themes = study_thematic_analysis_themes,
      topic = thematic_analysis_topics,
      prompt_path = coding_prompt_files,
      model = local_gemma_model
    ),
    pattern = map(
      study_thematic_analysis_themes, 
      thematic_analysis_topics,
      coding_prompt_files
    ),
    iteration = "list"
  ),

  ### Concatenate thematic analysis ----
  tar_target(
    name = study_thematic_analysis_results,
    command = concatenate_thematic_analysis(
      coded_list = study_thematic_analysis_codes,
      titles = zotero_prism_download_titles,
      file_names = zotero_prism_downloads,
      flatten = FALSE
    )
  ),

  ### Concatenate thematic analysis codebook ----
  tar_target(
    name = study_thematic_analysis_codebook,
    command = concatenate_thematic_analysis_codebook(
      codebook_list = study_thematic_analysis_themes
    )
  ),

  ### Concatenate thematic analysis summary ----
  tar_target(
    name = study_thematic_analysis_summary,
    command = concatenate_thematic_analysis_summary(
      codebook_list = study_thematic_analysis_themes
    )    
  )
)


## Review targets ----
review_targets <- tar_plan(
  ### PICO extraction prompt ----
  tar_target(
    name = study_pico_summary_prompt_file,
    command = "prompts/extract_pico_prompt.md",
    format = "file"
  ),

  tar_target(
    name = study_pico_summary_prompt,
    command = ellmer::interpolate_file(
      path = study_pico_summary_prompt_file
    )
  ),

  tar_target(
    name = study_pico_summary_type,
    command = create_study_type()
  ),

  tar_target(
    name = study_pico_summary,
    command = extract_pico_data(
      pico_extractor = gemma_pico_extractor,
      pico_responses = query_study_responses,
      type = study_pico_summary_type
    ),
    pattern = map(query_study_responses)
  ),

  tar_target(
    name = study_pico_summary_flattened,
    command = flatten_pico_summary(pico_summary = study_pico_summary)
  ),

  tar_target(
    name = study_literature_review_prompt_file,
    command = "prompts/literature_review_prompt.md",
    format = "file"
  ),

  tar_target(
    name = study_literature_review_prompt,
    command = ellmer::interpolate_file(
      path = study_literature_review_prompt_file
    )
  ),

  tar_target(
    name = study_literature_review,
    command = review_literature(
      study_responses = query_study_responses,
      reviewer = gemma_literature_reviewer
    )
  )
)


## Output targets ----
output_targets <- tar_plan(
  ### Retrieve bibliography from Zotero - bibtex ----
  tar_target(
    name = zotero_prism_biblio_bibtex,
    command = zotero_get_biblio(
      zotero_group_id = zotero_prism_id,
      format = "bibtex",
      limit = 100,
      file_path = "bibliography/prism.bib"
    ),
    format = "file"
  ),

  ### Retrieve bibliography from Zotero - ris ----
  tar_target(
    name = zotero_prism_biblio_ris,
    command = zotero_get_biblio(
      zotero_group_id = zotero_prism_id,
      format = "ris",
      limit = 100,
      file_path = "bibliography/prism.ris"
    ),
    format = "file"
  ),

  ### Retrieve bibliography from Zotero - csv ----
  tar_target(
    name = zotero_prism_biblio_csv,
    command = zotero_get_biblio(
      zotero_group_id = zotero_prism_id,
      format = "csv",
      limit = 100,
      file_path = "bibliography/prism.csv"
    ),
    format = "file"
  ),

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
      file_path = "data/study_review_data.csv"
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
  ),

  ### Output thematic analysis results to XLSX ----
  tar_target(
    name = study_thematic_analysis_results_xlsx,
    command = output_results_to_xlsx(
      results = study_thematic_analysis_results,
      directory = "outputs",
      overwrite = TRUE
    ),
    format = "file"
  ),

  ### Output thematic analysis codebook to XLSX ----
  tar_target(
    name = study_thematic_analysis_codebook_xlsx,
    command = output_codebook_to_xlsx(
      codebook = study_thematic_analysis_codebook,
      directory = "outputs",
      overwrite = TRUE
    ),
    format = "file"
  ),

  ### Output thematic analysis summary to XLSX ----
  tar_target(
    name = study_thematic_analysis_summary_xlsx,
    command = output_to_xlsx(
      df = study_thematic_analysis_summary,
      file_path = "outputs/study_thematic_analysis_summary.xlsx"
    ),
    format = "file"
  ),

  ### Output PICO summary to CSV ----
  tar_target(
    name = study_pico_summary_csv,
    command = output_to_csv(
      df = study_pico_summary_flattened,
      file_path = "data/study_pico_summary.csv"
    ),
    format = "file"
  ),

  ### Output PICO summary to XLSX ----
  tar_target(
    name = study_pico_summary_xlsx,
    command = output_to_xlsx(
      df = study_pico_summary_flattened,
      file_path = "data/study_pico_summary.xlsx"
    ),
    format = "file"
  )
)


## Reporting targets ----
report_targets <- tar_plan(
  ### Render preliminary slide deck ----
  tar_quarto(
    name = study_preliminary_results_deck,
    path = "presentations/preliminary-results.qmd",
    working_directory = here::here()
  ),

  ### Render final slide deck ----
  tar_quarto(
    name = study_final_deck,
    path = "presentations/final-presentation.qmd",
    working_directory = here::here()
  ),

  ### Render review report ----
  tar_quarto(
    name = study_literature_review_report,
    path = "reports/rapid-literature-review-report.qmd",
    working_directory = here::here()
  )
)


## Deploy targets ----
deploy_targets <- tar_plan(
  
)


## List targets ----
all_targets()

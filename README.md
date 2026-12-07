
<!-- README.md is generated from README.Rmd. Please edit that file -->

# The impact of digital school models on primary schools and its implications on Seychelles: A rapid literature review

<!-- badges: start -->

[![Project Status: WIP – Initial development is in progress, but there
has not yet been a stable, usable release suitable for the
public.](https://www.repostatus.org/badges/latest/wip.svg)](https://www.repostatus.org/#wip)
[![version](https://img.shields.io/badge/version-v0.0.0.9000-orange)](https://github.com/oxfordgha/atlas-prism/releases/tag/v0.0.0.9000)
[![License for
code](https://img.shields.io/badge/license_for_code-GPL3.0-blue)](https://opensource.org/licenses/gpl-3.0.html)
[![License for written
text](https://img.shields.io/badge/license_for_writing-CC_BY_4.0-blue)](https://creativecommons.org/licenses/by/4.0/)
[![License for
data](https://img.shields.io/badge/license_for_data-CC0-blue)](https://creativecommons.org/public-domain/cc0/)
[![articles download
workflow](https://github.com/oxfordgha/atlas-prism/actions/workflows/articles-download-workflow.yml/badge.svg)](https://github.com/oxfordgha/atlas-prism/actions/workflows/articles-download-workflow.yml)
[![DOI](https://zenodo.org/badge/github/1477150436.svg)](https://doi.org/10.5281/zenodo.24822760)
<!-- badges: end -->

This repository is a
[`{targets}`](https://docs.ropensci.org/targets/)-based,
[`{renv}`](https://rstudio.github.io/renv/articles/renv.html)-enabled
[`R`](https://cran.r-project.org/), and large language model-assisted
workflow for a rapid literature review on the impact of digital school
models on primary schools and its implications on Seychelles.

## About the ATLAS initiative

### About ATLAS

Evidence is fundamental to addressing the world’s most pressing health
challenges. Yet the availability, nature and distribution of health
research evidence vary considerably across countries, populations and
health priorities. Understanding these differences is essential to
directing research efforts where they are most needed.

ATLAS is a global health research initiative established by the [Oxford
Global Health Advisory](https://oxgha.org) to systematically map the
landscape of health and health-related research evidence.

Through a portfolio of topic-specific projects, ATLAS examines the
nature, extent, characteristics and distribution of existing research
evidence, identifying areas of established knowledge, under-explored
research questions and critical evidence gaps.

By making the health research landscape more visible and accessible,
ATLAS seeks to support researchers, policymakers, practitioners and
research funders in identifying opportunities for future research and
making informed decisions about research priorities.

Our overarching ambition is to contribute to a more responsive,
coordinated and equitable global health research ecosystem in which
research efforts are informed by existing knowledge and aligned with the
health needs of populations in low- and middle-income countries.

### The ATLAS-Primary School Digital Education Models (ATLAS-PRISM)

Digital technologies are increasingly shaping how teachers teach and how
children learn. Across the world, governments, educational institutions
and development organisations are exploring and implementing a diverse
range of digital technologies and information and communication
technology (ICT) tools to strengthen primary education and improve
learning outcomes.

However, the introduction of technology into educational settings does
not necessarily translate into improved teaching practices or better
learning achievements. Understanding how different digital education
models are designed, implemented and evaluated, and the conditions under
which they produce meaningful educational outcomes, is essential to
informing their effective use.

ATLAS-PRISM (Primary School Digital Education Models) is a project
within the ATLAS initiative that seeks to systematically map and
characterise the landscape of research evidence on the use of digital
technologies and ICT tools in primary education worldwide.

The project examines the nature, extent, characteristics and
distribution of existing research evidence across different
technologies, pedagogical approaches, educational settings and
implementation models. It seeks to understand what has been studied,
what is known about teaching and learning outcomes, how contextual
factors influence implementation and effectiveness, and where important
evidence gaps remain.

By bringing this evidence together, ATLAS-PRISM aims to generate
insights that inform the development and implementation of digital
education policies, programmes and practices, while identifying
opportunities for future research.

The project is guided by the principle that the integration of digital
technologies into primary education should be informed by research
evidence, educational objectives and an understanding of the diverse
contexts in which teachers teach and children learn.

The work presented in this repository is our initial effort towards this
global aim in partnership with our colleagues at the Seychelles Ministry
of Education.

## Repository Structure

The project repository is structured as follows:

    atlas-prism
        |-- .github/
        |-- data/
        |-- data-raw/
        |-- outputs/
        |-- prompts/
        |-- R/
        |-- renv/
        |-- reports/
        |-- _targets.R
        |-- .Rprofile
        |-- packages.R
        |-- renv.lock

- `.github` contains project testing and automated deployment of outputs
  workflows via continuous integration and continuous deployment (CI/CD)
  using Github Actions.

- `data/` contains intermediate and final data outputs produced by the
  workflow.

- `data-raw/` contains raw datasets, usually either downloaded from
  source or added manually, that are used in the project.

- `outputs/` contains compiled reports and figures produced by the
  workflow.

- `prompts/` contains prompt templates used to interact with large
  language models (LLMs) in the workflow.

- `R/` contains functions developed/created specifically for use in this
  workflow.

- `renv/` contains `renv` package specific files and directories used by
  the package for maintaining R package dependencies within the project.
  The directory `renv/library`, is a library that contains all packages
  currently used by the project. This directory, and all files and
  sub-directories within it, are all generated and managed by the `renv`
  package. Users should not change/edit these manually.

- `reports/` contains literate code for R Markdown and/or Quarto reports
  rendered in the workflow.

- `_targets.R` file defines the steps in the workflow’s data ingest,
  data processing, data analysis, and reporting pipeline.

- `.Rprofile` file is a project R profile generated when initiating
  `renv` for the first time. This file is run automatically every time R
  is run within this project, and `renv` uses it to configure the R
  session to use the `renv` project library.

- `packages.R` file lists out all R package dependencies required by the
  workflow.

- `renv.lock` file is the `renv` lockfile which records enough metadata
  about every package used in this project that it can be re-installed
  on a new machine. This file is generated by the `renv` package and
  should not be changed/edited manually.

## Reproducibility

### R version

This project is built using `R 4.6.2`. To manage R versions, it is
recommended to use [`rig`](https://github.com/r-lib/rig) - an R
installation manager - to be able to install multiple versions of R and
switch between them as needed.

### R package dependencies

This project uses the `{renv}` framework to record R package
dependencies and versions. Packages and versions used are recorded in
`renv.lock` and code used to manage dependencies is in the `renv`
directory and other files in the root project directory.

On starting an R session in the working directory of this repository,
first run

``` r
renv::restore()
```

to install R package dependencies. This is only done once when the
project is being initiated for the first time by a user.

### The workflow

The current workflow has the following steps:

``` mermaid
graph LR
  style Graph fill:#FFFFFF00,stroke:#000000;
  subgraph Graph
    direction LR
    xba597cd142706396(["local_gemma_model"]):::skipped --> x70d2b4a2dd2d860b(["codes_digital_tools"]):::completed
    x30019375a4bf92c6(["tool_coding_prompt_file"]):::skipped --> x70d2b4a2dd2d860b(["codes_digital_tools"]):::completed
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> x70d2b4a2dd2d860b(["codes_digital_tools"]):::completed
    xf095cc9ba356090c(["themes_digital_tools"]):::skipped --> x70d2b4a2dd2d860b(["codes_digital_tools"]):::completed
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> xe8e76438588d4630(["codes_digital_tools_method"]):::queued
    x0344f6d50ce59162(["themes_digital_tools_method"]):::queued --> xe8e76438588d4630(["codes_digital_tools_method"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> xe8e76438588d4630(["codes_digital_tools_method"]):::queued
    x0904dbec61a0b9dd(["tool_method_coding_prompt_file"]):::queued --> xe8e76438588d4630(["codes_digital_tools_method"]):::queued
    xf32f539eacfea4f9(["tool_provider_coding_prompt_file"]):::queued --> xa7e30552c8782331(["codes_digital_tools_provider"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> xa7e30552c8782331(["codes_digital_tools_provider"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> xa7e30552c8782331(["codes_digital_tools_provider"]):::queued
    xfd3d6c9be5a6d0b1(["themes_digital_tools_provider"]):::queued --> xa7e30552c8782331(["codes_digital_tools_provider"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> x3e8ce6261fbc2759(["codes_digital_tools_training"]):::queued
    xcda119ac7c97d6a9(["themes_digital_tools_training"]):::queued --> x3e8ce6261fbc2759(["codes_digital_tools_training"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> x3e8ce6261fbc2759(["codes_digital_tools_training"]):::queued
    xdb275c2a4aac901e(["tool_training_coding_prompt_file"]):::queued --> x3e8ce6261fbc2759(["codes_digital_tools_training"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> xb90d22bbd151b819(["codes_performance_student_parameters"]):::queued
    x0fad2c678ed42868(["themes_performance_student_parameters"]):::queued --> xb90d22bbd151b819(["codes_performance_student_parameters"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> xb90d22bbd151b819(["codes_performance_student_parameters"]):::queued
    x22c2033c556ec1e5(["performance_student_parameters_coding_prompt_file"]):::queued --> xb90d22bbd151b819(["codes_performance_student_parameters"]):::queued
    xae83ed51a3efea6b(["themes_performance_student_results"]):::queued --> x9ff88c94c00b315b(["codes_performance_student_results"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> x9ff88c94c00b315b(["codes_performance_student_results"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> x9ff88c94c00b315b(["codes_performance_student_results"]):::queued
    x702400bdf128a59b(["performance_student_results_coding_prompt_file"]):::queued --> x9ff88c94c00b315b(["codes_performance_student_results"]):::queued
    xcf76948dfba9d3aa(["themes_performance_teacher_parameters"]):::queued --> x0c3a1d84792db2a3(["codes_performance_teacher_parameters"]):::queued
    x0ca2d828c31ebd07(["performance_teacher_parameters_coding_prompt_file"]):::queued --> x0c3a1d84792db2a3(["codes_performance_teacher_parameters"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> x0c3a1d84792db2a3(["codes_performance_teacher_parameters"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> x0c3a1d84792db2a3(["codes_performance_teacher_parameters"]):::queued
    x8f4d245baed05770(["themes_performance_teacher_results"]):::queued --> x0cfc3c491d5fba13(["codes_performance_teacher_results"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> x0cfc3c491d5fba13(["codes_performance_teacher_results"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> x0cfc3c491d5fba13(["codes_performance_teacher_results"]):::queued
    xec67661685dd2c08(["performance_teacher_results_coding_prompt_file"]):::queued --> x0cfc3c491d5fba13(["codes_performance_teacher_results"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> xf7eb3d5f0aedd639(["codes_swot_opportunities"]):::queued
    x7120f8ef40dc801d(["themes_swot_opportunities"]):::queued --> xf7eb3d5f0aedd639(["codes_swot_opportunities"]):::queued
    x7cae19cbee90ab94(["swot_opportunities_coding_prompt_file"]):::queued --> xf7eb3d5f0aedd639(["codes_swot_opportunities"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> xf7eb3d5f0aedd639(["codes_swot_opportunities"]):::queued
    x15c081077d5e315b(["themes_swot_strengths"]):::queued --> x9e15a08d9d6e7e69(["codes_swot_strengths"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> x9e15a08d9d6e7e69(["codes_swot_strengths"]):::queued
    x63f0bd1efe223ce2(["swot_strengths_coding_prompt_file"]):::queued --> x9e15a08d9d6e7e69(["codes_swot_strengths"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> x9e15a08d9d6e7e69(["codes_swot_strengths"]):::queued
    xe4b4c57ffc478897(["themes_swot_threats"]):::queued --> x3cbcb9898eb1744a(["codes_swot_threats"]):::queued
    x66d74351480d4ce5(["swot_threats_coding_prompt_file"]):::queued --> x3cbcb9898eb1744a(["codes_swot_threats"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> x3cbcb9898eb1744a(["codes_swot_threats"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> x3cbcb9898eb1744a(["codes_swot_threats"]):::queued
    x5baf1c80cdd8e723(["swot_weaknesses_coding_prompt_file"]):::queued --> xa84f65e70812e0f3(["codes_swot_weaknesses"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> xa84f65e70812e0f3(["codes_swot_weaknesses"]):::queued
    xd7362469d1ffe23a(["themes_swot_weaknesses"]):::queued --> xa84f65e70812e0f3(["codes_swot_weaknesses"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> xa84f65e70812e0f3(["codes_swot_weaknesses"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> x27c7f37ebe74263d(["gemma_data_extractor"]):::skipped
    xea44bcc0c6a71dac(["data_extraction_prompt"]):::completed --> x27c7f37ebe74263d(["gemma_data_extractor"]):::skipped
    xba597cd142706396(["local_gemma_model"]):::skipped --> xbdacf1efe57d11ba(["gemma_extractor"]):::queued
    xff6363dd91e64840(["text_extraction_prompt"]):::queued --> xbdacf1efe57d11ba(["gemma_extractor"]):::queued
    x6390f6fe62a59357(["format_to_markdown_prompt"]):::queued --> x27176b5902005e16(["gemma_formatter"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> x27176b5902005e16(["gemma_formatter"]):::queued
    x8842019bf013918c(["text_retrieval_prompt"]):::completed --> x4b92330182f1db6e(["gemma_retriever"]):::skipped
    xba597cd142706396(["local_gemma_model"]):::skipped --> x4b92330182f1db6e(["gemma_retriever"]):::skipped
    x1a53107f15848636(["local_gemma_embedding_model"]):::queued --> x05203fe0667f0da2(["prism_store"]):::queued
    xb3673c2e967d65fb(["prism_store_location"]):::skipped --> x05203fe0667f0da2(["prism_store"]):::queued
    xae064552bef96c28["study_markdown_chunks"]:::queued --> x05203fe0667f0da2(["prism_store"]):::queued
    x145580be8cb8c0d2(["zotero_prism_download_titles"]):::skipped --> x2303275eefa30be8(["query_country_prompt"]):::skipped
    xb3673c2e967d65fb(["prism_store_location"]):::skipped --> x6c59f012695205e7["query_country_response"]:::skipped
    x2303275eefa30be8(["query_country_prompt"]):::skipped --> x6c59f012695205e7["query_country_response"]:::skipped
    x4b92330182f1db6e(["gemma_retriever"]):::skipped --> x6c59f012695205e7["query_country_response"]:::skipped
    x145580be8cb8c0d2(["zotero_prism_download_titles"]):::skipped --> xd9c04979e22ca748(["query_digital_tool_prompt"]):::skipped
    xb3673c2e967d65fb(["prism_store_location"]):::skipped --> xc67d07beac446f5d["query_digital_tool_response"]:::skipped
    x4b92330182f1db6e(["gemma_retriever"]):::skipped --> xc67d07beac446f5d["query_digital_tool_response"]:::skipped
    xd9c04979e22ca748(["query_digital_tool_prompt"]):::skipped --> xc67d07beac446f5d["query_digital_tool_response"]:::skipped
    x145580be8cb8c0d2(["zotero_prism_download_titles"]):::skipped --> x7f77344cce6a3d6f(["query_performance_prompt"]):::skipped
    x4b92330182f1db6e(["gemma_retriever"]):::skipped --> x7310293124ee3c04["query_performance_response"]:::skipped
    xb3673c2e967d65fb(["prism_store_location"]):::skipped --> x7310293124ee3c04["query_performance_response"]:::skipped
    x7f77344cce6a3d6f(["query_performance_prompt"]):::skipped --> x7310293124ee3c04["query_performance_response"]:::skipped
    xe1ceade1c50cb6a1["query_swot_response"]:::skipped --> xd43b5ba4757d2d8e["query_responses"]:::skipped
    x7310293124ee3c04["query_performance_response"]:::skipped --> xd43b5ba4757d2d8e["query_responses"]:::skipped
    xc67d07beac446f5d["query_digital_tool_response"]:::skipped --> xd43b5ba4757d2d8e["query_responses"]:::skipped
    x6c59f012695205e7["query_country_response"]:::skipped --> xd43b5ba4757d2d8e["query_responses"]:::skipped
    x145580be8cb8c0d2(["zotero_prism_download_titles"]):::skipped --> xd43b5ba4757d2d8e["query_responses"]:::skipped
    x145580be8cb8c0d2(["zotero_prism_download_titles"]):::skipped --> xb70340da73056706(["query_swot_prompt"]):::skipped
    xb3673c2e967d65fb(["prism_store_location"]):::skipped --> xe1ceade1c50cb6a1["query_swot_response"]:::skipped
    x4b92330182f1db6e(["gemma_retriever"]):::skipped --> xe1ceade1c50cb6a1["query_swot_response"]:::skipped
    xb70340da73056706(["query_swot_prompt"]):::skipped --> xe1ceade1c50cb6a1["query_swot_response"]:::skipped
    xab5d98523a9d7272["zotero_prism_downloads"]:::queued --> xfc5eb6193c5ab41a["study_extraction_summaries"]:::queued
    xd43b5ba4757d2d8e["query_responses"]:::skipped --> xfc5eb6193c5ab41a["study_extraction_summaries"]:::queued
    x27176b5902005e16(["gemma_formatter"]):::queued --> x8950dc8310d000b7["study_markdown"]:::queued
    x6eba5a4f0f05f2bc["study_text"]:::queued --> x8950dc8310d000b7["study_markdown"]:::queued
    x52f8ae6b5446a6b3["study_markdown_origins"]:::queued --> xae064552bef96c28["study_markdown_chunks"]:::queued
    xab5d98523a9d7272["zotero_prism_downloads"]:::queued --> xc0e2c12e139caabf["study_markdown_file"]:::queued
    x8950dc8310d000b7["study_markdown"]:::queued --> xc0e2c12e139caabf["study_markdown_file"]:::queued
    x8950dc8310d000b7["study_markdown"]:::queued --> x52f8ae6b5446a6b3["study_markdown_origins"]:::queued
    xab5d98523a9d7272["zotero_prism_downloads"]:::queued --> x52f8ae6b5446a6b3["study_markdown_origins"]:::queued
    x27c7f37ebe74263d(["gemma_data_extractor"]):::skipped --> x2e458a6ffdab53e6["study_review_data"]:::skipped
    xd43b5ba4757d2d8e["query_responses"]:::skipped --> x2e458a6ffdab53e6["study_review_data"]:::skipped
    x53c2e0caf28b8ef8(["data_extraction_type"]):::skipped --> x2e458a6ffdab53e6["study_review_data"]:::skipped
    x2e458a6ffdab53e6["study_review_data"]:::skipped --> x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped
    x145580be8cb8c0d2(["zotero_prism_download_titles"]):::skipped --> x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> x4a537f6c4fe24cba(["study_review_data_flattened_csv"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> x39594f52d87c3541(["study_review_data_flattened_xlsx"]):::queued
    xbdacf1efe57d11ba(["gemma_extractor"]):::queued --> x6eba5a4f0f05f2bc["study_text"]:::queued
    xab5d98523a9d7272["zotero_prism_downloads"]:::queued --> x6eba5a4f0f05f2bc["study_text"]:::queued
    xcf76948dfba9d3aa(["themes_performance_teacher_parameters"]):::queued --> x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::queued
    xd7362469d1ffe23a(["themes_swot_weaknesses"]):::queued --> x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::queued
    xe4b4c57ffc478897(["themes_swot_threats"]):::queued --> x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::queued
    x0344f6d50ce59162(["themes_digital_tools_method"]):::queued --> x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::queued
    x87a8a421c9aa1908(["summary_digital_tools_cost"]):::queued --> x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::queued
    xfd3d6c9be5a6d0b1(["themes_digital_tools_provider"]):::queued --> x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::queued
    xae83ed51a3efea6b(["themes_performance_student_results"]):::queued --> x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::queued
    x8f4d245baed05770(["themes_performance_teacher_results"]):::queued --> x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::queued
    xcda119ac7c97d6a9(["themes_digital_tools_training"]):::queued --> x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::queued
    x7120f8ef40dc801d(["themes_swot_opportunities"]):::queued --> x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::queued
    x0fad2c678ed42868(["themes_performance_student_parameters"]):::queued --> x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::queued
    x15c081077d5e315b(["themes_swot_strengths"]):::queued --> x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::queued
    xf095cc9ba356090c(["themes_digital_tools"]):::skipped --> x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::queued
    x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::queued --> xddd30a6714aee281(["study_thematic_analysis_codebook_xlsx"]):::queued
    x70d2b4a2dd2d860b(["codes_digital_tools"]):::completed --> x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::queued
    xe8e76438588d4630(["codes_digital_tools_method"]):::queued --> x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::queued
    xa7e30552c8782331(["codes_digital_tools_provider"]):::queued --> x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::queued
    x3e8ce6261fbc2759(["codes_digital_tools_training"]):::queued --> x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::queued
    xb90d22bbd151b819(["codes_performance_student_parameters"]):::queued --> x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::queued
    x9ff88c94c00b315b(["codes_performance_student_results"]):::queued --> x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::queued
    x0c3a1d84792db2a3(["codes_performance_teacher_parameters"]):::queued --> x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::queued
    x0cfc3c491d5fba13(["codes_performance_teacher_results"]):::queued --> x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::queued
    xf7eb3d5f0aedd639(["codes_swot_opportunities"]):::queued --> x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::queued
    x9e15a08d9d6e7e69(["codes_swot_strengths"]):::queued --> x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::queued
    x3cbcb9898eb1744a(["codes_swot_threats"]):::queued --> x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::queued
    xa84f65e70812e0f3(["codes_swot_weaknesses"]):::queued --> x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::queued
    x145580be8cb8c0d2(["zotero_prism_download_titles"]):::skipped --> x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::queued
    xab5d98523a9d7272["zotero_prism_downloads"]:::queued --> x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::queued
    x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::queued --> x7595e51d2f0abe89(["study_thematic_analysis_results_xlsx"]):::queued
    x0344f6d50ce59162(["themes_digital_tools_method"]):::queued --> xcba97af52d991923(["study_thematic_analysis_summary"]):::queued
    xd7362469d1ffe23a(["themes_swot_weaknesses"]):::queued --> xcba97af52d991923(["study_thematic_analysis_summary"]):::queued
    x15c081077d5e315b(["themes_swot_strengths"]):::queued --> xcba97af52d991923(["study_thematic_analysis_summary"]):::queued
    x7120f8ef40dc801d(["themes_swot_opportunities"]):::queued --> xcba97af52d991923(["study_thematic_analysis_summary"]):::queued
    xe4b4c57ffc478897(["themes_swot_threats"]):::queued --> xcba97af52d991923(["study_thematic_analysis_summary"]):::queued
    xcf76948dfba9d3aa(["themes_performance_teacher_parameters"]):::queued --> xcba97af52d991923(["study_thematic_analysis_summary"]):::queued
    xcda119ac7c97d6a9(["themes_digital_tools_training"]):::queued --> xcba97af52d991923(["study_thematic_analysis_summary"]):::queued
    xf095cc9ba356090c(["themes_digital_tools"]):::skipped --> xcba97af52d991923(["study_thematic_analysis_summary"]):::queued
    xfd3d6c9be5a6d0b1(["themes_digital_tools_provider"]):::queued --> xcba97af52d991923(["study_thematic_analysis_summary"]):::queued
    x8f4d245baed05770(["themes_performance_teacher_results"]):::queued --> xcba97af52d991923(["study_thematic_analysis_summary"]):::queued
    x0fad2c678ed42868(["themes_performance_student_parameters"]):::queued --> xcba97af52d991923(["study_thematic_analysis_summary"]):::queued
    x87a8a421c9aa1908(["summary_digital_tools_cost"]):::queued --> xcba97af52d991923(["study_thematic_analysis_summary"]):::queued
    xae83ed51a3efea6b(["themes_performance_student_results"]):::queued --> xcba97af52d991923(["study_thematic_analysis_summary"]):::queued
    xcba97af52d991923(["study_thematic_analysis_summary"]):::queued --> x5ece57a59f828faa(["study_thematic_analysis_summary_xlsx"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> x87a8a421c9aa1908(["summary_digital_tools_cost"]):::queued
    x7e49fa6507884136(["tool_cost_summary_prompt_file"]):::queued --> x87a8a421c9aa1908(["summary_digital_tools_cost"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> x87a8a421c9aa1908(["summary_digital_tools_cost"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> xf095cc9ba356090c(["themes_digital_tools"]):::skipped
    x30386df871b2c77a(["tool_theme_prompt_file"]):::skipped --> xf095cc9ba356090c(["themes_digital_tools"]):::skipped
    x0ecaacb325a44261(["themes_creation_type"]):::skipped --> xf095cc9ba356090c(["themes_digital_tools"]):::skipped
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> xf095cc9ba356090c(["themes_digital_tools"]):::skipped
    x0ecaacb325a44261(["themes_creation_type"]):::skipped --> x0344f6d50ce59162(["themes_digital_tools_method"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> x0344f6d50ce59162(["themes_digital_tools_method"]):::queued
    x37edc201ac519d35(["tool_method_theme_prompt_file"]):::queued --> x0344f6d50ce59162(["themes_digital_tools_method"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> x0344f6d50ce59162(["themes_digital_tools_method"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> xfd3d6c9be5a6d0b1(["themes_digital_tools_provider"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> xfd3d6c9be5a6d0b1(["themes_digital_tools_provider"]):::queued
    x0ecaacb325a44261(["themes_creation_type"]):::skipped --> xfd3d6c9be5a6d0b1(["themes_digital_tools_provider"]):::queued
    x89bbfa14288fbd8e(["tool_provider_theme_prompt_file"]):::queued --> xfd3d6c9be5a6d0b1(["themes_digital_tools_provider"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> xcda119ac7c97d6a9(["themes_digital_tools_training"]):::queued
    x0ecaacb325a44261(["themes_creation_type"]):::skipped --> xcda119ac7c97d6a9(["themes_digital_tools_training"]):::queued
    x3ca426583634e3b7(["tool_training_theme_prompt_file"]):::queued --> xcda119ac7c97d6a9(["themes_digital_tools_training"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> xcda119ac7c97d6a9(["themes_digital_tools_training"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> x0fad2c678ed42868(["themes_performance_student_parameters"]):::queued
    x0ecaacb325a44261(["themes_creation_type"]):::skipped --> x0fad2c678ed42868(["themes_performance_student_parameters"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> x0fad2c678ed42868(["themes_performance_student_parameters"]):::queued
    x8bd28e7a82fd781e(["performance_student_parameters_theme_prompt_file"]):::queued --> x0fad2c678ed42868(["themes_performance_student_parameters"]):::queued
    x0ecaacb325a44261(["themes_creation_type"]):::skipped --> xae83ed51a3efea6b(["themes_performance_student_results"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> xae83ed51a3efea6b(["themes_performance_student_results"]):::queued
    xa0237fe03de5f3f2(["performance_student_results_theme_prompt_file"]):::queued --> xae83ed51a3efea6b(["themes_performance_student_results"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> xae83ed51a3efea6b(["themes_performance_student_results"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> xcf76948dfba9d3aa(["themes_performance_teacher_parameters"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> xcf76948dfba9d3aa(["themes_performance_teacher_parameters"]):::queued
    x0ecaacb325a44261(["themes_creation_type"]):::skipped --> xcf76948dfba9d3aa(["themes_performance_teacher_parameters"]):::queued
    xe4cbbc9262b5affa(["performance_teacher_parameters_theme_prompt_file"]):::queued --> xcf76948dfba9d3aa(["themes_performance_teacher_parameters"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> x8f4d245baed05770(["themes_performance_teacher_results"]):::queued
    x0ecaacb325a44261(["themes_creation_type"]):::skipped --> x8f4d245baed05770(["themes_performance_teacher_results"]):::queued
    x9917efb7c1a61d02(["performance_teacher_results_theme_prompt_file"]):::queued --> x8f4d245baed05770(["themes_performance_teacher_results"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> x8f4d245baed05770(["themes_performance_teacher_results"]):::queued
    x7aa4ecb1c118d019(["swot_opportunities_theme_prompt_file"]):::queued --> x7120f8ef40dc801d(["themes_swot_opportunities"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> x7120f8ef40dc801d(["themes_swot_opportunities"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> x7120f8ef40dc801d(["themes_swot_opportunities"]):::queued
    x0ecaacb325a44261(["themes_creation_type"]):::skipped --> x7120f8ef40dc801d(["themes_swot_opportunities"]):::queued
    x8952522582f51071(["swot_strengths_theme_prompt_file"]):::queued --> x15c081077d5e315b(["themes_swot_strengths"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> x15c081077d5e315b(["themes_swot_strengths"]):::queued
    x0ecaacb325a44261(["themes_creation_type"]):::skipped --> x15c081077d5e315b(["themes_swot_strengths"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> x15c081077d5e315b(["themes_swot_strengths"]):::queued
    x2a73e26c9033e187(["swot_threats_theme_prompt_file"]):::queued --> xe4b4c57ffc478897(["themes_swot_threats"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> xe4b4c57ffc478897(["themes_swot_threats"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> xe4b4c57ffc478897(["themes_swot_threats"]):::queued
    x0ecaacb325a44261(["themes_creation_type"]):::skipped --> xe4b4c57ffc478897(["themes_swot_threats"]):::queued
    x0ecaacb325a44261(["themes_creation_type"]):::skipped --> xd7362469d1ffe23a(["themes_swot_weaknesses"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> xd7362469d1ffe23a(["themes_swot_weaknesses"]):::queued
    x3a3adbf4ccfa0c38(["swot_weaknesses_theme_prompt_file"]):::queued --> xd7362469d1ffe23a(["themes_swot_weaknesses"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> xd7362469d1ffe23a(["themes_swot_weaknesses"]):::queued
    xddb3fc04bdee3c7e(["zotero_prism_metadata"]):::skipped --> xcb941f0996e8b5d2(["zotero_prism_download_keys"]):::queued
    xddb3fc04bdee3c7e(["zotero_prism_metadata"]):::skipped --> x145580be8cb8c0d2(["zotero_prism_download_titles"]):::skipped
    x8d3e01198b067400(["zotero_prism_id"]):::skipped --> xab5d98523a9d7272["zotero_prism_downloads"]:::queued
    xcb941f0996e8b5d2(["zotero_prism_download_keys"]):::queued --> xab5d98523a9d7272["zotero_prism_downloads"]:::queued
    x8d3e01198b067400(["zotero_prism_id"]):::skipped --> xddb3fc04bdee3c7e(["zotero_prism_metadata"]):::skipped
    
  end
```

## Authors

- Dr Justin Zelime - [Africa Oxford Initiative (AfOx) Visiting
  Fellow](https://www.afox.ox.ac.uk/about/people/justin-zelime) and
  [Principal Secretary for General Education and
  Curriculum](https://edu.gov.sc/education-services-department/),
  [Ministry of Education Seychelles](https://edu.gov.sc/)
- Dr Ernest Guevarra - [University of Oxford](https://www.ox.ac.uk) and
  [Oxford Global Health Advisory](https://oxgha.org/)
- Dr Proochista Ariana - [University of Oxford](https://www.ox.ac.uk)
  and [Oxford Global Health Advisory](https://oxgha.org/)

## License

All code in this project is released under a
[GPL-3.0](https://www.gnu.org/licenses/gpl-3.0.en.html#license-text)
license. All written text in this project is released under a
[CC-BY-4.0](https://creativecommons.org/licenses/by/4.0/deed.en)
license. All data is released under a
[CC0](https://creativecommons.org/public-domain/cc0/) license.

## Citation

If you use the code, text, and/or data provided in this repository in
your work/research, please cite this work using the suggested
appropriate citation provided in
[CITATION.cff](https://github.com/oxfordgha/atlas-prism/blob/main/CITATION.cff).

<br> <br>

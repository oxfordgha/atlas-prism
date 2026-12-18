
<!-- README.md is generated from README.Rmd. Please edit that file -->

# The impact of digital school models on primary schools and its implications on Seychelles: A rapid literature review

<!-- badges: start -->

[![Project Status: Active – The project has reached a stable, usable
state and is being actively
developed.](https://www.repostatus.org/badges/latest/active.svg)](https://www.repostatus.org/#active)
[![version](https://img.shields.io/badge/version-v1.0.0-green)](https://github.com/oxfordgha/atlas-prism/releases/tag/v1.0.0)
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
[`{renv}`](https://rstudio.github.io/renv/articles/renv.html)-enabled,
and large language model-assisted [`R`](https://cran.r-project.org/)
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

Our overarching goal is to contribute to a more responsive, coordinated
and equitable global health research ecosystem in which research efforts
are informed by existing knowledge and aligned with the health needs of
populations in low- and middle-income countries.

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
global aim in partnership with our colleagues at the [Seychelles
Ministry of Education](https://edu.gov.sc/).

## Repository Structure

The project repository is structured as follows:

    atlas-prism
        |-- .github/
        |-- bibliography/
        |-- data/
        |-- data-raw/
        |-- docs/
        |-- outputs/
        |-- presentations/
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

- `bibliography` contains the project’s bibliography for studies
  included in the review in `BibTex` and `RIS` formats.

- `data/` contains intermediate and final data outputs produced by the
  workflow.

- `data-raw/` contains raw datasets, usually either downloaded from
  source or added manually, that are used in the project.

- `docs/` contains rendered and compiled R Markdown and/or Quarto
  reports and presentations.

- `outputs/` contains tables and figures produced by the workflow.

- `presentations/` contains literate code for R Markdown and/or Quarto
  slide decks.

- `prompts/` contains prompt templates used to interact with large
  language models (LLMs) in the workflow.

- `R/` contains functions developed/created specifically for use in this
  workflow.

- `renv/` contains `{renv}` package specific files and directories used
  by the package for maintaining R package dependencies within the
  project. The directory `renv/library`, is a library that contains all
  packages currently used by the project. This directory, and all files
  and sub-directories within it, are all generated and managed by the
  `{renv}` package. Users should not change/edit these manually.

- `reports/` contains literate code for R Markdown and/or Quarto reports
  rendered in the workflow.

- `_targets.R` file defines the steps in the workflow’s data ingest,
  data processing, data analysis, and reporting pipeline.

- `.Rprofile` file is a project R profile generated when initiating
  `{renv}` for the first time. This file is run automatically every time
  R is run within this project, and `{renv}` uses it to configure the R
  session to use the `renv` project library.

- `packages.R` file lists out all R package dependencies required by the
  workflow.

- `renv.lock` file is the `renv` lockfile which records enough metadata
  about every package used in this project that it can be re-installed
  on a new machine. This file is generated by the `renv` package and
  should not be changed/edited manually.

## Reproducibility

### System dependencies

This project requires the following system dependencies:

#### `poppler`

This project depends on the
[`{pdftools}`](https://docs.ropensci.org/pdftools/) package which
requires the [`poppler`](https://poppler.freedesktop.org/) PDF rendering
library to be installed first. For macOS and Windows users, installation
of `{pdftools}` via the binary packages available from CRAN will deal
with this requirement automatically. However, for Linux users, the
`poppler` library will need to be installed first in order to be able to
install `{pdftools}` from source. Installation of the `poppler` library
for Linux is described
[here](https://docs.ropensci.org/pdftools/#installation).

#### `DuckDB`

This project depends on the
[`{ragnar}`](https://ragnar.tidyverse.org/index.html) package which
requires `DuckDB`, a free, open-source, in-process relational database
management system designed specifically for fast analytical query
workloads using a columnar-vectorized execution engine. With zero
external dependencies and broad portability across major operating
systems, programming languages, and web browsers, it provides rich SQL
support, ACID transactional guarantees, and seamless integration for
interactive data analysis. When installing `{ragnar}`, the R package
[`{duckdb}`](https://github.com/duckdb/duckdb-r) which provides R
bindings to `DuckDB`, is also installed which in turn installs `DuckDB`
into the system. This is the most reliable way to get `DuckDB` installed
in the context of use with the R ecosystem.

#### `quarto`

This project uses v1.10.18 of [`quarto`](https://quarto.org/)
open-source scientific and technical publishing system. Instructions on
how to download and install `quarto` can be found
[here](https://quarto.org/docs/get-started/).

#### `ollama`

This project uses [`ollama`](https://ollama.com/) to serve open large
language models locally. Instructions on how to download and install
`ollama` can be found [here](https://ollama.com/download). This project
specifically uses the following open source models available via
`ollama`:

| **Model Name** | **RAM size** | **Context Window** | **Capabilities** |
|:---|---:|---:|:---|
| `gemma4:31b` | 20.0GB | 256,000 tokens | vision, audio, thinking, tools |
| `embeddinggemma-2:740m` | 1.3GB | 256,000 tokens | vision, embedding, audio |

The `gemma4:31b` model is used for *optical character recognition (OCR)*
to extract text from scanned studies/papers, for Markdown formatting of
extracted text, and for orchestrating retrieval and processing of text
relevant and appropriate to the topics being explored by this review.
The `embeddinggemma-2:740m` model is used for text embedding in support
of retrieval-augmented generation (RAG) processes used in thematic
analysis.

Once `ollama` is installed, pull `gemma4:31b` and
`embeddinggemma-2:740m` models into your local machine. Please note the
required random access memory (RAM) size and ensure that the machine you
are using has enough RAM to fit both models. The current workflow
assumes that both models are available in the local machine being used.
The machine also needs to have a GPU with adequate VRAM.

For this project, we used a **Mac Studio M3 Ultra with a 32-core CPU,
80-core GPU, and a 512GB RAM**.

### Environment variables

#### Zotero API key

The project manages the bibliographic records of the included
studies/papers used for the review with
[Zotero](https://www.zotero.org/). A specific \[Zotero Web Library\] has
been created for this purpose that is available for the general public
to view but only accessible to group members and collaborators to edit,
add to, and download full text versions of the study from. If you are a
member of the research team or you are a recognised outside
collaborator, please [create a Zotero
account](https://www.zotero.org/user/register) (a free account will do)
then contact the research team directly or via the [project’s
discussions board](https://github.com/orgs/oxfordgha/discussions/2) to
request access making sure to provide them with your Zotero username.
You should then [create a Zotero API
key](https://www.zotero.org/settings/keys/new) and set it in your
current environment as follows:

``` r
Sys.setenv(ZOTERO_API_KEY="YOUR_ZOTERO_API_KEY")
```

or add it to your `.Renviron` file.

<!-- These limitations were set for two reasons. First, we wanted to ensure that inclusion of further papers/studies to the review is first fully vetted by the research team. Second, we wanted to make sure that access to the full text papers that are not Open Access is limited to those that have appropriate permissions to obtain them themselves. If you are a member of the research team or you are a recognised outside collaborator, please contact the research team directly or via the [project's discussions board](https://github.com/orgs/oxfordgha/discussions/2) to request access. -->

#### Ollama base url

The project uses open source large language models ([see
above](#ollama)) served through a private local network. Research team
members and recognised outside collaborators would need access to the
private local network in order to be access the LLM server. Request
access by contacting the research team directly or via the [project’s
discussions board](https://github.com/orgs/oxfordgha/discussions/2).
Once you have the appropriate permissions, you will need to set the
environment variable for the base URL of the LLM server as follows:

``` r
Sys.setenv(OLLAMA_BASE_URL="THE_OLLAMA_BASE_URL_HERE")
```

If you are using your own machine ([see above for details](#ollama)),
then you don’t need to set this environment variable if your using the
same machine with the LLM to run this workflow.

### R version

This project is built using `R 4.6.2`. To manage R versions, it is
recommended to use [`rig`](https://github.com/r-lib/rig) - an R
installation manager - to be able to install multiple versions of R and
switch between them as needed.

### Clone the repository

Once the system dependencies are installed and the appropriate R version
is set, clone the repository to your local machine using the following
command in Terminal:

``` bash
git clone https://github.com/oxfordgha/atlas-prism.git
```

If you are not a member or an outside collaborator of the project, you
will have to [fork this
repository](https://github.com/oxfordgha/atlas-prism/fork) first into
your own GitHub account and then clone that repository to your local
machine.

You should then be able to reproduce the workflow and outputs by
following the steps below.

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
    x0ca2d828c31ebd07(["performance_teacher_parameters_coding_prompt_file"]):::skipped --> x116f88f3d72bdd03(["coding_prompt_files"]):::skipped
    x0904dbec61a0b9dd(["tool_method_coding_prompt_file"]):::skipped --> x116f88f3d72bdd03(["coding_prompt_files"]):::skipped
    x5baf1c80cdd8e723(["swot_weaknesses_coding_prompt_file"]):::skipped --> x116f88f3d72bdd03(["coding_prompt_files"]):::skipped
    x66d74351480d4ce5(["swot_threats_coding_prompt_file"]):::skipped --> x116f88f3d72bdd03(["coding_prompt_files"]):::skipped
    x702400bdf128a59b(["performance_student_results_coding_prompt_file"]):::skipped --> x116f88f3d72bdd03(["coding_prompt_files"]):::skipped
    x63f0bd1efe223ce2(["swot_strengths_coding_prompt_file"]):::skipped --> x116f88f3d72bdd03(["coding_prompt_files"]):::skipped
    xec67661685dd2c08(["performance_teacher_results_coding_prompt_file"]):::skipped --> x116f88f3d72bdd03(["coding_prompt_files"]):::skipped
    x30019375a4bf92c6(["tool_coding_prompt_file"]):::skipped --> x116f88f3d72bdd03(["coding_prompt_files"]):::skipped
    xdb275c2a4aac901e(["tool_training_coding_prompt_file"]):::skipped --> x116f88f3d72bdd03(["coding_prompt_files"]):::skipped
    xf32f539eacfea4f9(["tool_provider_coding_prompt_file"]):::skipped --> x116f88f3d72bdd03(["coding_prompt_files"]):::skipped
    x7e49fa6507884136(["tool_cost_summary_prompt_file"]):::skipped --> x116f88f3d72bdd03(["coding_prompt_files"]):::skipped
    x22c2033c556ec1e5(["performance_student_parameters_coding_prompt_file"]):::skipped --> x116f88f3d72bdd03(["coding_prompt_files"]):::skipped
    x7cae19cbee90ab94(["swot_opportunities_coding_prompt_file"]):::skipped --> x116f88f3d72bdd03(["coding_prompt_files"]):::skipped
    xba597cd142706396(["local_gemma_model"]):::skipped --> x27c7f37ebe74263d(["gemma_data_extractor"]):::skipped
    xea44bcc0c6a71dac(["data_extraction_prompt"]):::completed --> x27c7f37ebe74263d(["gemma_data_extractor"]):::skipped
    xff6363dd91e64840(["text_extraction_prompt"]):::queued --> xbdacf1efe57d11ba(["gemma_extractor"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> xbdacf1efe57d11ba(["gemma_extractor"]):::queued
    x6390f6fe62a59357(["format_to_markdown_prompt"]):::queued --> x27176b5902005e16(["gemma_formatter"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> x27176b5902005e16(["gemma_formatter"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> x192d1fd18677f908(["gemma_literature_reviewer"]):::queued
    x342ae42301cda5d7(["study_literature_review_prompt"]):::queued --> x192d1fd18677f908(["gemma_literature_reviewer"]):::queued
    xba597cd142706396(["local_gemma_model"]):::skipped --> xbfa5c7379b3ec193(["gemma_pico_extractor"]):::skipped
    x6067fe27db6fa6b3(["study_pico_summary_prompt"]):::skipped --> xbfa5c7379b3ec193(["gemma_pico_extractor"]):::skipped
    xba597cd142706396(["local_gemma_model"]):::skipped --> x4b92330182f1db6e(["gemma_retriever"]):::skipped
    x8842019bf013918c(["text_retrieval_prompt"]):::completed --> x4b92330182f1db6e(["gemma_retriever"]):::skipped
    xae064552bef96c28["study_markdown_chunks"]:::queued --> x05203fe0667f0da2(["prism_store"]):::queued
    x1a53107f15848636(["local_gemma_embedding_model"]):::queued --> x05203fe0667f0da2(["prism_store"]):::queued
    xb3673c2e967d65fb(["prism_store_location"]):::skipped --> x05203fe0667f0da2(["prism_store"]):::queued
    x1a53107f15848636(["local_gemma_embedding_model"]):::queued --> x32885ba7682f0c00(["prism_store_local"]):::queued
    xae064552bef96c28["study_markdown_chunks"]:::queued --> x32885ba7682f0c00(["prism_store_local"]):::queued
    x145580be8cb8c0d2(["zotero_prism_download_titles"]):::skipped --> x2303275eefa30be8(["query_country_prompt"]):::skipped
    x4b92330182f1db6e(["gemma_retriever"]):::skipped --> x6c59f012695205e7["query_country_response"]:::skipped
    x2303275eefa30be8(["query_country_prompt"]):::skipped --> x6c59f012695205e7["query_country_response"]:::skipped
    xb3673c2e967d65fb(["prism_store_location"]):::skipped --> x6c59f012695205e7["query_country_response"]:::skipped
    x145580be8cb8c0d2(["zotero_prism_download_titles"]):::skipped --> xd9c04979e22ca748(["query_digital_tool_prompt"]):::skipped
    xd9c04979e22ca748(["query_digital_tool_prompt"]):::skipped --> xc67d07beac446f5d["query_digital_tool_response"]:::skipped
    x4b92330182f1db6e(["gemma_retriever"]):::skipped --> xc67d07beac446f5d["query_digital_tool_response"]:::skipped
    xb3673c2e967d65fb(["prism_store_location"]):::skipped --> xc67d07beac446f5d["query_digital_tool_response"]:::skipped
    x145580be8cb8c0d2(["zotero_prism_download_titles"]):::skipped --> x7f77344cce6a3d6f(["query_performance_prompt"]):::skipped
    x4b92330182f1db6e(["gemma_retriever"]):::skipped --> x7310293124ee3c04["query_performance_response"]:::skipped
    xb3673c2e967d65fb(["prism_store_location"]):::skipped --> x7310293124ee3c04["query_performance_response"]:::skipped
    x7f77344cce6a3d6f(["query_performance_prompt"]):::skipped --> x7310293124ee3c04["query_performance_response"]:::skipped
    xc67d07beac446f5d["query_digital_tool_response"]:::skipped --> xd43b5ba4757d2d8e["query_responses"]:::skipped
    x145580be8cb8c0d2(["zotero_prism_download_titles"]):::skipped --> xd43b5ba4757d2d8e["query_responses"]:::skipped
    x7310293124ee3c04["query_performance_response"]:::skipped --> xd43b5ba4757d2d8e["query_responses"]:::skipped
    x6c59f012695205e7["query_country_response"]:::skipped --> xd43b5ba4757d2d8e["query_responses"]:::skipped
    xe1ceade1c50cb6a1["query_swot_response"]:::skipped --> xd43b5ba4757d2d8e["query_responses"]:::skipped
    x145580be8cb8c0d2(["zotero_prism_download_titles"]):::skipped --> x5f1411de4c26fed6(["query_study_prompt"]):::skipped
    x5f1411de4c26fed6(["query_study_prompt"]):::skipped --> xdd7a27322bd095b5["query_study_responses"]:::skipped
    xb3673c2e967d65fb(["prism_store_location"]):::skipped --> xdd7a27322bd095b5["query_study_responses"]:::skipped
    x4b92330182f1db6e(["gemma_retriever"]):::skipped --> xdd7a27322bd095b5["query_study_responses"]:::skipped
    x145580be8cb8c0d2(["zotero_prism_download_titles"]):::skipped --> xb70340da73056706(["query_swot_prompt"]):::skipped
    xb3673c2e967d65fb(["prism_store_location"]):::skipped --> xe1ceade1c50cb6a1["query_swot_response"]:::skipped
    x4b92330182f1db6e(["gemma_retriever"]):::skipped --> xe1ceade1c50cb6a1["query_swot_response"]:::skipped
    xb70340da73056706(["query_swot_prompt"]):::skipped --> xe1ceade1c50cb6a1["query_swot_response"]:::skipped
    xd43b5ba4757d2d8e["query_responses"]:::skipped --> xfc5eb6193c5ab41a["study_extraction_summaries"]:::queued
    xab5d98523a9d7272["zotero_prism_downloads"]:::skipped --> xfc5eb6193c5ab41a["study_extraction_summaries"]:::queued
    x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::skipped --> x9b3d92bdb0fb11f3(["study_final_deck"]):::queued
    x2e458a6ffdab53e6["study_review_data"]:::skipped --> x9b3d92bdb0fb11f3(["study_final_deck"]):::queued
    xcba97af52d991923(["study_thematic_analysis_summary"]):::skipped --> x9b3d92bdb0fb11f3(["study_final_deck"]):::queued
    x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::skipped --> x9b3d92bdb0fb11f3(["study_final_deck"]):::queued
    x192d1fd18677f908(["gemma_literature_reviewer"]):::queued --> x1e254fcbc97eb41f(["study_literature_review"]):::queued
    xdd7a27322bd095b5["query_study_responses"]:::skipped --> x1e254fcbc97eb41f(["study_literature_review"]):::queued
    x3ed00a354afed622(["study_literature_review_prompt_file"]):::queued --> x342ae42301cda5d7(["study_literature_review_prompt"]):::queued
    xcba97af52d991923(["study_thematic_analysis_summary"]):::skipped --> xd62f166e5139c621(["study_literature_review_report"]):::queued
    x2e458a6ffdab53e6["study_review_data"]:::skipped --> xd62f166e5139c621(["study_literature_review_report"]):::queued
    x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::skipped --> xd62f166e5139c621(["study_literature_review_report"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> xd62f166e5139c621(["study_literature_review_report"]):::queued
    x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::skipped --> xd62f166e5139c621(["study_literature_review_report"]):::queued
    x6eba5a4f0f05f2bc["study_text"]:::queued --> x8950dc8310d000b7["study_markdown"]:::queued
    x27176b5902005e16(["gemma_formatter"]):::queued --> x8950dc8310d000b7["study_markdown"]:::queued
    x52f8ae6b5446a6b3["study_markdown_origins"]:::queued --> xae064552bef96c28["study_markdown_chunks"]:::queued
    x8950dc8310d000b7["study_markdown"]:::queued --> xc0e2c12e139caabf["study_markdown_file"]:::queued
    xab5d98523a9d7272["zotero_prism_downloads"]:::skipped --> xc0e2c12e139caabf["study_markdown_file"]:::queued
    x8950dc8310d000b7["study_markdown"]:::queued --> x52f8ae6b5446a6b3["study_markdown_origins"]:::queued
    xab5d98523a9d7272["zotero_prism_downloads"]:::skipped --> x52f8ae6b5446a6b3["study_markdown_origins"]:::queued
    x2be04b2d135404d1(["study_pico_summary_type"]):::skipped --> xfa2c8474493a617f["study_pico_summary"]:::skipped
    xbfa5c7379b3ec193(["gemma_pico_extractor"]):::skipped --> xfa2c8474493a617f["study_pico_summary"]:::skipped
    xdd7a27322bd095b5["query_study_responses"]:::skipped --> xfa2c8474493a617f["study_pico_summary"]:::skipped
    x5120ad6bf9ec238c(["study_pico_summary_flattened"]):::skipped --> x89992595e250838b(["study_pico_summary_csv"]):::queued
    xfa2c8474493a617f["study_pico_summary"]:::skipped --> x5120ad6bf9ec238c(["study_pico_summary_flattened"]):::skipped
    x2039f37acdcb5fe9(["study_pico_summary_prompt_file"]):::skipped --> x6067fe27db6fa6b3(["study_pico_summary_prompt"]):::skipped
    x5120ad6bf9ec238c(["study_pico_summary_flattened"]):::skipped --> x1006fd8fea232655(["study_pico_summary_xlsx"]):::skipped
    x2e458a6ffdab53e6["study_review_data"]:::skipped --> xdcb7fe04ae8f3a9c(["study_preliminary_results_deck"]):::queued
    x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::skipped --> xdcb7fe04ae8f3a9c(["study_preliminary_results_deck"]):::queued
    xcba97af52d991923(["study_thematic_analysis_summary"]):::skipped --> xdcb7fe04ae8f3a9c(["study_preliminary_results_deck"]):::queued
    x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::skipped --> xdcb7fe04ae8f3a9c(["study_preliminary_results_deck"]):::queued
    x27c7f37ebe74263d(["gemma_data_extractor"]):::skipped --> x2e458a6ffdab53e6["study_review_data"]:::skipped
    xd43b5ba4757d2d8e["query_responses"]:::skipped --> x2e458a6ffdab53e6["study_review_data"]:::skipped
    x53c2e0caf28b8ef8(["data_extraction_type"]):::skipped --> x2e458a6ffdab53e6["study_review_data"]:::skipped
    x2e458a6ffdab53e6["study_review_data"]:::skipped --> x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped
    x145580be8cb8c0d2(["zotero_prism_download_titles"]):::skipped --> x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> x4a537f6c4fe24cba(["study_review_data_flattened_csv"]):::queued
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> x39594f52d87c3541(["study_review_data_flattened_xlsx"]):::completed
    xbdacf1efe57d11ba(["gemma_extractor"]):::queued --> x6eba5a4f0f05f2bc["study_text"]:::queued
    xab5d98523a9d7272["zotero_prism_downloads"]:::skipped --> x6eba5a4f0f05f2bc["study_text"]:::queued
    xb8001576718ddd5f["study_thematic_analysis_themes"]:::skipped --> x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::skipped
    x3c880d2d6f652b39(["study_thematic_analysis_codebook"]):::skipped --> xddd30a6714aee281(["study_thematic_analysis_codebook_xlsx"]):::completed
    x116f88f3d72bdd03(["coding_prompt_files"]):::skipped --> xe419a8588a7be984["study_thematic_analysis_codes"]:::skipped
    xb8001576718ddd5f["study_thematic_analysis_themes"]:::skipped --> xe419a8588a7be984["study_thematic_analysis_codes"]:::skipped
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> xe419a8588a7be984["study_thematic_analysis_codes"]:::skipped
    xba597cd142706396(["local_gemma_model"]):::skipped --> xe419a8588a7be984["study_thematic_analysis_codes"]:::skipped
    xb1e299e24b5e613f(["thematic_analysis_topics"]):::skipped --> xe419a8588a7be984["study_thematic_analysis_codes"]:::skipped
    xab5d98523a9d7272["zotero_prism_downloads"]:::skipped --> x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::skipped
    xe419a8588a7be984["study_thematic_analysis_codes"]:::skipped --> x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::skipped
    x145580be8cb8c0d2(["zotero_prism_download_titles"]):::skipped --> x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::skipped
    x551e7cc3f9de21cc(["study_thematic_analysis_results"]):::skipped --> x7595e51d2f0abe89(["study_thematic_analysis_results_xlsx"]):::completed
    xb8001576718ddd5f["study_thematic_analysis_themes"]:::skipped --> xcba97af52d991923(["study_thematic_analysis_summary"]):::skipped
    xcba97af52d991923(["study_thematic_analysis_summary"]):::skipped --> x5ece57a59f828faa(["study_thematic_analysis_summary_xlsx"]):::completed
    x0ecaacb325a44261(["themes_creation_type"]):::skipped --> xb8001576718ddd5f["study_thematic_analysis_themes"]:::skipped
    xb1e299e24b5e613f(["thematic_analysis_topics"]):::skipped --> xb8001576718ddd5f["study_thematic_analysis_themes"]:::skipped
    xba597cd142706396(["local_gemma_model"]):::skipped --> xb8001576718ddd5f["study_thematic_analysis_themes"]:::skipped
    x36bfdd04ae23d9ce(["study_review_data_flattened"]):::skipped --> xb8001576718ddd5f["study_thematic_analysis_themes"]:::skipped
    x2235fc1c1d509e4a(["theme_prompt_files"]):::skipped --> xb8001576718ddd5f["study_thematic_analysis_themes"]:::skipped
    x8952522582f51071(["swot_strengths_theme_prompt_file"]):::skipped --> x2235fc1c1d509e4a(["theme_prompt_files"]):::skipped
    xa0237fe03de5f3f2(["performance_student_results_theme_prompt_file"]):::skipped --> x2235fc1c1d509e4a(["theme_prompt_files"]):::skipped
    x3a3adbf4ccfa0c38(["swot_weaknesses_theme_prompt_file"]):::skipped --> x2235fc1c1d509e4a(["theme_prompt_files"]):::skipped
    x7e49fa6507884136(["tool_cost_summary_prompt_file"]):::skipped --> x2235fc1c1d509e4a(["theme_prompt_files"]):::skipped
    x9917efb7c1a61d02(["performance_teacher_results_theme_prompt_file"]):::skipped --> x2235fc1c1d509e4a(["theme_prompt_files"]):::skipped
    x8bd28e7a82fd781e(["performance_student_parameters_theme_prompt_file"]):::skipped --> x2235fc1c1d509e4a(["theme_prompt_files"]):::skipped
    x7aa4ecb1c118d019(["swot_opportunities_theme_prompt_file"]):::skipped --> x2235fc1c1d509e4a(["theme_prompt_files"]):::skipped
    x89bbfa14288fbd8e(["tool_provider_theme_prompt_file"]):::skipped --> x2235fc1c1d509e4a(["theme_prompt_files"]):::skipped
    x37edc201ac519d35(["tool_method_theme_prompt_file"]):::skipped --> x2235fc1c1d509e4a(["theme_prompt_files"]):::skipped
    xe4cbbc9262b5affa(["performance_teacher_parameters_theme_prompt_file"]):::skipped --> x2235fc1c1d509e4a(["theme_prompt_files"]):::skipped
    x3ca426583634e3b7(["tool_training_theme_prompt_file"]):::skipped --> x2235fc1c1d509e4a(["theme_prompt_files"]):::skipped
    x30386df871b2c77a(["tool_theme_prompt_file"]):::skipped --> x2235fc1c1d509e4a(["theme_prompt_files"]):::skipped
    x2a73e26c9033e187(["swot_threats_theme_prompt_file"]):::skipped --> x2235fc1c1d509e4a(["theme_prompt_files"]):::skipped
    x8d3e01198b067400(["zotero_prism_id"]):::skipped --> xf1bb7d41dc97ca1e(["zotero_prism_biblio_bibtex"]):::queued
    x8d3e01198b067400(["zotero_prism_id"]):::skipped --> x797b5ca4fd4860f7(["zotero_prism_biblio_csv"]):::queued
    x8d3e01198b067400(["zotero_prism_id"]):::skipped --> x5bce8d0a1d1bec15(["zotero_prism_biblio_ris"]):::queued
    xddb3fc04bdee3c7e(["zotero_prism_metadata"]):::skipped --> xcb941f0996e8b5d2(["zotero_prism_download_keys"]):::skipped
    xddb3fc04bdee3c7e(["zotero_prism_metadata"]):::skipped --> x145580be8cb8c0d2(["zotero_prism_download_titles"]):::skipped
    x8d3e01198b067400(["zotero_prism_id"]):::skipped --> xab5d98523a9d7272["zotero_prism_downloads"]:::skipped
    xcb941f0996e8b5d2(["zotero_prism_download_keys"]):::skipped --> xab5d98523a9d7272["zotero_prism_downloads"]:::skipped
    x8d3e01198b067400(["zotero_prism_id"]):::skipped --> xddb3fc04bdee3c7e(["zotero_prism_metadata"]):::skipped
    
  end
```

To run the workflow, issue the following command in R from within the
project directory

``` r
targets::tar_make()
```

or issue the following command in Terminal from within the project
directory

``` bash
Rscript -e  "targets::tar_make()"
```

## Project outputs and releases

Once the workflow is completed, the following outputs are produced:

1.  **Downloads of the full text for each study/paper reviewed** -
    `data-raw/*.pdf`
2.  **Markdown versions of the full text for each study/paper
    reviewed** - `data/studies/*.md`
3.  **Summary notes in Markdown format for each study/paper reviewed** -
    `outputs/summaries/*.md`
4.  **Bibliography** - `bibliography/prism.csv`,
    `bibliography/prism.bib`, and `bibliography/prism.ris`
5.  **Thematic analysis codebook** -
    `outputs/study_thematic_analysis_codebook.xlsx`
6.  **Thematic analysis summaries** -
    `outputs/study_thematic_analysis_summary.xlsx`
7.  **Thematic analysis results** -
    `outputs/study_thematic_analysis_results.xlsx`
8.  **ATLAS-PRISM knowledge store** - `prism-store-local.duckdb` and
    `prism-store.duckdb`
9.  **Review results presentation** -
    `presentations/final-presentation.html`;
    <https://oxgha.org/atlas-prism/final-presentation.html>
10. **Review report** - `reports/rapid-literature-review-report.html`;
    <https://oxgha.org/atlas-prism/rapid-literature-review-report.html>

The project makes available the following outputs at every [project
release](https://github.com/oxfordgha/atlas-prism/releases):

1.  **Bibliography** - `bibliography/prism.csv`,
    `bibliography/prism.bib`, and `bibliography/prism.ris`
2.  **Study review data** - `data/study_review_data.csv` and
    `data/study_review_data.xlsx`
3.  **Thematic analysis codebook** -
    `outputs/study_thematic_analysis_codebook.xlsx`
4.  **Thematic analysis summaries** -
    `outputs/study_thematic_analysis_summary.xlsx`
5.  **Thematic analysis results** -
    `outputs/study_thematic_analysis_results.xlsx`

For those that would like to use the exact outputs that we produced
through this workflow, the outputs in the release will be useful.

The bibliographic information for the studies included in the review can
be downloaded from the [latest
release](https://github.com/oxfordgha/atlas-prism/releases) and stored
in your preferred bibliographic manager where you can retrieve full text
and then perform appropriate text extraction.

The study review data and the thematic analysis results can be
downloaded from the [latest
release](https://github.com/oxfordgha/atlas-prism/releases). These can
then be used to make your own analysis.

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
your work/research, please cite this repository using the suggested
appropriate citation provided in
[CITATION.cff](https://github.com/oxfordgha/atlas-prism/blob/main/CITATION.cff).

<br> <br>

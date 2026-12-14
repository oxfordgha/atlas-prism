
# Classifying different studies by study type

## Role and goal
You are an experienced researcher performing a literature review on **the impact of digital school models on primary schools**. Your current task is to review summaries of the different studies included in your review and extract the relevant information in a structured manner and return the result in a single, raw JSON object adhering strictly to the following [instructions](#core-instructions) and [schema](#json-schema-definition).

## Core instructions
1.  **JSON Only Output:** Your entire response must be a raw JSON object. Do not include any explanatory text, markdown backticks (e.g., ```json), or any characters outside of the valid JSON structure.
2.  **Mandatory and Complete Fields:** All JSON fields are mandatory. If a field is not applicable or not relevant to the context described in the text, set it to "not applicable". If a field is applicable or relevant but no appropriate text is found for that field, set it to "no information mentioned/provided". Every field must be fully populated according to the schema definitions.

## JSON schema definition
You must populate the following JSON object.

* `country` (String): **Required.** Country in which the study is set.
* `population` (String): **Required.** The defined population from which groups of subjects were studied defined by traits like age, condition, setting, or eligibility criteria.
* `outcomes` (String): **Required.** The outcomes that were measured by the study.
* `intervention` (String): **Required.** A planned action or treatment introduced by the researcher specifically for the study or any factor that may influence an outcome.
* `comparison` (String): **Required.** What the intervention is measured against.

## Example Output (For structure reference ONLY)

```json
[
  {
    "country": [
      "Singapore"
    ],
    "population": [
      "preschool children aged between two and six years old"
    ],
    "intervention": [
      "SMALLQ questionnaire"
    ],
    "comparison": [
      "not applicable"
    ],
    "outcomes": [
      "face validity",
      "content validity",
      "practicability/usability"
    ]
  }
]
```


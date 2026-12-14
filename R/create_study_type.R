#'
#' Create data structure type for study classification 
#' 

create_study_type <- function() {
  ellmer::type_array(
    ellmer::type_object(
      .description = "The PICO framework details",
      country = ellmer::type_array(
        items = ellmer::type_string("Country in which study is set."),
        description = "Country/countries in which study is set."
      ),
      population = ellmer::type_array(
        items = ellmer::type_string("The defined population from which groups of subjects were studied defined by traits like age, condition, setting, or eligibility criteria."),
        description = "The defined population from which groups of subjects were studied defined by traits like age, condition, setting, or eligibility criteria."
      ),
      intervention = ellmer::type_array(
        items = ellmer::type_string("A planned action or treatment introduced by the researcher specifically for the study or any factor that may influence an outcome."),
        description = "A planned action or treatment introduced by the researcher specifically for the study or any factor that may influence an outcome."
      ),
      comparison = ellmer::type_array(
        items = ellmer::type_string("What the intervention is measured against."),
        description = "What the intervention is measured against."
      ),
      outcomes = ellmer::type_array(
        items = ellmer::type_string("The outcomes that were measured by the study."),
        description = "The outcomes that were measured by the study."
      )
    )
  )
}

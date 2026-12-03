#'
#' Create LLM output type for data extraction
#' 

create_data_extraction_type <- function() {
  ellmer::type_array(
    ellmer::type_object(
      .description = "Data extraction for literature review on primary school digital school models",
      country = ellmer::type_array(
        ellmer::type_string(
          description = "Country in which the study is set"
        )
      ),
      digital_tools = ellmer::type_object(
        .description = "Digital tools or information communication technologies discussed, observed, assessed, or evaluated in the study",
        name = ellmer::type_array(
          ellmer::type_string(
            description = "Names of digital tools or information communication technologies discussed, observed, assessed, or evaluated in the study"
          )
        ),
        provider = ellmer::type_array(
          ellmer::type_string(
            description = "Roles and/or institutions that deliver, implement, or operate the digital tools"
          )
        ),
        method = ellmer::type_array(
          ellmer::type_string(
            description = "Methods of delivering, implementing, or operating the digital tools"
          )
        ),
        cost = ellmer::type_string(
          description = "Costs of delivering, implementing, or operating the digital tools"
        ),
        training = ellmer::type_array(
          ellmer::type_string(
            description = "Training provided to the teachers and/or students to be able to use the tools."
          )
        )
      ),
      performance = ellmer::type_object(
        .description = "Parameters and results of teacher and student performance assessed or measured in the study",
        teacher = ellmer::type_object(
          .description = "Parameters and results of teacher performance assessed or measured in the study",
          parameters = ellmer::type_array(
            ellmer::type_string(
              description = "Parameters of teacher performance assessed or measured in the study"
            )
          ),
          results = ellmer::type_array(
            ellmer::type_string(
              description = "Results of teacher performance assessed or measured in the study"
            )
          )
        ),
        student = ellmer::type_object(
          .description = "Parameters and results of student performance assessed or measured in the study",
          parameters = ellmer::type_array(
            ellmer::type_string(
              description = "Parameters of student performance assessed or measured in the study"
            )
          ),
          results = ellmer::type_array(
            ellmer::type_string(
              description = "Results of student performance assessed or measured in the study"
            )
          )          
        )
      ),
      swot = ellmer::type_object(
        .description = "Strengths, weaknesses, opportunities, and threats",
        strengths = ellmer::type_array(
          ellmer::type_string(
            description = "Identified strengths of the digital or information communication technology tools assessed, observed, or evaluated in the study"
          )
        ),
        weaknesses = ellmer::type_array(
          ellmer::type_string(
            description = "Identified weaknesses of the digital or information communication technology tools assessed, observed, or evaluated in the study"
          )
        ),
        opportunities = ellmer::type_array(
          ellmer::type_string(
            description = "Identified opportunities of the digital or information communication technology tools assessed, observed, or evaluated in the study"
          )
        ),
        threats = ellmer::type_array(
          ellmer::type_string(
            description = "Identified threats of the digital or information communication technology tools assessed, observed, or evaluated in the study"
          )
        )
      )
    )
  )
}

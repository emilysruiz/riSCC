# -----------------------------------------------------------------------------
# Main
# -----------------------------------------------------------------------------
#' @export
#' @importFrom prodlim Hist
# prodlim::Hist used in fg_model$terms
calculate_outcome_treatment_risk <- function(source_data, output_as_df = FALSE) {
  # Validate and parse the incoming parameters
  parsed_data <- do.call(parse_data, source_data)

  results <- list()

  for (outcome_key in names(Outcome)) {
    # NOTE: The `cox_outcome_models` and `fg_outcome_models` variables come
    # from the internal dataset `sysdata.rda` and contain the contents of the
    # original `models/*.rds` file data, which are located in `inst/extdata`.
    # See `data-raw/DATASET.R` for how they were created.
    cox_model <- cox_outcome_models[[outcome_key]]
    fg_model <- fg_outcome_models[[outcome_key]]

    # The original code does this reset, so we still do it here
    cox_model$weights <- 1
    cox_model$var <- cox_model$naive.var
    cox_model$naive.var <- NULL

    outcome_results <- list()

    for (treatment_label in names(TreatmentType)) {
      treatment_type <- TreatmentType[[treatment_label]]

      parsed_data[['excision_type']] <- parse_enum_value(
        treatment_type,
        choices = TreatmentType
      )

      # Confinterval using Cox
      risk <- riskRegression::predictCox(
        cox_model,
        newdata = parsed_data,
        times = PREDICTION_DAYS,
        se = TRUE
      )

      conf <- confint(
        risk,
        level = CONFIDENCE_INTERVAL
      )

      # Predict using Fine-Gray
      cif <- predict(
        fg_model,
        newdata = parsed_data,
        times = PREDICTION_DAYS,
        cause = 1
      )[1]

      standard_error <- (1 + CONFIDENCE_INTERVAL) * conf$survival.se

      outcome_results[[treatment_label]] <- list(
        cif = round(cif, digits = 4),
        upper = round(pmin(1, cif + standard_error), digits = 4),
        lower = round(pmax(0, cif - standard_error), digits = 4)
      )
    }

    outcome_label <- Outcome[[outcome_key]]
    results[[outcome_label]] <- outcome_results
  }

  if (output_as_df != TRUE) {
    return(results)
  }

  results_df <- do.call(rbind, lapply(names(results), function(outcome_key) {
    outcome_results <- results[[outcome_key]]

    do.call(rbind, lapply(names(outcome_results), function(treatment_key) {
      treatment_result <- outcome_results[[treatment_key]]

      treatment_result_df <- data.frame(
        outcome = outcome_key,
        treatment = treatment_key,
        upper = treatment_result$upper,
        lower = treatment_result$lower,
        cif = treatment_result$cif
      )

      return(treatment_result_df)
    }))
  }))

  return(results_df)
}

# -----------------------------------------------------------------------------
# Constants
# -----------------------------------------------------------------------------
CONFIDENCE_INTERVAL <- 0.95
PREDICTION_YEARS <- 5
PREDICTION_DAYS <- PREDICTION_YEARS * 365


# -----------------------------------------------------------------------------
# Enums
# -----------------------------------------------------------------------------
#' @export
Gender <- list(
  male = "0",
  female = "1"
)


#' @export
TumorDepthLevel <- list(
  dermis = "0",
  subcutaneous = "1",
  below_subcutaneous = "2"
)


#' @export
TumorDifferentiation <- list(
  well = "0",
  moderate = "1",
  poor = "2"
)


#' @export
TreatmentType <- list(
  Mohs = "0",
  Other = "1",
  Excision = "2"
)


#' @export
Outcome <- list(
  lr = "Local Recurrence",
  itm = "In-transit Metastasis",
  nm = "Nodal Metastasis",
  dm = "Distant Metastasis",
  dsd = "Disease Specific Death"
)

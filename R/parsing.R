# -----------------------------------------------------------------------------
# Utils
# -----------------------------------------------------------------------------
parse_bool_value <- function(value) {
  stopifnot(is.logical(value))

  parsed_value <- ifelse(value == TRUE, "1", "0")

  result <- factor(parsed_value, levels = c("0", "1"))
  stopifnot(!is.na(result))

  return(result)
}


parse_enum_value <- function(value, ..., choices) {
  parsed_value <- factor(value, levels = choices)
  stopifnot(!is.na(parsed_value))

  return(parsed_value)
}


parse_data <- function(
  ...,
  age,
  gender,
  largest_diameter_cm,
  tumor_depth_level,
  tumor_differentiation,
  has_lymphovascular_invasion,
  has_perineural_invasion,
  is_immunosuppressed,
  is_on_head_or_neck,
  is_recurrent
) {
  stopifnot(is.numeric(age))
  parsed_age <- pmax(pmin(age, 100), 18)

  stopifnot(is.numeric(largest_diameter_cm))
  largest_diameter_mm <- largest_diameter_cm * 10
  parsed_largest_diameter_mm <- pmin(largest_diameter_mm, 30)

  result <- data.frame(
    age_clean = parsed_age,
    gender = parse_enum_value(gender, choices = Gender),
    immunosuppressed_clean = parse_bool_value(is_immunosuppressed),
    diameter_clean = parsed_largest_diameter_mm,
    diff_cat_clean = parse_enum_value(tumor_differentiation, choices = TumorDifferentiation),
    lvi = parse_bool_value(has_lymphovascular_invasion),
    depth_3way = parse_enum_value(tumor_depth_level, choices = TumorDepthLevel),
    pni_binary = parse_bool_value(has_perineural_invasion),
    head_or_neck = parse_bool_value(is_on_head_or_neck),
    initial_recurrent = parse_bool_value(is_recurrent)
  )

  return(result)
}

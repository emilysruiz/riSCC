test_that("calculate_outcome_treatment_risk works", {
  input <- list(
    age = 65,
    gender = "0",
    largest_diameter_cm = 1.0,
    tumor_depth_level = "1",
    tumor_differentiation = "1",
    has_lymphovascular_invasion = TRUE,
    has_perineural_invasion = FALSE,
    is_immunosuppressed = FALSE,
    is_on_head_or_neck = FALSE,
    is_recurrent = FALSE
  )

  expected <- list(
    "Local Recurrence" = list(
      Mohs = list(
        cif = 0.0198,
        upper = 0.0341,
        lower = 0.0055
      ),
      Other = list(
        cif = 0.0601,
        upper = 0.0673,
        lower = 0.053
      ),
      Excision = list(
        cif = 0.0294,
        upper = 0.0343,
        lower = 0.0246
      )
    ),
    "In-transit Metastasis" = list(
      Mohs = list(
        cif = 0.0062,
        upper = 0.0085,
        lower = 0.0038
      ),
      Other = list(
        cif = 0.0047,
        upper = 0.0083,
        lower = 0.0011
      ),
      Excision = list(
        cif = 0.0071,
        upper = 0.0102,
        lower = 0.004
      )
    ),
    "Nodal Metastasis" = list(
      Mohs = list(
        cif = 0.0271,
        upper = 0.0352,
        lower = 0.0191
      ),
      Other = list(
        cif = 0.0347,
        upper = 0.0435,
        lower = 0.0259
      ),
      Excision = list(
        cif = 0.0371,
        upper = 0.0433,
        lower = 0.0308
      )
    ),
    "Distant Metastasis" = list(
      Mohs = list(
        cif = 0.0204,
        upper = 0.0361,
        lower = 0.0046
      ),
      Other = list(
        cif = 0.0434,
        upper = 0.0566,
        lower = 0.0302
      ),
      Excision = list(
        cif = 0.0343,
        upper = 0.042,
        lower = 0.0266
      )
    ),
    "Disease Specific Death" = list(
      Mohs = list(
        cif = 0.0077,
        upper = 0.0151,
        lower = 2e-04
      ),
      Other = list(
        cif = 0.0298,
        upper = 0.0339,
        lower = 0.0258
      ),
      Excision = list(
        cif = 0.0153,
        upper = 0.0173,
        lower = 0.0132
      )
    )
  )

  actual <- riSCC::calculate_outcome_treatment_risk(input)

  expect_equal(actual, expected)
})

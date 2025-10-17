test_that("Gender list is exported and has expected values", {
  expect_equal(riSCC::Gender$male, "0")

  expect_equal(riSCC::Gender$female, "1")
})


test_that("TumorDepthLevel list is exported and has expected values", {
  expect_equal(riSCC::TumorDepthLevel$dermis, "0")

  expect_equal(riSCC::TumorDepthLevel$subcutaneous, "1")

  expect_equal(riSCC::TumorDepthLevel$below_subcutaneous, "2")
})


test_that("TumorDifferentiation list is exported and has expected values", {
  expect_equal(riSCC::TumorDifferentiation$well, "0")

  expect_equal(riSCC::TumorDifferentiation$moderate, "1")

  expect_equal(riSCC::TumorDifferentiation$poor, "2")
})


test_that("TreatmentType list is exported and has expected values", {
  expect_equal(riSCC::TreatmentType$Mohs, "0")

  expect_equal(riSCC::TreatmentType$Other, "1")

  expect_equal(riSCC::TreatmentType$Excision, "2")
})


test_that("Outcome list is exported and has expected values", {
  expect_equal(riSCC::Outcome$lr, "Local Recurrence")

  expect_equal(riSCC::Outcome$itm, "In-transit Metastasis")

  expect_equal(riSCC::Outcome$nm, "Nodal Metastasis")

  expect_equal(riSCC::Outcome$dm, "Distant Metastasis")

  expect_equal(riSCC::Outcome$dsd, "Disease Specific Death")
})

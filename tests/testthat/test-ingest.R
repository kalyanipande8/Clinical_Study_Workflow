test_that("ingest_clinical_data returns a list of data frames", {
  data <- ingest_clinical_data("dummy/path")
  expect_type(data, "list")
  expect_true("DM" %in% names(data))
  expect_true(is.data.frame(data$DM))
})

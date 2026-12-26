test_that("shiny::runExample discovers and runs shinyscreenshot demo", {
  skip_if_not(utils::packageVersion("shiny") >= "1.8.1")

  expect_message(
    shiny::runExample(package = "shinyscreenshot"),
    '"demo"'
  )

  launched <- NULL
  local_mocked_bindings(
    runApp = function(appDir, ...) {
      launched <<- list(appDir = appDir, dots = list(...))
      invisible(NULL)
    },
    .package = "shiny"
  )

  shiny::runExample("demo", package = "shinyscreenshot")

  expect_false(is.null(launched))
  expect_true(dir.exists(launched$appDir))
  expect_true(file.exists(file.path(launched$appDir, "app.R")))
})

test_that("deprecated shinyscreenshot::runExample prints a deprecation message and still runs demo", {
  launched <- NULL
  local_mocked_bindings(
    runApp = function(appDir, display.mode = "auto", ...) {
      launched <<- list(appDir = appDir, display.mode = display.mode)
      invisible(NULL)
    },
    .package = "shiny"
  )

  expect_message(
    runExample(),
    "deprecated"
  )

  expect_false(is.null(launched))
  expect_true(dir.exists(launched$appDir))
  expect_true(file.exists(file.path(launched$appDir, "app.R")))
  expect_identical(launched$display.mode, "normal")
})

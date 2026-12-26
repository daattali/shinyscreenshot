#' Run shinyscreenshot example \[DEPRECATED\]
#'
#' Launch an example Shiny app that shows how easy it is to take screenshots
#' with `shinyscreenshot`.\cr\cr
#' The demo app is also
#' \href{https://daattali.com/shiny/shinyscreenshot-demo/}{available online}
#' to experiment with.\cr\cr
#' **Deprecation Notice:** This function is no longer required since Shiny version
#' 1.8.1 (March 2024). This function will be removed in a future release of \{shinyscreenshot\}.
#' You can use `shiny::runExample("demo", package = "shinyscreenshot")` instead of
#' `shinyscreenshot::runExample()`.
#' @export
runExample <- function() {
  message("WARNING: `shinyscreenshot::runExample()` is deprecated. Please upgrade to {shiny} version 1.8.1 ",
          "and use `shiny::runExample(\"demo\", package = \"shinyscreenshot\")` instead.\n")
  appDir <- system.file("examples-shiny", "demo", package = "shinyscreenshot")
  shiny::runApp(appDir, display.mode = "normal")
}

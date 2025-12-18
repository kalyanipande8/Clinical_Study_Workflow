#' Generate Study Report
#'
#' This function generates an HTML report summarizing the study findings.
#'
#' @param results A list of analysis results.
#' @param output_file The path to save the generated report.
#' @export
#' @importFrom rmarkdown render
generate_study_report <- function(results, output_file = "study_report.html") {
  message("Generating study report...")
  
  # Locate the template
  template_path <- system.file("reports", "study_report_template.Rmd", package = "ClinicalStudyWorkflow")
  
  if (template_path == "") {
    # Fallback for development mode if package is not installed
    template_path <- "inst/reports/study_report_template.Rmd"
  }
  
  if (!file.exists(template_path)) {
    stop("Report template not found!")
  }
  
  # Render the report
  rmarkdown::render(
    input = template_path,
    output_file = output_file,
    params = list(results = results),
    quiet = TRUE
  )
  
  message("Report saved to: ", output_file)
}

#' Clean Clinical Data
#'
#' This function performs standard cleaning operations on the ingested clinical data.
#' It standardizes variable names, handles missing values, and derives new variables.
#'
#' @param data A list of data frames (output from ingest_clinical_data).
#' @return A list of cleaned data frames.
#' @export
#' @importFrom dplyr mutate filter select
clean_clinical_data <- function(data) {
  message("Cleaning clinical data...")
  
  # Example cleaning: Convert Sex to factor in DM
  if (!is.null(data$DM)) {
    data$DM$SEX <- as.factor(data$DM$SEX)
  }
  
  # Example cleaning: Filter out invalid BP in VS
  if (!is.null(data$VS)) {
    data$VS <- data$VS[data$VS$SYSBP > 0, ]
  }
  
  # Example cleaning: Standardize units in LB (placeholder)
  
  return(data)
}

#' Predict heart disease
#'
#' Predicts whether patients have heart disease using the trained
#' random forest model.
#'
#' @param new_data A data frame containing the following 11 columns:
#' `Age`, `Sex`, `ChestPainType`, `RestingBP`, `Cholesterol`,
#' `FastingBS`, `RestingECG`, `MaxHR`, `ExerciseAngina`,
#' `Oldpeak`, and `ST_Slope`.
#' Categorical values must follow the levels described in the package README.
#'
#' @return A factor vector containing the predicted classes: `"Yes"` or `"No"`.
#'
#' @examples
#' example_data <- data.frame(
#'   Age = 40,
#'   Sex = "M",
#'   ChestPainType = "ATA",
#'   RestingBP = 140,
#'   Cholesterol = 289,
#'   FastingBS = "No",
#'   RestingECG = "Normal",
#'   MaxHR = 172,
#'   ExerciseAngina = "N",
#'   Oldpeak = 0,
#'   ST_Slope = "Up"
#' )
#'
#' predict_heart_disease(example_data)
#'
#' @import caret
#' @import randomForest
#' @export
predict_heart_disease <- function(new_data) {

  if (!is.data.frame(new_data)) {
    stop("new_data must be a data frame.")
  }

  required_columns <- c(
    "Age",
    "Sex",
    "ChestPainType",
    "RestingBP",
    "Cholesterol",
    "FastingBS",
    "RestingECG",
    "MaxHR",
    "ExerciseAngina",
    "Oldpeak",
    "ST_Slope"
  )

  missing_columns <- setdiff(required_columns, names(new_data))

  if (length(missing_columns) > 0) {
    stop(
      paste(
        "Missing required columns:",
        paste(missing_columns, collapse = ", ")
      )
    )
  }

  new_data <- new_data[, required_columns, drop = FALSE]

  new_data$FastingBS <- as.character(new_data$FastingBS)
  new_data$FastingBS[new_data$FastingBS == "0"] <- "No"
  new_data$FastingBS[new_data$FastingBS == "1"] <- "Yes"

  factor_columns <- names(rf_model$xlevels)

  for (column in factor_columns) {
    new_data[[column]] <- factor(
      new_data[[column]],
      levels = rf_model$xlevels[[column]]
    )
  }

  if (anyNA(new_data[factor_columns])) {
    stop("One or more categorical variables contain invalid values.")
  }

  stats::predict(rf_model, newdata = new_data)
}

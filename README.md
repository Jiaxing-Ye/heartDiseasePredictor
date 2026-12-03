
# heartDiseasePredictor

The `heartDiseasePredictor` package contains a trained random forest
model for predicting heart disease from 11 clinical features. The
package accepts one or more patient records in a data frame and returns
the predicted class as `Yes` or `No`.

## Installation

The package can be installed from GitHub using:

``` r
remotes::install_github("Jiaxing-Ye/heartDiseasePredictor")
```

## Model performance

The trained random forest model was evaluated on the held-out test set.

| Metric            | Value |
|-------------------|------:|
| Accuracy          | 0.831 |
| Balanced accuracy | 0.833 |
| AUROC             | 0.902 |
| AUPRC             | 0.907 |

## Required input

The input data frame must contain the following columns:

| Column | Description | Accepted values |
|----|----|----|
| Age | Age of the patient | Numeric |
| Sex | Sex of the patient | `F`, `M` |
| ChestPainType | Type of chest pain | `ASY`, `ATA`, `NAP`, `TA` |
| RestingBP | Resting blood pressure | Numeric |
| Cholesterol | Serum cholesterol | Numeric |
| FastingBS | Fasting blood sugar indicator | `No`, `Yes` |
| RestingECG | Resting electrocardiogram result | `LVH`, `Normal`, `ST` |
| MaxHR | Maximum heart rate achieved | Numeric |
| ExerciseAngina | Exercise-induced angina | `N`, `Y` |
| Oldpeak | ST depression induced by exercise | Numeric |
| ST_Slope | Slope of the peak exercise ST segment | `Down`, `Flat`, `Up` |

## Example

``` r
library(heartDiseasePredictor)

example_data <- data.frame(
  Age = 40,
  Sex = "M",
  ChestPainType = "ATA",
  RestingBP = 140,
  Cholesterol = 289,
  FastingBS = "No",
  RestingECG = "Normal",
  MaxHR = 172,
  ExerciseAngina = "N",
  Oldpeak = 0,
  ST_Slope = "Up"
)

predict_heart_disease(example_data)
```

    ## [1] No
    ## Levels: Yes No

The function returns a factor containing the predicted heart disease class.

This package demonstrates the use of the trained model and is not intended for clinical diagnosis.

#load in package
library(tidyverse)

#Read in dataset
mutations <- read_csv("data/brca_clinical_mutation_joined.csv")

#Q2: What is the distribution of tumor stage across patients?
patients_per_tumor_stage <- mutations |>
  group_by(AJCC_PATHOLOGIC_TUMOR_STAGE) |>
  summarize(patients_per_tumor_stage = n_distinct(PATIENT_ID))

patients_per_tumor_stage

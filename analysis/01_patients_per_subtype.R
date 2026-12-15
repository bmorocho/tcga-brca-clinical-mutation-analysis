#load in package
library(tidyverse)

#Read in dataset
mutations <- read_csv("data/brca_clinical_mutation_joined.csv")

#Q1: How many patients are in each tumor subtype?
patients_per_subtype <- mutations |>
  group_by(SUBTYPE) |>
  summarize(patients_per_subtype = n_distinct(PATIENT_ID))

patients_per_subtype

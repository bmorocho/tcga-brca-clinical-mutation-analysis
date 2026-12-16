#load in package
library(tidyverse)

#Read in dataset
mutations <- read_csv("data/brca_clinical_mutation_joined.csv")

#Q3: What is the average mutation count per patient in each subtype?

#Pt 1: Determine mutation count per patient
mutation_count_per_patient <- mutations |>
  group_by(PATIENT_ID, SUBTYPE) |>
  filter(!is.na(Hugo_Symbol)) |>
  summarize(mutation_count = n())

#Pt 2: Determine avg mutation count per patient in each subtype
avg_mutation_count <- mutation_count_per_patient |>
  group_by(SUBTYPE) |>
  summarize(avg_count = mean(mutation_count))

avg_mutation_count

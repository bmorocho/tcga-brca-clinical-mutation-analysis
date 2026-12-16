#load in package
library(tidyverse)

#Read in dataset
mutations <- read_csv("data/brca_clinical_mutation_joined.csv")

#Q1: How many patients are in each tumor subtype?
patients_per_subtype <- mutations |>
  group_by(SUBTYPE) |>
  summarize(patients_per_subtype = n_distinct(PATIENT_ID))

patients_per_subtype

#Q1 visualization
ggplot(patients_per_subtype,aes(x = SUBTYPE, y = patients_per_subtype)) +
  geom_bar(stat = "identity", fill = "thistle") +
  labs(title = "Patients Per Subtype",
       x = "Subtype",
       y = "Number of Patients") +
  theme_light() +
  scale_y_continuous(expand = expansion(mult = c(0, 0.05)))

#load in package
library(tidyverse)

#Read in dataset
mutations <- read_csv("data/brca_clinical_mutation_joined.csv")

#Q2: What is the distribution of tumor stage across patients?
patients_per_tumor_stage <- mutations |>
  group_by(AJCC_PATHOLOGIC_TUMOR_STAGE) |>
  summarize(patients_per_tumor_stage = n_distinct(PATIENT_ID))

patients_per_tumor_stage

#Q2 visualization
ggplot(patients_per_tumor_stage,aes(x = AJCC_PATHOLOGIC_TUMOR_STAGE, y = patients_per_tumor_stage)) +
  geom_bar(stat = "identity", fill = "lightskyblue2") +
  labs(title = "Patients Per Tumor Stage",
       x = "Tumor Stage",
       y = "Number of Patients") +
  theme_light() +
  coord_flip() +
  scale_y_continuous(expand = expansion(mult = c(0, 0.05)))

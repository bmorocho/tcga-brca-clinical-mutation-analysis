#load in package
library(tidyverse)

#Read in dataset
mutations <- read_csv("data/brca_clinical_mutation_joined.csv")

#Q5: What percentage of patients in each subtype have a TP53 mutation?

#Pt 1: Establish temp df's
tp53_count_per_subtype <- mutations |>
  group_by(SUBTYPE) |>
  filter(Hugo_Symbol == "TP53") |>
  summarize(tp53_patients = n_distinct(PATIENT_ID))

patients_per_subtype <- mutations |>
  group_by(SUBTYPE) |>
  summarize(patients_per_subtype = n_distinct(PATIENT_ID))

#Pt 2: Join tables
combined_tp53_counts <- left_join(tp53_count_per_subtype, patients_per_subtype, by = "SUBTYPE")

#Pt 3: Determine percentage
tp53_percentage <- combined_tp53_counts |>
  group_by(SUBTYPE) |>
  summarize(tp53_percentage = (tp53_patients/patients_per_subtype)*100)

tp53_percentage

#Q5 visualization
ggplot(tp53_percentage, aes(x = SUBTYPE, y = tp53_percentage)) +
  geom_bar(stat = "identity", fill = "tan2") +
  labs(title = "TP53 Mutation Percentage Per Subtype",
       x = "Subtype",
       y = "Percentage of Patients") +
  theme_bw() +
  scale_y_continuous(expand = expansion(mult = c(0, 0.05)))

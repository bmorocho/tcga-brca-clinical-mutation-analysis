#load in package
library(tidyverse)

#Read in dataset
mutations <- read_csv("/Users/bellamorocho/Desktop/R_SQL_BRCA_analysis/brca_clinical_mutation_joined.csv")

#Q4: Which are the top 5 most mutated genes within each subtype?
top_genes_per_subtype <- mutations |>
  group_by(SUBTYPE, Hugo_Symbol) |>
  filter(!is.na(Hugo_Symbol)) |>
  summarize(mutation_count = n()) |>
  arrange(desc(mutation_count)) |>
  filter(row_number() <= 5) |>
  arrange(SUBTYPE)

top_genes_per_subtype

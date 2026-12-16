#load in package
library(tidyverse)

#Read in dataset
mutations <- read_csv("data/brca_clinical_mutation_joined.csv")

#Q4: Which are the top 5 most mutated genes within each subtype?
top_genes_per_subtype <- mutations |>
  group_by(SUBTYPE, Hugo_Symbol) |>
  filter(!is.na(Hugo_Symbol)) |>
  summarize(mutation_count = n()) |>
  arrange(desc(mutation_count)) |>
  filter(row_number() <= 5) |>
  arrange(SUBTYPE)

top_genes_per_subtype

#Q4 visualization
ggplot(top_genes_per_subtype, aes(x = Hugo_Symbol, y = mutation_count)) +
  geom_bar(stat = "identity", fill = "darkseagreen") +
  labs(title = "Top 5 Genes Per Subtype",
       x = "Gene",
       y = "Mutation Count") +
  theme_light() +
  coord_flip() +
  scale_y_continuous(expand = expansion(mult = c(0, 0.05))) +
  facet_wrap(~ SUBTYPE, scales = "free_y")

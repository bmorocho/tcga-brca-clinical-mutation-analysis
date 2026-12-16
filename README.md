# tcga-brca-clinical-mutation-analysis

## Overview
SQL and R analysis of clinical and somatic mutation data from the TCGA Breast Invasive Carcinoma (BRCA) dataset. SQL (MySQL Workbench) is used to clean the clinical data and join it to the mutation data, and R (RStudio) is used for analysis and visualization of mutation patterns across tumor subtype and stage. This builds on my earlier [SQL](https://github.com/bmorocho/tcga-brca-mutation-analysis) and [R](https://github.com/bmorocho/tcga-brca-mutation-analysis-r) mutation analyses by adding patient clinical data.

---

## Dataset
- **Source:** cBioPortal, TCGA Breast Invasive Carcinoma (PanCancer Atlas, 2018)
- **Disease:** Breast Invasive Carcinoma (BRCA)
- **Program:** TCGA
- **File:** `data/brca_clinical_mutation_joined.csv` (126,327 rows, 1,084 unique patients)
   * The data was cleaned and joined in SQL before being exported for this analysis. The file is not included in this repository.
   * 1,084 patients have clinical data, and 1,009 of them have mutation data. The 75 patients with no mutation data are kept with NA in the mutation columns.
- **Columns:** 12

---

## Tools Used
- SQL (MySQL Workbench)
- R
- RStudio
- tidyverse (dplyr, readr, ggplot2)

---

## Repository Structure
```
tcga-brca-clinical-mutation-analysis/
  README.md
  data-cleaning/
    01_modify_data_types.sql
    02_blank_check.sql
    03_update_blanks_to_null.sql
    04_join_tables.sql
  analysis/
    01_patients_per_subtype.R
    02_patients_per_tumor_stage.R
    03_avg_mutation_count_per_subtype.R
    04_top_genes_per_subtype.R
    05_tp53_percentage_per_subtype.R
  images/
    01_patients_per_subtype.png
    02_patients_per_tumor_stage.png
    03_avg_mutation_count.png
    04_top_genes_per_subtype.png
    05_tp53_percentage.png
```

---

## Data Cleaning (SQL)
The mutation data was already cleaned in an earlier [SQL project](https://github.com/bmorocho/tcga-brca-mutation-analysis), so the cleaning here focuses on the clinical patient data before joining the two tables.

1. **Drop columns** — The clinical file contained 38 columns upon import. Columns were evaluated against the five analysis questions, and the 31 with no analytical relevance were excluded. The following were retained: PATIENT_ID, SUBTYPE, AJCC_PATHOLOGIC_TUMOR_STAGE, AGE, SEX, RACE, and ETHNICITY. All columns were imported as TEXT, since blank cells in numeric columns caused the import wizard to silently drop patient rows.
2. **Modify data types** — Converted `AGE` from TEXT to INT.
3. **Blank check** — Used conditional aggregation with COUNT and CASE WHEN to check for missing values across all 7 columns. Missing value checks used = '' for TEXT columns and IS NULL for INT columns. `SUBTYPE` had 103 blanks, `AJCC_PATHOLOGIC_TUMOR_STAGE` had 5, `ETHNICITY` had 169, and `RACE` had 90. The remaining columns returned 0.
4. **Replace blanks with NULL** — Used UPDATE to set blank cells in the four columns above to NULL, so they are treated as missing values in R, and confirmed the NULL counts matched the blank counts.
5. **Join tables** — Joined the clinical and mutation tables with a LEFT JOIN on patient ID, which is the first 12 characters of `Tumor_Sample_Barcode`. The LEFT JOIN keeps the 75 patients with no mutation data, producing 126,327 rows.

---

## Analysis (R)

### Q1: How many patients are in each tumor subtype?
**Skills:** group_by, summarize, n_distinct, ggplot2

**Result:** LumA was the largest subtype (499 patients), followed by LumB (197), Basal (171), Her2 (78) and Normal (36). 103 patients have no recorded subtype.

![Patients per subtype](images/01_patients_per_subtype.png)

---

### Q2: What is the distribution of tumor stage across patients?
**Skills:** group_by, summarize, n_distinct, ggplot2, coord_flip

**Result:** Stage IIA was the most common (355 patients), followed by IIB (255) and IIIA (155). 5 patients have no recorded stage.

![Patients per tumor stage](images/02_patients_per_tumor_stage.png)

---

### Q3: What is the average mutation count per patient in each subtype?
**Skills:** group_by, filter, is.na, summarize, n, mean, ggplot2

**Result:** Her2 had the highest average at about 250 mutations per patient, followed by Basal (about 148), patients with no recorded subtype (about 125), LumB (about 115), LumA (about 105) and Normal (about 88). Averages cover the 1,009 patients with at least one mutation.

![Average mutation count per subtype](images/03_avg_mutation_count.png)

---

### Q4: Which are the top 5 most mutated genes within each subtype?
**Skills:** group_by, summarize, n, arrange, desc, filter, row_number, ggplot2, facet_wrap

**Result:** TTN appeared in the top 5 for every subtype. TP53 was the most mutated gene in Basal (160 mutations), TTN was the most mutated in Her2 (79), and PIK3CA was the most mutated in LumA.

![Top 5 genes per subtype](images/04_top_genes_per_subtype.png)

---

### Q5: What percentage of patients in each subtype have a TP53 mutation?
**Skills:** filter, n_distinct, left_join, ggplot2

**Result:** Basal had the highest TP53 mutation rate (90.1%), followed by Her2 (70.5%), LumB (36.0%), Normal (30.6%) and LumA (10.6%). Patients with no recorded subtype were at 3.9%. Percentages are out of all patients in each subtype, including those with no mutation data.

![TP53 mutation percentage per subtype](05_images/tp53_percentage.png)

---

## Notes
- Patients with no recorded subtype (NA) are kept as their own group throughout the analysis.
- The 75 patients with no mutation data are counted in Q1, Q2 and Q5, and excluded from Q3 and Q4, which are based on mutation counts.
- Stage X is a recorded value in the clinical data, so it is kept as its own category in Q2. Only the 5 blank stages are treated as missing.

---

## Skills Demonstrated

### SQL
- Data type conversion with ALTER TABLE
- Blank detection with conditional aggregation (COUNT, CASE WHEN)
- Cleaning missing values with UPDATE
- Joining tables with LEFT JOIN
- String functions (SUBSTRING)
- Creating tables from queries (CREATE TABLE AS)

### R
- Loading data with readr (read_csv)
- Data manipulation with dplyr: filter, group_by, summarize, arrange, left_join
- Aggregate functions: n(), n_distinct(), mean()
- Ranking within groups using row_number()
- Chaining steps with the native pipe (|>)
- Visualization with ggplot2: bar charts, faceted charts, axis and theme customization

#Join tables for further analysis (preview)

SELECT *
FROM clinical_patients cp
LEFT JOIN data_mutations dm
ON cp.PATIENT_ID = SUBSTRING(dm.Tumor_Sample_Barcode, 1, 12)
;

#Create new table using joined tables

CREATE TABLE brca_clinical_mutation_joined AS
	SELECT *
	FROM clinical_patients cp
	LEFT JOIN data_mutations dm
	ON cp.PATIENT_ID = SUBSTRING(dm.Tumor_Sample_Barcode, 1, 12)
;

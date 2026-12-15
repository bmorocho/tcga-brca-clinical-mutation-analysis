#Identify which columns have blank cells

SELECT 
	COUNT(CASE
		WHEN PATIENT_ID = '' THEN 1
		END) AS PATIENT_ID_blank_count,
	COUNT(CASE
		WHEN SUBTYPE = '' THEN 1
		END) AS SUBTYPE_blank_count,
	COUNT(CASE
		WHEN AGE IS NULL THEN 1
		END) AS AGE_blank_count,
	COUNT(CASE
		WHEN SEX = '' THEN 1
		END) AS SEX_blank_count,
	COUNT(CASE
		WHEN AJCC_PATHOLOGIC_TUMOR_STAGE = '' THEN 1
		END) AS AJCC_PATHOLOGIC_TUMOR_STAGE_blank_count,
	COUNT(CASE
		WHEN ETHNICITY = '' THEN 1
		END) AS ETHNICITY_blank_count,
	COUNT(CASE
		WHEN RACE = '' THEN 1
		END) AS RACE_blank_count
FROM clinical_patients
;

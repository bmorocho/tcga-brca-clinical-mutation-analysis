#Update 'blank' values to NULL

UPDATE clinical_patients
SET SUBTYPE = NULL
WHERE SUBTYPE = ''
;

UPDATE clinical_patients
SET AJCC_PATHOLOGIC_TUMOR_STAGE = NULL
WHERE AJCC_PATHOLOGIC_TUMOR_STAGE = ''
;

UPDATE clinical_patients
SET ETHNICITY = NULL 
WHERE ETHNICITY = ''
;

UPDATE clinical_patients
SET RACE = NULL
WHERE RACE = ''
;

#Verify NULL counts
  
SELECT
	COUNT(CASE
		WHEN SUBTYPE IS NULL THEN 1
        END) AS subtype_null_count,
	COUNT(CASE
		WHEN AJCC_PATHOLOGIC_TUMOR_STAGE IS NULL THEN 1
        END) AS tumor_stage_null_count,
	COUNT(CASE
		WHEN ETHNICITY IS NULL THEN 1
        END) AS ethnicity_null_count,
	COUNT(CASE
		WHEN RACE IS NULL THEN 1
        END) AS race_null_count
FROM clinical_patients
;        

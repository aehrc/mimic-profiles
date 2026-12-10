|MIMIC Table|MIMIC Data Element|FHIR Data Element|FHIR Profile|Notes| 
|---|---|---|---|---|
|procedures_icd|hadm_id, seq_num, icd_code|Procedure.id|[MimicProcedure]|Concat elements and convert to UUID5|
|procedures_icd|subject_id|Procedure.subject|[MimicProcedure]|Convert to UUID5|
|procedures_icd|hadm_id|Procedure.encounter|[MimicProcedure]|Convert to UUID5|
|procedures_icd|chartdate|Procedure.performedDateTime|[MimicProcedure]||
|procedures_icd|icd_version|Procedure.code.coding.system|[MimicProcedure]|`9`: ICD-9-CM (`http://hl7.org/fhir/sid/icd-9-cm`); `10`: ICD-10-PCS (`http://www.cms.gov/Medicare/Coding/ICD10`)|
|procedures_icd|icd_code|Procedure.code.coding.code|[MimicProcedure]|ICD-9-CM: decimal point inserted after the second digit (e.g. `3893` becomes `38.93`); ICD-10-PCS: as recorded|
|procedures_icd|icd_code|Procedure.code.coding.version|[MimicProcedure]|ICD-10-PCS only: fiscal year of the earliest CMS release that contains the code (e.g. `2016`); not set if the code is in no release from 2016 onwards|
|d_icd_procedures|long_title|Procedure.code.coding.display|[MimicProcedure]||
{: .grid #grid}

* Procedure.status is fixed to 'completed' (Completed) for all procedures.

{% include link-list.md %}

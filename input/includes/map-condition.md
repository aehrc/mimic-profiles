|MIMIC-IV Table|MIMIC Data Element|FHIR Data Element|FHIR Profile|Notes|
|---|---|---|---|---|
|diagnosis_icd|hadm_id, seq_num, icd_code|Condition.id|[MimicCondition]|Id made up of concatenation of hadm_id, seq_num, and icd_code, converted to UUID5|
|diagnosis_icd | subject_id | Condition.subject | [MimicCondition]|| 
|diagnosis_icd | hadm_id | Condition.encounter | [MimicCondition]|| 
|diagnosis_icd | icd_version | Condition.code.coding.system | [MimicCondition]|`9`: ICD-9-CM (`http://hl7.org/fhir/sid/icd-9-cm`); `10`: ICD-10-CM (`http://hl7.org/fhir/sid/icd-10-cm`)|
|diagnosis_icd | icd_code | Condition.code.coding.code | [MimicCondition]|Decimal point inserted: after the third character, or after the fourth for ICD-9-CM E codes (e.g. `4019` becomes `401.9`, `A021` becomes `A02.1`)|
|diagnosis_icd | icd_code | Condition.code.coding.version | [MimicCondition]|ICD-10-CM only: fiscal year of the earliest CMS release that contains the code (e.g. `2016`); not set if the code is in no release from 2016 onwards|
|d_icd_diagnoses | long_title | Condition.code.coding.display | [MimicCondition]||
{: .grid #grid}

* Condition.category set to fixed value of 'encounter-diagnosis' 

{% include link-list.md %}

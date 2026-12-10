One Condition resource per diagnosis (row in diagnosis table).

|MIMIC-ED Table|MIMIC-ED Data Element|FHIR Data Element|FHIR Profile|Notes| 
|---|---|---|---|---|
|diagnosis|stay_id, seq_num, icd_code|Condition.id|[MimicCondition]|Id made up of concatenation of stay_id, seq_num, and icd_code, converted to UUID5|
|diagnosis|icd_version|Condition.code.coding.system|[MimicCondition]|`9`: ICD-9-CM (`http://hl7.org/fhir/sid/icd-9-cm`); `10`: ICD-10-CM (`http://hl7.org/fhir/sid/icd-10-cm`)|
|diagnosis|icd_code|Condition.code.coding.code|[MimicCondition]|Decimal point inserted: after the third character, or after the fourth for ICD-9-CM E codes|
|diagnosis|icd_code|Condition.code.coding.version|[MimicCondition]|ICD-10-CM only: fiscal year of the earliest CMS release that contains the code; not set if the code is in no release from 2016 onwards|
|d_icd_diagnoses (MIMIC-IV hosp), diagnosis|long_title, icd_title|Condition.code.coding.display|[MimicCondition]|d_icd_diagnoses.long_title, looked up with icd_code and icd_version, when the code is there; otherwise diagnosis.icd_title|
|diagnosis|subject_id|Condition.subject|[MimicCondition]|Links to a MimicPatient with corresponding identifier|
|diagnosis|stay_id|Condition.encounter|[MimicCondition]|Links to a MimicEncounter with corresponding identifier|
{: .grid #grid}

* Condition.category is fixed to 'encounter-diagnosis' (Encounter Diagnosis) for all MIMIC conditions

{% include link-list.md %}

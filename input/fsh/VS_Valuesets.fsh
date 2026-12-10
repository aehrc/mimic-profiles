// ------------------ Diagnoses, procedures and encounter types -----------------------------------------
ValueSet: MimicDiagnosisIcd
Id: mimic-diagnosis-icd
Title: "MIMIC diagnosis ICD codes"
Description: "Diagnosis codes used in MIMIC: all of ICD-9-CM and ICD-10-CM. MIMIC-IV records diagnoses from both revisions, so both code systems are included in full and no version is pinned. ICD-10-CM codings in the data carry the release that the code first appeared in as Coding.version."
* include codes from system $ICD9CM
* include codes from system $ICD10CM

ValueSet: MimicProcedureIcd
Id: mimic-procedure-icd
Title: "MIMIC procedure ICD codes"
Description: "Procedure codes used in MIMIC: all of ICD-9-CM (whose volume 3 holds the procedure codes) and ICD-10-PCS. No version is pinned. ICD-10-PCS codings in the data carry the release that the code first appeared in as Coding.version."
* include codes from system $ICD9CM
* include codes from system $ICD10PCS

ValueSet: MimicEncounterType
Id: mimic-encounter-type
Title: "MIMIC encounter types"
Description: "Encounter types used in MIMIC: the CPT and HCPCS Level II codes recorded in hcpcsevents, and the SNOMED CT code used when no other type is recorded. No version is pinned."
* include codes from system $CPT
* include codes from system $HCPCS
* $SCT#308335008 "Patient encounter procedure"


// ------------------ Medication -----------------------------------------
ValueSet: MimicMedicationPoeIv
Id: mimic-medication-poe-iv
Title: "MIMIC IV therapy and TPN order types"
Description: "The POE order types (poe.order_type) that are recorded as the category of medication requests and administrations: IV therapy and TPN."
* include codes from system $MimicMedicationPoeIvCS


// ------------------ Microbiology -----------------------------------------
ValueSet: MimicMicroInterpretation
Id: mimic-micro-interpretation
Title: "MIMIC Observation Lab interpretation Value Set"
Description: "Selected codes from ObservationInterpretation that represent interpretations in MIMIC."
* $INTERP#IE "Insufficient evidence"
* $INTERP#IND "Indeterminate"
* $INTERP#R "Resistant"
* $INTERP#S "Susceptible"


// ------------------ Labs -----------------------------------------
ValueSet: MimicLabInterpretation
Id: mimic-lab-interpretation
Title: "MIMIC Observation Lab interpretation Value Set"
Description: "Selected codes from ObservationInterpretation that represent interpretations in MIMIC."
* $INTERP#A "Abnormal" 


// ----------------- ED Observation --------------------------------
ValueSet: MimicObservationTypeVital
Id: mimic-observation-type-vital
Title: "MIMIC-ED Observation Resource Types Value Set"
Description: "Selected codes from LOINC that represent values from the triage or vitalsigns tables of MIMIC-ED."
* $LNC#8310-5 "Body temperature" // temp
* $LNC#8867-4 "Heart rate" // heartrate
* $LNC#9279-1 "Respiratory rate" // resprate
* $LNC#2708-6 "Oxygen saturation in Arterial blood" // o2sat
* $LNC#85354-9 "Blood pressure panel with all children optional" // sbp and dbp (component)

ValueSet: MimicObservationComponentVital
Id: mimic-observation-component-vital
Title: "MIMIC-ED Observation Component Types Value Set"
Description: "LOINC codes appearing in Observation.component.code of the vital-signs profile (blood pressure panel children)."
* $LNC#8480-6 "Systolic blood pressure"
* $LNC#8462-4 "Diastolic blood pressure"

ValueSet: MimicQuantityUnit
Id: mimic-unit-quantity
Title: "MIMIC-ED Observation Quantity Units Value Set"
Description: "Selected codes from UCUM that represent quantity units."
* $UCUM#[degF] "F" // triage:temperature / vitalsign:temperature ([degF] is the valid UCUM form)
* $UCUM#{Beats}/min "Beats / minute" // triage:heartrate / vitalsign:heartrate
* $UCUM#{Breaths}/min "Breaths / minute" // triage:resprate / vitalsign: resprate
* $UCUM#% "%" // triage:o2sat / vitalsign:o2sat

ValueSet: DataAbsentReason
Id: mimic-dateAbsentReason
Title: "MIMIC-ED Data Absent Reason"
Description: "Selected code from the DataAbsentReason value set."
* $DataAbsentReason#unknown "Unknown"

ValueSet: MimicObservationCategoryED
Id: mimic-observation-category-ed
Title: "MIMIC-ED Observation Resource Category Value Set"
Description: "Selected codes from the ObservationCategoryCodes value set."
* $ObservationCategory#survey "Survey" // pain 
* $ObservationCategory#exam "Exam" // rhythm

ValueSet: MimicObservationTypeED
Id: mimic-observation-type-ed
Title: "MIMIC-ED Observation Resource Types Value Set"
Description: "Selected codes from LOINC that represent values from the triage table in MIMIC-ED."
* $LNC#56839-4 "Acuity assessment Narrative" // acuity
* $LNC#8661-1 "Chief complaint - Reported" // chiefcomplaint
* $LNC#98137-3 "Pain assessment report" // pain
* $LNC#8884-9 "Heart rate rhythm" // rhythm


// ------------------ ED Procedures -----------------------------------------
ValueSet: MimicProcedureTypesED
Id: mimic-procedure-types-ed
Title: "MIMIC-ED Procedure Code Types Value Set"
Description: "Selected codes from SNOMED CT that represent either triage or vitalsign measurements."
* $SCT#386478007 "Triage: emergency center (procedure)" // triage
* $SCT#410188000 "Taking patient vital signs assessment (procedure)" // vital signs

### MIMIC Terminology
Terminology used throughout MIMIC was captured into FHIR terminology systems. The majority of ValueSets are canonical versions of their CodeSystems. The are a couple exceptions:
- procedure_icd: includes the standard ICD-9-CM and ICD-10-PCS code systems
- diagnosis_icd: includes the standard ICD-9-CM and ICD-10-CM code systems
- encounter_type: includes the standard CPT and HCPCS Level II code systems, and one SNOMED CT code
- medication: combines the many medication source CodeSystems into one MIMIC medication ValueSet
- specimen_type: joins the micro and lab specimen type in one ValueSet
- ValueSets dervied from d_items CodeSystem: the ICU items defined in the d_items CodeSystem are made into subset ValueSets for chartevents, datetimeevents, outputevents, and procedurevents

### MIMIC CodeSystems
- [MimicAdmissionClass]
- [MimicAdmissionType]
- [MimicAdmissionSource]
- [MimicBodySite]
- [MimicCharteventsDItems]
- [MimicDischargeDisposition]
- [MimicDItems]
- [MimicDLabItems]
- [MimicLabFluid]
- [MimicLabPriority]
- [MimicMedAdminCategoryICU]
- [MimicMedicationETC]
- [MimicMedicationFormularyDrugCd]
- [MimicMedicationFrequency]
- [MimicMedicationGSN]
- [MimicMedicationICU]
- [MimicMedicationMethod]
- [MimicMedicationMethodICU]
- [MimicMedicationName]
- [MimicMedicationNDC]
- [MimicMedicationPoeIv]
- [MimicMedicationRoute]
- [MimicMedicationSite]
- [MimicMicrobiologyAntibiotic]
- [MimicMicrobiologyOrganism]
- [MimicMicrobiologyTest]
- [MimicObservationCategory]
- [MimicProcedureCategory]
- [MimicServices]
- [MimicSpecTypeDesc]
- [MimicUnits]



### MIMIC ValueSets
Listing non canonical valuesets for MIMIC-profiles
- [MimicDatetimeeventsDItems]
- [MimicDiagnosisICD]
- [MimicEncounterType]
- [MimicMedication]
- [MimicOutputeventsDItems]
- [MimicProcedureeventsDItems]
- [MimicProcedureICD]
- [MimicSpecimenType]


{% include link-list.md %}

Instance: ExampleMimicMedicationAdministrationICU
InstanceOf: MimicMedicationAdministrationICU
Title: "Example MedicationAdministration resource MIMIC-IV-ICU"
Description: "An example of how a MIMIC-IV-ICU MedicationAdministration resource would look like. The administration has no rate, and its start and end times differ, so the timing is an effectivePeriod."
Usage: #example

// All values are from one row of the MIMIC-IV demo inputevents table: stay_id 32604416,
// itemid 220949, starttime 2132-12-17 09:15:00, endtime 2132-12-17 09:16:00,
// amount 500 ml, no rate, ordercategoryname 08-Antibiotics (IV), ordercategorydescription Drug Push.
* status = #completed
* category = $MimicMedAdminCategoryICU_CS#"08-Antibiotics (IV)"
* medicationCodeableConcept = $MimicMedicationICU#220949 "Dextrose 5%"
* subject = Reference(ExampleMimicPatient)
* context = Reference(ExampleMimicEncounter)
* effectivePeriod.start = "2132-12-17T09:15:00+00:00"
* effectivePeriod.end = "2132-12-17T09:16:00+00:00"
* dosage.method = $MimicMedicationMethodICU_CS#"Drug Push"
* dosage.dose = 500 $MimicUnits#ml "ml"
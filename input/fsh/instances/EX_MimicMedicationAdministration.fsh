Instance: ExampleMimicMedicationAdministration
InstanceOf: MimicMedicationAdministration
Title: "Example MedicationAdministration resource MIMIC-IV"
Description: "An example of how a MIMIC-IV MedicationAdministration resource would look like."
Usage: #example

* status = #completed
* medicationCodeableConcept.coding[formularyDrugCd] = $MimicMedicationFormDrug#GABA100
* medicationCodeableConcept.coding[name] = $MimicMedicationName#Gabapentin
* medicationCodeableConcept.text = "Gabapentin 100mg Capsule"
* subject = Reference(ExampleMimicPatient)
* context = Reference(ExampleMimicEncounter)
* effectiveDateTime = "2146-10-09T20:50:00+00:00"
* request = Reference(ExampleMimicMedicationRequest)
* dosage.text = "1"
* dosage.method = $MimicMedicationMethodCS#Administered
* dosage.dose = 100 $MimicUnits#mg "mg"

Instance: ExampleMimicMedicationAdministrationIvTherapy
InstanceOf: MimicMedicationAdministration
Title: "Example MedicationAdministration resource MIMIC-IV for an IV therapy order"
Description: "An example of a MIMIC-IV MedicationAdministration resource for an IV therapy order with no product code or medication name: the medication is UNK and the order type is the category."
Usage: #example

* status = #completed
* category = $MimicMedicationPoeIvCS#"IV therapy"
* medicationCodeableConcept.coding[unknown] = $NullFlavor#UNK "unknown"
* subject = Reference(ExampleMimicPatient)
* context = Reference(ExampleMimicEncounter)
* effectiveDateTime = "2154-04-26T03:00:00+00:00"
* request = Reference(ExampleMimicMedicationRequestIvTherapy)

// Instance
Instance:       ExampleMimicMedicationStatementED
InstanceOf:     MimicMedicationStatementED
Title:          "Example MedicationStatement resource MIMIC-ED"
Description:    "An example of how a MIMIC-ED MedicationStatement resource would look like."
Usage:          #example

// codes are real MIMIC-ED medrecon values; the NDC is in its 10-digit hyphenated
// form, as required for http://hl7.org/fhir/sid/ndc
* medicationCodeableConcept.text = "Acetaminophen 325mg Tablet"
* medicationCodeableConcept.coding[gsnCode] = $GSN_CS#004489 "Acetaminophen"
* medicationCodeableConcept.coding[ndcCode] = $NDC#10135-123-01
* medicationCodeableConcept.coding[etccodeCode] = $ETC#00000577 "Analgesic or Antipyretic Non-Opioid"
* dateAsserted = 2177-02-13T03:31:00+00:00 
* subject = Reference(ExampleMimicPatientED)
* context = Reference(ExampleMimicEncounterED)
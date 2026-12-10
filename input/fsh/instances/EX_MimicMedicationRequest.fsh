Instance: ExampleMimicMedicationRequest
InstanceOf: MimicMedicationRequest
Title: "Example MedicationRequest resource MIMIC-IV"
Description: "An example of how a MIMIC-IV MedicationRequest resource would look like."
Usage: #example

* identifier.system = $IdentifierMedicationRequestPHID
* identifier.value = "29195459"
* status = #stopped
* intent = #order
* medicationReference = Reference(ExampleMimicMedication)
* subject = Reference(ExampleMimicPatient)
* encounter = Reference(ExampleMimicEncounter)
* authoredOn = "2130-11-01T09:43:48+00:00"
* dosageInstruction.text = "10mEq ER Tablet"
* dosageInstruction.timing.code = $MimicMedicationFrequencyCS#ONCE
* dosageInstruction.route = $MimicMedicationRouteCS#PO
* dosageInstruction.doseAndRate.doseQuantity = 40 $MimicUnits#mEq "mEq"
* dispenseRequest.validityPeriod.start = "2130-11-01T10:00:00+00:00"
* dispenseRequest.validityPeriod.end = "2130-11-02T09:00:00+00:00"

Instance: ExampleMimicMedicationRequestIvTherapy
InstanceOf: MimicMedicationRequest
Title: "Example MedicationRequest resource MIMIC-IV for an IV therapy order"
Description: "An example of a MIMIC-IV MedicationRequest resource created from a POE IV therapy order with no medication name: the medication is UNK and the order type is the category."
Usage: #example

* identifier[POE_ID].value = "10018328-237"
* status = #stopped
* intent = #order
* category = $MimicMedicationPoeIvCS#"IV therapy"
* medicationCodeableConcept = $NullFlavor#UNK "unknown"
* subject = Reference(ExampleMimicPatient)
* encounter = Reference(ExampleMimicEncounter)
* authoredOn = "2154-04-25T18:16:09+00:00"

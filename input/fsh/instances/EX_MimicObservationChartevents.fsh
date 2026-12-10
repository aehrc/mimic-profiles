Instance: ExampleMimicObservationChartevents
InstanceOf: MimicObservationChartevents
Title: "Example Observation chartevents resource MIMIC-IV"
Description: "An example of how a MIMIC-IV Observation chartevents resource would look like."
Usage: #example

* status = #final
* category = $MimicObservationCategory_CS#"Care Plans"
* code = $MimicCharteventsDItems_CS#228988 "Safety Restraints NCP - Interventions"
* subject = Reference(ExampleMimicPatient)
* encounter = Reference(ExampleMimicEncounter)
* effectiveDateTime = "2175-03-25T13:52:00+00:00"
* issued = "2175-03-25T13:55:00+00:00"
* valueString = "Clear patient's environment of safety hazards (conceal tubing, cords, etc. and overdress IVs)"

Instance: ExampleMimicObservationCharteventsTextComponent
InstanceOf: MimicObservationChartevents
Title: "Example Observation chartevents resource MIMIC-IV with a number and text"
Description: "An example of a MIMIC-IV Observation chartevents resource for a row that has both a number (valuenum) and text (value). As the text is not just the number restated, the observation has no value, and has two components with the same code as the observation: one with the number and one with the text."
Usage: #example

* status = #final
* category = $MimicObservationCategory_CS#Neurological
* code = $MimicCharteventsDItems_CS#223900 "GCS - Verbal Response"
* subject = Reference(ExampleMimicPatient)
* encounter = Reference(ExampleMimicEncounter)
* effectiveDateTime = "2132-12-15T16:00:00+00:00"
* issued = "2132-12-15T17:22:00+00:00"
* component[quantity].code = $MimicCharteventsDItems_CS#223900 "GCS - Verbal Response"
* component[quantity].valueQuantity.value = 1
* component[text].code = $MimicCharteventsDItems_CS#223900 "GCS - Verbal Response"
* component[text].valueString = "No Response-ETT"

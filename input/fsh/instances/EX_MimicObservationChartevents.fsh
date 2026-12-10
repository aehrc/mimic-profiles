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
Description: "An example of a MIMIC-IV Observation chartevents resource for a row that has both a number (valuenum) and text (value). The number is the valueQuantity, and the text, which is not just the number restated, is carried in a component with the same code as the observation."
Usage: #example

* status = #final
* category = $MimicObservationCategory_CS#Neurological
* code = $MimicCharteventsDItems_CS#223900 "GCS - Verbal Response"
* subject = Reference(ExampleMimicPatient)
* encounter = Reference(ExampleMimicEncounter)
* effectiveDateTime = "2132-12-15T16:00:00+00:00"
* issued = "2132-12-15T17:22:00+00:00"
* valueQuantity.value = 1
* component.code = $MimicCharteventsDItems_CS#223900 "GCS - Verbal Response"
* component.valueString = "No Response-ETT"

Instance: ExampleMimicProcedure
InstanceOf: MimicProcedure
Title: "Example Procedure resource MIMIC-IV"
Description: "An example of how a MIMIC-IV Procedure resource would look like."
Usage: #example

* status = #completed
* code = $ICD9CM#99.15 "Parenteral infusion of concentrated nutritional substances"
* subject = Reference(ExampleMimicPatient)
* encounter = Reference(ExampleMimicEncounter)
* performedDateTime = "2136-04-11T00:00:00-04:00"

Instance: ExampleMimicProcedureIcd10
InstanceOf: MimicProcedure
Title: "Example Procedure resource MIMIC-IV with an ICD-10-PCS code"
Description: "An example of a MIMIC-IV Procedure resource coded with ICD-10-PCS, including the release that the code first appeared in."
Usage: #example

* status = #completed
* code = $ICD10PCS|2016#02H633Z "Insertion of Infusion Device into Right Atrium, Percutaneous Approach"
* subject = Reference(ExampleMimicPatient)
* encounter = Reference(ExampleMimicEncounter)
* performedDateTime = "2146-06-20T00:00:00+00:00"

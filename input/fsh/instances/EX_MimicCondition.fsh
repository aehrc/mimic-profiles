Instance: ExampleMimicCondition
InstanceOf: MimicCondition
Title: "Example Condition resource MIMIC-IV"
Description: "An example of how a MIMIC-IV Condition resource would look like."
Usage: #example

// The data gives ICD-10-CM codings the earliest release that contains the code
// as Coding.version (2016 for this code). It is left out of this example because
// tx.fhir.org only knows the current ICD-10-CM release, so the FHIR validator
// reports any other version as an error.
* code = $ICD10CM#Z85.46 "Personal history of malignant neoplasm of prostate"
* subject = Reference(ExampleMimicPatient)
* encounter = Reference(ExampleMimicEncounter)
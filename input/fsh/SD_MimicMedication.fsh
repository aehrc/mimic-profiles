Profile:        MimicMedication
Parent:         Medication
Id:             mimic-medication
Title:          "MIMIC Medication"
Description:    "A MIMIC medication profile based on the FHIR R4 medication resource."

// cardinalities of updated elements
* identifier 1..*

// cardinalities of used elements
* code 0..1

// bindings to MIMIC terminology
* code from $MimicMedicationCodes
* code.text ^short = "The drug name recorded in the source row"

// one coding for each code recorded in the source row, sliced on the code system
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "system"
* code.coding ^slicing.rules = #closed
* code.coding ^slicing.description = "One coding for each code recorded in the source row: the NDC, the formulary drug code, the GSNs and the drug name"
* code.coding contains
    ndc 0..1 and
    ndcMimic 0..1 and
    formularyDrugCd 0..1 and
    gsn 0..* and
    name 0..1
* code.coding[ndc].system = $NDC
* code.coding[ndc] ^short = "NDC in the 10-digit hyphenated form (prescriptions.ndc), when the hyphenated form is known"
* code.coding[ndcMimic].system = $MimicMedicationNDC
* code.coding[ndcMimic] ^short = "NDC in the 11-digit form (prescriptions.ndc), when the hyphenated form is not known"
* code.coding[formularyDrugCd].system = $MimicMedicationFormDrug
* code.coding[formularyDrugCd] ^short = "Formulary drug code (prescriptions.formulary_drug_cd)"
* code.coding[gsn].system = $GSN_CS
* code.coding[gsn] ^short = "Generic Sequence Number (prescriptions.gsn), one coding for each GSN in the row"
* code.coding[name].system = $MimicMedicationName
* code.coding[name] ^short = "Drug name (prescriptions.drug)"

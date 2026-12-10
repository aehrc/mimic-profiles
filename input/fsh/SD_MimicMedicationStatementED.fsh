Profile:        MimicMedicationStatementED
Parent:         MedicationStatement
Id:             mimic-medication-statement-ed
Title:          "MIMIC-ED MedicationStatement"
Description:    "A MedicationStatement resource that represents each record in the medrecon table of MIMIC-ED."

// cardinalities of updated elements
* medicationCodeableConcept.text 1..1 // medrecon: name
* context 1..1 // Reference(Encounter)
* dateAsserted 1..1 // medrecon: charttime

// cardinalities of used elements
* medicationCodeableConcept.coding 0..*
* status 1..1 // Unknown
* medication[x] 1..1
* subject 1..1 // Reference(Patient)


// Further specification of elements
* status = $MedicationStatementStatus#unknown "Unknown"
* medication[x] only CodeableConcept
* subject only Reference(MimicPatient)
* context only Reference(MimicEncounter)

// Slicing logic of medication[x] coding (multiple codes: gsn, ndc, etccode)
* medicationCodeableConcept.coding ^slicing.discriminator.type = #pattern
* medicationCodeableConcept.coding ^slicing.discriminator.path = "system"
* medicationCodeableConcept.coding ^slicing.rules = #closed // gsn, ndc and etc are the only codes recorded in medrecon
* medicationCodeableConcept.coding ^slicing.description = "Slice based on the medicationCodeableConcept.coding pattern"

// Define slices
* medicationCodeableConcept.coding contains
       gsnCode 0..1 and
       ndcCode 0..1 and
       ndcMimicCode 0..1 and
       etccodeCode 0..
* medicationCodeableConcept.coding[gsnCode].system = $GSN_CS // No defined code system..
* medicationCodeableConcept.coding[ndcCode].system = $NDC
* medicationCodeableConcept.coding[ndcCode] ^short = "NDC in the 10-digit hyphenated form (medrecon.ndc), when the hyphenated form is known"
* medicationCodeableConcept.coding[ndcMimicCode].system = $MimicMedicationNDC
* medicationCodeableConcept.coding[ndcMimicCode] ^short = "NDC in the 11-digit form (medrecon.ndc), when the hyphenated form is not known"
* medicationCodeableConcept.coding[etccodeCode].system = $ETC // URL correct but no defined code system..

// per-slice bindings (binding-analysis 2026-07-10); the NDC slices are left
// unbound, as each already fixes the code system
* medicationCodeableConcept.coding[gsnCode] from $GSN_VS (required)
* medicationCodeableConcept.coding[etccodeCode] from $ETC_VS (required)

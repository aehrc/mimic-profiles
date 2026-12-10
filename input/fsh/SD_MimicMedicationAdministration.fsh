Profile:        MimicMedicationAdministration
Parent:         MedicationAdministration
Id:             mimic-medication-administration
Title:          "MIMIC Medication Administration"
Description:    "A MIMIC medication administration profile based on the base FHIR R4 medication administration resource."

// cardinalities of updated elements
* medication[x] 1..1

// cardinalities of used elements
* status 1..1
* subject 1..1
* context 0..1
* effective[x] 1..1
* dosage.text 0..1
* dosage.site 0..1
* dosage.route 0..1
* dosage.method 0..1
* dosage.dose 0..1
* dosage.rateQuantity 0..1

// further specification of elements
* medication[x] only CodeableConcept

// binding to MIMIC terminology
// mimic-medication plus v3-NullFlavor#UNK, which is used when there is no
// product code or medication name, including IV therapy and TPN orders
* medication[x] from $MimicMedicationWithUnknown (required)
* category from MimicMedicationPoeIv (required)
* category ^short = "The order type (poe.order_type) of IV therapy and TPN orders"
* medicationCodeableConcept.text ^short = "The product description or medication name recorded in the source row"

// one coding for each code recorded in the source row, sliced on the code system
* medicationCodeableConcept.coding ^slicing.discriminator.type = #pattern
* medicationCodeableConcept.coding ^slicing.discriminator.path = "system"
* medicationCodeableConcept.coding ^slicing.rules = #closed
* medicationCodeableConcept.coding ^slicing.description = "One coding for each code recorded in the source row: the product code and the medication name, or UNK when neither is recorded"
* medicationCodeableConcept.coding contains
    formularyDrugCd 0..1 and
    name 0..1 and
    unknown 0..1
* medicationCodeableConcept.coding[formularyDrugCd].system = $MimicMedicationFormDrug
* medicationCodeableConcept.coding[formularyDrugCd] ^short = "Product code (emar_detail.product_code)"
* medicationCodeableConcept.coding[name].system = $MimicMedicationName
* medicationCodeableConcept.coding[name] ^short = "Medication name (emar.medication)"
* medicationCodeableConcept.coding[unknown].system = $NullFlavor
* medicationCodeableConcept.coding[unknown] = $NullFlavor#UNK
* medicationCodeableConcept.coding[unknown] ^short = "UNK, when there is no product code or medication name"
* dosage.method from $MimicMedicationMethod
* dosage.route from $MimicMedicationRoute
* dosage.site from $MimicMedicationSite

// referencing must be to MIMIC profiles
* subject only Reference(MimicPatient)
* context only Reference(MimicEncounter)
* request only Reference(MimicMedicationRequest)
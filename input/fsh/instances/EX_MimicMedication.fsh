Instance: ExampleMimicMedication
InstanceOf: MimicMedication
Title: "Example Medication resource MIMIC-IV"
Description: "An example of how a MIMIC-IV Medication resource from prescriptions would look like, with a coding for each code recorded in the source row and the NDC in its hyphenated form."
Usage: #example

* status = #active
* identifier[0].system = $MimicMedicationNDC
* identifier[=].value = "00143176901"
* identifier[+].system = $MimicMedicationFormDrug
* identifier[=].value = "ISOS5"
* identifier[+].system = $MimicMedicationName
* identifier[=].value = "Isosorbide Dinitrate"
* code.coding[ndc] = $NDC#0143-1769-01
* code.coding[formularyDrugCd] = $MimicMedicationFormDrug#ISOS5
* code.coding[gsn] = $GSN_CS#000511
* code.coding[name] = $MimicMedicationName#"Isosorbide Dinitrate"
* code.text = "Isosorbide Dinitrate"


Instance: ExampleMimicMedicationNdcMimic
InstanceOf: MimicMedication
Title: "Example Medication resource MIMIC-IV with an NDC that has no known hyphenated form"
Description: "An example of a MIMIC-IV Medication resource from prescriptions whose NDC has no known 10-digit hyphenated form, so that the NDC is coded with the MIMIC NDC code system in its 11-digit form."
Usage: #example

* status = #active
* identifier[0].system = $MimicMedicationNDC
* identifier[=].value = "60258000601"
* identifier[+].system = $MimicMedicationFormDrug
* identifier[=].value = "NEUT"
* identifier[+].system = $MimicMedicationName
* identifier[=].value = "Neutra-Phos"
* code.coding[ndcMimic] = $MimicMedicationNDC#60258000601
* code.coding[formularyDrugCd] = $MimicMedicationFormDrug#NEUT
* code.coding[gsn] = $GSN_CS#063337
* code.coding[name] = $MimicMedicationName#Neutra-Phos
* code.text = "Neutra-Phos"

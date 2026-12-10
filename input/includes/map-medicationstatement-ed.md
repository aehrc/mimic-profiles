One MedicationStatement resource per medication that was taken by a patient. A drug can have multiple etccode values (one per row, multiple rows) and are delineated by etc_rn. 

|MIMIC-ED Table|MIMIC-ED Data Element|FHIR Data Element|FHIR Profile|Notes| 
|---|---|---|---|---|
|medrecon|stay_id, charttime, name, gsn, ndc|MedicationStatement.id|[MimicMedicationStatementED]|Concat elements to make unique id and convert to UUID5|
|medrecon|gsn|MedicationStatement.medicationCodeableConcept.coding:gsnCode|[MimicMedicationStatementED]|MIMIC code system. This is a sliced element, gsn codes are captured in the gsnCode slice.|
|medrecon|ndc|MedicationStatement.medicationCodeableConcept.coding:ndcCode|[MimicMedicationStatementED]|NDC in the 10-digit hyphenated form, with system `http://hl7.org/fhir/sid/ndc`, when the hyphenated form is known: looked up with the RxNav getNDCProperties API, or derived when only one layout (4-4-2, 5-3-2 or 5-4-1) is possible or the labeler code length is known from other NDCs of the same labeler|
|medrecon|ndc|MedicationStatement.medicationCodeableConcept.coding:ndcMimicCode|[MimicMedicationStatementED]|NDC in the 11-digit form, with the MIMIC code system mimic-medication-ndc, when the hyphenated form is not known|
|medrecon|etccode|MedicationStatement.medicationCodeableConcept.coding:etccodeCode|[MimicMedicationStatementED]|MIMIC code system. This is a sliced element, etc codes are captured in the etccodeCode slice.|
|medrecon|name|MedicationStatement.medicationCodeableConcept.text|[MimicMedicationStatementED]||
|medrecon|subject_id|MedicationStatement.subject|[MimicMedicationStatementED]|Links to a MimicPatient with corresponding identifier|
|medrecon|stay_id|MedicationStatement.context|[MimicMedicationStatementED]|Links to a MimicEncounter with corresponding identifier|
|medrecon|charttime|MedicationStatement.dateAsserted|[MimicMedicationStatementED]||
{: .grid #grid}

* MedicationStatement.status is fixed to 'unknown' (Unknown)
* MedicationStatement.medicationCodeableConcept.coding:etccodeCode has cardinality 0..*; allows multiple etc codes to be stored. 

{% include link-list.md %}

|MIMIC Table|MIMIC Data Element|FHIR Data Element|FHIR Profile|Notes|
|---|---|---|---|---|
|emar|subject_id|MedicationAdministration.subject|[MimicMedicationAdministration]|convert to UUID5|
|emar|hadm_id|MedicationAdministration.context|[MimicMedicationAdministration]|convert to UUID5|
|emar|charttime|MedicationAdminstration.effectiveDateTime|[MimicMedicationAdministration]
|emar_detail|emar_id, parent_field_ordinal|MedicationAdministration.id|[MimicMedicationAdministration]|Id is concatenation of mimic data elements and converted to UUID5|
|emar_detail|pharmacy_id|MedicationAdministration.request|[MimicMedicationAdministration]||
|emar_detail|dose_given, dose_given_unit|MedicationAdministration.dosage.text|[MedicationAdministration]|concat the text and units|
|emar_detail|site|MedicationAdministration.site|[MedicationAdministration]||
|emar_detail|route|MedicationAdministration.route|[MedicationAdministration]||
|emar_detail|event_txt|MedicationAdministration.route|[MedicationAdministration]||
|emar_detail|infusion_rate|MedicationAdministration.rateQuantity.value|[MedicationAdministration]||
|emar_detail|infusion_rate_unit|MedicationAdministration.rateQuantity.unit|[MedicationAdministration]|also set for code element|
|emar_detail|product_code|MedicationAdministration.medicationCodeableConcept.coding:formularyDrugCd|[MimicMedicationAdministration]|Set when present (mimic-medication-formulary-drug-cd)|
|emar|medication|MedicationAdministration.medicationCodeableConcept.coding:name|[MimicMedicationAdministration]|Set when present (mimic-medication-name)|
|emar_detail, emar|product_description, medication|MedicationAdministration.medicationCodeableConcept.text|[MimicMedicationAdministration]|emar_detail.product_description if present, otherwise emar.medication|
|poe|order_type|MedicationAdministration.category|[MimicMedicationAdministration]|Set when the order type is IV therapy or TPN (mimic-medication-poe-iv)|
{: .grid #grid}

* MedicationAdministration.status is fixed to 'completed'
* MedicationAdministration.medicationCodeableConcept is set to 'UNK' (`http://terminology.hl7.org/CodeSystem/v3-NullFlavor`) if product_code and medication are both NULL. This includes IV therapy and TPN orders that have no product code or medication name, whose order type is recorded in MedicationAdministration.category.

{% include link-list.md %}

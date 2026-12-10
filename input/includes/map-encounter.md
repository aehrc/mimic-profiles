|MIMIC Table|MIMIC Data Element|FHIR Data Element|FHIR Profile|Notes| 
|---|---|---|---|---|
|admissions|hadm_id|Encounter.id|[MimicEncounter]|Hadm_id converted to UUID5|
|admissions|hadm_id|Encounter.identifier.value|[MimicEncounter]||
|admissions|admission_type|Encounter.class|[MimicEncounter]||
|admissions|admission_type|Encounter.priority|[MimicEncounter]||
|admissions|admission_location|Encounter.hospitalization.admitSource| [MimicEncounter]||
|admissions|discharge_location|Encounter.hospitalization.dischargeDisposition|[MimicEncounter]||
|admissions|subject_id|Encounter.subject|[MimicEncounter]||
|admissions|admittime|Encounter.period.start|[MimicEncounter]||
|admissions|dischtime|Encounter.period.end|[MimicEncounter]|| 
|admissions|dischtime|Encounter.period.end|[MimicEncounter]|| 
|hcpcsevents|hcpcs_cd|Encounter.type.coding.system|[MimicEncounter]|Assigned by the format of the code: five digits, or four digits followed by F, T, U or M, is CPT (`http://www.ama-assn.org/go/cpt`); a letter followed by four digits is HCPCS Level II (`http://www.cms.gov/Medicare/Coding/HCPCSReleaseCodeSets`)|
|hcpcsevents|hcpcs_cd|Encounter.type.coding.code|[MimicEncounter]|One Encounter.type for each hcpcsevents row, in seq_num order|
|hcpcsevents|short_description|Encounter.type.coding.display|[MimicEncounter]|HCPCS Level II codes only. CPT codings have no display, as MIMIC-IV records only the CPT section name for them|
|services|curr_service|Encounter.serviceType|[MimicEncounter]||
|transfers|careunit|Encounter.location.reference|[MimicEncounter]||
|transfers|intime|Encounter.location.period.start|[MimicEncounter]||
|transfers|outtime|Encounter.location.period.end|[MimicEncounter]||
{: .grid #grid}

* Encounter.status is fixed to 'finished' for all MIMIC encounters
* Encounter.type is set to SNOMED CT 308335008 (Patient encounter procedure) when the admission has no hcpcsevents rows
* Encounter.serviceProvider is set to an UUID for BIDMC organization

{% include link-list.md %}

### Overview
MIMIC-IV contained a number of standard and non-standard terminologies. The MIMIC IG adopted widespread code systems when possible (e.g. SNOMED CT), and otherwise created a new CodeSystem with relevant terms found in the database (e.g. drug names). The standard code systems used are described in [Standard code systems](#standard-code-systems); all other CodeSystems are listed on the [Artifacts] page. In most situations, a single CodeSystem resource is used in a single ValueSet resource to bind all observed terms for a given field in MIMIC-IV. The terminology used in the MIMIC IG breaks into five categories:
1. [Required ValueSets](#required-valuesets)\: Systems that needed to be mapped to.
2. [Extensible ValueSets](#extensible-valuesets)\: Systems that were mapped to if possible, or extended with custom codes.
3. [Standard code systems](#standard-code-systems)\: Standard code systems used directly, such as ICD, CPT, HCPCS and NDC.
4. [Custom ValueSets](#custom-valuesets)\: ValueSets that did not fit with any current FHIR terminology systems
5. [Custom CodeSystems](#custom-codesystems)\: CodeSystems that did not fit with any current FHIR terminology systems


### Required ValueSets
In the situation of a required ValueSet (ie Patient.gender bound to AdministrativeGender), mappings occurred to translate the MIMIC-IV codes to the required ValueSet. This was only a small group of ValueSets since there are only a few required ValueSets in the base FHIR resources.


### Extensible ValueSets
In the situation of an extensible ValueSet (ie Patient.maritalStatus bound to MaritalStatus), mappings occurred if the codes from MIMIC-IV fit into the ValueSet. If codes from MIMIC-IV did not fit in the ValueSet, these codes were added to make a new extended ValueSet. Again with the base FHIR resources, the number of extensible ValueSets are minimal so only a small group of ValueSets were extended.

### Standard code systems
Diagnoses, procedures, encounter types and, where possible, medications are coded with the standard code systems, using the URIs from [HL7 Terminology (THO)](https://terminology.hl7.org/). The ValueSets that these elements are bound to include each of these code systems in full, without pinning a version.

| Source | Code system | URI | Code format | Coding.version |
| --- | --- | --- | --- | --- |
| diagnoses_icd, ed diagnosis (icd_version 9) | ICD-9-CM | `http://hl7.org/fhir/sid/icd-9-cm` | Decimal point after the third character, or after the fourth for E codes (e.g. `401.9`, `E880.9`) | Not set |
| diagnoses_icd, ed diagnosis (icd_version 10) | ICD-10-CM | `http://hl7.org/fhir/sid/icd-10-cm` | Decimal point after the third character (e.g. `A02.1`) | Set |
| procedures_icd (icd_version 9) | ICD-9-CM | `http://hl7.org/fhir/sid/icd-9-cm` | Decimal point after the second digit (e.g. `38.93`) | Not set |
| procedures_icd (icd_version 10) | ICD-10-PCS | `http://www.cms.gov/Medicare/Coding/ICD10` | As recorded (e.g. `02H633Z`) | Set |
| hcpcsevents (five digits, or four digits followed by F, T, U or M) | CPT | `http://www.ama-assn.org/go/cpt` | As recorded (e.g. `93454`) | Not set |
| prescriptions.ndc, medrecon.ndc (hyphenated form known) | NDC | `http://hl7.org/fhir/sid/ndc` | 10-digit form with hyphens (e.g. `0143-1769-01`) | Not set |
| hcpcsevents (a letter and four digits) | HCPCS Level II | `http://www.cms.gov/Medicare/Coding/HCPCSReleaseCodeSets` | As recorded (e.g. `G0378`) | Not set |
{: .grid}

MIMIC-IV stores ICD codes without the decimal point, so the codes are reformatted as described in [Using ICD with HL7 Standards](https://terminology.hl7.org/ICD.html). ICD-10-CM and ICD-10-PCS are revised every year, and MIMIC-IV does not record which release was used. `Coding.version` is set to the fiscal year of the earliest annual CMS release that contains the code (e.g. `2016`), and is left out for codes that are not in any release from 2016 onwards. ICD-9-CM, CPT and HCPCS codings have no version. Terminology servers may only hold the current release of ICD-10-CM: tx.fhir.org currently holds only one release, and the FHIR validator reports ICD-10-CM codings with any other version as errors ("A definition for CodeSystem 'http://hl7.org/fhir/sid/icd-10-cm' version '2016' could not be found, so the code cannot be validated"). For this reason the ICD-10-CM example in this guide has no version. tx.fhir.org also does not recognise codes that have since been retired, such as some CPT codes and NDCs, and a few ICD-10-CM displays recorded in MIMIC-IV differ from those in the current release, so these codings also fail validation against tx.fhir.org. `hcpcsevents` rows are assigned to CPT or HCPCS Level II based on the format of the code. The display of each ICD and HCPCS Level II coding is the description recorded in MIMIC-IV, which may differ from the display in the code system. CPT codings have no display, as MIMIC-IV records only the CPT section name (e.g. "Cardiovascular") rather than a description of the code.

MIMIC-IV stores NDCs in the 11-digit form without hyphens, from which the position of the hyphens cannot always be worked out. The 10-digit hyphenated form required by [Using NDC with HL7 Standards](https://terminology.hl7.org/NDC.html) is looked up with the RxNav getNDCProperties API. For NDCs that RxNav does not know, it is derived when it is logically determined: when only one of the three layouts (4-4-2, 5-3-2 and 5-4-1) can produce the 11 digits, or when the length of the labeler code is known from other NDCs of the same labeler. NDCs with no determined hyphenated form stay under the MIMIC code system [MimicMedicationNDC], in their 11-digit form, and this code system contains only these codes.

Previous versions of this guide defined MIMIC copies of these code systems (`mimic-diagnosis-icd9`, `mimic-diagnosis-icd10`, `mimic-procedure-icd9`, `mimic-procedure-icd10` and `mimic-hcpcs-cd`). These have been removed, so that terminology servers and validators can recognise the codes, and so that the hierarchies and maps that are defined for the standard code systems can be used with them.

### Custom ValueSets
In order to bind the custom CodeSystems to FHIR elements, custom ValueSets were made. The majority of ValueSets in the MIMIC IG are canonical sets (covers all codes) of the custom CodeSystems. In a few select scenarios there were ValueSets that combined multiple custom CodeSystems. For example, there were two specimen type CodeSystems created: one for [Lab specimen] and one for [Microbiology specimen] that was combined into one ValueSet, [MimicSpecTypeDesc], for specimen type. Multiple CodeSystems are generated to distinguish provenane of where the codes are derived from.

### Custom CodeSystems
When no current CodeSystems captured the codes from MIMIC-IV, a new custom CodeSystem was made. The distinct coded values were pulled from the database and translated into a CodeSystem. The CodeSystem codes may extend with versions of MIMIC-IV as new patients and hospital information is added. For all custom terminology check out the [Artifacts] page. Additional notes on some CodeSystems are provided below.

#### GSN CodeSystem
Generic Sequence Number codes for medication does not currently have a standard FHIR CodeSystem. Thus a custom CodeSystem to capture this information was made. If a canonical GSN CodeSystem is developed in FHIR then we will reference that in future versions of the guide.

### Future Work
The MIMIC-IV Profiles were heavily infuenced by US Core, but did not conform due to strict terminology bindings. Mapping over the MIMIC-IV terminology to US Core terminology systems would make the MIMIC-IV-on-FHIR data conformant to US Core. ConceptMaps will be created to translate MIMIC-IV terminology to US Core terminology.


{% include link-list.md %}
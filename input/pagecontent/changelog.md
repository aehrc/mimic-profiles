### Version 2.0.0
This version matches MIMIC-IV-on-FHIR as produced by the DuckDB build in [mimic-fhir](https://github.com/kind-lab/mimic-fhir). Data produced for earlier versions of this guide will not conform to it.

#### Standard code systems
- Diagnoses use ICD-9-CM (`http://hl7.org/fhir/sid/icd-9-cm`) and ICD-10-CM (`http://hl7.org/fhir/sid/icd-10-cm`), procedures use ICD-9-CM and ICD-10-PCS (`http://www.cms.gov/Medicare/Coding/ICD10`), and encounter types from hcpcsevents use CPT (`http://www.ama-assn.org/go/cpt`) and HCPCS Level II (`http://www.cms.gov/Medicare/Coding/HCPCSReleaseCodeSets`).
- ICD codes include the decimal point, and ICD-10-CM and ICD-10-PCS codings state the earliest release that contains the code as `Coding.version`.
- The MIMIC copies of these code systems (`mimic-diagnosis-icd9`, `mimic-diagnosis-icd10`, `mimic-procedure-icd9`, `mimic-procedure-icd10` and `mimic-hcpcs-cd`) are removed. The diagnosis, procedure and encounter type ValueSets now include the standard code systems.

#### Medications
- Medication resources created from prescriptions have a coding for each code recorded in the source row: the NDC, the formulary drug code, each GSN and the drug name, with the drug name as the text. MedicationAdministration resources created from emar have a coding for the product code and the medication name, with the product description as the text. The codings are sliced on the code system.
- NDCs use `http://hl7.org/fhir/sid/ndc` in the 10-digit hyphenated form when that form is known. Other NDCs keep the MIMIC NDC code system, which now contains only these codes. The `mimic-medication` ValueSet includes the NDC and GSN code systems.
- IV therapy and TPN are order types rather than medications. They are now recorded in `category` of MedicationRequest and MedicationAdministration, and the medication is UNK (`v3-NullFlavor`) when no medication is recorded. `mimic-medication-poe-iv` is no longer part of the `mimic-medication` ValueSet.
- ICU medication administrations have an `effectivePeriod` whenever the start and end times differ, rather than only when there is a rate.

#### Bindings
- Coded elements that had no binding are now bound to ValueSets that cover the codes in the data, contributed by Felix Naumann. These include `medication[x]` on the medication profiles, Encounter priority, Location physical type, Organization type, microbiology results and vital sign components.
- `mimic-unit-quantity` uses the UCUM code `[degF]` for degrees Fahrenheit.

#### Data changes from upstream fixes by Felix Naumann
- Times are the MIMIC wall-clock time with the offset `+00:00`, rather than `-04:00` or `-05:00`.
- `Patient.birthDate` is 1 January of `anchor_year` minus `anchor_age`.
- Chart events that have both a number and a text option (e.g. "No Response-ETT" with the number 1) have no value, and record the number and the text in two components with the same code as the observation, so that the text is not lost.

#### Documentation
- The mapping tables, terminology guide and medication background describe the changes above.
- The guide describes how the data is produced: a DuckDB build in mimic-fhir that writes FHIR R4 NDJSON and Parquet on FHIR.

### Earlier versions
Versions up to 1.3.0 were the first releases of the MIMIC Implementation Guide, and have no change log entries. The versioning of the MIMIC IG was originally intended to follow the versioning of MIMIC-IV.

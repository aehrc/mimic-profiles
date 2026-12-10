### Package File
The package file contains all profiles, extensions, CodeSystems and ValueSets. The package file should be used when making an application conformant to the MIMIC Implementation Guide.
- [Package (compressed file)](https://github.com/kind-lab/fhir-packages/raw/mimic-package-0.1.0/mimic-1.0.1.tgz)

### Demo Data
The MIMI-IV-on-FHIR demo data can be downloaded from Physionet in NDJSON format. The demo data consists of 100 patients with all their associated FHIR resources.
- [NDJSON Demo Data](https://physionet.org/content/mimic-iv-fhir-demo/2.0/)

### Full Data
The MIMIC-IV-on-FHIR full data can be download from Physionet in NDJSON format. Credentialled access is required to gain access to the full dataset.
- TBD

### Generating the data
MIMIC-IV-on-FHIR is generated from the MIMIC-IV and MIMIC-IV-ED CSV files by the [mimic-fhir](https://github.com/kind-lab/mimic-fhir) build. The build transforms the data with SQL in [DuckDB](https://duckdb.org/), and writes the resources of each profile in two formats: FHIR R4 NDJSON, and [Parquet on FHIR](https://github.com/aehrc/parquet-on-fhir). The output can be validated against the profiles in this guide with the [HL7 FHIR validator](https://confluence.hl7.org/display/FHIR/Using+the+FHIR+Validator).

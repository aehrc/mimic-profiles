### MIMIC-ED to FHIR Mappings
The MIMIC-ED database was converted into FHIR. The conversion is done by the [mimic-fhir](https://github.com/kind-lab/mimic-fhir) build, which transforms the MIMIC CSV files with SQL in [DuckDB](https://duckdb.org/) and writes the resources of each profile as FHIR R4 NDJSON and as a [Parquet on FHIR](https://github.com/aehrc/parquet-on-fhir) table. The tables from MIMIC-ED were each mapped to a one or more resources. The diagram below depicts these mappings:


{% include img.html img="mimic-ed-fhir-mappings.png" caption="Overall mappings MIMIC-ED to FHIR" %}

Custom profiles were created to house the tables coming into FHIR. This was necessary to handle the unique terminology coming from MIMIC-ED. In the following sections you will see tables detailing the mapping from each MIMIC-ED table to these MIMIC-FHIR profiles. All times are written as the MIMIC wall-clock time with the offset `+00:00`, as described in [Dates and times](guidance.html#dates-and-times).

### Condition
{% include map-condition-ed.md %}

### Encounter
{% include map-encounter-ed.md %}

### MedicationDispense ED
{% include map-medicationdispense-ed.md %}

### MedicationStatement ED
{% include map-medicationstatement-ed.md %}

### Observation ED
{% include map-observation-ed.md %}

### Observation Vital Signs
{% include map-observationvitalsigns-ed.md %}

### Patient
See MIMIC patient. MIMIC-ED only captures subject_id and gender. 

### Procedure ED
{% include map-procedure-ed.md %}
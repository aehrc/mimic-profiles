The MIMIC IG and MIMIC-IV-on-FHIR data can be used with any FHIR server or FHIR analytics tool. MIMIC-IV-on-FHIR is provided as FHIR R4 NDJSON, with one file for each profile, and as [Parquet on FHIR](https://github.com/aehrc/parquet-on-fhir) tables (see [Downloads]).

### Loading the data into a FHIR server
The NDJSON files can be loaded into a FHIR server that supports bulk import, such as [HAPI FHIR](https://hapifhir.io/), one of the most commonly used open source FHIR servers. The CodeSystems and ValueSets in the [package](downloads.html#package-file) should be loaded first, so that the server can resolve the MIMIC terminology.

### Analysing the data
[Pathling](https://pathling.csiro.au/) is a set of tools for FHIR analytics. It can read the NDJSON files directly, and the Parquet on FHIR tables can also be queried with any tool that reads Parquet, such as DuckDB or Apache Spark.

### Future Work
Additionally there will be work to generate more tutorials for cloud platforms to use the MIMIC-IV-on-FHIR data. Read more in the [Roadmap] section.


{% include link-list.md %}

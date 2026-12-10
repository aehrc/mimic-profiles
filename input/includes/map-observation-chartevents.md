|MIMIC Table|MIMIC Data Element|FHIR Data Element|FHIR Profile|Notes| 
|---|---|---|---|---|
|chartevents|stay_id, itemid, value|Observation.id|[MimicObservationChartevents]|Concat MIMIC elements and convert to UUID5|
|chartevents|subject_id|Observation.subject|[MimicObservationChartevents]|Convert to UUID5|
|chartevents|stay_id|Observation.encounter|[MimicObservationChartevents]|Convert to UUID5|
|chartevents|charttime|Observation.effectiveDateTime|[MimicObservationChartevents]||
|chartevents|storetime|Observation.issued|[MimicObservationChartevents]||
|chartevents|valuenum|Observation.valueQuantity.value|[MimicObservationChartevents]|Unless the row also has a text option (see below)|
|chartevents|valueuom|Observation.valueQuantity.unit|[MimicObservationChartevents]|Used for both unit and code element|
|chartevents|value|Observation.valueString|[MimicObservationChartevents]|Only when valuenum is NULL|
|chartevents|lownormalvalue|Observation.referenceRange.low.value|[MimicObservationChartevents]||
|chartevents|valueuom|Observation.referenceRange.low.unit|[MimicObservationChartevents]|Used for both unit and code element|
|chartevents|highnormalvalue|Observation.referenceRange.high.value|[MimicObservationChartevents]||
|chartevents|valueuom|Observation.referenceRange.high.unit|[MimicObservationChartevents]|Used for both unit and code element|
|d_items|category|Observation.category|[MimicObservationChartevents]||
|d_items|itemid|Observation.code.coding.code|[MimicObservationChartevents]||
|d_items|label|Observation.code.coding.display|[MimicObservationChartevents]||
{: .grid #grid}

* Observation.status is fixed to 'final'
* When valuenum is not NULL and value is text that is not just the number restated (an option picked from a list, e.g. 'No Response-ETT' for GCS - Verbal Response, with valuenum 1), the Observation has no value[x]. Instead it has two components, both with the same code as Observation.code: the first has a valueQuantity built from valuenum and valueuom in the same way as the top-level valueQuantity, and the second has valueString = value. Recording the number and text at the top level and the text in a component with the same code would break the FHIR invariant obs-7.

{% include link-list.md %}

Profile:        MimicObservationChartevents
Parent:         Observation
Id:             mimic-observation-chartevents
Title:          "MIMIC Observation Chartevents"
Description:    "A MIMIC observation chartevents profile based on the base observation resource"

// cardinalities of update elements
* category 1..1
* subject 1..1
* encounter 1..1
* effective[x] 1..1
* value[x] 0..1
* obeys mimic-chartevents-1

// cardinalities of used elements
* status 1..1
* code 1..1
* issued 0..1
* referenceRange.low 0..1
* referenceRange.high 0..1

// further specification of elements
* value[x] only string or Quantity
* effective[x] only dateTime

// rows with both a number and a text option are recorded as two components
// with the same code as the observation, and no value[x] (see obs-7)
* value[x] ^short = "The number (valuenum) or the text (value); absent when the row has both a number and a text option"
* component ^slicing.discriminator.type = #type
* component ^slicing.discriminator.path = "value"
* component ^slicing.rules = #closed
* component ^slicing.description = "When valuenum is set and value is text that is not just the number restated, the number and the text are recorded as two components with the same code as the observation"
* component contains
    quantity 0..1 and
    text 0..1
* component[quantity].value[x] 1..1
* component[quantity].value[x] only Quantity
* component[quantity] ^short = "The number (valuenum, with valueuom)"
* component[text].value[x] 1..1
* component[text].value[x] only string
* component[text] ^short = "The text (value)"
* component.code from $MimicCharteventsDItems

// binding to MIMIC terminology
* code from $MimicCharteventsDItems
* category from $MimicObservationCategory

// referencing must be to MIMIC profiles
* subject only Reference(MimicPatient)
* encounter only Reference(MimicEncounter)


Invariant: mimic-chartevents-1
Description: "The observation has either a value or components, but not both."
Expression: "value.exists() xor component.exists()"
Severity: #error

This page collects the Volume 2 appendices for the DPOW profile: the message abstract syntax and the common HL7 v2 message segment definitions (Appendix A).

All DPOW transactions leverage a constrained profile of HL7 `OML^O21`. The `OML^O21` (Laboratory Order) message initiates each transaction; `ORL^O22` (Laboratory Order Response) is the application acknowledgement.

**Key aspects of OML^O21 / ORL^O22:**

- Trigger event: any change to a laboratory order (new order, cancellation, update)
- Designed for specimen-centric workflows where specimen/container information is embedded within the ORC/OBR segment group
- Supports complex orders with multiple specimens, containers, and test requests
- `ORL^O22` is the direct response from the receiver of the `OML^O21` to its sender

> **Work Item WI-DPOW-01 - Message Structure Validation.** The DPOW message abstract syntax and segment usage require formal validation against the normative HL7 v2.5.1 `OML^O21` / `ORL^O22` structure by the PaLM TC HL7 working group before Trial Implementation.

---

## Appendix A - Common HL7 Message Segments for DPOW Transactions

This appendix defines the DPOW message abstract syntax and the HL7 v2 segments used across the DPOW transactions. Not every segment appears in every message profile; the static definition tables below show which segments each profile carries. Field-level conformance is expressed with the HL7 v2 Usage codes defined in [Conformance Expectations](index.html#conformance-expectations) - DPOW uses **R**, **RE**, and **O**.

### Message Abstract Syntax

Every DPOW transaction uses a constrained HL7 v2.5.1 `OML^O21` message; the response is `ORL^O22`. The static definition tables below give the abstract syntax for each message profile - identified by MSH-21 - listing each segment and segment group with its usage and cardinality `[min..max]` (`0` = optional, `*` = repeatable). Segment groups are delimited by `--- GROUP begin` and `--- GROUP end` rows and follow the standard `OML^O21` groups (PATIENT, PATIENT_VISIT, ORDER, TIMING, OBSERVATION_REQUEST, OBSERVATION, SPECIMEN). Following the HL7 abstract syntax convention used in DPIA, `[ ]` encloses an optional segment or segment group, `{ }` a repeating one, and `[{ }]` an optional repeating one; a required non-repeating group carries no delimiter. Message profiles that share the same abstract syntax are listed together.

**Physical Asset Registration** - `DPOW-SPECIMEN^IHE`, `DPOW-BLOCK^IHE`, `DPOW-SLIDE^IHE` (Physical Asset Registration [LAB-100])

<p id="tA-1" class="tableTitle"><strong>Table 2:A-1: OML^O21 Static Definition - Physical Asset Registration [LAB-100]</strong></p>

| Segment | Meaning | Usage | Card. | HL7 chapter |
|---|---|---|---|---|
| MSH | Message Header | R | [1..1] | 2 |
| | --- PATIENT begin | R | [1..1] | |
| PID | Patient Identification | R | [1..1] | 3 |
| [ | --- PATIENT_VISIT begin | RE | [0..1] | |
| PV1 | Patient Visit | R | [1..1] | 3 |
| ] | --- PATIENT_VISIT end | | | |
| | --- PATIENT end | | | |
| | --- ORDER begin | R | [1..1] | |
| ORC | Common Order | R | [1..1] | 4 |
| [ | --- TIMING begin | RE | [0..1] | |
| TQ1 | Timing/Quantity | R | [1..1] | 4 |
| ] | --- TIMING end | | | |
| | --- OBSERVATION_REQUEST begin | R | [1..1] | |
| OBR | Observation Request | R | [1..1] | 4 |
| [{ NTE }] | Notes and Comments (order level) | RE | [0..*] | 2 |
| [{ PRT }] | Participation (pathologist / participants)<sup>1</sup> | RE | [0..*] | 7 |
| | --- SPECIMEN begin | R | [1..1] | |
| SPM | Specimen | R | [1..1] | 7 |
| [{ OBX }] | Observation/Result (fixative / embedding / stain; see A.10.1) | C | [0..*] | 7 |
| [ SAC ] | Container Information (required for slides expected to be scanned; see A.5) | C | [0..1] | 13 |
| [{ NTE }] | Notes and Comments (container level) | RE | [0..*] | 2 |
| | --- SPECIMEN end | | | |
| | --- OBSERVATION_REQUEST end | | | |
| | --- ORDER end | | | |
{: .grid}

Note 1: PRT is a pre-adoption from HL7 v2.7

**Case Update** - `DPOW-CASE-UPDATE^IHE` (Case Update [LAB-101])

<p id="tA-2" class="tableTitle"><strong>Table 2:A-2: OML^O21 Static Definition - Case Update [LAB-101]</strong></p>

| Segment | Meaning | Usage | Card. | HL7 chapter |
|---|---|---|---|---|
| MSH | Message Header | R | [1..1] | 2 |
| | --- PATIENT begin | R | [1..1] | |
| PID | Patient Identification | R | [1..1] | 3 |
| | --- PATIENT end | | | |
| | --- ORDER begin | R | [1..1] | |
| ORC | Common Order | R | [1..1] | 4 |
| | --- OBSERVATION_REQUEST begin | R | [1..1] | |
| OBR | Observation Request | R | [1..1] | 4 |
| [{ NTE }] | Notes and Comments (case-level comments) | RE | [0..*] | 2 |
| [{ PRT }] | Participation (pathologist assignment)<sup>1</sup> | RE | [0..*] | 7 |
| | --- OBSERVATION_REQUEST end | | | |
| | --- ORDER end | | | |
{: .grid}

Note 1: PRT is a pre-adoption from HL7 v2.7

**Place Work Order** - `DPOW-PLACE-WO^IHE` (Place Work Order [LAB-102])

<p id="tA-3" class="tableTitle"><strong>Table 2:A-3: OML^O21 Static Definition - Place Work Order [LAB-102]</strong></p>

| Segment | Meaning | Usage | Card. | HL7 chapter |
|---|---|---|---|---|
| MSH | Message Header | R | [1..1] | 2 |
| | --- PATIENT begin | R | [1..1] | |
| PID | Patient Identification | R | [1..1] | 3 |
| [ | --- PATIENT_VISIT begin | RE | [0..1] | |
| PV1 | Patient Visit | R | [1..1] | 3 |
| ] | --- PATIENT_VISIT end | | | |
| | --- PATIENT end | | | |
| | --- ORDER begin | R | [1..1] | |
| ORC | Common Order<sup>1</sup> | R | [1..1] | 4 |
| [ | --- TIMING begin | RE | [0..1] | |
| TQ1 | Timing/Quantity | R | [1..1] | 4 |
| ] | --- TIMING end | | | |
| | --- OBSERVATION_REQUEST begin | R | [1..1] | |
| OBR | Observation Request | R | [1..1] | 4 |
| [{ NTE }] | Notes and Comments | RE | [0..*] | 2 |
| | --- SPECIMEN begin | R | [1..1] | |
| SPM | Specimen<sup>2</sup> | R | [1..1] | 7 |
| | --- SPECIMEN end | | | |
| | --- OBSERVATION_REQUEST end | | | |
| | --- ORDER end | | | |
{: .grid}

Note 1: ORC-1 Order Control SHALL be valued `NW`.

Note 2: SPM-3 carries the parent asset identifier and SPM-2.1 the placer-assigned temporary identifier; see A.4.

**Accept Work Order** - `DPOW-ACCEPT-WO^IHE` (Accept Work Order [LAB-103])

<p id="tA-4" class="tableTitle"><strong>Table 2:A-4: OML^O21 Static Definition - Accept Work Order [LAB-103]</strong></p>

| Segment | Meaning | Usage | Card. | HL7 chapter |
|---|---|---|---|---|
| MSH | Message Header | R | [1..1] | 2 |
| | --- PATIENT begin | R | [1..1] | |
| PID | Patient Identification | R | [1..1] | 3 |
| | --- PATIENT end | | | |
| | --- ORDER begin | R | [1..1] | |
| ORC | Common Order<sup>1</sup> | R | [1..1] | 4 |
| | --- OBSERVATION_REQUEST begin | R | [1..1] | |
| OBR | Observation Request | R | [1..1] | 4 |
| | --- SPECIMEN begin | R | [1..1] | |
| SPM | Specimen<sup>2</sup> | R | [1..1] | 7 |
| | --- SPECIMEN end | | | |
| | --- OBSERVATION_REQUEST end | | | |
| | --- ORDER end | | | |
{: .grid}

Note 1: ORC-5 Order Status SHALL be valued `CM`.

Note 2: SPM-2.1 carries the placer-assigned identifier and SPM-2.2 the filler-assigned definitive identifier; see A.4.

**Image Availability Notification** - `DPOW-IMAGE-NOTIF^IHE` (Image Availability Notification [LAB-104])

<p id="tA-5" class="tableTitle"><strong>Table 2:A-5: OML^O21 Static Definition - Image Availability Notification [LAB-104]</strong></p>

| Segment | Meaning | Usage | Card. | HL7 chapter |
|---|---|---|---|---|
| MSH | Message Header | R | [1..1] | 2 |
| | --- PATIENT begin | R | [1..1] | |
| PID | Patient Identification | R | [1..1] | 3 |
| | --- PATIENT end | | | |
| | --- ORDER begin | R | [1..1] | |
| ORC | Common Order | R | [1..1] | 4 |
| | --- OBSERVATION_REQUEST begin | R | [1..1] | |
| OBR | Observation Request | R | [1..1] | 4 |
| | --- SPECIMEN begin | R | [1..1] | |
| SPM | Specimen | R | [1..1] | 7 |
| [{ OBX }] | Observation/Result (Study / Series Instance UID)<sup>1</sup> | RE | [0..*] | 7 |
| | --- SPECIMEN end | | | |
| | --- OBSERVATION_REQUEST end | | | |
| | --- ORDER end | | | |
{: .grid}

Note 1: The OBX segments following SPM carry the Study and Series Instance UIDs with Value Type (OBX-2) `RP`; see A.10.2.

**Acknowledgement** - `ORL^O22` (response to all DPOW transactions)

<p id="tA-6" class="tableTitle"><strong>Table 2:A-6: ORL^O22 Static Definition - Acknowledgement</strong></p>

| Segment | Meaning | Usage | Card. | HL7 chapter |
|---|---|---|---|---|
| MSH | Message Header | R | [1..1] | 2 |
| MSA | Message Acknowledgement | R | [1..1] | 2 |
| [{ ERR }] | Error | RE | [0..*] | 2 |
| [ | --- PATIENT begin | RE | [0..1] | |
| PID | Patient Identification | R | [1..1] | 3 |
| ] | --- PATIENT end | | | |
| [{ | --- ORDER begin | RE | [0..*] | |
| ORC | Common Order<sup>1</sup> | R | [1..1] | 4 |
| }] | --- ORDER end | | | |
{: .grid}

Note 1: For [LAB-102], ORC-1 Order Control conveys the PAWM's response to the work order, e.g. `OK` (accepted) or `UA` (cannot fulfil).

### A.1 MSH Segment

| SEQ | DT | Usage | Card | Element Name |
|---|---|---|---|---|
| 9 | MSG | R | [1..1] | Message Type |
| 12 | VID | R | [1..1] | Version ID (2.5.1) |
| 21 | EI | R | [1..1] | Message Profile Identifier |
{: .grid}

MSH-21 SHALL reference the applicable DPOW transaction. The last column links each message profile to the actor option, defined in [Volume 1, Section 1:XX.2](volume-1.html#actor-options), that governs its support; "-" means that support does not depend on an option.

| IHE DPOW Transaction | Transaction Name | MSH-21 Value | Volume 1 Option (Profile Option Identifier) |
|---|---|---|---|
| LAB-100 (specimen) | Physical Asset Registration - Specimen | `DPOW-SPECIMEN^IHE` | Specimen Registration Option (`DPOW-SPECIMEN`) |
| LAB-100 (block) | Physical Asset Registration - Block | `DPOW-BLOCK^IHE` | Block Registration Option (`DPOW-BLOCK`) |
| LAB-100 (slide) | Physical Asset Registration - Slide | `DPOW-SLIDE^IHE` | - (required) |
| LAB-101 | Case Update | `DPOW-CASE-UPDATE^IHE` | - (required) |
| LAB-102 | Place Work Order | `DPOW-PLACE-WO^IHE` | Additional Work Order Option (`DPOW-WORDER`) |
| LAB-103 | Accept Work Order | `DPOW-ACCEPT-WO^IHE` | Additional Work Order Option (`DPOW-WORDER`) |
| LAB-104 | Image Availability Notification | `DPOW-IMAGE-NOTIF^IHE` | - (required) |
{: .grid}

Profile Option Identifiers identify actor options (Volume 1); they are not message content and are never sent in MSH-21.

### A.2 ORC Segment

| SEQ | DT | Usage | Card | Element Name | Example |
|---|---|---|---|---|---|
| 1 | ID | R | [1..1] | Order Control | NW, SC, XO, CA |
| 2 | EI | O | [0..1] | Placer Order Number | PL12345 |
| 3 | EI | O | [0..1] | Filler Order Number | FL098756 |
| 5 | ID | O | [0..1] | Order Status | IP |
| 15 | DTM | O | [0..1] | Order Effective Date/Time | 20250526094900 |
| 25 | CWE | O | [0..1] | Order Status Modifier | PRE_DONE^Pre-analytical Complete^99DPOW |
| 34 | CWE | O | [0..*] | Order Workflow Profile | (see value set below) |
| 35 | ID | O | [0..1] | Action Code | U |
| 38 | EI | RE | [0..1] | Filler Order Group Number | S25.0001 |
{: .grid}

**ORC-25** carries the case milestone in Case Update [LAB-101], coded with the DPOW Case Status value set. When ORC-25 is valued, ORC-25.3 (Name of Coding System) SHALL be valued, with `99DPOW` for the DPOW codes. See [LAB-101](LAB-101.html), Table 2:3.LAB-101.4.1.2-1, for the codes and their meanings.

**ORC-34 Order Workflow Profile - Proposed Value Set**

> **Pre-adoption note:** ORC-34 was introduced in HL7 v2.9. Its use in DPOW (targeting HL7 v2.5.1) is a pre-adoption. Implementations SHALL declare support for this field.

> **Pre-adoption note:** ORC-38 (Filler Order Group Number) was introduced in HL7 v2.9. Its use in DPOW (targeting HL7 v2.5.1) is a pre-adoption to carry the case accession number for DPIA alignment; implementations SHALL declare support for this field.

| Value | Display Name | Comment |
|---|---|---|
| IMAGE | Image | LIS-driven workflow and reporting |
| PACS-WORKFLOW | PACS Workflow | PACS-driven workflow and reporting on LIS |
| PACS-REPORTING | PACS Reporting | PACS-driven workflow and reporting |
{: .grid}

### A.3 OBR Segment

| SEQ | DT | Usage | Card | Element Name | Example |
|---|---|---|---|---|---|
| 2 | EI | O | [0..1] | Placer Order Number | PL12345 |
| 3 | EI | O | [0..1] | Filler Order Number | FL098756 |
| 4 | CWE | R | [1..1] | Universal Service Identifier | 687891.024^Digital AP Study^L |
| 13 | CWE | O | [0..*] | Relevant Clinical Information | - |
| 25 | ID | O | [0..1] | Result Status | - |
| 31 | CWE | O | [0..*] | Reason for Study | - |
{: .grid}

### A.4 SPM Segment

| SEQ | DT | Usage | Card | Element Name | Example |
|---|---|---|---|---|---|
| 2 | EIP | O | [0..1] | Specimen Identifier | S25.0001.A.01.01 |
| 2.1 | EI | O | [0..1] | Placer Assigned Identifier | (DAWM temp ID for work orders) |
| 2.2 | EI | O | [0..1] | Filler Assigned Identifier | S25.0001.A.01.01 (PAWM definitive ID) |
| 3 | EIP | O | [0..*] | Specimen Parent IDs | S25.0001.A.01 |
| 4 | CWE | R | [1..1] | Specimen Type | TISS^Tissue^HL70487 |
| 6 | CWE | X | [0..0] | Specimen Additives | Not used; see OBX (A.10) |
| 7 | CWE | O | [0..1] | Specimen Collection Method | INCBIO^Incisional biopsy^L |
| 8 | CWE | O | [0..1] | Specimen Source Site | 80248007^Breast structure^SCT |
| 9 | CWE | O | [0..*] | Specimen Source Site Modifier | 7771000^Left^SCT |
| 14 | ST | O | [0..*] | Specimen Description | Left breast incisional biopsy |
| 17 | DTM | O | [0..1] | Specimen Collection Date/Time | 20230822073025 |
| 18 | DTM | O | [0..1] | Specimen Received Date/Time | 20230822100052 |
| 20 | ID | O | [0..1] | Specimen Availability | Y (available) / N (de-associated) |
| 25 | CQ | O | [0..1] | Specimen Current Quantity | 1^number&UCUM |
| 27 | CWE | O | [0..1] | Container Type | (see SPM-27 value set) |
| 30 | CX | O | [0..*] | Accession ID | S25.0001 |
{: .grid}

**SPM-6** is forbidden and SHALL NOT be used. `OBX-3` / `OBX-5` question-answer (name-value) pairs SHALL be used instead to communicate information about specimen preparation, including fixation, embedding, and staining (see A.10). This is consistent with DPIA (IHE PaLM DPIA Rev 1.5, Appendix A.5).

**SPM-4** SHALL use `TISS` or an appropriate SCT code. SPM-5 SHOULD NOT be used.

**SPM-8** SHOULD use SNOMED CT codes for body structure (e.g., `80248007^Breast structure^SCT`).

**SPM-9** SHOULD use SNOMED CT codes for laterality (e.g., `7771000^Left^SCT`).

**SPM-18** carries the **scan date/time** exclusively in [LAB-104] (Image Availability Notification), and is set to NULL (`""`) there when the slide is de-associated (`SPM-20 = N`). In all other DPOW transactions it retains its standard HL7 meaning of Specimen Received Date/Time.

**SPM-20** is used in [LAB-104] to indicate image availability (`Y`) or de-association (`N`).

**SPM-27 Container Type - Value Set**

| Value | Display Name | Used for |
|---|---|---|
| CONTAINER | Specimen Container | Specimen / container registration |
| CASSETTE | Block Cassette | Block registration |
| GLASS | Glass Slide | Slide registration |
{: .grid}

### A.5 SAC Segment

| SEQ | DT | Usage | Card | Element Name | Example |
|---|---|---|---|---|---|
| 2 | EI | O | [0..1] | Accession Identifier | S25.0001 |
| 3 | EI | O | [0..1] | Container Identifier | S25.0001.A |
| 4 | EI | O | [0..1] | Primary Container Identifier | S25.0001 |
| 7 | DTM | O | [0..1] | Registration Date/Time | 20230822093007 |
| 8 | CWE | O | [0..1] | Container Status | R^Process Completed^HL70370 |
| 15 | CWE | O | [0..*] | Location | HISTO-LAB-01^Histology Lab A1^L |
| 48 | CWE | C | [0..1] | Container Material | WSI |
{: .grid}

> **SAC-48 pre-adoption:** SAC-48 (Container Material) is a field introduced in HL7 v2.9.1. Its use in DPOW (targeting HL7 v2.5.1) is a pre-adoption. Implementations SHALL declare support for this field.

**SAC-48** SHALL be valued `WSI` in the slide registration [LAB-100] if the slide is expected to be scanned. Receivers use this value to determine which slides are expected to have an image (see [LAB-104](LAB-104.html)).

**SAC-48 Container Material - Value Set**

| Value | Display Name | Comment |
|---|---|---|
| WSI | Whole Slide Image | Glass slides expected to be scanned or already scanned |
| OTH | Other | Non-scannable or non-eligible specimens |
{: .grid}

### A.6 NTE Segment (Notes and Comments)

| SEQ | DT | Usage | Card | Element Name | Example |
|---|---|---|---|---|---|
| 2 | ID | O | [0..1] | Source of Comment | L |
| 3 | FT | O | [0..*] | Comment | Malignant region painted in yellow |
| 4 | CWE | O | [0..1] | Comment Type | BLOCK^Block comment^99DPOW |
{: .grid}

**NTE-4 Comment Type - Proposed Value Set**

| Value | Display Name | Context |
|---|---|---|
| *(empty)* | Order-level remark | After ORC |
| SBOX | Specimen box comment | After SAC |
| BLOCK | Block comment | After SAC |
{: .grid}

### A.7 TQ1 Segment (Timing/Quantity)

| SEQ | DT | Usage | Card | Element Name | Example |
|---|---|---|---|---|---|
| 2 | CQ | O | [0..1] | Quantity | 1 |
| 7 | DTM | O | [0..1] | Start Date/Time | 20230822103000 |
| 8 | DTM | O | [0..1] | End Date/Time | 20230824103000 |
| 9 | CWE | O | [0..1] | Priority | R^Routine^HL70485 |
{: .grid}

### A.8 PRT Segment (Participation)

> **Pre-adoption note:** PRT is a v2.7+ segment. Implementations targeting HL7 v2.5.1 SHOULD use `OBR-32` (Principal Result Interpreter) for the reading pathologist instead.

| SEQ | DT | Usage | Card | Element Name | Example |
|---|---|---|---|---|---|
| 1 | EI | O | [0..1] | Participation Instance ID | 1151651916348 |
| 2 | ID | R | [1..1] | Action Code | AD |
| 4 | CWE | R | [1..1] | Participation | PI^Primary Interpreter^HL70443 |
| 5 | XCN | O | [0..*] | Participation Person | path01^SMITH^JACQUELINE |
| 9 | PL | O | [0..1] | Participation Organization | HospA |
{: .grid}

### A.9 PID Segment (Patient Identification)

| SEQ | DT | Usage | Card | Element Name | Example |
|---|---|---|---|---|---|
| 3 | CX | R | [1..*] | Patient Identifier List | 1234567890^^^MyHospHIS&1.2.3.4.5&ISO |
| 5 | XPN | R | [1..*] | Patient Name | SMITH^MARY |
| 7 | DTM | O | [0..1] | Date/Time of Birth | 19000101 |
| 8 | CWE | O | [0..1] | Administrative Sex | F |
| 29 | DTM | O | [0..1] | Patient Death Date and Time | |
| 30 | ID | O | [0..1] | Patient Death Indicator | N |
{: .grid}

### A.10 OBX Segment

OBX is used in two distinct contexts in DPOW.

#### A.10.1 OBX for Specimen Preparation Metadata ([LAB-100])

OBX segments following the SPM segment in [LAB-100] convey specimen preparation metadata. All of them are conditional on the preparation stage that the registered asset has reached:

- **Fixative** (specimen level) SHALL be sent once the tissue has been fixed, if the fixative is known.
- **Embedding medium** (block level) SHALL be sent once the tissue has been embedded, if the medium is known. It SHALL NOT be sent in a specimen registration.
- **Stain** (slide level) SHALL be sent in every slide registration. Staining is the last preparation stage, so it SHALL NOT be sent in a specimen or block registration.

A specimen that is registered before any processing, e.g., on receipt in its container, therefore carries no preparation OBX segments.

These OBX segments replace the former use of SPM-6, which SHALL NOT be used in DPOW (see A.4). This aligns with DPIA (IHE PaLM DPIA Rev 1.5, Section 3 and Appendix A.2).

| SEQ | DT | Usage | Card | Element Name | Notes |
|---|---|---|---|---|---|
| 1 | SI | R | [1..1] | Set ID | Sequential, starting at 1 |
| 2 | ID | R | [1..1] | Value Type | CWE |
| 3 | CWE | R | [1..1] | Observation Identifier | See Table A.10.1-1 |
| 4 | varies | O | [0..1] | Observation Sub-ID | Used to group multiple OBX segments for the same preparation step (e.g., H&E components). Common value links segments. |
| 5 | CWE | R | [1..1] | Observation Value | SCT code for the specific substance (fixative, medium, or stain); `418731009` (No stain applied) for an unstained slide |
| 11 | ID | R | [1..1] | Observation Result Status | F |
{: .grid}

<p id="tA11.1-1" class="tableTitle"><strong>Table 2:A.10.1-1: Standard OBX-3 Codes for Specimen Preparation (aligned with DPIA)</strong></p>

| Preparation Type | OBX-3 Code | OBX-3 Display | Coding System | Level |
|---|---|---|---|---|
| Fixative | `430864009` | Tissue fixative | SCT | Specimen |
| Embedding medium | `430863003` | Embedding medium | SCT | Block |
| Stain | `8026-7` | Stain method | LN | Slide |
{: .grid}

When a stain uses more than one substance (e.g., H&E), one OBX segment SHALL be sent per substance, and all segments for that stain SHALL share a common value in OBX-4 to group them.

OBX-3 (Observation Identifier) declares which preparation attribute the segment carries, and OBX-5 (Observation Value) carries the specific substance. For example, a formalin-fixed, paraffin-embedded, H&E-stained slide is conveyed as:

```
OBX|1|CWE|430864009^Tissue fixative^SCT||431510009^Formalin^SCT||||||F
OBX|2|CWE|430863003^Embedding medium^SCT||311731000^Paraffin wax^SCT||||||F
OBX|3|CWE|8026-7^Stain method^LN|1|12710003^Hematoxylin stain^SCT||||||F
OBX|4|CWE|8026-7^Stain method^LN|1|36879007^Water soluble eosin stain^SCT||||||F
```

**Unstained slides.** Every slide registration SHALL carry at least one stain OBX, so that the staining state is always stated and never inferred from a missing segment. For an unstained slide, exactly one stain OBX SHALL be sent, with OBX-5 set to `418731009^No stain applied^SCT`:

```
OBX|3|CWE|8026-7^Stain method^LN||418731009^No stain applied^SCT||||||F
```

Once the slide is stained, the [LAB-100] update SHALL carry the actual stain(s) in place of this value. `418731009` is a SNOMED CT situation concept rather than a substance; it is a DPOW-specific exception to the substance codes otherwise used in OBX-5, because DPIA defines no code for an unstained slide (see [Open Issue 11](issues.html)).

**Method-based stain coding (under discussion).** The same OBX-3 could also carry the staining method as a single code instead of one segment per substance, which would code stained and unstained slides in the same way. An H&E-stained slide would then be conveyed as:

```
OBX|3|CWE|8026-7^Stain method^LN||104210008^Hematoxylin and eosin stain method^SCT||||||F
```

This example is informative. Until [Open Issue 11](issues.html) is resolved, stains SHALL be coded by substance as described above.

#### A.10.2 OBX for Image Availability ([LAB-104])

OBX segments following the SPM in [LAB-104] convey Study and Series Instance UIDs linking the notification to the DICOM study. Because each value is a DICOM UID reference rather than free text, the Value Type (OBX-2) is `RP` (Reference Pointer) and OBX-5 carries the UID as the reference pointer.

| SEQ | DT | Usage | Card | Element Name | Example |
|---|---|---|---|---|---|
| 1 | SI | R | [1..1] | Set ID | 1 |
| 2 | ID | R | [1..1] | Value Type | RP |
| 3 | CWE | R | [1..1] | Observation Identifier | StudyInstanceUID^^DCM |
| 5 | RP | O | [0..1] | Observation Value | 1.2.3.4.5.1234567890 |
| 11 | ID | R | [1..1] | Observation Result Status | F |
{: .grid}

---

## Appendix B - Message Examples

Worked message examples are deferred pending validation of the message structure against the normative HL7 v2.5.1 `OML^O21` / `ORL^O22` definition (see WI-DPOW-01). Message content is specified by the Message Abstract Syntax and the segment definitions in Appendix A.

---

## Namespace Additions for Volume 2

No new namespace additions at this time. The PaLM registry of OIDs is located at the IHE PaLM Google Drive.

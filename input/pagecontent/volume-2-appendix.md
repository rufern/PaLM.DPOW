This page collects the Volume 2 appendices for the DPOW profile: the message abstract syntax and the common HL7 v2 message segment definitions (Appendix A), and message examples (Appendix B).

All DPOW transactions leverage a constrained profile of HL7 `OML^O21`. The `OML^O21` (Laboratory Order) message initiates each transaction; `ORL^O22` (Laboratory Order Response) is the application acknowledgement.

**Key aspects of OML^O21 / ORL^O22:**

- Trigger event: any change to a laboratory order (new order, cancellation, update)
- Designed for specimen-centric workflows where specimen and container information is embedded within the ORC/OBR segment group
- Supports complex orders with multiple specimens, containers, and test requests
- `ORL^O22` is the direct response from the receiver of the `OML^O21` to its sender

> **Open Issue 12:** The message structure and segment usage require confirmation by the PaLM TC HL7 working group before Trial Implementation. Apart from the pre-adoptions listed in Closed Issue 3 (Significant Changes and Issues), the segment order of the static definitions in Appendix A follows HL7 v2.5.1.

---

## Appendix A - Common HL7 Message Segments for DPOW Transactions

This appendix defines the DPOW message abstract syntax and the HL7 v2 segments used across the DPOW transactions. Not every segment appears in every message profile; the static definition tables below show which segments each profile carries. Field-level conformance is expressed with the HL7 v2 Usage codes defined in Conformance Expectations - DPOW uses **R**, **RE**, **O**, **C**, and **X**.

DPOW usage codes can make a field stricter than in the HL7 standard, but never less strict: a field that HL7 requires stays required, and a field that HL7 defines as conditional is either conditional or required. Fields that are not listed keep their HL7 v2.5.1 usage, including those that HL7 requires (e.g., MSH-7, MSH-10, and MSH-11).

The segment tables use the same columns as DPIA. LEN (maximum length), DT (data type), TBL# (HL7 table), and ITEM# (HL7 item number) are taken from HL7 v2.5.1, unless a note below the table states otherwise. For the pre-adopted fields (PRT, SPM-30, ORC-38, and SAC-48), DT, TBL#, and ITEM# are taken from a later HL7 version; LEN is specified only for SPM-30, as in DPIA. The data type of OBX-4 is also pre-adopted (see A.10.1). "-" means that no value is specified.

The ORC, OBR, and SPM tables (A.2 to A.4) have one usage column per transaction, because the same field can have a different usage in different transactions. The column heading also names the sending actor. The transactions are Physical Asset Registration [LAB-100], Case Update [LAB-101], Place Work Order [LAB-102], Accept Work Order [LAB-103], and Image Availability Notification [LAB-104]. The cardinality is the range across all transactions; a field with usage R occurs at least once.

### Message Abstract Syntax

Every DPOW transaction uses a constrained HL7 v2.5.1 `OML^O21` message; the response is `ORL^O22`. The static definition tables below give the abstract syntax for each message profile - identified by MSH-21 - listing each segment and segment group with its usage and cardinality `[min..max]` (`0` = optional, `*` = repeatable). Segment groups are delimited by `--- GROUP begin` and `--- GROUP end` rows and follow the standard `OML^O21` groups (PATIENT, PATIENT_VISIT, ORDER, TIMING, OBSERVATION_REQUEST, OBSERVATION, SPECIMEN, CONTAINER) and `ORL^O22` groups (RESPONSE, PATIENT, ORDER). Following the HL7 abstract syntax convention used in DPIA, `[ ]` encloses an optional segment or segment group, `{ }` a repeating one, and `[{ }]` an optional repeating one; a required non-repeating group carries no delimiter. Message profiles that share the same abstract syntax are listed together.

**Physical Asset Registration** - `LAB-100^IHE` with `DPOW-SPECIMEN^IHE`, `DPOW-BLOCK^IHE`, or `DPOW-SLIDE^IHE` (Physical Asset Registration [LAB-100])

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
| [ | --- CONTAINER begin (required for slides expected to be scanned; see A.5) | C | [0..1] | |
| SAC | Container Information | R | [1..1] | 13 |
| [{ NTE }] | Notes and Comments (container level)<sup>2</sup> | RE | [0..*] | 2 |
| ] | --- CONTAINER end | | | |
| | --- SPECIMEN end | | | |
| | --- OBSERVATION_REQUEST end | | | |
| | --- ORDER end | | | |
{: .grid}

Note 1: PRT is a pre-adoption from HL7 v2.7

Note 2: NTE following SAC is a pre-adoption from HL7 v2.9, as in DPIA

**Case Update** - `LAB-101^IHE` (Case Update [LAB-101])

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

**Place Work Order** - `LAB-102^IHE` (Place Work Order [LAB-102])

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

Note 2: SPM-3.1 carries the parent asset identifier and SPM-2.1 the placer-assigned temporary identifier; see A.4.

**Accept Work Order** - `LAB-103^IHE` (Accept Work Order [LAB-103])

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

Note 1: ORC-1 Order Control SHALL be valued `SC` and ORC-5 Order Status `CM`.

Note 2: SPM-2.1 carries the placer-assigned identifier and SPM-2.2 the filler-assigned definitive identifier; see A.4.

**Image Availability Notification** - `LAB-104^IHE` (Image Availability Notification [LAB-104])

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
| | --- SPECIMEN end | | | |
| | --- OBSERVATION_REQUEST end | | | |
| | --- ORDER end | | | |
{: .grid}

**Acknowledgement** - `ORL^O22` (response to all DPOW transactions)

<p id="tA-6" class="tableTitle"><strong>Table 2:A-6: ORL^O22 Static Definition - Acknowledgement</strong></p>

| Segment | Meaning | Usage | Card. | HL7 chapter |
|---|---|---|---|---|
| MSH | Message Header | R | [1..1] | 2 |
| MSA | Message Acknowledgement | R | [1..1] | 2 |
| [{ ERR }] | Error | RE | [0..*] | 2 |
| [ | --- RESPONSE begin | O | [0..1] | |
| [ | --- PATIENT begin | O | [0..1] | |
| PID | Patient Identification | R | [1..1] | 3 |
| [{ | --- ORDER begin | O | [0..*] | |
| ORC | Common Order | R | [1..1] | 4 |
| }] | --- ORDER end | | | |
| ] | --- PATIENT end | | | |
| ] | --- RESPONSE end | | | |
{: .grid}

### A.1 MSH Segment

| SEQ | LEN | DT | Usage | Card | TBL# | ITEM# | Element Name |
|---|---|---|---|---|---|---|---|
| 9 | 15 | MSG | R | [1..1] | - | 00009 | Message Type |
| 12 | 60 | VID | R | [1..1] | - | 00012 | Version ID (2.5.1) |
| 21 | 427 | EI | R | [1..*] | - | 01598 | Message Profile Identifier |
{: .grid}

MSH-9 SHALL carry all three components: `OML^O21^OML_O21` in the request and `ORL^O22^ORL_O22` in the acknowledgement.

The first occurrence of MSH-21 SHALL carry the transaction number, e.g., `LAB-101^IHE`, following the convention of the PaLM Technical Framework (PaLM TF-2b, Appendix C.4) and DPIA. In [LAB-100], a second occurrence SHALL carry the asset type, because the transaction number alone does not distinguish specimens, blocks, and slides. The `ORL^O22` acknowledgement SHALL carry the transaction number of the message it responds to. Additional identifiers MAY follow.

The last column of the following table links each message profile to the actor option, defined in Volume 1, Section 1:XX.2, that governs its support; "-" means that support does not depend on an option.

| IHE DPOW Transaction | Transaction Name | MSH-21 Value | Volume 1 Option (Profile Option Identifier) |
|---|---|---|---|
| LAB-100 (specimen) | Physical Asset Registration - Specimen | `LAB-100^IHE~DPOW-SPECIMEN^IHE` | Specimen Registration Option (`DPOW-SPECIMEN`) |
| LAB-100 (block) | Physical Asset Registration - Block | `LAB-100^IHE~DPOW-BLOCK^IHE` | Block Registration Option (`DPOW-BLOCK`) |
| LAB-100 (slide) | Physical Asset Registration - Slide | `LAB-100^IHE~DPOW-SLIDE^IHE` | - (required) |
| LAB-101 | Case Update | `LAB-101^IHE` | - (required) |
| LAB-102 | Place Work Order | `LAB-102^IHE` | Additional Work Order Option (`DPOW-WORDER`) |
| LAB-103 | Accept Work Order | `LAB-103^IHE` | Additional Work Order Option (`DPOW-WORDER`) |
| LAB-104 | Image Availability Notification | `LAB-104^IHE` | - (required) |
{: .grid}

Profile Option Identifiers identify actor options (Volume 1); they are not message content and are never sent in MSH-21. The asset type values `DPOW-SPECIMEN^IHE` and `DPOW-BLOCK^IHE` resemble the identifiers of the options that govern them, but they identify the type of asset in a message, not the options a system supports.

### A.2 ORC Segment

| SEQ | LEN | DT | Usage [LAB-100] (PAWM) | Usage [LAB-101] (PAWM / DAWM) | Usage [LAB-102] (DAWM) | Usage [LAB-103] (PAWM) | Usage [LAB-104] (IMA) | Card | TBL# | ITEM# | Element Name | Example |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 2 | ID | R | R | R | R | R | [1..1] | 0119 | 00215 | Order Control | NW, SC, XO, CA |
| 2 | 50<sup>1</sup> | EI | R | R | R | R | R | [1..1] | - | 00216 | Placer Order Number | A4486 |
| 3 | 50<sup>1</sup> | EI | R | R | R | R | R | [1..1] | - | 00217 | Filler Order Number | B23-17890 |
| 5 | 2 | ID | O | C | O | R | O | [0..1] | 0038 | 00219 | Order Status | IP |
| 15 | 26 | TS | O | O | O | O | O | [0..1] | - | 00229 | Order Effective Date/Time | 20250526094900 |
| 25 | 250 | CWE | O | C | O | O | O | [0..1] | - | 01473 | Order Status Modifier | PRE_DONE^Pre-analytical Complete^99DPOW |
| 38 | - | EI | R | R | R | R | R | [1..1] | - | 02482 | Filler Order Group Number | B23-17890 |
{: .grid}

Note 1: The maximum length is extended from the 22 characters defined in HL7 v2.5.1 to 50 characters, to allow globally unique identifiers (such as GUIDs). DPIA makes the same extension for ORC-2, OBR-2, and OBR-3 (IHE PaLM DPIA Rev 1.5, Appendix A.1 and A.3); DPOW also applies it to ORC-3, which carries the same value as OBR-3.

**ORC-1** SHALL be valued `NW`, `XO`, or `CA` in [LAB-100]; `NW`, `SC`, or `XO` in [LAB-101]; `NW` in [LAB-102]; and `SC` in [LAB-103] and [LAB-104].

**ORC-2** and **ORC-3** SHALL carry the same values as OBR-2 and OBR-3, respectively:

- In [LAB-100], [LAB-101], and [LAB-104], they carry the order numbers of the order originally placed with the laboratory for the case.
- In [LAB-102], ORC-2 carries the work order number assigned by the DAWM, and ORC-3 carries the filler order number of the case, as received in [LAB-100]. The PAWM SHALL return the same values in [LAB-103].

**ORC-5** and **ORC-25** are conditional in [LAB-101]. When ORC-1 is `SC`, ORC-5 SHALL be valued and ORC-25 SHALL be valued if the milestone is known. Otherwise neither SHALL be valued. In [LAB-103], ORC-5 SHALL be `CM`, because the message is sent when the work order has been fulfilled.

**ORC-25** carries the case milestone in Case Update [LAB-101], coded with the DPOW Case Status value set. When ORC-25 is valued, ORC-25.3 (Name of Coding System) SHALL be valued, with `99DPOW` for the DPOW codes. See [LAB-101], Table 2:3.LAB-101.4.1.2-1, for the codes and their meanings.

**ORC-38** carries the case accession number. When the message also contains SPM-30, both fields SHALL carry the same value.

> **Pre-adoption note:** ORC-38 (Filler Order Group Number) was introduced in HL7 v2.9. Its use in DPOW (targeting HL7 v2.5.1) is a pre-adoption to carry the case accession number for DPIA alignment (see Closed Issue 7 in Significant Changes and Issues); implementations SHALL declare support for this field.

### A.3 OBR Segment

| SEQ | LEN | DT | Usage [LAB-100] (PAWM) | Usage [LAB-101] (PAWM / DAWM) | Usage [LAB-102] (DAWM) | Usage [LAB-103] (PAWM) | Usage [LAB-104] (IMA) | Card | TBL# | ITEM# | Element Name | Example |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 2 | 50<sup>1</sup> | EI | R | R | R | R | R | [1..1] | - | 00216 | Placer Order Number | A4486 |
| 3 | 50<sup>1</sup> | EI | R | R | R | R | R | [1..1] | - | 00217 | Filler Order Number | B23-17890 |
| 4 | 250 | CE | R | R | R | R | R | [1..1] | - | 00238 | Universal Service Identifier | BREAST-BX^Breast biopsy examination^L |
| 13 | 300 | ST | O | O | O | O | O | [0..1] | - | 00247 | Relevant Clinical Information | - |
| 31 | 250 | CE | O | O | O | O | O | [0..*] | - | 00263 | Reason for Study | - |
{: .grid}

Note 1: The maximum length is extended from the 22 characters defined in HL7 v2.5.1 to 50 characters, as in DPIA (IHE PaLM DPIA Rev 1.5, Appendix A.1), to allow globally unique identifiers (such as GUIDs).

**OBR-4** identifies the requested service:

- In [LAB-100] and [LAB-101], it SHALL carry the service originally requested from the laboratory for the case, e.g., the examination of a breast biopsy. The procedure used to collect the specimen, e.g., the biopsy itself, is conveyed in SPM-7.
- In [LAB-102], it SHALL carry the ordered technique or test, e.g., IHC Ki-67.
- In [LAB-103], it SHALL carry the same value as in the [LAB-102] work order that it answers.
- In [LAB-104], it SHALL carry the fixed value `IMAGE_AVAILABILITY^Image Availability^99DPOW`, because the IMA does not receive the original service request. The slide ID and image state convey the content of the notification, so receivers do not need to process OBR-4.

### A.4 SPM Segment

| SEQ | LEN | DT | Usage [LAB-100] (PAWM) | Usage [LAB-102] (DAWM) | Usage [LAB-103] (PAWM) | Usage [LAB-104] (IMA) | Card | TBL# | ITEM# | Element Name | Example |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 2 | 80 | EIP | R | R | R | R | [1..1] | - | 01755 | Specimen ID | B23-17890-A1-01 |
| 2.1 | - | EI | R | R | R | R | [1..1] | - | - | Placer Assigned Identifier | B23-17890-A1-01 |
| 2.2 | - | EI | O | O | R | O | [0..1] | - | - | Filler Assigned Identifier | B23-17890-A1-02 |
| 3 | 80 | EIP | RE | R | O | O | [0..*] | - | 01756 | Specimen Parent IDs | B23-17890-A1 |
| 3.1 | - | EI | RE | R | O | O | [0..1] | - | - | Placer Assigned Identifier | B23-17890-A1 |
| 4 | 250 | CWE | R | R | R | R | [1..1] | 0487 | 01900 | Specimen Type | TISS^Tissue^HL70487 |
| 6 | 250 | CWE | X | X | X | X | [0..0] | 0371 | 01758 | Specimen Additives | Not used; see OBX (A.10) |
| 7 | 250 | CWE | O | O | O | O | [0..1] | 0488 | 01759 | Specimen Collection Method | INCBIO^Incisional biopsy^L |
| 8 | 250 | CWE | RE | O | O | O | [0..1] | - | 01901 | Specimen Source Site | 80248007^Breast structure^SCT |
| 9 | 250 | CWE | RE | O | O | O | [0..*] | 0542 | 01760 | Specimen Source Site Modifier | 7771000^Left^SCT |
| 14 | 250 | ST | O | O | O | O | [0..*] | - | 01764 | Specimen Description | Left breast incisional biopsy |
| 17 | 26 | DR | O | O | O | O | [0..1] | - | 01765 | Specimen Collection Date/Time | 20230822073025 |
| 18 | 26 | TS | O | O | O | R | [0..1] | - | 00248 | Specimen Received Date/Time | 20230822100052 |
| 20 | 1 | ID | O | O | O | R | [0..1] | 0136 | 01766 | Specimen Availability | Y (available) / N (de-associated) |
| 25 | 20 | CQ | O | O | O | O | [0..1] | - | 01771 | Specimen Current Quantity | 1^number&UCUM |
| 27 | 250 | CWE | O | O | O | O | [0..1] | - | 01773 | Container Type | (see SPM-27 value set) |
| 30 | 250 | CX | R | R | R | R | [1..1] | - | 02314 | Accession ID | B23-17890 |
{: .grid}

> **Pre-adoption note:** SPM-30 (Accession ID) was introduced in HL7 v2.7. Its use in DPOW (targeting HL7 v2.5.1) is a pre-adoption to carry the case accession number, as in DPIA; implementations SHALL declare support for this field.

**SPM-2** carries the asset ID:

- In [LAB-100] and [LAB-104], SPM-2.1 SHALL carry the identifier that the PAWM assigned to the asset.
- In [LAB-102], SPM-2.1 SHALL carry the temporary identifier that the DAWM assigned to the expected new asset.
- In [LAB-103], SPM-2.1 SHALL carry the temporary identifier from [LAB-102], and SPM-2.2 the definitive identifier that the PAWM assigned to the new asset. The [LAB-100] registration that follows carries this definitive identifier in SPM-2.1.

**SPM-3** carries the ID of the parent asset in SPM-3.1:

- In [LAB-100], it SHALL carry the ID of the asset from which the registered asset was made, e.g., the specimen for a block, or the block for a slide.
- In [LAB-102], it SHALL carry the ID of the specimen or block on which the additional work is requested.

**SPM-4** SHALL use `TISS` or an appropriate SCT code. Biopsy and similar terms are procedures, not specimen types, and SHALL NOT be used in SPM-4. In [LAB-102], SPM-4 SHALL carry the specimen type of the expected new asset. In [LAB-103], it SHALL carry the same value as in the [LAB-100] registration of the new asset. In [LAB-104], it SHALL carry the specimen type of the slide. SPM-5 SHOULD NOT be used.

**SPM-6** is forbidden and SHALL NOT be used. `OBX-3` / `OBX-5` question-answer (name-value) pairs SHALL be used instead to communicate information about specimen preparation, including fixation, embedding, and staining (see A.10). This is consistent with DPIA (IHE PaLM DPIA Rev 1.5, Appendix A.5).

**SPM-8** SHOULD use SNOMED CT codes for body structure (e.g., `80248007^Breast structure^SCT`).

**SPM-9** SHOULD use SNOMED CT codes for laterality (e.g., `7771000^Left^SCT`).

**SPM-18** SHALL carry the **scan date/time** (the date and time the WSI was created by the scanner) in [LAB-104] (Image Availability Notification) only, and SHALL be set to NULL (`""`) there when the slide is de-associated (`SPM-20 = N`). In all other DPOW transactions it retains its standard HL7 meaning of Specimen Received Date/Time.

**SPM-20** SHALL be used in [LAB-104] to convey the image state: `Y` if the image is available, and `N` if it has been de-associated or removed.

**SPM-27 Container Type - Value Set**

| Value | Display Name | Used for |
|---|---|---|
| CONTAINER | Specimen Container | Specimen registration |
| CASSETTE | Block Cassette | Block registration |
| GLASS | Glass Slide | Slide registration |
{: .grid}

### A.5 SAC Segment

| SEQ | LEN | DT | Usage | Card | TBL# | ITEM# | Element Name | Example |
|---|---|---|---|---|---|---|---|---|
| 2 | 80 | EI | O | [0..1] | - | 01330 | Accession Identifier | B23-17890 |
| 3 | 80 | EI | C | [0..1] | - | 01331 | Container Identifier | B23-17890-A1 |
| 4 | 80 | EI | C | [0..1] | - | 01332 | Primary (parent) Container Identifier | B23-17890-A |
| 7 | 26 | TS | O | [0..1] | - | 01334 | Registration Date/Time | 20230822093007 |
| 8 | 250 | CE | O | [0..1] | 0370 | 01335 | Container Status | R^Process Completed^HL70370 |
| 15 | 250 | CE | O | [0..*] | - | 01342 | Location | HISTO-LAB-01^Histology Lab A1^L |
| 48 | - | CWE | C | [0..1] | 0968 | 02499 | Container Material | WSI |
{: .grid}

**SAC-3** SHALL be valued if the container has an identifier. **SAC-4** SHALL be valued if the asset was derived from the content of another container whose identifier is known; it is not valued for the container in which the specimen was received.

> **SAC-48 pre-adoption:** SAC-48 (Container Material) is a field introduced in HL7 v2.9. Its use in DPOW (targeting HL7 v2.5.1) is a pre-adoption. Implementations SHALL declare support for this field.

**SAC-48** SHALL be valued `WSI` in the slide registration [LAB-100] if the slide is expected to be scanned. Receivers use this value to determine which slides are expected to have an image (see [LAB-104]).

**SAC-48 Container Material - Value Set**

| Value | Display Name | Comment |
|---|---|---|
| WSI | Whole Slide Image | Glass slides expected to be scanned or already scanned |
| OTH | Other | Non-scannable or non-eligible specimens |
{: .grid}

### A.6 NTE Segment (Notes and Comments)

> **Pre-adoption note:** NTE following SAC is a pre-adoption from HL7 v2.9, as in DPIA; HL7 v2.5.1 allows NTE after OBR, but not after SAC. Implementations SHALL declare support for it.

| SEQ | LEN | DT | Usage | Card | TBL# | ITEM# | Element Name | Example |
|---|---|---|---|---|---|---|---|---|
| 2 | 8 | ID | O | [0..1] | 0105 | 00097 | Source of Comment | L |
| 3 | 65536 | FT | O | [0..*] | - | 00098 | Comment | Malignant region painted in yellow |
| 4 | 250 | CE | O | [0..1] | 0364 | 01318 | Comment Type | BLOCK^Block comment^99DPOW |
{: .grid}

**NTE-4 Comment Type - Proposed Value Set**

| Value | Display Name | Context |
|---|---|---|
| *(empty)* | Case comment | After OBR |
| SPECIMEN | Specimen comment | After SAC |
| BLOCK | Block comment | After SAC |
| SLIDE | Slide comment | After SAC |
{: .grid}

### A.7 TQ1 Segment (Timing/Quantity)

| SEQ | LEN | DT | Usage | Card | TBL# | ITEM# | Element Name | Example |
|---|---|---|---|---|---|---|---|---|
| 2 | 20 | CQ | O | [0..1] | - | 01628 | Quantity | 1 |
| 7 | 26 | TS | O | [0..1] | - | 01633 | Start Date/Time | 20230822103000 |
| 8 | 26 | TS | O | [0..1] | - | 01634 | End Date/Time | 20230824103000 |
| 9 | 250 | CWE | O | [0..1] | 0485 | 01635 | Priority | R^Routine^HL70485 |
{: .grid}

### A.8 PRT Segment (Participation)

> **Pre-adoption note:** PRT is a v2.7+ segment. Implementations targeting HL7 v2.5.1 SHOULD use `OBR-32` (Principal Result Interpreter) for the reading pathologist instead.

| SEQ | LEN | DT | Usage | Card | TBL# | ITEM# | Element Name | Example |
|---|---|---|---|---|---|---|---|---|
| 1 | - | EI | C | [0..1] | - | 02379 | Participation Instance ID | 1151651916348 |
| 2 | - | ID | R | [1..1] | 0287 | 00816 | Action Code | AD |
| 4 | - | CWE | R | [1..1] | 0912 | 02381 | Participation | PI^Primary Interpreter^HL70912 |
| 5 | - | XCN | C | [0..*] | - | 02382 | Participation Person | path01^SMITH^JACQUELINE |
| 8 | - | XON | C | [0..1] | - | 02385 | Participation Organization | HospA |
| 9 | - | PL | C | [0..1] | - | 02386 | Participant Location | Laboratory 123^^^HospA |
{: .grid}

The conditions follow HL7 v2.7: PRT-1 SHALL be valued if the identifier is known, and at least one of the participation person, organization, location, or device fields (PRT-5, PRT-8, PRT-9, or PRT-10) SHALL be valued.

### A.9 PID Segment (Patient Identification)

| SEQ | LEN | DT | Usage | Card | TBL# | ITEM# | Element Name | Example |
|---|---|---|---|---|---|---|---|---|
| 3 | 250 | CX | R | [1..*] | - | 00106 | Patient Identifier List | 1234567890^^^MyHospHIS&1.2.3.4.5&ISO |
| 5 | 250 | XPN | R | [1..*] | - | 00108 | Patient Name | SMITH^MARY |
| 7 | 26 | TS | O | [0..1] | - | 00110 | Date/Time of Birth | 19000101 |
| 8 | 1 | IS | O | [0..1] | 0001 | 00111 | Administrative Sex | F |
| 29 | 26 | TS | O | [0..1] | - | 00740 | Patient Death Date and Time |  |
| 30 | 1 | ID | O | [0..1] | 0136 | 00741 | Patient Death Indicator | N |
{: .grid}

### A.10 OBX Segment

In DPOW, OBX is used only in [LAB-100], to convey specimen preparation metadata.

#### A.10.1 OBX for Specimen Preparation Metadata ([LAB-100])

OBX segments following the SPM segment in [LAB-100] convey specimen preparation metadata. All of them are conditional on the preparation stage that the registered asset has reached:

- **Fixative** (specimen level) SHALL be sent once the tissue has been fixed, if the fixative is known.
- **Embedding medium** (block level) SHALL be sent once the tissue has been embedded, if the medium is known. It SHALL NOT be sent in a specimen registration.
- **Stain** (slide level) SHALL be sent in every slide registration. Staining is the last preparation stage, so it SHALL NOT be sent in a specimen or block registration.

A specimen that is registered before any processing, e.g., on receipt in its container, therefore carries no preparation OBX segments.

These OBX segments replace the former use of SPM-6, which SHALL NOT be used in DPOW (see A.4). This aligns with DPIA (IHE PaLM DPIA Rev 1.5, Section 3 and Appendix A.2).

| SEQ | LEN | DT | Usage | Card | TBL# | ITEM# | Element Name | Notes |
|---|---|---|---|---|---|---|---|---|
| 1 | 4 | SI | R | [1..1] | - | 00569 | Set ID | Sequential, starting at 1 |
| 2 | 2 | ID | R | [1..1] | 0125 | 00570 | Value Type | CE |
| 3 | 250 | CE | R | [1..1] | - | 00571 | Observation Identifier | See Table A.10.1-1 |
| 4 | 20 | OG<sup>1</sup> | C | [0..1] | - | 00572 | Observation Sub-ID | Required if a stain uses more than one substance, e.g., ^1^1 and ^1^2 for H&E |
| 5 | 99999 | CE | R | [1..1] | - | 00573 | Observation Value | SCT code for the specific substance (fixative, medium, or stain); `418731009` (No stain applied) for an unstained slide |
| 11 | 1 | ID | R | [1..1] | 0085 | 00579 | Observation Result Status | O |
{: .grid}

Note 1: The data type OG (Observation Grouper) is a pre-adoption from HL7 v2.8.2, as in DPIA (IHE PaLM DPIA Rev 1.5, Appendix A.2). HL7 v2.5.1 uses ST.

**OBX-11** SHALL be `O` (Order detail description only), as in DPIA, because these segments describe the asset and are not the result of a test.

<p id="tA11.1-1" class="tableTitle"><strong>Table 2:A.10.1-1: Standard OBX-3 Codes for Specimen Preparation (aligned with DPIA)</strong></p>

| Preparation Type | OBX-3 Code | OBX-3 Display | Coding System | Level |
|---|---|---|---|---|
| Fixative | `430864009` | Tissue fixative | SCT | Specimen |
| Embedding medium | `430863003` | Embedding medium | SCT | Block |
| Stain | `8026-7` | Stain method | LN | Slide |
{: .grid}

When a stain uses more than one substance (e.g., H&E), one OBX segment SHALL be sent per substance, and OBX-4 SHALL group the segments: OBX-4.2 (Group) SHALL carry the same number in all segments for that stain, and OBX-4.3 (Sequence) SHALL number the segments within the group, starting from 1.

OBX-3 (Observation Identifier) declares which preparation attribute the segment carries, and OBX-5 (Observation Value) carries the specific substance. For example, a formalin-fixed, paraffin-embedded, H&E-stained slide is conveyed as:

```
OBX|1|CE|430864009^Tissue fixative^SCT||431510009^Formalin^SCT||||||O
OBX|2|CE|430863003^Embedding medium^SCT||311731000^Paraffin wax^SCT||||||O
OBX|3|CE|8026-7^Stain method^LN|^1^1|12710003^Hematoxylin stain^SCT||||||O
OBX|4|CE|8026-7^Stain method^LN|^1^2|36879007^Water soluble eosin stain^SCT||||||O
```

**Unstained slides.** Every slide registration SHALL carry at least one stain OBX, so that the staining state is always stated and never inferred from a missing segment. For an unstained slide, exactly one stain OBX SHALL be sent, with OBX-5 set to `418731009^No stain applied^SCT`:

```
OBX|3|CE|8026-7^Stain method^LN||418731009^No stain applied^SCT||||||O
```

Once the slide is stained, the [LAB-100] update SHALL carry the actual stain(s) in place of this value. The slide keeps its identifier (SPM-2.1) and its parent (SPM-3.1); see Open Issue 4. `418731009` is a SNOMED CT situation concept rather than a substance; it is a DPOW-specific exception to the substance codes otherwise used in OBX-5, because DPIA defines no code for an unstained slide (see Open Issue 11).

**Method-based stain coding (under discussion).** The same OBX-3 could also carry the staining method as a single code instead of one segment per substance, which would code stained and unstained slides in the same way. An H&E-stained slide would then be conveyed as:

```
OBX|3|CE|8026-7^Stain method^LN||104210008^Hematoxylin and eosin stain method^SCT||||||O
```

This example is informative. Until Open Issue 11 is resolved, stains SHALL be coded by substance as described above.

---

## Appendix B - Message Examples

Worked message examples are deferred pending validation of the message structure against the normative HL7 v2.5.1 `OML^O21` / `ORL^O22` definition (see WI-DPOW-01). Message content is specified by the Message Abstract Syntax and the segment definitions in Appendix A.

---

## Namespace Additions for Volume 2

No new namespace additions at this time. The PaLM registry of OIDs is located at the IHE PaLM Google Drive.

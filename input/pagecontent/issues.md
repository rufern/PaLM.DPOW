## Significant Changes

### Significant Changes from the Initial Draft

Revision 0.1 (Draft for Public Comment) incorporates the outcomes of the ECDP 2026 meeting (16 June 2026):

- **Actors renamed.** Laboratory Specimen Manager (LSM) -> **Physical Asset Workflow Manager (PAWM)**; Digital Pathology Workflow Manager (DPWM) -> **Digital Asset Workflow Manager (DAWM)**. Adopted informally at ECDP 2026; no formal ballot has taken place.
- **Transactions renumbered** from letter-based placeholders (LAB-T/U/V/W/X/Y/Z) to the numeric range **LAB-100 ... LAB-104**, chosen to avoid collision with the DPIA transactions (LAB-80 to LAB-87 as of Rev 1.5). Numbers remain provisional pending DCC assignment.
- **Physical asset registration collapsed** into a single transaction **Physical Asset Registration [LAB-100]**, with the asset type (specimen / block / slide) distinguished by an asset type value in MSH-21 (`DPOW-SPECIMEN^IHE`, `DPOW-BLOCK^IHE`, `DPOW-SLIDE^IHE`) rather than three separate transactions.
- **New bidirectional Case Update [LAB-101]** transaction for case-level synchronisation (case status and other case-level data) between PAWM and DAWM.
- **Digital slide management / archival** (a DAWM-initiated request to the IMA) was considered but deferred; its conveyance is unsettled. See Issue 8.
- **HL7 version fixed to v2.5.1** with named pre-adoptions (PRT, SAC-48, SPM-30, ORC-38, NTE following SAC, and the data type of OBX-4), replacing the earlier v2.5.1-vs-v2.9.1 ambiguity (Issue 3).
- **Preparation metadata moved to OBX-5** (fixative, embedding medium, stain), aligning with DPIA; SPM-6 is forbidden, as in DPIA. Unstained slides are stated explicitly with the SNOMED CT code `418731009` (No stain applied).

Further changes made while preparing Revision 0.1:

- **Volume 1 made technology-neutral.** HL7 v2 message, segment, and field detail is specified only in Volume 2. Each actor option carries a Profile Option Identifier (`DPOW-SPECIMEN`, `DPOW-BLOCK`, `DPOW-WORDER`), which Volume 2 maps to the MSH-21 message profile values (Volume 2 Appendix A.1).
- **Case status codes revised.** The ORC-25 codes describe case workflow milestones (`GROSS_DONE`, `PRE_DONE`, `ASSIGNED`, `READING`, `VERIFIED`), as discussed at ECDP 2026, instead of report statuses, and are sent with their coding system in ORC-25.3. The availability of all expected images is derived from [LAB-104] instead of being reported in [LAB-101] (Issue 10).
- **DICOM UIDs removed from Image Availability Notification [LAB-104].** The OBX segments carrying the Study and Series Instance UIDs are removed, as discussed at ECDP 2026, so that receivers do not store references that can become outdated. The message identifies the images by slide ID and accession number, and receivers look them up in the IMA.
- **One term for the received material.** "Specimen" is used throughout in place of "specimen/container" and "gross tissue". The ECDP 2026 meeting notes proposed "gross tissue"; "specimen" was preferred because it matches the option name and the MSH-21 value and also covers material other than tissue, such as cytology fluids. Both terms are defined in the glossary.
- **MSH-21 aligned with DPIA.** MSH-21 carries the transaction number (e.g., `LAB-101^IHE`) instead of a descriptive value (e.g., `DPOW-CASE-UPDATE^IHE`). [LAB-100] additionally carries the asset type. The Profile Option Identifiers are unchanged. The values follow the provisional transaction numbers and will change with them if DCC assigns different ones.
- **ORC-34 (Order Workflow Profile) and ORC-35 (Action Code) removed.** Neither field exists in HL7 v2.5.1, and no DPOW transaction used them. The workflow variant that ORC-34 described (which system drives the workflow and where the report is written) is agreed at deployment, and MSH-21 already identifies the transaction and asset type.
- **Usage codes defined per transaction.** The ORC, OBR, and SPM tables in Volume 2 Appendix A have one usage column per transaction. No usage code is less strict than in HL7 v2.5.1. The accession number is required in every transaction, because asset identifiers are only unique within a case. The placer and filler order numbers are also required, except in [LAB-104], where they are sent only if known to the IMA. The content of OBR-4 is defined for each transaction; the fixed value used in [LAB-104] is a proposed DPOW code.
- **Segment tables aligned with DPIA.** The segment tables in Volume 2 Appendix A have the columns LEN, TBL#, and ITEM#, and use the HL7 v2.5.1 data types (e.g., `TS` instead of `DTM`). The maximum length of the order numbers (ORC-2, ORC-3, OBR-2, and OBR-3) is extended to 50 characters, following DPIA. SPM-30 occurs exactly once, as in DPIA, because it carries the same accession number as ORC-38. The field mapping tables of the transaction pages no longer repeat usage codes and common fields, which are specified only in Appendix A.
- **Message structures checked against HL7 v2.5.1.** The CONTAINER group is shown in Table 2:A-1. In Table 2:A-6, the ORDER group is inside the PATIENT group, as HL7 v2.5.1 defines it. Order-level comments follow OBR. Confirmation by the PaLM TC is still open (Issue 12).
- **Preparation metadata OBX segments aligned with DPIA.** OBX-2 is `CE`, OBX-4 groups the stain segments with the data type OG (e.g., `^1^1` and `^1^2`), and OBX-11 is `O` instead of `F`, because the segments describe the asset and are not the result of a test.
- **Stain of a work order sent in OBX.** In Place Work Order [LAB-102], OBR-4 carries the requested procedure (e.g., immunohistochemistry), and the new OBX segments after SPM carry the stain, coded as in [LAB-100]. OBR-4 does not repeat, so it cannot carry several stains. Each message carries one work order, which results in at most one new asset. It can also request work on an existing slide, e.g., staining an unstained slide; SPM-2.1 then carries the ID of that slide, and Accept Work Order [LAB-103] returns it in both SPM-2.1 and SPM-2.2. [LAB-103] carries the preparation of the asset (fixative, embedding medium, and stain) in the same OBX segments as [LAB-100]. OBX-4 is required whenever a message contains more than one stain OBX.
- **Assigning authority of asset IDs required.** The asset IDs in SPM-2 and SPM-3.1 are sent with the system that issued them, as a namespace ID or a universal ID, following DPIA. In Place Work Order [LAB-102], the assigning authority shows whether a new asset or work on an existing slide is ordered.
- **Cancelled assets and unknown parents in [LAB-100].** A cancellation (`CA`) states that an asset will not be prepared or, for a slide, that it will not be scanned. The DAWM accepts an asset whose parent it does not know, e.g., when blocks are not registered.
- **Coding system of the container type.** SPM-27 is sent with its coding system, as in DPIA.
- **Comment types named after the assets.** The proposed NTE-4 values are `SPECIMEN` (previously `SBOX`), `BLOCK`, and the new `SLIDE`.
- **Message examples added** in Volume 2 Appendix B.

## Issues

### Submit an Issue

IHE welcomes issues from the community. Issues may be submitted through the [IHE PaLM Public Comment form](https://www.ihe.net/PaLM_Public_Comments/), or, for those with GitHub access, as [New Issues on the DPOW GitHub repository](https://github.com/IHE/PaLM.DPOW/issues/new/choose).

As issues are submitted they are managed on [GitHub Issues](https://github.com/IHE/PaLM.DPOW/issues), where discussion and workarounds may be found. When critical, they are processed using the normal [IHE Change Proposal](https://wiki.ihe.net/index.php/Category:CPs) management and balloting. As soon as a Change Proposal is approved, it carries the same weight as a published Implementation Guide (i.e., it is testable at an [IHE Connectathon](https://www.ihe.net/participate/connectathon/) from the time it is approved, even if it will not be integrated until several months later).

### Open Issues

**Issue 5 - AI-Generated Derived Images**

Derived images generated by AI systems from an existing WSI are out of scope for DPOW Rev 0.1. Should they be addressed in a future revision, the actor roles and transaction trigger would need to be defined - in particular, which actor sends [LAB-104] for an AI-derived image and whether the IMA is the appropriate source.

> **Action Point:** Consider AI-derived image notifications in a future DPOW revision or a separate supplement; no action is required for the current release.

**Issue 6 - Transaction Number Registration**

All transaction numbers in this profile (LAB-100 through LAB-104) are pending formal verification and assignment by the IHE Domain Coordination Committee (DCC). LAB-100+ has been selected as the target range to avoid collision with DPIA, which uses LAB-80 to LAB-87 as of Rev 1.5.

> **Action Point:** Submit transaction registration request to IHE IT Infrastructure domain coordinator at the appropriate stage of the DPOW lifecycle.

**Issue 8 - Image Lifecycle Management and Digital Slide Management**

Two related image-lifecycle capabilities are deferred to a future DPOW revision:

- **Digital slide management / archival** - a DAWM-initiated request to the IMA to remove or archive a specific stored WSI (e.g., superseding an insufficient scan, removing a faulty image, or offloading to cold storage). This was drafted as a transaction for Rev 0.1 but removed because its conveyance is unsettled: whether to reuse `OML^O21` or define a dedicated message needs further analysis.
- **Broader ILM** - PAWM-initiated image removal, image rehydration, and automated lifecycle orchestration.

> **Action Point:** Decide whether DPOW should define a DAWM-initiated digital slide management / archival transaction and, if so, how to convey it (reuse `OML^O21` or a dedicated management transaction). Address PAWM-initiated removal and rehydration. Coordinate with the PaLM TC and the HL7 Order Management WG.

**Issue 9 - OUL^R22 for Result-Carrying Image Notifications**

`OML^O21` is mandated for [LAB-104] in the Public Comment release because LIS providers prefer it, for consistency with the other DPOW transactions. From a standards standpoint, however, `OUL^R22` may make more sense when additional result content needs to be conveyed alongside the image availability notification [LAB-104] (e.g., slide image thumbnail, QC status, AI analysis result), as it is the natural fit for unsolicited observations. Whether `OUL^R22` should be permitted as an alternative message type in [LAB-104] will be reviewed at Trial Implementation based on Connectathon experience.

> **Action Point:** Evaluate `OUL^R22` as an optional message type in [LAB-104] at Trial Implementation. Define which result types (thumbnail, QC, AI result) would require it.

**Issue 10 - ORC-25 Case Status Value Set**

The ORC-25 case status value set defined in the Case Update [LAB-101] transaction is a working draft based on the workflow milestones discussed at ECDP 2026 (16/06/2026) and requires broader community consensus before adoption. It replaces an earlier draft that listed report statuses (draft, preliminary, for transcription, final, ended). It is published as the DPOW Case Status FHIR CodeSystem and ValueSet (`dpow-case-status`), but still requires review and formal adoption by the PaLM TC, and registration of an OID for the code system, before Trial Implementation. The points to settle are:

- **Coding system** - which identifier ORC-25.3 carries once the code system is registered; `99DPOW` is a provisional local value.
- **Report status** - whether DPOW needs to convey the status of the report (e.g., preliminary or final) and, if so, whether OBR-25 (Result Status, HL7 Table 0123) is suitable.
- **Reopened cases** - how a case that is reopened or amended after verification is represented.

> **Action Point:** Present the DPOW Case Status value set at the next PaLM TC meeting for review and formal adoption, and register an OID for the DPOW Case Status code system (replacing the informal `99DPOW` local code system).

**Issue 11 - Coding of Staining and Unstained Slides (alignment with DPIA and DICOM CP 2082)**

DPOW states explicitly that a slide is unstained by sending the stain OBX with `418731009` (No stain applied) in OBX-5 (Volume 2 Appendix A.10.1). This code is a SNOMED CT situation concept that refers to the staining method, whereas DPOW and DPIA Rev 1.5 otherwise code stains by substance, and DPIA maps OBX-5 to the DICOM content item "Using substance". DPIA defines no code for an unstained slide.

DICOM CP 2082 (draft, not yet part of the DICOM Standard) proposes a "Staining" content item that describes a stain by its method or technique instead of its substances. The candidate direction is to use the same method-based code in HL7 and DICOM for every slide:

H&E slide:

```
HL7:   OBX|3|CE|8026-7^Stain method^LN||104210008^Hematoxylin and eosin stain method^SCT||||||O
DICOM: Processing type (111701, DCM) = (703857004, SCT, "Staining")
       Staining (703857004, SCT) = (104210008, SCT, "Hematoxylin and eosin stain method")
```

Unstained slide:

```
HL7:   OBX|3|CE|8026-7^Stain method^LN||418731009^No stain applied^SCT||||||O
DICOM: Processing type (111701, DCM) = (703857004, SCT, "Staining")
       Staining (703857004, SCT) = (418731009, SCT, "No stain applied")
```

This needs further discussion and is likely to be aligned with CP 2082. Until it is resolved, the rules in Volume 2 Appendix A.10.1 apply: stains are coded by substance, and unstained slides by `418731009`. The points to settle are:

- **DICOM** - whether and when CP 2082 is adopted, its final codes, and whether `418731009` is added to the staining protocol context group (CID 8130).
- **DPIA** - whether stain values change from substances to methods, and OBX-5 is mapped to "Staining" instead of "Using substance".
- **Code choice** - whether `418731009` is preferred over the more general `262001002` (None used).
- **Existing practice** - how LIS products represent unstained slides today, e.g., as a "no stain" entry in the list of stains.

> **Action Point:** Discuss method-based stain coding with the DPIA authors and DICOM, follow the progress of CP 2082, and update Volume 2 Appendix A.10.1 together with DPIA once the approach is agreed.

**Issue 12 - Message Structure and Order Control Codes**

The static definitions in Volume 2 Appendix A were checked against HL7 v2.5.1, and the examples in Appendix B are based on them. They are the working assumption of this revision and are open for discussion. The points to confirm are:

- **Message structure** - the segments and segment groups used for each transaction, the content of the `ORL^O22` acknowledgements (MSA, ERR, and ORC), and the pre-adoptions listed in Closed Issue 3.
- **Order control code for updates** - DPOW uses ORC-1 = `XO` (Change order/service request, HL7 Table 0119) for updates that do not change a status: changes to a registered physical asset in [LAB-100], and changes to other case-level data, e.g., comments, in [LAB-101]. In HL7, `XO` is intended to be sent by the placer of an order, and `XX` (Order/service changed, unsolicited) by its filler. DPOW does not assign these roles to its actors, and [LAB-101] can be sent by either the PAWM or the DAWM, so `XO` is currently used in both directions.
- **Expected scans of unstained slides** - whether SAC-48 = `WSI` (slide expected to be scanned) is sent for an unstained slide that will be scanned only once it has been stained. Such a slide may never be stained, and the DAWM would then keep waiting for an image until the PAWM cancels the slide (see [LAB-104]). The current assumption is that `WSI` is sent whenever the slide is expected to be scanned, whether or not it has been stained. The meaning "expected to be scanned" is specific to DPOW: HL7 v2.9 defines SAC-48 as the material of the container, or as a virtual container for a digitised specimen, and DPIA maps it to the material of the slide, e.g., glass.

> **Action Point:** Before Trial Implementation, confirm the message structure and segment usage with the PaLM TC HL7 working group, and confirm with the PaLM TC and the HL7 Order Management WG whether `XO` can be used regardless of the sender, or whether `XX` is needed for some updates. Agree when SAC-48 = `WSI` is sent for unstained slides, and confirm its meaning.

### Closed Issues

**Issue 1 - Image Notification Message Type**

For the Image Availability Notification transaction [LAB-104], `OML^O21` is the selected message type for the Public Comment release. `OUL^R22` has been deferred to Open Issue 9 for consideration at Trial Implementation.

**Issue 2 - LAB-V: Additional Order Response Transaction**

LAB-V is not required as a separate transaction. [LAB-103] (Accept Work Order) conveys the PAWM's acceptance and fulfilment of a work order in a single message (ORC-5 = `CM`, SPM-2.2 populated with the filler-assigned identifier). A work order the PAWM cannot fulfil is rejected in the `ORL^O22` acknowledgement to the [LAB-102] request (ORC-1 = `UA`), so no separate response transaction is needed.

**Issue 3 - HL7 Version**

This profile targets HL7 v2.5.1. Pre-adoptions from later versions used in this profile are:

- `SAC-48` (Container Material, v2.9) - pre-adopted to support the `WSI` value.
- `PRT` (Participation, v2.7+) - pre-adopted for pathologist identification; applications that do not support it use `OBR-32` for the reading pathologist.
- `SPM-30` (Accession ID, v2.7) - pre-adopted to carry the case accession number at specimen level, as in DPIA (see Closed Issue 7).
- `ORC-38` (Filler Order Group Number, v2.9) - pre-adopted to carry the case accession number for alignment with DPIA (see Closed Issue 7).
- The data type `OG` (Observation Grouper) of `OBX-4` (v2.8.2) - pre-adopted to group the stain segments, as in DPIA. HL7 v2.5.1 uses `ST`.
- `NTE` following `SAC` (v2.9) - pre-adopted to carry container-level comments, as in DPIA. HL7 v2.5.1 allows `NTE` after `OBR`, but not after `SAC`.

**Issue 4 - Unstained Slide Handling**

A slide keeps its identifier (SPM-2.1) and its parent (SPM-3.1) when it is stained. The PAWM reports the staining as an update of the registered slide [LAB-100], and the DAWM updates the existing entry. [LAB-100] covers only the registration and update of slides. A new slide, or the staining of an existing slide, is ordered with Place Work Order [LAB-102]. How the unstained state itself is coded is covered by Open Issue 11.

**Issue 7 - Accession Number Field: SPM-30 and ORC-38**

DPOW retains SPM-30 (Accession ID) as a carrier of the case accession number and, for alignment with the DPIA profile (which uses ORC-38, Filler Order Group Number, per DPIA Closed Issue 14B), additionally populates ORC-38 with the same accession value. Both fields are carried; no existing field is removed. SPM-30 and ORC-38 are pre-adoptions from HL7 v2.7 and v2.9, respectively (see Closed Issue 3).

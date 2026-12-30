The Digital Pathology Ordering & Workflow (DPOW) Profile provides specifications for integrating the Physical Asset Workflow Manager (PAWM), the Digital Asset Workflow Manager (DAWM), and the Image Manager / Image Archive (IMA) in support of the end-to-end digital pathology ordering and workflow process.

DPOW addresses the data flows required to:

- Register physical assets (specimens, blocks, slides) from the PAWM to the DAWM
- Synchronise case-level updates (status and other case-level data) between PAWM and DAWM
- Place and accept work orders for additional work on physical assets
- Notify relevant actors of digital image availability

DPOW represents an intermediate layer in the full clinical digital pathology workflow. The upstream image acquisition workflow is covered by the IHE PaLM DPIA profile. Diagnostic reporting and result distribution are covered by other profiles (e.g., APSR). Together, these profiles constitute the full integration requirements for a clinical digital pathology deployment.

<a name="actors-and-transactions"> </a>

## 1:XX.1 DPOW Actors, Transactions, and Content Modules

This section defines the actors, transactions, and content modules in this profile. General definitions of actors are given in the Technical Frameworks General Introduction [Appendix A](https://profiles.ihe.net/GeneralIntro/ch-A.html). IHE Transactions can be found in the Technical Frameworks General Introduction [Appendix B](https://profiles.ihe.net/GeneralIntro/ch-B.html).

The figure below shows the actors directly involved in the DPOW Profile and the relevant transactions between them.

```mermaid
%%{init: {"theme":"base","themeVariables":{"primaryColor":"#e6e6e6","primaryBorderColor":"#666666","primaryTextColor":"#1a1a1a","lineColor":"#555555","textColor":"#1a1a1a","mainBkg":"#e6e6e6","nodeBorder":"#666666","clusterBkg":"#f5f5f5","clusterBorder":"#999999","actorBkg":"#e6e6e6","actorBorder":"#666666","actorTextColor":"#1a1a1a","actorLineColor":"#888888","signalColor":"#333333","signalTextColor":"#1a1a1a","noteBkgColor":"#dcdcdc","noteTextColor":"#1a1a1a","noteBorderColor":"#999999","labelBoxBkgColor":"#dcdcdc","labelBoxBorderColor":"#999999","labelTextColor":"#1a1a1a","edgeLabelBackground":"#f5f5f5","sequenceNumberColor":"#1a1a1a"}}}%%
graph LR
  PAWM["Physical Asset Workflow Manager\n(PAWM)"]
  IMA["Image Manager /\nImage Archive\n(IMA)"]
  DAWM["Digital Asset Workflow Manager\n(DAWM)"]

  PAWM -->|"[LAB-100] Physical Asset Registration"| DAWM
  PAWM -->|"[LAB-101] Case Update"| DAWM
  DAWM -->|"[LAB-101] Case Update"| PAWM
  DAWM -->|"[LAB-102] Place Work Order"| PAWM
  PAWM -->|"[LAB-103] Accept Work Order"| DAWM
  IMA -->|"[LAB-104] Image Availability Notification"| PAWM
  IMA -->|"[LAB-104] Image Availability Notification"| DAWM

  style PAWM fill:#e6e6e6,stroke:#666666,color:#1a1a1a
  style IMA fill:#cccccc,stroke:#666666,color:#1a1a1a
  style DAWM fill:#d9d9d9,stroke:#666666,color:#1a1a1a
```

**Figure 1:XX.1-1: DPOW Actor Diagram**

Table 1:XX.1-1 lists the transactions for each actor directly involved in the DPOW Profile. To claim compliance with this profile, an actor shall support all required transactions (labelled "R") and may support the optional transactions (labelled "O").

<p id="tXX.1-1" class="tableTitle"><strong>Table 1:XX.1-1: DPOW Profile - Actors and Transactions</strong></p>

| Actor | Transaction | Optionality | Reference |
|---|---|---|---|
| Physical Asset Workflow Manager (PAWM) | Physical Asset Registration [LAB-100] | R | PaLM TF-2: 3.LAB-100 |
| | Case Update [LAB-101] | R | PaLM TF-2: 3.LAB-101 |
| | Place Work Order [LAB-102] | O (Note 1) | PaLM TF-2: 3.LAB-102 |
| | Accept Work Order [LAB-103] | O (Note 1) | PaLM TF-2: 3.LAB-103 |
| | Image Availability Notification [LAB-104] | R | PaLM TF-2: 3.LAB-104 |
| Digital Asset Workflow Manager (DAWM) | Physical Asset Registration [LAB-100] | R | PaLM TF-2: 3.LAB-100 |
| | Case Update [LAB-101] | R | PaLM TF-2: 3.LAB-101 |
| | Place Work Order [LAB-102] | O (Note 1) | PaLM TF-2: 3.LAB-102 |
| | Accept Work Order [LAB-103] | O (Note 1) | PaLM TF-2: 3.LAB-103 |
| | Image Availability Notification [LAB-104] | R | PaLM TF-2: 3.LAB-104 |
| Image Manager / Image Archive (IMA) | Image Availability Notification [LAB-104] | R | PaLM TF-2: 3.LAB-104 |
{: .grid}

Note 1: *Place Work Order [LAB-102] and Accept Work Order [LAB-103] are optional as a group (the Additional Work Order Option). If an actor implements either transaction, it SHALL implement both. See Section 1:XX.2.*

Note 2: *For [LAB-100], slide registration is the minimum required. Specimen registration and block registration are optional and governed by the Specimen Registration Option and the Block Registration Option respectively. See Section 1:XX.2.*

### 1:XX.1.1 Actors

The actors in this profile are described in more detail in the sections below.

<a name="pawm"> </a>

#### 1:XX.1.1.1 Physical Asset Workflow Manager (PAWM)

The PAWM assumes the following interoperability responsibilities in the context of the DPOW workflow:

- Identifies and registers physical assets (specimens, blocks, slides) and broadcasts their availability to the DAWM via [LAB-100].
- Sends and receives case-level updates via [LAB-101].
- Receives and fulfils work orders (e.g., recuts, IHC, panels) placed by the DAWM via [LAB-102] / [LAB-103].
- Receives Image Availability Notification [LAB-104] from the IMA.

This actor is frequently associated to a Laboratory Information System (LIS).

<a name="dawm"> </a>

#### 1:XX.1.1.2 Digital Asset Workflow Manager (DAWM)

The DAWM assumes the following interoperability responsibilities:

- Receives specimen, block, and slide registration messages from the PAWM via [LAB-100] and uses this information to maintain a current view of the physical pathology workflow.
- Sends and receives case-level updates via [LAB-101].
- Places work orders to the PAWM for work on physical assets via [LAB-102] (e.g., ordering recuts, additional stains, or new blocks).
- Receives Image Availability Notification [LAB-104] from the IMA.
- Coordinates the digital pathology workflow, enabling pathologist assignment, case status tracking, and workload management.

This actor is realised by a digital pathology workflow orchestrator, usually a LIS or a PACS.

<a name="ima"> </a>

#### 1:XX.1.1.3 Image Manager / Image Archive (IMA)

The IMA stores digital pathology images and notifies the PAWM and DAWM of image availability and status changes. In DPIA, this actor receives images through Slide Images Stored [LAB-83] and, optionally, the list of images through Completion Document Stored [LAB-85]. Refer to the IHE PaLM DPIA profile for the full definition of this actor's responsibilities in the image acquisition workflow. In the context of DPOW, the IMA:

- Sends Image Availability Notification [LAB-104] to the PAWM and DAWM when a new whole slide image becomes available.
- Sends Image Availability Notification [LAB-104] to report de-association when a physical asset no longer has an image available associated with it.

### 1:XX.1.2 Transaction Descriptions

The transactions in this profile are specified in detail in Volume 2:

- Physical Asset Registration [LAB-100] - the PAWM registers a specimen, block, or slide and broadcasts its metadata to the DAWM.
- Case Update [LAB-101] - the PAWM or DAWM synchronises case-level data (status and other case-level updates).
- Place Work Order [LAB-102] - the DAWM orders additional work on a physical asset.
- Accept Work Order [LAB-103] - the PAWM notifies the DAWM that a work order has been accepted and fulfilled.
- Image Availability Notification [LAB-104] - the IMA notifies availability or de-association of a WSI.

<a name="actor-options"> </a>

## 1:XX.2 DPOW Actor Options

Options that may be selected for each actor in this profile are listed in Table 1:XX.2-1. Dependencies between options, when applicable, are specified in notes. Each option is assigned a Profile Option Identifier; Volume 2 uses this identifier to specify how the option is realised in the transactions (see the Volume 2 Appendices, Appendix A.1).

<p id="tXX.2-1" class="tableTitle"><strong>Table 1:XX.2-1: DPOW - Actors and Options</strong></p>

| Actor | Option Name | Transactions | Reference | Profile Option Identifier |
|---|---|---|---|---|
| Physical Asset Workflow Manager (PAWM) | Specimen Registration Option | [LAB-100] | Section 1:XX.2.1 | `DPOW-SPECIMEN` |
| | Block Registration Option | [LAB-100] | Section 1:XX.2.2 | `DPOW-BLOCK` |
| | Additional Work Order Option | [LAB-102] + [LAB-103] | Section 1:XX.2.3 | `DPOW-WORDER` |
| Digital Asset Workflow Manager (DAWM) | Specimen Registration Option | [LAB-100] | Section 1:XX.2.1 | `DPOW-SPECIMEN` |
| | Block Registration Option | [LAB-100] | Section 1:XX.2.2 | `DPOW-BLOCK` |
| | Additional Work Order Option | [LAB-102] + [LAB-103] | Section 1:XX.2.3 | `DPOW-WORDER` |
{: .grid}

Slide registration via [LAB-100] is the minimum required for both PAWM and DAWM and requires no option. It covers the most common interoperability scenario - slide-level registration for digital pathology workflows. Specimen registration and block registration are optional (Sections 1:XX.2.1 and 1:XX.2.2).

Both actors (PAWM and DAWM) SHALL declare the same set of [LAB-100] options to ensure that every asset type registered by the PAWM can be received and processed by the DAWM.

### 1:XX.2.1 Specimen Registration Option

The Specimen Registration Option (`DPOW-SPECIMEN`) adds support for specimen registration. Laboratories that perform accessioning-level integration with the DAWM should implement this option.

### 1:XX.2.2 Block Registration Option

The Block Registration Option (`DPOW-BLOCK`) adds support for block registration. Laboratories that expose grossing workflow data to the DAWM should implement this option.

### 1:XX.2.3 Additional Work Order Option

The Additional Work Order Option (`DPOW-WORDER`) covers Place Work Order [LAB-102] and Accept Work Order [LAB-103] as an interdependent group. An actor claiming the Additional Work Order Option SHALL implement both transactions. Neither is meaningful without the other.

<a name="required-groupings"> </a>

## 1:XX.3 DPOW Required Actor Groupings

An actor from this profile SHALL implement all of the required transactions in this profile. Table 1:XX.3-1 lists the actors that it may be grouped with. When an actor is grouped, the requirements of the grouped actor (Column 2) also apply.

<p id="tXX.3-1" class="tableTitle"><strong>Table 1:XX.3-1: DPOW - Required Actor Groupings</strong></p>

| DPOW Actor | Actor(s) may be grouped with | Reference |
|---|---|---|
| Physical Asset Workflow Manager (PAWM) | IHE PaLM DPIA / Acquisition Manager | IHE PaLM DPIA |
| Image Manager / Image Archive (IMA) | IHE PaLM DPIA / Image Manager / Image Archive | IHE PaLM DPIA |
| All DPOW actors | IHE ITI CT / Time Client | [ITI TF-1: 7.1](https://profiles.ihe.net/ITI/TF/Volume1/ch-7.html) |
{: .grid}

All actors in DPOW SHOULD be grouped with the Consistent Time (CT) Profile - Time Client Actor to ensure consistent timestamps across audit logs and messages.

<a name="overview"> </a>

## 1:XX.4 DPOW Overview

### 1:XX.4.1 Concepts

DPOW relies on the hierarchical physical asset model established in the Proposed DICOM Pathology Data Model of the IHE PaLM DPIA profile:

```mermaid
%%{init: {"theme":"base","themeVariables":{"primaryColor":"#e6e6e6","primaryBorderColor":"#666666","primaryTextColor":"#1a1a1a","lineColor":"#555555","textColor":"#1a1a1a","mainBkg":"#e6e6e6","nodeBorder":"#666666","clusterBkg":"#f5f5f5","clusterBorder":"#999999","actorBkg":"#e6e6e6","actorBorder":"#666666","actorTextColor":"#1a1a1a","actorLineColor":"#888888","signalColor":"#333333","signalTextColor":"#1a1a1a","noteBkgColor":"#dcdcdc","noteTextColor":"#1a1a1a","noteBorderColor":"#999999","labelBoxBkgColor":"#dcdcdc","labelBoxBorderColor":"#999999","labelTextColor":"#1a1a1a","edgeLabelBackground":"#f5f5f5","sequenceNumberColor":"#1a1a1a"}}}%%
graph TD
  P["Patient"]
  C["Case"]
  S["Specimen\n-> registered via [LAB-100]\n(Specimen Registration Option)"]
  B["Block\n-> registered via [LAB-100]\n(Block Registration Option)"]
  G["Glass Slide\n-> registered via [LAB-100]"]
  D["Digital Image\n-> notified via [LAB-104]"]

  P --> C --> S --> B --> G --> D

  style P fill:#f0f0f0,stroke:#b0b0b0,color:#1a1a1a
  style C fill:#ececec,stroke:#777777,color:#1a1a1a
  style S fill:#e6e6e6,stroke:#666666,color:#1a1a1a
  style B fill:#dedede,stroke:#666666,color:#1a1a1a
  style G fill:#d9d9d9,stroke:#666666,color:#1a1a1a
  style D fill:#cccccc,stroke:#666666,color:#1a1a1a
```

**Figure 1:XX.4.1-1: DPOW Physical Asset Hierarchy**

Each level in this hierarchy is registered and broadcast by the PAWM as physical assets are created in the laboratory. The DAWM receives these registrations and builds a case-level view for workflow coordination.

The DAWM may request additional work at any level of the hierarchy using [LAB-102], and the PAWM responds with the result using [LAB-103]. Image availability at the bottom of the hierarchy is notified by the IMA using [LAB-104]. Case-level status is synchronised between PAWM and DAWM at any point during the workflow using [LAB-101].

### 1:XX.4.2 Use Cases

Use cases are informative, not normative; "SHALL" language is not used in this section.

#### 1:XX.4.2.1 Use Case #1: Specimen Registration (Accessioning)

##### Use Case Description

Upon receipt of a surgical specimen, the PAWM registers the specimen and broadcasts its availability to the DAWM. This allows the DAWM to create a placeholder for the case and begin tracking the physical asset through the pathology workflow.

- **Actors:** PAWM (source), DAWM (destination)
- **Transaction:** Physical Asset Registration [LAB-100]
- **Option:** Specimen Registration Option (`DPOW-SPECIMEN`)

**Key parameters:**

- Case accession number (unique per organisation; aligned with DPIA)
- Specimen ID (unique per case)
- Specimen source site (ideally coded in SNOMED CT), e.g., breast structure
- Specimen type, e.g., tissue
- Fixative, e.g., formalin

##### Process Flow

```mermaid
%%{init: {"theme":"base","themeVariables":{"primaryColor":"#e6e6e6","primaryBorderColor":"#666666","primaryTextColor":"#1a1a1a","lineColor":"#555555","textColor":"#1a1a1a","mainBkg":"#e6e6e6","nodeBorder":"#666666","clusterBkg":"#f5f5f5","clusterBorder":"#999999","actorBkg":"#e6e6e6","actorBorder":"#666666","actorTextColor":"#1a1a1a","actorLineColor":"#888888","signalColor":"#333333","signalTextColor":"#1a1a1a","noteBkgColor":"#dcdcdc","noteTextColor":"#1a1a1a","noteBorderColor":"#999999","labelBoxBkgColor":"#dcdcdc","labelBoxBorderColor":"#999999","labelTextColor":"#1a1a1a","edgeLabelBackground":"#f5f5f5","sequenceNumberColor":"#1a1a1a"}}}%%
sequenceDiagram
  participant PAWM as PAWM
  participant DAWM as DAWM

  PAWM->>DAWM: [LAB-100] Specimen registered
  Note over DAWM: Case placeholder created
```

#### 1:XX.4.2.2 Use Case #2: Block Creation During Grossing

##### Use Case Description

During the grossing process, a histotechnologist creates tissue blocks from the received specimen. Each block is registered by the PAWM and broadcast to the DAWM, updating the case view with the new physical assets.

- **Actors:** PAWM (source), DAWM (destination)
- **Transaction:** Physical Asset Registration [LAB-100]
- **Option:** Block Registration Option (`DPOW-BLOCK`)

**Key parameters:**

- Block ID (unique per case)
- Parent specimen ID
- Laterality (ideally coded in SNOMED CT)
- Embedding medium, e.g., paraffin wax

##### Process Flow

```mermaid
%%{init: {"theme":"base","themeVariables":{"primaryColor":"#e6e6e6","primaryBorderColor":"#666666","primaryTextColor":"#1a1a1a","lineColor":"#555555","textColor":"#1a1a1a","mainBkg":"#e6e6e6","nodeBorder":"#666666","clusterBkg":"#f5f5f5","clusterBorder":"#999999","actorBkg":"#e6e6e6","actorBorder":"#666666","actorTextColor":"#1a1a1a","actorLineColor":"#888888","signalColor":"#333333","signalTextColor":"#1a1a1a","noteBkgColor":"#dcdcdc","noteTextColor":"#1a1a1a","noteBorderColor":"#999999","labelBoxBkgColor":"#dcdcdc","labelBoxBorderColor":"#999999","labelTextColor":"#1a1a1a","edgeLabelBackground":"#f5f5f5","sequenceNumberColor":"#1a1a1a"}}}%%
sequenceDiagram
  participant PAWM as PAWM
  participant DAWM as DAWM

  loop For each block created during grossing
    PAWM->>DAWM: [LAB-100] Block registered
    Note over DAWM: Case view updated with new block
  end
```

#### 1:XX.4.2.3 Use Case #3: Slide Creation and Registration

##### Use Case Description

Glass slides are created from blocks or, e.g., in cytology, directly from the specimen. Each slide (stained or unstained) is registered by the PAWM and broadcast to the DAWM. An unstained slide is often prepared in advance, for efficiency. It is registered as a placeholder and may be stained later, e.g., when the pathologist orders a stain.

- **Actors:** PAWM (source), DAWM (destination)
- **Transaction:** Physical Asset Registration [LAB-100]
- **Option:** none - slide registration is required for both PAWM and DAWM

**Key parameters:**

- Slide ID (unique per case)
- Parent block ID, or parent specimen ID if the slide is made without a block
- Stain information, e.g., haematoxylin and eosin (H&E)
- Container type (glass slide)
- Whether the slide is expected to be scanned

##### Process Flow

```mermaid
%%{init: {"theme":"base","themeVariables":{"primaryColor":"#e6e6e6","primaryBorderColor":"#666666","primaryTextColor":"#1a1a1a","lineColor":"#555555","textColor":"#1a1a1a","mainBkg":"#e6e6e6","nodeBorder":"#666666","clusterBkg":"#f5f5f5","clusterBorder":"#999999","actorBkg":"#e6e6e6","actorBorder":"#666666","actorTextColor":"#1a1a1a","actorLineColor":"#888888","signalColor":"#333333","signalTextColor":"#1a1a1a","noteBkgColor":"#dcdcdc","noteTextColor":"#1a1a1a","noteBorderColor":"#999999","labelBoxBkgColor":"#dcdcdc","labelBoxBorderColor":"#999999","labelTextColor":"#1a1a1a","edgeLabelBackground":"#f5f5f5","sequenceNumberColor":"#1a1a1a"}}}%%
sequenceDiagram
  participant PAWM as PAWM
  participant DAWM as DAWM

  PAWM->>DAWM: [LAB-100] Slide registered - unstained
  Note over DAWM: Placeholder created<br/>(slide not yet stained)

  Note over PAWM: Slide is stained later

  PAWM->>DAWM: [LAB-100] Slide updated - stained
  Note over DAWM: Placeholder updated<br/>with stain metadata
```

#### 1:XX.4.2.4 Use Case #4: Case Update

##### Use Case Description

At key points in the case lifecycle, either the PAWM or DAWM sends a case-level update to the other actor to keep the case synchronised. An update may carry any case-level data; workflow milestones are the most common example. Laboratory milestones (grossing complete, pre-analytical complete) are sent by the PAWM. Diagnostic milestones (pathologist assigned, reading in progress, case verified) are sent by the DAWM.

- **Actors:** PAWM or DAWM (source), the other actor (destination)
- **Transaction:** Case Update [LAB-101]

**Key parameters:**

- Case status: high-level case state (in progress until the case is verified, then completed)
- Case milestone: the workflow step the case has reached (grossing complete, pre-analytical complete, pathologist assigned, reading in progress, case verified); see the codes and their meanings in 3.LAB-101
- Assigned pathologist and comments, where relevant

##### Process Flow

```mermaid
%%{init: {"theme":"base","themeVariables":{"primaryColor":"#e6e6e6","primaryBorderColor":"#666666","primaryTextColor":"#1a1a1a","lineColor":"#555555","textColor":"#1a1a1a","mainBkg":"#e6e6e6","nodeBorder":"#666666","clusterBkg":"#f5f5f5","clusterBorder":"#999999","actorBkg":"#e6e6e6","actorBorder":"#666666","actorTextColor":"#1a1a1a","actorLineColor":"#888888","signalColor":"#333333","signalTextColor":"#1a1a1a","noteBkgColor":"#dcdcdc","noteTextColor":"#1a1a1a","noteBorderColor":"#999999","labelBoxBkgColor":"#dcdcdc","labelBoxBorderColor":"#999999","labelTextColor":"#1a1a1a","edgeLabelBackground":"#f5f5f5","sequenceNumberColor":"#1a1a1a"}}}%%
sequenceDiagram
  participant PAWM as PAWM
  participant DAWM as DAWM

  PAWM->>DAWM: [LAB-101] Case registered

  PAWM->>DAWM: [LAB-101] Examination started

  Note over PAWM: All blocks created

  PAWM->>DAWM: [LAB-101] Grossing complete

  Note over PAWM: All slides ready for scanning

  PAWM->>DAWM: [LAB-101] Pre-analytical complete

  DAWM->>PAWM: [LAB-101] Pathologist assigned

  DAWM->>PAWM: [LAB-101] Reading in progress

  Note over DAWM: Case signed out by pathologist

  DAWM->>PAWM: [LAB-101] Case verified
```

#### 1:XX.4.2.5 Use Case #5: Work Order (e.g., IHC, FISH, Recut)

##### Use Case Description

A pathologist or histotechnologist, via the DAWM, requests additional work on a physical asset - such as immunohistochemistry (IHC), FISH, or a recut of an existing block. The DAWM places the order to the PAWM, which fulfils it and responds.

- **Actors:** DAWM (places the work order), PAWM (fulfils the work order)
- **Transactions:** Place Work Order [LAB-102] (DAWM->PAWM), Accept Work Order [LAB-103] (PAWM->DAWM)
- **Option:** Additional Work Order Option (`DPOW-WORDER`)

**Key parameters:**

- Parent asset (e.g., block) on which the additional work is requested
- Requested technique (e.g., IHC, FISH, recut)
- Requested stain, if the order is for a slide (e.g., Ki-67)
- Provisional identifier assigned by the DAWM to the asset expected to result from the order or, for work on an existing slide, the identifier of that slide
- On fulfilment: the definitive identifier assigned by the PAWM to the new asset, returned together with the DAWM's provisional identifier so that the DAWM can correlate the two
- On fulfilment: the preparation of the new asset or existing slide (fixation, embedding, and staining), as in a registration

Each new slide is ordered with its own work order. A panel on several slides is therefore placed as several work orders.

A work order can also request work on an existing slide, e.g., to stain a slide that was registered unstained. The slide keeps its identifier, and the PAWM reports the staining as an update of the registered slide.

[LAB-103] is sent once, when the PAWM has accepted and fulfilled the order. If the PAWM cannot accept or fulfil the order (e.g., insufficient material), it rejects the order in its response to [LAB-102], and no [LAB-103] is sent.

##### Process Flow

```mermaid
%%{init: {"theme":"base","themeVariables":{"primaryColor":"#e6e6e6","primaryBorderColor":"#666666","primaryTextColor":"#1a1a1a","lineColor":"#555555","textColor":"#1a1a1a","mainBkg":"#e6e6e6","nodeBorder":"#666666","clusterBkg":"#f5f5f5","clusterBorder":"#999999","actorBkg":"#e6e6e6","actorBorder":"#666666","actorTextColor":"#1a1a1a","actorLineColor":"#888888","signalColor":"#333333","signalTextColor":"#1a1a1a","noteBkgColor":"#dcdcdc","noteTextColor":"#1a1a1a","noteBorderColor":"#999999","labelBoxBkgColor":"#dcdcdc","labelBoxBorderColor":"#999999","labelTextColor":"#1a1a1a","edgeLabelBackground":"#f5f5f5","sequenceNumberColor":"#1a1a1a"}}}%%
sequenceDiagram
  participant DAWM as DAWM
  participant PAWM as PAWM

  DAWM->>PAWM: [LAB-102] Place Work Order<br/>(e.g., IHC Ki-67 on Block A1)
  PAWM-->>DAWM: Work order accepted or rejected

  Note over PAWM: PAWM accepts and fulfils the order<br/>(technician cuts slide, applies stain)

  PAWM->>DAWM: [LAB-103] Work order accepted and fulfilled

  Note over PAWM: New slide created -> LAB-100 follows
  PAWM->>DAWM: [LAB-100] New slide registered
```

#### 1:XX.4.2.6 Use Case #6: Image Availability Notification

##### Use Case Description

When a whole slide image becomes available in the IMA, after it has been stored with Slide Images Stored [LAB-83] as defined in DPIA, the IMA notifies the PAWM and DAWM. This enables the DAWM to update the case view and trigger further workflow steps. Once the PAWM has reported that the pre-analytical phase is complete [LAB-101], so that no further slides are expected, the DAWM can use these notifications to determine when all expected images of the case are available.
When the DPIA Acquisition Complete Option is used, the IMA also receives a Completion Document Stored [LAB-85] message that lists the complete set of images for one scan of a slide. The IMA can use this list to check that all images have been stored before it sends [LAB-104]. Receipt of [LAB-85] alone does not mean that the images are available.

- **Actors:** IMA (source), PAWM and DAWM (destinations)
- **Transaction:** Image Availability Notification [LAB-104]

**Key parameters:**

- Accession number of the case
- Slide ID (as registered via [LAB-100])
- Scan date/time
- Image state: available

##### Process Flow

```mermaid
%%{init: {"theme":"base","themeVariables":{"primaryColor":"#e6e6e6","primaryBorderColor":"#666666","primaryTextColor":"#1a1a1a","lineColor":"#555555","textColor":"#1a1a1a","mainBkg":"#e6e6e6","nodeBorder":"#666666","clusterBkg":"#f5f5f5","clusterBorder":"#999999","actorBkg":"#e6e6e6","actorBorder":"#666666","actorTextColor":"#1a1a1a","actorLineColor":"#888888","signalColor":"#333333","signalTextColor":"#1a1a1a","noteBkgColor":"#dcdcdc","noteTextColor":"#1a1a1a","noteBorderColor":"#999999","labelBoxBkgColor":"#dcdcdc","labelBoxBorderColor":"#999999","labelTextColor":"#1a1a1a","edgeLabelBackground":"#f5f5f5","sequenceNumberColor":"#1a1a1a"}}}%%
sequenceDiagram
  participant IMA as IMA
  participant PAWM as PAWM
  participant DAWM as DAWM

  Note over IMA: WSI stored [LAB-83]

  IMA->>PAWM: [LAB-104] Image available
  IMA->>DAWM: [LAB-104] Image available

  Note over DAWM: Case updated - image available
```

#### 1:XX.4.2.7 Use Case #7: Image De-association / Removal Notification

##### Use Case Description

An image may need to be removed or flagged from the case view - for example, a 20x scan that is the only image of a slide is deemed insufficient and is removed pending a 40x rescan. The IMA notifies the PAWM and DAWM of the removal or de-association.

- **Actors:** IMA (source), PAWM and DAWM (destinations)
- **Transaction:** Image Availability Notification [LAB-104]

**Key parameters:**

- Accession number of the case
- Slide ID (as registered via [LAB-100])
- Image state: no longer available (removed or de-associated)

> **Note:** The notification is sent only when there are no more slide images associated to a physical asset.

<a name="security-considerations"> </a>

## 1:XX.5 DPOW Security Considerations

DPOW transactions convey Personal Health Information (PHI). Implementers SHALL consider the security and privacy environment in which DPOW is deployed. The following forms of attack, at minimum, should be considered: eavesdropping, replay, message insertion, deletion, modification, man-in-the-middle, and denial of service. DPOW is expected to be deployed between systems within a single organisation on an internal network; the groupings below provide the baseline countermeasures.

### 1:XX.5.1 Consistent Time (CT)

All actors in DPOW SHOULD be grouped with the Consistent Time (CT) Profile - Time Client Actor to ensure a consistent system clock across all actors for audit logging and message timestamp accuracy.

### 1:XX.5.2 Audit Trail and Node Authentication (ATNA)

The IHE ITI Audit Trail and Node Authentication (ATNA) Profile SHOULD be implemented by all actors to protect node-to-node communication and produce an audit trail of PHI-related actions. Where an actor is grouped with an ATNA Secure Node or Secure Application, it SHALL record the relevant audit events for the DPOW transactions it supports.

### 1:XX.5.3 Cross-Enterprise User Assertion (XUA)

When sending information between clinical documentation and laboratory systems, it may be necessary to firmly establish the identity of the users performing each action. The Cross-Enterprise User Assertion (XUA) Profile MAY be utilised for this purpose.

> **Note:** XUA is recommended over IUA for DPOW, as DPOW is expected to be deployed between systems within the same organisation on the same internal network.

<a name="other-grouping"> </a>

## 1:XX.6 DPOW Cross-Profile Considerations

This section is informative, not normative. It is intended to put this profile in context with other profiles.

### 1:XX.6.1 DPIA - Digital Pathology Workflow - Image Acquisition

DPOW is designed to operate in conjunction with the IHE PaLM DPIA profile. DPIA covers the acquisition of digital images from physical glass slides. DPOW covers the upstream physical asset registration workflow and the downstream image availability notification [LAB-104]. Together, the two profiles cover the end-to-end digital pathology workflow.

The IMA actor in DPOW corresponds to the Image Manager / Image Archive actor in DPIA.

As of DPIA Rev 1.5 (Trial Implementation, 2026-11-19), images flow from the Acquisition Modality to the IMA via Slide Images Stored [LAB-83], with Storage Commitment [RAD-10]. The IMA then sends Image Availability Notification [LAB-104] to the PAWM and DAWM. An Image Display retrieves the images with WADO-RS Retrieve Slide Image [LAB-84].

### 1:XX.6.2 Invoke Image Display (IID)

The Invoke Image Display (IID) profile MAY be used in conjunction with DPOW to enable non-image-aware systems (such as the PAWM) to invoke display of a pathology study in the DAWM or an associated image viewer.

# CLAUDE.md

Guidance for Claude Code, and for anyone else, when editing this repository.

This repository is the source of the IHE PaLM Technical Framework Supplement **Digital Pathology Ordering & Workflow (DPOW)**. The deliverable is the website that the HL7 FHIR IG Publisher renders from the Markdown in `input/pagecontent/`. It is a specification: there is no application code, and every sentence can end up as a requirement in somebody's product. Accuracy and consistency matter more than speed.

## Goals of the profile

DPOW gives the systems of a digital pathology laboratory the data they need to drive the ordering and reading workflow. It does this with HL7 v2.5.1 messages between three actors:

| Actor | Role |
|---|---|
| Physical Asset Workflow Manager (PAWM) | Registers specimens, blocks, and slides, and fulfils work orders. Frequently a LIS. |
| Digital Asset Workflow Manager (DAWM) | Coordinates the digital workflow and places work orders. Usually a LIS or a PACS. |
| Image Manager / Image Archive (IMA) | Stores the images and reports their availability. Defined in DPIA. |

| Transaction | From -> to | Support |
|---|---|---|
| Physical Asset Registration [LAB-100] | PAWM -> DAWM | Slides required; specimens and blocks optional (`DPOW-SPECIMEN`, `DPOW-BLOCK`) |
| Case Update [LAB-101] | PAWM <-> DAWM | Required |
| Place Work Order [LAB-102] | DAWM -> PAWM | Optional, only together with [LAB-103] (`DPOW-WORDER`) |
| Accept Work Order [LAB-103] | PAWM -> DAWM | Optional, only together with [LAB-102] (`DPOW-WORDER`) |
| Image Availability Notification [LAB-104] | IMA -> PAWM and DAWM | Required |

Out of scope: order placing by the EHR, image acquisition (covered by DPIA), and diagnostic reporting and result distribution (covered by other profiles, e.g., APSR).

DPOW complements the IHE PaLM profile **Digital Pathology Workflow - Image Acquisition (DPIA)**. The guide deliberately leaves unspecified whether DPIA is required; do not add a statement either way. DPOW follows DPIA wherever they cover the same concept. A deviation is acceptable only if the guide states it and gives the reason.

## Guardrails

- **No real patient data.** Examples use fictitious patients, identifiers, and facilities only, e.g., `SMITH^MARY`, `HospA`. Never paste a real message, even a redacted one.
- **Never invent references.** Do not guess codes, HL7 table or item numbers, section numbers, SNOMED CT or LOINC concepts, OIDs, or issue numbers. Look them up in the published standard and cite version and section. If something cannot be verified, say so.
- **Do not change requirements silently.** Changing a SHALL, a usage code, a cardinality, or a fixed value is a normative change. Make it only when it was asked for, and record it in `issues.md`.
- **Do not settle open issues on your own.** They belong to the PaLM Technical Committee. A working assumption is fine if the issue describes it as one.
- **Stay vendor-neutral.** No product names, customer names, or internal references.
- **Keep the guide free of project history.** The pages describe the profile as it is. Changes between revisions belong in the Significant Changes section of `issues.md`.
- **Report checks honestly.** Do not say that the guide builds unless the IG Publisher ran and `output/qa.html` was read.
- **Do not edit** generated folders (`fsh-generated/`, `output/`, `template/`, `temp/`, `input-cache/`) or the scripts `_build.*` and `_updatePublisher.*`, which are copies of `HL7/ig-publisher-scripts`.
- **Commit and push only when asked.**

## Repository

| Path | Content |
|---|---|
| `sushi-config.yaml` | Version, page list with titles and order, and menu. A page that is not listed here is not published. |
| `input/pagecontent/index.md` | Home: scope, guide organisation, conformance conventions |
| `input/pagecontent/volume-1.md` | Volume 1: actors, options, groupings, use cases, security |
| `input/pagecontent/LAB-1NN.md` | Volume 2: one page per transaction |
| `input/pagecontent/volume-2-appendix.md` | Volume 2: Appendix A (message structures and segment tables), Appendix B (message examples) |
| `input/pagecontent/other.md` | Additions to the IHE General Introduction: actors, transactions, glossary |
| `input/pagecontent/testplan.md` | Connectathon test scenarios |
| `input/pagecontent/issues.md` | Significant changes, open issues, closed issues |
| `input/fsh/` | Terminology only: the DPOW Case Status code system and value set |

The IHE template is made for FHIR profiles, but DPOW is an HL7 v2 profile. Do not add FHIR profiles, extensions, or CapabilityStatements. Each transaction page keeps its "CapabilityStatement Resource" section, which says "Not applicable". Volumes 3 and 4 are not applicable.

## Where each fact is defined

IHE documents repeat some facts on purpose. Change the source first, then every copy. Search `input/`, `sushi-config.yaml`, `README.md`, and `publication-request.json` before and after the change.

| Fact | Source | Also in |
|---|---|---|
| Actor names | `volume-1.md` 1:XX.1.1 | `other.md` (Appendix A, glossary), `index.md`, transaction pages |
| Transaction names and numbers | `volume-1.md` Table 1:XX.1-1 | `sushi-config.yaml`, `index.md`, transaction pages, `other.md`, `testplan.md`, `issues.md` |
| Options and Profile Option Identifiers | `volume-1.md` 1:XX.2 | `volume-2-appendix.md` A.1, `LAB-100.md`, `LAB-102.md`, `LAB-103.md`, `testplan.md` |
| MSH-21 values | `volume-2-appendix.md` A.1 | transaction pages, `testplan.md`, `other.md` |
| Message structures, field usage, data types, lengths | `volume-2-appendix.md` Appendix A | not repeated |
| Content of a field in one transaction | the transaction page, with the rule in Appendix A | examples in Appendix B |
| Case milestones and their codes | `input/fsh/` | `LAB-101.md` Table 2:3.LAB-101.4.1.2-1 |
| Pre-adoptions | `issues.md` Closed Issue 3 | a note at the field in Appendix A, "Referenced Standards" on the transaction page |
| Version and revision | `sushi-config.yaml` | `publication-request.json`, `README.md`, `issues.md` |

The menu links to anchors in `volume-1.md` (`<a name="...">`). Do not rename them without updating the menu.

## Message rules

Appendix A is normative. These rules keep it coherent:

- **Base version:** HL7 v2.5.1. Every transaction is an `OML^O21` that is answered with an `ORL^O22`. Anything from a later version is a pre-adoption and must be declared as one.
- **Usage codes:** R, RE, O, C, and X, defined in `index.md`. DPOW may be stricter than HL7, never less strict (HL7 v2.5.1 Section 2.12.6): R stays R, and C may only become R. Every C needs its condition in the text.
- **Segment tables:** LEN, DT, TBL#, and ITEM# come from HL7 v2.5.1. Mark and explain every exception below the table.
- **MSH-21:** the first value is the transaction number, e.g., `LAB-101^IHE`. [LAB-100] adds the asset type, e.g., `DPOW-SLIDE^IHE`. Profile Option Identifiers are not message content.
- **Order numbers:** ORC-2/ORC-3 equal OBR-2/OBR-3 and are always valued, except in [LAB-104], where they are sent only if known to the IMA. In [LAB-102] and [LAB-103], ORC-2 is the number of the work order.
- **Accession number:** always sent in ORC-38, and also in SPM-30 when SPM is present, with the same value.
- **Asset IDs:** the asset is in SPM-2 and its parent in SPM-3.1.
- **Assigning authority:** asset IDs in SPM-2 and SPM-3.1 are always sent with the system that issued them, e.g., `B23-17890-A1-01&PAWM`.
- **Specimen preparation:** fixative, embedding medium, and stain are sent in OBX after SPM. SPM-6 is not used. An unstained slide is stated explicitly.
- **Work orders:** a rejected order is answered with `ORC-1 = UA` in the `ORL^O22`. [LAB-103] is sent only when the order has been fulfilled.
- **Availability of all images:** no message states it. The receiver derives it as described in `LAB-104.md`.

## Writing conventions

- **Language:** British English, short sentences, ASCII characters only.
- **Volume 1 is technology-neutral.** It contains no HL7 segments, fields, message types, or code values. If a detail moves to Volume 2, Volume 1 still says what it means for the workflow.
- **Conformance words:** SHALL, SHOULD, and MAY in capitals, for requirements only. Use cases and examples are informative and do not use them.
- **Headings:** start at `##`, with the IHE section number written out (`1:XX.n`, `2:3.LAB-1NN.n`). `XX` stays until IHE assigns a number. The page title comes from `sushi-config.yaml`.
- **Transaction pages** share one section structure. A new page must follow it.
- **Tables** end with a line `{: .grid}`. Footnotes are `<sup>1</sup>` in the table and "Note 1: ..." below it.
- **Figures** are Mermaid blocks. Copy the `%%{init: ...}%%` line from an existing figure and add a bold caption below.
- **References:** name other pages and sections in plain text, without links to the guide's own `.html` pages. External links are fine.
- **Issues:** new issues take the next free number. Numbers are never reused, because other pages refer to them. Each open issue states the question, the current assumption, and an Action Point.
- **Examples** follow the fictitious case in Appendix B, with the same identifiers everywhere.

## Making a change

1. Find the source of the fact in the table above, and check what DPIA and HL7 v2.5.1 say.
2. Edit the source, then the copies.
3. Record a normative change in `issues.md`. Update the examples and the test plan if they are affected.
4. Run the checks:
   - `sushi .` after a change to `sushi-config.yaml` or `input/fsh/`. Expect one CodeSystem, one ValueSet, and no profiles.
   - `./_build.sh build` (Windows: `_build.bat build`) before a merge to `main`. Aim for no errors in `output/qa.html`. Always pass a target, because the script otherwise opens a menu.
   - After a change to a message structure or an example, compare the segment order and required fields with Appendix A and HL7 v2.5.1.
5. Read the changed text once as an implementer: is it clear who sends what, when, and what the receiver does?

Commits follow Conventional Commits with the scope `ig` for the guide, e.g., `fix(ig): correct the usage of ORC-5`. Keep unrelated changes in separate commits.

## Target state

The guide is complete when:

- every provisional item has its final value: transaction numbers, the section number `XX`, and the identifier of the case status code system;
- every open issue is resolved, or explicitly deferred to a later revision;
- the PaLM Technical Committee has confirmed the message structures;
- every transaction has an example and a test scenario, and all of them agree with Appendix A;
- DPOW and DPIA describe shared concepts in the same way;
- the IG Publisher reports no errors.

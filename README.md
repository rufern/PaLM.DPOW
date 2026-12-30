# PaLM.DPOW

This GitHub repository is the source content for the **Digital Pathology Ordering &
Workflow (DPOW)** supplement by the IHE Pathology and Laboratory Medicine (PaLM)
Technical Committee. The current version is Revision 0.1, *Draft for Public Comment*.

DPOW defines how the systems of a digital pathology laboratory exchange the
registration of specimens, blocks, and slides, case updates, work orders, and image
availability notifications, so that ordering and reading stay synchronised.

- Continuous build: <https://build.fhir.org/ig/IHE/PaLM.DPOW/branches/main/index.html>
- Formal publication, once released: <https://profiles.ihe.net/PaLM/DPOW>
- Comments and issues: <https://github.com/IHE/PaLM.DPOW/issues>

## HL7 v2 content in a FHIR template

DPOW is an **HL7 v2.5.1 messaging profile**, written with the IHE
[supplement-template](https://github.com/IHE/supplement-template) for FHIR
Implementation Guides. It therefore has no FHIR profiles or CapabilityStatements.
Conformance is defined in the HL7 v2 message and segment tables of Volume 2, and
`input/fsh/` contains only terminology.

## Editing and building

The text is in `input/pagecontent/`. The pages and the menu are defined in
`sushi-config.yaml`.

- `sushi .` checks the configuration, the page list, and the terminology.
- `./_build.sh build` (Windows: `_build.bat build`) renders the full guide. Check
  `output/qa.html` for errors and broken links. Run `./_build.sh update` first to
  download the IG Publisher. The build needs Java, Ruby, and Jekyll.

For instructions, see the
[template's Getting Started page](https://github.com/IHE/supplement-template/wiki/Getting-Started).

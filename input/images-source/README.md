# Diagrams

All DPOW diagrams are inline Mermaid blocks in the pages under `input/pagecontent/`.
This folder contains no diagram files. It is reserved for the sources of diagrams that
cannot be written in Mermaid.

| Page | Diagram | Type |
|---|---|---|
| `index.md` | Ecosystem overview | graph LR |
| `volume-1.md` | Figure 1:XX.1-1: DPOW Actor Diagram | graph LR |
| `volume-1.md` | Figure 1:XX.4.1-1: DPOW Physical Asset Hierarchy | graph TD |
| `volume-1.md` | Process flows of Use Cases #1 to #6 (Use Case #7 has none) | sequenceDiagram |

To add or change a diagram, copy the `%%{init: ...}%%` line from an existing one, so that
all diagrams have the same style. For the Mermaid syntax, see the
[FHIR guidance for IG authors](https://build.fhir.org/ig/FHIR/ig-guidance/diagrams-mermaid.html).

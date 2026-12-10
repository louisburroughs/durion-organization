# durion-organization
A repository for the Ontologies of Durion Software Solutions

AI agents: start with [`CLAUDE.md`](CLAUDE.md). Domain agents, skills and the research allow-list are indexed in [`.claude/README.md`](.claude/README.md).

## Product ontology guidelines

The rules every Durion product ontology follows are in [`guidelines/product-ontology/`](guidelines/product-ontology/README.md): structure, building lifecycle, knowledge authority, practitioner research, contracts and MCP tools, quality, and domain agents, with a step-by-step guide to building one.

## Ontologies

The team ontologies live in [`ontologies/`](ontologies/). Each has domain models, RAG documents, knowledge-graph data, knowledge-catalog documents and a tool design (nothing implemented yet).

- [Management Team](ontologies/management/)
- [Business Support Team](ontologies/business-support/)
- [Technical Team](ontologies/technical/)
- [Product Team](ontologies/product-team/) (generic: how every Product Team runs)

Check the knowledge graphs with `python3 scripts/validate_graphs.py` and the generated agents with `python3 scripts/generate_agents.py --check`. Both run on every pull request ([`.github/workflows/checks.yml`](.github/workflows/checks.yml)).

## Core principles

![Durion core principles: three threads (customers, investors and team members) run through fifteen principles in five groups: keep moving; build what lasts; know what is true; decide and work together; stand behind our work and share its reward.](poster/principles-v1/durion-core-principles-v1.png)

The principles are in [`principles/principles.md`](principles/principles.md) (draft). The founder's intentions, which sharpen them, are in [`principles/founder-intentions.md`](principles/founder-intentions.md). They are for the whole enterprise and face inward. The graphic is printed at 27 × 30 in: [PDF](poster/principles-v1/durion-core-principles-v1-27x30.pdf). Its source is `poster/principles-v1/source/principles.html` (2592 × 2880 px, the poster's fonts and logo); which threads a group serves is a proposal.

## Organization & Product Ontology poster

![Durion Organization & Product Ontology poster: the product ontology's four capabilities (RAG, Knowledge Graph, Knowledge Catalog, Tools/MCP), the Management, Product, Business Support and Technical teams, and the team principles](poster/v2-vector/durion-organization-ontology-v2.png)

The poster is printed at 27 × 40 in. There are two versions.

| Version | What it is | Files |
| --- | --- | --- |
| **v2: vector (current)** | Rebuilt in the Durion Positivity design system with the official Durion emblem. All text and shapes are vector, so it prints sharply at full size. Updated in December 2026 to match the agreed domain maps: the team responsibilities, the Product Team's seven domains, and each team's role. On 6 December 2026 the company's name became Durion Software Solutions: the header now shows the shield emblem with the name set beside it, because the full logo's wordmark still reads "Support Services". On 10 December 2026 the second Product Team card became SilverGraph, with its logo, and the third became "Product Team …", standing for every other Product Team. | [Print PDF](poster/v2-vector/durion-organization-ontology-v2-27x40.pdf) · [PNG preview](poster/v2-vector/durion-organization-ontology-v2.png) · [HTML source](poster/v2-vector/source/poster.html) |
| v1: original | The first version, a single raster image placed in a PDF. Kept for reference. | [PDF](poster/v1-original/durion-organization-ontology-v1-27x40.pdf) · [PNG](poster/v1-original/durion-organization-ontology-v1.png) |

### Editing v2

`poster/v2-vector/source/poster.html` is a standalone page at 2592 × 3840 px (27 × 40 in at 96 px/in). It loads its fonts from `source/fonts/`, the shield emblem from `durion-emblem.png` (the design system's emblem, as supplied) the Positivity logo from `positivity-logo-light.png` (the light lockup from `durion-positivity-frontend/design/source/images/`, trimmed, never redrawn) and the SilverGraph logo from `silvergraph-logo.svg` (a copy of `poster/SilverGraph_Logo.svg`, shown as its emblem and wordmark side by side on a white badge, cropped, never redrawn), so it works offline. To make a new PDF, open it in Chrome and print to PDF with a 27 × 40 in custom paper size, no margins and background graphics turned on.

Fonts: Barlow Semi Condensed and Noto Sans (SIL Open Font License), and Material Symbols Rounded (Apache 2.0). The emblem and logo are Durion artwork. Place them as supplied: don't redraw, recolour or crop them. The full lockup (`durion-primary.svg`) still carries the earlier name, Durion Support Services, in its wordmark, so it is not used until new artwork with the current name is supplied.

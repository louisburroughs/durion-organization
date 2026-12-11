# Ontologies

The ontologies of Durion Software Solutions, one per team. Each team ontology has the same five layers:

| Layer | Purpose | Format |
| --- | --- | --- |
| **Domain models** | Work out what exists in an area: concepts, actors, entities and relationships | Markdown |
| **RAG documents** | Evidence that grounds AI: manuals, standards, regulations, practitioner knowledge | Source files + `manifest.yaml` |
| **Knowledge graph** | Connect meaning, capabilities and dependencies through typed relationships | Lightweight YAML graph ([format](_schemas/README.md)) |
| **Knowledge catalog** | Govern the accepted business meaning: glossary, policies, invariants, state models, Gherkin specifications | Markdown + Gherkin |
| **Tools (MCP)** | Make capabilities executable by AI | To be decided |

## Team ontologies

| Team | Folder | Graph prefix |
| --- | --- | --- |
| Management Team (reserved authority, not line management) | [`management/`](management/) | `mgmt` |
| Business Support Team (back office: Product Teams are customers) | [`business-support/`](business-support/) | `bss` |
| Technical Team (lab and talent pipeline: runs nothing in production) | [`technical/`](technical/) | `tech` |
| Product Team (generic: how every Product Team runs) | [`product-team/`](product-team/) | `pt` |

## How the layers relate

1. Evidence goes into **RAG**.
2. A **domain model** is drafted from it and discussed.
3. Once agreed, the meaning is recorded in the **knowledge catalog** (authoritative) and its concepts and relationships are added to the **knowledge graph**.
4. **Tools** expose the catalogued capabilities to AI within the permissions they define.

## Shared folders

- [`_schemas/`](_schemas/): the knowledge-graph format and its JSON Schema, generated from `scripts/models.py`.
- [`_templates/`](_templates/): starting points for a domain model and a catalog entry.

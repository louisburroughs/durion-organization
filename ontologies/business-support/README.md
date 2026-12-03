# Business Support Team ontology

**Business Support Team** (Shared Services). Knowledge-graph prefix: `bss`.

## Responsibilities

> **Scope under revision.** The table below comes from the poster. The draft [domain map](domain-models/domain-map.md) restructures it: marketing and business analytics become methods and training only (teams produce their own), finance becomes advice only (the Management Team handles finance transactions), and service management and coaching & mediation are added. The graph nodes will be updated once the domain map is agreed.

| Area | Graph node |
| --- | --- |
| Finance, accounting & operations | `bss:capability/finance-accounting-and-operations` |
| People & talent enablement | `bss:capability/people-and-talent-enablement` |
| Legal, privacy & contracts | `bss:capability/legal-privacy-and-contracts` |
| Data management & security | `bss:capability/data-management-and-security` |
| Procurement & vendor relations | `bss:capability/procurement-and-vendor-relations` |
| Marketing services & brand | `bss:capability/marketing-services-and-brand` |
| Business analytics & reporting | `bss:capability/business-analytics-and-reporting` |

## Layout

| Folder | What goes in it |
| --- | --- |
| [`domain-models/`](domain-models/) | Concepts, actors, entities and their relationships for each area |
| [`rag/`](rag/) | Source documents and evidence that ground AI answers, listed in `manifest.yaml` |
| [`knowledge-graph/`](knowledge-graph/) | `graph.yaml`: typed nodes and edges in the shared graph format |
| [`knowledge-catalog/`](knowledge-catalog/) | The accepted, versioned business meaning: glossary, policies, invariants, state models, specifications |
| [`tools/`](tools/) | MCP tool contracts (to be decided) |

See [../README.md](../README.md) for how the layers fit together.

# Management Team ontology

**Management Team** (Corporate). Knowledge-graph prefix: `mgmt`.

## Responsibilities

| Area | Graph node |
| --- | --- |
| Strategy & governance | `mgmt:capability/strategy-and-governance` |
| Investor relations | `mgmt:capability/investor-relations` |
| Portfolio & capital planning | `mgmt:capability/portfolio-and-capital-planning` |
| Enterprise risk & compliance | `mgmt:capability/enterprise-risk-and-compliance` |
| Talent & organizational health | `mgmt:capability/talent-and-organizational-health` |
| Standards & shared services | `mgmt:capability/standards-and-shared-services` |

> In certain circumstances, the Management Team will take actions to maintain each Team’s autonomy and performance.

## Layout

| Folder | What goes in it |
| --- | --- |
| [`domain-models/`](domain-models/) | Concepts, actors, entities and their relationships for each area |
| [`rag/`](rag/) | Source documents and evidence that ground AI answers, listed in `manifest.yaml` |
| [`knowledge-graph/`](knowledge-graph/) | `graph.yaml`: typed nodes and edges in the shared graph format |
| [`knowledge-catalog/`](knowledge-catalog/) | The accepted, versioned business meaning: glossary, policies, invariants, state models, specifications |
| [`tools/`](tools/) | MCP tool contracts (to be decided) |

See [../README.md](../README.md) for how the layers fit together.

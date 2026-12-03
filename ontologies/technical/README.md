# Technical Team ontology

**Technical Team** (Platform & Product Engineering). Knowledge-graph prefix: `tech`.

## Responsibilities

| Area | Graph node |
| --- | --- |
| Architecture & platform services | `tech:capability/architecture-and-platform-services` |
| AI, data & knowledge engineering | `tech:capability/ai-data-and-knowledge-engineering` |
| DevOps, CI/CD & reliability | `tech:capability/devops-ci-cd-and-reliability` |
| Tooling, automation & agents | `tech:capability/tooling-automation-and-agents` |
| Security, identity & compliance | `tech:capability/security-identity-and-compliance` |
| Reusable frameworks & standards | `tech:capability/reusable-frameworks-and-standards` |

## Practices and tooling, not execution

Decided in review: **the Technical Team owns practices and tooling, not execution. It runs nothing in production.** The teams that run products and services carry out the work using what the Technical Team provides. The table above comes from the poster; this is how it now reads.

| Area | The Technical Team owns | Carried out by |
| --- | --- | --- |
| Architecture & platform services | Architecture practices, reference architectures and the tooling that supports them | Product Teams, for their own products |
| DevOps, CI/CD & reliability | DevOps, CI/CD and reliability practices, and the pipeline and monitoring tooling | Product Teams, which build, deploy and run their own products |
| Billing | Sourcing one standard billing service (most likely a third party, to avoid PCI compliance and sales-tax handling) and the integration each product embeds | Each product runs its own billing through it; Business Support Finance collects revenue centrally |
| Security, identity & compliance | Moved to the Business Support Team ([Data Management & Security](../business-support/domain-models/domain-map.md)) | Business Support Team |

The graph node ids above stay as they are. Their labels and the security node will be updated once the Technical Team domain model is agreed.

## Layout

| Folder | What goes in it |
| --- | --- |
| [`domain-models/`](domain-models/) | Concepts, actors, entities and their relationships for each area |
| [`rag/`](rag/) | Source documents and evidence that ground AI answers, listed in `manifest.yaml` |
| [`knowledge-graph/`](knowledge-graph/) | `graph.yaml`: typed nodes and edges in the shared graph format |
| [`knowledge-catalog/`](knowledge-catalog/) | The accepted, versioned business meaning: glossary, policies, invariants, state models, specifications |
| [`tools/`](tools/) | MCP tool contracts (to be decided) |

See [../README.md](../README.md) for how the layers fit together.

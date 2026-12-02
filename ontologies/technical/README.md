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

## Layout

| Folder | What goes in it |
| --- | --- |
| [`domain-models/`](domain-models/) | Concepts, actors, entities and their relationships for each area |
| [`rag/`](rag/) | Source documents and evidence that ground AI answers, listed in `manifest.yaml` |
| [`knowledge-graph/`](knowledge-graph/) | `graph.yaml`: typed nodes and edges in the shared graph format |
| [`knowledge-catalog/`](knowledge-catalog/) | The accepted, versioned business meaning: glossary, policies, invariants, state models, specifications |
| [`tools/`](tools/) | MCP tool contracts (to be decided) |

See [../README.md](../README.md) for how the layers fit together.

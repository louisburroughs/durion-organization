# Technical Team ontology

**Technical Team.** A lab and talent pipeline. Knowledge-graph prefix: `tech`.

The Technical Team **owns practices and tooling, not execution, and runs nothing in production**. It demonstrates rather than polices: adoption is driven by demonstrated value, and only standards approved by the Management Team's Standards subdomain are binding.

## Responsibilities

30 subdomains in seven domains, from the [domain map](domain-models/domain-map.md). The domain map says what each subdomain is responsible for, and the [context map](domain-models/context-map.md) shows how they connect. Each domain has a domain agent (see [`.claude/README.md`](../../.claude/README.md)).

| Domain | Subdomains | Domain agent |
| --- | --- | --- |
| **Experimentation & Innovation** | Technology research & experiments, Generalization & validation, Packaging & dissemination, Technology portability & migration methods, Tools-development sandboxes | `tech-experimentation-innovation` |
| **Knowledge Engineering** | Ontology engineering methods, Shared semantic model registry, Practitioner research methods, Specification & contract methods, Ontology quality & validation tooling | `tech-knowledge-engineering` |
| **AI & Agent Engineering** | Domain agent methods, MCP tool generation, Automation & agent tooling | `tech-ai-agent-engineering` |
| **Architecture & Standards** | Reference architectures & patterns, Architecture decision practice (ADRs), Technical standards, Reusable frameworks & components, Component sourcing (build or buy), Design systems & UX practices | `tech-architecture-standards` |
| **Delivery Practices & Tooling** | CI/CD practices & pipeline tooling, Reliability & observability practices, API documentation & contract tooling | `tech-delivery-practices-tooling` |
| **Talent Development** | Onboarding & capability assessment, Mentoring & skill growth, Advancement & transfer pathways | `tech-talent-development` |
| **Team Management** | Consensus decisions & escalation, Membership & hiring, Responsibilities & TMLUs, Project management, Team budget & profit-share allocation | `tech-team-management` |

How that reads in practice, each recorded in the [domain map](domain-models/domain-map.md):

| Area | The Technical Team owns | Carried out by |
| --- | --- | --- |
| Architecture | Architecture practices, reference architectures and the tooling that supports them | Product Teams, for their own products |
| Delivery and reliability | CI/CD and reliability practices, and the pipeline and monitoring tooling | Product Teams, which build, deploy and run their own products |
| Billing | Sourcing one standard billing service (most likely a third party, to avoid PCI compliance and sales-tax handling) and the integration each product embeds | Each product runs its own billing through it; the Management Team collects revenue centrally |
| Sandboxes | Its own tools-development sandboxes | Product Teams keep their own product-development sandboxes (SRE) |
| Shared semantic models | The registry | The team that built a model governs it |
| Security, identity & compliance | Moved to the Business Support Team ([Data Management & Security](../business-support/domain-models/domain-map.md)); the Technical Team applies its policies in standards and tooling | Business Support Team |

The [knowledge graph](knowledge-graph/graph.yaml) holds these domains and subdomains as `Domain` and `Subdomain` nodes, and candidate capabilities for each subdomain as `Capability` nodes (proposed by the domain agents; not yet agreed). The [capability map](domain-models/capability-map.md) lists them in readable tables. The graph also holds candidate roles as `Actor` nodes, each tied to the domains it works in and to the capabilities it is accountable for or contributes to, listed in the [role map](domain-models/role-map.md); a role is a set of responsibilities, not a person or a position. Candidate journeys, each taking something from a trigger to an outcome through ordered stages that use capabilities and involve roles from any team, are `Journey` nodes listed in the [journey map](domain-models/journey-map.md).

## Layout

| Folder | What goes in it |
| --- | --- |
| [`domain-models/`](domain-models/) | Concepts, actors, entities and their relationships for each area |
| [`rag/`](rag/) | Source documents and evidence that ground AI answers, listed in `manifest.yaml` |
| [`knowledge-graph/`](knowledge-graph/) | `graph.yaml`: typed nodes and edges in the shared graph format |
| [`knowledge-catalog/`](knowledge-catalog/) | The accepted, versioned business meaning: glossary, policies, invariants, state models, specifications |
| [`tools/`](tools/) | MCP tool contracts (to be decided) |

See [../README.md](../README.md) for how the layers fit together.

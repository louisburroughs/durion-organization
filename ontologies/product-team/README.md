# Product Team ontology

**Product Team** (one per product; approximates an autonomous enterprise). Knowledge-graph prefix: `pt`.

This ontology describes how **every** Product Team runs: its work, its self-management, its economics and its interfaces with the Management, Business Support and Technical Teams. It is generic: each Product Team follows it.

It is **not** a product ontology. What a product knows about its own business (for example Workshop, Positivity's ontology) lives with that product and follows the [product ontology guidelines](../../guidelines/product-ontology/README.md).

## Responsibilities

27 subdomains in seven domains, from the [domain map](domain-models/domain-map.md). The domain map says what each subdomain is responsible for, and the [context map](domain-models/context-map.md) shows how they connect. Each domain has a domain agent (see [`.claude/README.md`](../../.claude/README.md)).

| Domain | Subdomains | Domain agent |
| --- | --- | --- |
| **Product Development** | Product design & UX, Product engineering, DevOps, SRE | `pt-product-development` |
| **Go-to-Market** | Marketing, Sales & customer contracts, Pricing & subscriptions, Business analytics | `pt-go-to-market` |
| **Customer Experience** | Customer support, Customer success & accounts, Customer feedback & discovery, Customer onboarding & education | `pt-customer-experience` |
| **Product Ontology** | Domain modeling & context mapping, Knowledge acquisition & practitioner research, Catalog stewardship & change control, Contracts & MCP tool catalog | `pt-product-ontology` |
| **Management** | Consensus decisions & escalation, Membership & hiring, Responsibilities & TMLUs, Project management | `pt-management` |
| **Finance** | Team budget & P&L, Profit participation allocation, Purchasing & outside services | `pt-finance` |
| **Product Evolution** | Product roadmap & improvement, Local innovation, New product & ontology proposals, Product succession & continuity | `pt-product-evolution` |

What a team decides and what is reserved outside it, and the questions still open (the limits, escalation, hiring and transfer, profit definitions, incubation and failure criteria, and the team constitution), are in the [domain map](domain-models/domain-map.md).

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

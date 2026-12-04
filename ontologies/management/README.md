# Management Team ontology

**Management Team.** Reserved authority, not line management. Knowledge-graph prefix: `mgmt`.

The Management Team holds the decisions that are reserved for the company as a whole: strategy, governance, the product portfolio, capital, finance transactions, investors, risk and compliance, standards approval, employment, payroll and benefits, the corporate brand, and the corporation's own operations (workplace technology and procurement). It also owns this repository (Governance). Activities for the corporation belong to the Management Team; advice and guidance for Product Teams belong to Business Support.

## Responsibilities

28 subdomains in six domains, from the [domain map](domain-models/domain-map.md). The domain map says what each subdomain is responsible for, and the [context map](domain-models/context-map.md) shows how they connect. Each domain has a domain agent (see [`.claude/README.md`](../../.claude/README.md)).

| Domain | Subdomains | Domain agent |
| --- | --- | --- |
| **Human Resources** | Talent acquisition, Talent retention, Organizational well-being, Payroll & benefits, Employment & separation | `mgmt-human-resources` |
| **Strategy & Governance** | Strategy, Governance, Product portfolio management, Brand & corporate communications | `mgmt-strategy-governance` |
| **Risk & Compliance** | Enterprise risk, Compliance, Disputes & claims | `mgmt-risk-compliance` |
| **Finance & Investor Relations** | Capital planning, New investor relations, Existing investor relations, Revenue collection & billing operations, Accounting & financial reporting, Payables, Tax & statutory filings | `mgmt-finance-investor-relations` |
| **Shared Operations** | Standards, Shared services management, Workplace technology & support, Procurement | `mgmt-shared-operations` |
| **Team Management** | Consensus decisions & escalation, Membership & hiring, Responsibilities & TMLUs, Project management, Team budget & profit-share allocation | `mgmt-team-management` |

> In certain circumstances, the Management Team will take actions to maintain each Team’s autonomy and performance.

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

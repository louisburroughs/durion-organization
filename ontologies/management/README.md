# Management Team ontology

**Management Team.** Reserved authority, not line management. Knowledge-graph prefix: `mgmt`.

The Management Team holds the decisions that are reserved for the company as a whole: strategy, governance, the product portfolio, capital, finance transactions, investors, risk and compliance, standards approval, and payroll and benefits. It also owns this repository (Governance).

## Responsibilities

18 subdomains in five domains, from the [domain map](domain-models/domain-map.md). The domain map says what each subdomain is responsible for, and the [context map](domain-models/context-map.md) shows how they connect. Each domain has a domain agent (see [`.claude/README.md`](../../.claude/README.md)).

| Domain | Subdomains | Domain agent |
| --- | --- | --- |
| **Human Resources** | Talent acquisition, Talent retention, Organizational well-being, Payroll & benefits | `mgmt-human-resources` |
| **Strategy & Governance** | Strategy, Governance, Product portfolio management | `mgmt-strategy-governance` |
| **Risk & Compliance** | Enterprise risk, Compliance | `mgmt-risk-compliance` |
| **Finance & Investor Relations** | Capital planning, New investor relations, Existing investor relations, Revenue collection & billing operations, Accounting & financial reporting, Payables, Tax & statutory filings | `mgmt-finance-investor-relations` |
| **Shared Operations** | Standards, Shared services management | `mgmt-shared-operations` |

> In certain circumstances, the Management Team will take actions to maintain each Team’s autonomy and performance.

The domain map is a draft until the Management Team agrees it. Until then the [knowledge graph](knowledge-graph/graph.yaml) keeps the six capability nodes from the original poster; replacing them with these domains and subdomains is a separate, deliberate step.

## Layout

| Folder | What goes in it |
| --- | --- |
| [`domain-models/`](domain-models/) | Concepts, actors, entities and their relationships for each area |
| [`rag/`](rag/) | Source documents and evidence that ground AI answers, listed in `manifest.yaml` |
| [`knowledge-graph/`](knowledge-graph/) | `graph.yaml`: typed nodes and edges in the shared graph format |
| [`knowledge-catalog/`](knowledge-catalog/) | The accepted, versioned business meaning: glossary, policies, invariants, state models, specifications |
| [`tools/`](tools/) | MCP tool contracts (to be decided) |

See [../README.md](../README.md) for how the layers fit together.

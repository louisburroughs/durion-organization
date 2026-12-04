# Business Support Team ontology

**Business Support Team.** A back office that Product Teams use as customers. Knowledge-graph prefix: `bss`.

Business Support provides advice and services. It enables rather than gates: "If a path is blocked, help find a viable path forward. Do not simply say no." It is funded by an agreed percentage of total company profits, so teams are not charged.

## Responsibilities

29 subdomains in nine domains, from the [domain map](domain-models/domain-map.md). The domain map says what each subdomain is responsible for, and the [context map](domain-models/context-map.md) shows how they connect. Each domain has a domain agent (see [`.claude/README.md`](../../.claude/README.md)).

| Domain | Subdomains | Domain agent |
| --- | --- | --- |
| **Service Management** | Service catalog & service levels, Service usage & demand reporting | `bss-service-management` |
| **Financial Advisory** | Product economics & profit participation, Pricing, budgeting & expense advisory | `bss-financial-advisory` |
| **Legal** | Contract support, Regulatory & compliance advisory, Intellectual property support | `bss-legal` |
| **Coaching & Mediation** | Team & individual coaching, Mediation & conflict resolution, Consensus facilitation & escalation support, TMLU facilitation | `bss-coaching-mediation` |
| **People Enablement** | People-practice training & materials, Candidate screening support, Recruiting partner sourcing | `bss-people-enablement` |
| **Marketing & Analytics Enablement** | Marketing methods & training, Business analytics methods & training | `bss-marketing-analytics-enablement` |
| **Procurement Advisory** | Sourcing & purchasing advice, Vendor management advice | `bss-procurement-advisory` |
| **Data Management & Security** | Data governance & stewardship, Privacy & data protection, Records management & retention, Security policy & risk, Security operations & incident response, Identity & access management | `bss-data-management-security` |
| **Team Management** | Consensus decisions & escalation, Membership & hiring, Responsibilities & TMLUs, Project management, Team budget & profit-share allocation | `bss-team-management` |

What moved since the original poster, each recorded in the [domain map](domain-models/domain-map.md):

- **Finance** is advice only. The Management Team handles finance transactions: revenue collection, accounting, payables and tax.
- **Marketing and business analytics** are methods and training only. Each team produces its own.
- **People enablement** is training, materials, preliminary screening and finding recruiting partners. Payroll and benefits belong to the Management Team; hiring decisions stay with the Product Teams and the Management Team.
- **Service Management** and **Coaching & Mediation** were added.
- **Procurement** is advice only (Procurement Advisory). Product Teams place their own orders and manage their own vendors within their limits; the Management Team buys for the corporation and pays suppliers.
- **Team Management** was added: how the team runs itself.
- **Data Management & Security** took over the Technical Team's "Security, identity & compliance".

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

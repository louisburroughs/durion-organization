---
id: mgmt:model/domain-map
status: draft
owner: TBD
---

# Management Team domain map

The Management Team's 18 subdomains, grouped into five domains.

<a href="diagrams/domain-map.svg"><img src="diagrams/domain-map.svg" alt="Management Team domain map: 18 subdomains grouped into five domains" width="100%"></a>

## Domains and subdomains

| Domain | Subdomain | Poster responsibility area |
| --- | --- | --- |
| **Human Resources** | Talent acquisition | Talent & organizational health |
| | Talent retention | Talent & organizational health |
| | Organizational well-being | Talent & organizational health |
| | Payroll & benefits | Talent & organizational health |
| **Strategy & Governance** | Strategy | Strategy & governance |
| | Governance | Strategy & governance |
| | Product portfolio management | Portfolio & capital planning |
| **Risk & Compliance** | Enterprise risk | Enterprise risk & compliance |
| | Compliance | Enterprise risk & compliance |
| **Finance & Investor Relations** | Capital planning | Portfolio & capital planning |
| | New investor relations | Investor relations |
| | Existing investor relations | Investor relations |
| | Revenue collection & billing operations | (moved from Business Support) |
| | Accounting & financial reporting | (moved from Business Support) |
| | Payables | (moved from Business Support) |
| | Tax & statutory filings | (moved from Business Support) |
| **Shared Operations** | Standards | Standards & shared services |
| | Shared services management | Standards & shared services |

The last column links each subdomain to the Management Team responsibility it belongs to on the poster. Each responsibility is already a node in [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml).

## Grouping decisions to confirm

- **Product portfolio management sits in Strategy & Governance.** It manages the portfolio of products and product teams (Positivity, Product B, Product C), not financial investments, so it belongs with the strategy it carries out. Its link to capital planning is defined in the [context map](context-map.md).
- **Investor relations is part of Finance.** New and existing investor relations sit with capital planning and the finance transactions (revenue collection, accounting, payables, tax) because all of them concern raising, collecting and accounting for money. If investor relations should report on its own, it can become a sixth domain.
- **Standards goes with shared services, not governance.** The poster pairs them ("Standards & shared services"), and both are services the Management Team provides to every other team. Moving Standards under Strategy & Governance would also make sense if standards are mainly a governance tool.
- **Strategy and governance are separate subdomains in one domain.** The poster treats them as one responsibility area.

## Responsibilities confirmed in review

| Responsibility | Subdomain |
| --- | --- |
| Payroll and benefits administration | Payroll & benefits |
| Cash flow and treasury | Capital planning |
| Revenue collection: running billing through the standard billing service and collecting all revenue centrally | Revenue collection & billing operations |
| The books: per-team and consolidated accounts, the period close and financial statements | Accounting & financial reporting |
| Paying suppliers for purchases Business Support has approved | Payables |
| Tax returns and statutory financial filings; sales tax is handled by the billing provider | Tax & statutory filings |
| Insurance | Enterprise risk |
| Setting limits for outside buying, delegated contract signature and team pricing | Governance |
| Holding original TMLUs for cases that lead to termination (teams keep their own records otherwise) | Governance |
| Approving technical standards proposed by the Technical Team | Standards |
| This organization ontology repository (`durion-organization`) and its tooling | Governance |

## Connections and coupling

How the subdomains depend on each other, and where domains must be kept apart with anti-corruption layers, is in [`context-map.md`](context-map.md).

## Next steps

When the grouping is agreed, add each domain and subdomain to the knowledge graph and give each subdomain its own domain model in this folder.

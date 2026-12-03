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

The last column shows where each subdomain sat on the original poster. Each domain and subdomain is a node in [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml).

## Decisions from review

| Question | Decision |
| --- | --- |
| Where does product portfolio management sit? | In **Strategy & Governance**. It manages the portfolio of products and product teams (Positivity, Product B, Product C), not financial investments, so it belongs with the strategy it carries out. Its link to capital planning is defined in the [context map](context-map.md). |
| Is investor relations its own domain? | No. New and existing investor relations are part of **Finance & Investor Relations**, with capital planning and the finance transactions (revenue collection, accounting, payables, tax), because all of them concern raising, collecting and accounting for money. |
| Does Standards belong with governance or shared services? | With shared services, in **Shared Operations**. Both are services the Management Team provides to every other team. |
| Are strategy and governance one subdomain? | No. They are separate subdomains in one domain, **Strategy & Governance**. |
| How are domains and subdomains held in the knowledge graphs? | As `Domain` and `Subdomain` nodes, added to the shared schema: a subdomain is `part_of` its domain, and a domain is `owned_by` its team. This applies to all four team graphs. |
| Where is Durion located? | The legal entity is incorporated in **Delaware, USA**, from 1 January 2027. Team members work **remotely across the US** to start. Customers are in the **US only** to start, possibly Canada next. Corporate documentation will follow into the RAG and the knowledge catalog. |
| Which jurisdiction do agents apply? | **The US is primary and Canada secondary; global goals stay in the background.** This replaces always comparing the EU, the US and the UK. |
| What happens to the original poster's capability nodes? | They are **deleted** from all four graphs. The v1 poster and the git history keep the record. |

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

Give each subdomain its own domain model in this folder.

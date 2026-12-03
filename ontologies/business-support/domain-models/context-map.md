---
id: bss:model/context-map
status: draft
owner: TBD
sources: [mgmt:rag/organizational-operating-model]
---

# Business Support Team context map

How the Business Support Team's subdomains depend on each other, which domains are tightly coupled, where anti-corruption layers (ACLs) keep models apart, and how the team connects to external parties and the other Durion teams. The domains and subdomains are defined in [`domain-map.md`](domain-map.md).

## Design principles

1. **Product Teams are customers.** Product Teams approximate autonomous enterprises, so Business Support offers published services (an open host service) and adapts to each team. Teams never have to adopt Business Support's internal model to use a service.
2. **Enable, don't gate.** Interfaces carry advice, options and services. The only things a team must accept as they are (conformist) are non-negotiable legal, security, privacy and financial constraints, and even those come with an explanation and help to meet them.
3. **Protect what is confidential.** Coaching, mediation and TMLU content stays behind a confidentiality wall: only anonymised patterns, agreed outcomes or restricted records cross it.
4. **Tight inside, loose between.** Subdomains inside one domain may share a model. Between domains, only agreed messages cross.

## 1. Subdomain connections

Arrows point from the subdomain that provides something to the one that relies on it.

<a href="diagrams/subdomain-connections.svg"><img src="diagrams/subdomain-connections.svg" alt="Business Support subdomain connections: 29 links between 25 subdomains in seven domains" width="100%"></a>

Click the diagram to open it full size.

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Service catalog & service levels | Internal charging & service accounts | service usage | Charges follow actual use |
| Internal charging & service accounts | Team accounting & financial reporting | service charges | Service charges land in each team's books |
| Service catalog & service levels | Team & individual coaching | coaching and mediation services | Coaching and mediation are requested like any other service |
| Team accounting & financial reporting | Product economics & profit participation | ledger actuals per team | Product economics starts from each team's books |
| Team accounting & financial reporting | Budgeting & financial advisory | actuals vs budget | Budgets are tracked against actuals |
| Payables & expense management | Team accounting & financial reporting | payables, expenses | Every payment is recorded |
| Team accounting & financial reporting | Tax & statutory filings | financial records | Filings come from the books |
| Product economics & profit participation | Budgeting & financial advisory | product results | Advice is grounded in real product results |
| Regulatory & compliance advisory | Contract support | regulatory terms | Contracts carry the legal constraints |
| Contract support | Intellectual property support | IP clauses | Contracts decide who owns what |
| Regulatory & compliance advisory | Privacy & data protection | legal requirements | Privacy rules come from law |
| TMLU facilitation | Mediation & conflict resolution | unfulfilled commitments | An unmet commitment goes to mediation after direct discussion and renegotiation |
| Mediation & conflict resolution | Consensus facilitation & escalation support | unresolved collective issues | Collective issues that mediation can't settle need consensus facilitation, then escalation |
| Team & individual coaching | Mediation & conflict resolution (both ways) | anonymised patterns | Coaching and mediation learn from each other without naming people |
| People-practice training & materials | Team & individual coaching (both ways) | people-practice coaching | People-practice training and coaching reinforce each other |
| TMLU facilitation | Records management & retention | TMLU records (restricted) | Individual TMLUs are kept in an access-controlled repository |
| People-practice training & materials | Candidate screening support | screening guides | Screening follows the same practices teams are trained in |
| Recruiting partner sourcing | Sourcing & purchasing | partner requirements | Recruiting partners are bought like any other service |
| Budgeting & financial advisory | Sourcing & purchasing | approved spend | Purchases stay within approved spend |
| Sourcing & purchasing | Payables & expense management | purchase orders | Orders become payables |
| Sourcing & purchasing | Vendor management | new vendors | New vendors enter vendor management |
| Sourcing & purchasing | Contract support (both ways) | vendor contracts | Vendor contracts are drafted with Legal |
| Security policy & risk | Vendor management | vendor security requirements | Vendors must meet security requirements |
| Data governance & stewardship | Privacy & data protection | data inventory | Privacy starts from knowing what data exists |
| Privacy & data protection | Records management & retention | retention rules | Retention follows privacy rules |
| Security policy & risk | Security operations & incident response | security policies | Operations enforce the policies |
| Security policy & risk | Identity & access management | access policies | Access follows policy |
| Identity & access management | Records management & retention | access to restricted records | Restricted records need controlled access |
| Security operations & incident response | Privacy & data protection | breach notification triggers | A breach may trigger notification duties |

## 2. Domain coupling

<a href="diagrams/domain-coupling.svg"><img src="diagrams/domain-coupling.svg" alt="Business Support domain coupling: integration pattern between each pair of domains and with Product Teams" width="100%"></a>

Click the diagram to open it full size.

### Inside each domain

| Domain | Coupling | Shared model |
| --- | --- | --- |
| Service Management | Shared kernel | Service, service level, request, usage |
| Finance | Shared kernel | One chart of accounts and ledger, with a sub-ledger per team |
| Legal | Shared kernel | Obligation, contract, clause, IP asset |
| Coaching & Mediation | Partnership, behind a confidentiality wall | Engagement and case records stay inside each subdomain; only anonymised patterns are shared |
| People Enablement | Partnership | Hiring practice, screening criteria |
| Procurement & Vendors | Shared kernel | Vendor, purchase order |
| Data Management & Security | Shared kernel | Data asset, classification, control, identity |

### Between domains

| Upstream → downstream | Pattern | Why |
| --- | --- | --- |
| Service Management → Product Teams | **Open host service**, Product Teams are customers | One published catalog and set of service levels for every team. Each team uses it in its own terms. |
| Product Teams → Finance | **ACL in Finance** | Each team bills its own customers, possibly with its own tools. Finance translates each team's billing and revenue data into its ledger so teams keep their own commercial model. |
| Service Management → Finance | Customer–supplier | Usage becomes service charges in each team's books. |
| Finance → Procurement & Vendors | Customer–supplier | Purchases stay within approved spend. |
| Legal ↔ Procurement & Vendors | Partnership | Vendor contracts are drafted together. |
| People Enablement → Procurement & Vendors | Customer–supplier | Recruiting partners are sourced like any other vendor. |
| People Enablement ↔ Coaching & Mediation | Partnership | Training and coaching reinforce each other. |
| Coaching & Mediation → Data Management & Security | **ACL: confidentiality wall** | Only restricted TMLU records go to records management, under access control. Coaching and mediation content never leaves. |
| Legal ↔ Data Management & Security | Partnership | Privacy is law turned into practice. |
| Data Management & Security → other domains | **Open host service, published language** | Security and data policies are published once and used by every domain. |
| Data Management & Security → Product Teams | **Conformist** | Security and privacy policies are non-negotiable. Business Support explains them and helps teams meet them. |

## 3. External parties

Every external interface goes through an anti-corruption layer: an outside party's terms (a tax authority's forms, a law firm's templates, a vendor's contract) are translated at the edge and never become Business Support's model.

<a href="diagrams/context-map-external.svg"><img src="diagrams/context-map-external.svg" alt="Business Support external parties: 12 external parties and the subdomains they deal with" width="100%"></a>

Click the diagram to open it full size.

| External party | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| External accountants & auditors | Team accounting & financial reporting | audits, reviews | Two-way |
| Tax authorities | Tax & statutory filings | filings, assessments | Two-way |
| Banks & payment providers | Payables & expense management | payments, statements | Two-way |
| External law firms | Contract support | specialist drafting | Two-way |
| External law firms | Regulatory & compliance advisory | specialist advice | Two-way |
| Patent & trademark offices | Intellectual property support | registrations | Two-way |
| Recruiting partners & agencies | Recruiting partner sourcing | partner services | Two-way |
| Recruiting partners & agencies | Candidate screening support | candidate shortlists | Into Business Support |
| Candidates | Candidate screening support | applications | Into Business Support |
| Training & coaching providers | People-practice training & materials | programmes, materials | Two-way |
| Training & coaching providers | Team & individual coaching | external coaching | Two-way |
| Professional mediators | Mediation & conflict resolution | external mediation | Two-way |
| Suppliers & vendors | Sourcing & purchasing | quotes, orders | Two-way |
| Suppliers & vendors | Vendor management | performance, renewals | Two-way |
| Data protection authorities | Privacy & data protection | notifications, inquiries | Two-way |
| Security vendors & incident responders | Security operations & incident response | monitoring, incident response | Two-way |

## 4. Other Durion teams

<a href="diagrams/context-map-teams.svg"><img src="diagrams/context-map-teams.svg" alt="Business Support interfaces with the Product Teams, the Technical Team and the Management Team" width="100%"></a>

Click the diagram to open it full size.

### Product Teams

Product Teams are Business Support's customers. Every interface is a service they request or a published constraint with help to meet it. Hiring decisions, billing and pricing within limits stay with the team.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Service catalog & service levels | service catalog, service levels | Two-way |
| Internal charging & service accounts | service statements | Out to the team |
| Team accounting & financial reporting | team books, billing & revenue data | Two-way |
| Product economics & profit participation | team P&L, profit participation | Out to the team |
| Budgeting & financial advisory | funding, phasing, pricing options | Two-way |
| Contract support | contract drafts for deals | Two-way |
| Regulatory & compliance advisory | compliant-path design | Two-way |
| People-practice training & materials | people-practice training | Out to the team |
| Candidate screening support | screened candidates | Two-way |
| Team & individual coaching | coaching | Two-way |
| Mediation & conflict resolution | mediation | Two-way |
| TMLU facilitation | TMLU negotiation & reviews | Two-way |
| Sourcing & purchasing | purchase requests | Two-way |
| Security policy & risk | security policies | Out to the team |
| Identity & access management | access requests | Two-way |
| Privacy & data protection | privacy requirements | Out to the team |

### Technical Team

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Service catalog & service levels | service catalog | Two-way |
| Product economics & profit participation | profit participation | Out to the team |
| Security policy & risk | security policies | Out to the team |
| Identity & access management | access requests | Two-way |
| Security operations & incident response | platform incident handling | Two-way |
| Data governance & stewardship | data catalog, stewardship | Two-way |
| Team & individual coaching | coaching | Two-way |

### Management Team

The Management Team sets the rules Business Support applies (profit rules, role and pay frameworks, TMLU procedures) and holds reserved decisions (contract signature, IP assignment, escalated deadlocks).

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Service catalog & service levels | service agreements | Two-way |
| Team accounting & financial reporting | financial statements & actuals | Out to the team |
| Product economics & profit participation | profit rules ⇄ allocations | Two-way |
| Consensus facilitation & escalation support | escalated deadlocks | Out to the team |
| Contract support | contracts for signature | Out to the team |
| Intellectual property support | IP assignments for approval | Out to the team |
| Regulatory & compliance advisory | obligations | Two-way |
| People-practice training & materials | role & pay frameworks | Into Business Support |
| TMLU facilitation | TMLU procedures | Into Business Support |
| Security policy & risk | security risk | Out to the team |
| Privacy & data protection | privacy obligations | Two-way |

## Editing the diagrams

The diagrams are generated from the Graphviz sources in [`diagrams/`](diagrams/). Edit a `.dot` file, then regenerate its SVG from this folder:

```sh
dot -Tsvg diagrams/context-map-teams.dot -o diagrams/context-map-teams.svg
```

Keep the tables in this file in step with the `.dot` files.

## Next steps

When this map is agreed:
1. Replace the poster-based nodes in [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml) with these domains and subdomains, and add the connections.
2. Define each published message as a knowledge-catalog entry: the service catalog, the team billing data standard, the profit participation statement and the escalation summary.

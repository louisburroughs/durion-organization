---
id: bss:model/context-map
status: draft
owner: TBD
sources: [mgmt:rag/organizational-operating-model]
---

# Business Support Team context map

How the Business Support Team's subdomains depend on each other, which domains are tightly coupled, where anti-corruption layers (ACLs) keep models apart, and how the team connects to external parties and the other Durion teams. The domains and subdomains are defined in [`domain-map.md`](domain-map.md).

## Design principles

1. **Product Teams are customers.** Product Teams approximate autonomous enterprises, so Business Support offers published services (an open host service) and adapts to each team. Teams never have to adopt Business Support's internal model to use a service. Business Support is funded by an agreed share of total profits, so services are not charged, and teams may buy a service from outside within limits.
2. **Enable, don't gate.** Interfaces carry advice, options and services. The only things a team must accept as they are (conformist) are non-negotiable legal, security, privacy and financial constraints, and even those come with an explanation and help to meet them.
3. **Protect what is confidential.** Coaching and mediation content stays behind a confidentiality wall. Only anonymised patterns, agreed outcomes, and on escalation the list of steps already taken, cross it. Teams keep their own TMLU records.
4. **Tight inside, loose between.** Subdomains inside one domain may share a model. Between domains, only agreed messages cross.

## 1. Subdomain connections

Arrows point from the subdomain that provides something to the one that relies on it.

<a href="diagrams/subdomain-connections.svg"><img src="diagrams/subdomain-connections.svg" alt="Business Support subdomain connections: 31 links between 28 subdomains in eight domains" width="100%"></a>

Click the diagram to open it full size.

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Service catalog & service levels | Service usage & demand reporting | service usage | Requests are recorded as usage |
| Service usage & demand reporting | Service catalog & service levels | demand for capacity planning | Usage shows where capacity is needed |
| Billing, collections & revenue reporting | Team accounting & financial reporting | revenue by team | Centrally collected revenue lands in each team's books |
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
| People-practice training & materials | Candidate screening support | screening guides | Screening follows the same practices teams are trained in |
| Business analytics methods & training | Team accounting & financial reporting | reporting standards | Teams report the same way, so books and analysis line up |
| People-practice training & materials | Marketing methods & training (both ways) | training approach | Training is designed the same way across people and marketing practice |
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
| Finance | Shared kernel | One chart of accounts and ledger with a sub-ledger per team; invoice, receipt and revenue by team |
| Legal | Shared kernel | Obligation, contract, clause, IP asset |
| Coaching & Mediation | Partnership, behind a confidentiality wall | Engagement and case notes stay inside each subdomain; only anonymised patterns are shared |
| People Enablement | Partnership | Hiring practice, screening criteria |
| Marketing & Analytics Enablement | Partnership | Method, template, reporting standard, training |
| Procurement & Vendors | Shared kernel | Vendor, purchase order |
| Data Management & Security | Shared kernel | Data asset, classification, control, identity |

### Between domains

| Upstream → downstream | Pattern | Why |
| --- | --- | --- |
| Service Management → Product Teams | **Open host service**, Product Teams are customers | One published catalog and set of service levels for every team. Each team uses it in its own terms. |
| Product Teams → Finance | **Published language** | Billing is automated inside each product through one standard billing service the Technical Team sources, and all revenue is collected centrally. Every team reports in the same published format, so central collection and comparable books are possible. Teams keep their own customer relationships and pricing within limits. |
| Finance → Service Management | Funding | Business Support is funded by an agreed share of total profits. Usage is reported, not charged. |
| Marketing & Analytics Enablement → Product Teams and Management Team | **Open host service** | Methods, templates and training are published once. Each team produces its own marketing and analysis with them. |
| Finance → Procurement & Vendors | Customer–supplier | Purchases stay within approved spend. |
| Legal ↔ Procurement & Vendors | Partnership | Vendor contracts are drafted together. |
| People Enablement → Procurement & Vendors | Customer–supplier | Recruiting partners are sourced like any other vendor. |
| People Enablement ↔ Coaching & Mediation | Partnership | Training and coaching reinforce each other. |
| Coaching & Mediation → Product Teams and Management Team | **ACL: confidentiality wall** | Business Support supports the process only. Teams keep their own TMLU records, and on escalation the Management Team learns which steps have been taken, never what was said. |
| Legal ↔ Data Management & Security | Partnership | Privacy is law turned into practice. |
| Data Management & Security → other domains | **Open host service, published language** | Security and data policies are published once and used by every domain. |
| Data Management & Security → Product Teams | **Conformist** | Security and privacy policies are non-negotiable. Business Support explains them and helps teams meet them. |

## 3. External parties

Every external interface goes through an anti-corruption layer: an outside party's terms (a tax authority's forms, a law firm's templates, a vendor's contract) are translated at the edge and never become Business Support's model.

<a href="diagrams/context-map-external.svg"><img src="diagrams/context-map-external.svg" alt="Business Support external parties: 14 external parties and the subdomains they deal with" width="100%"></a>

Click the diagram to open it full size.

| External party | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| External accountants & auditors | Team accounting & financial reporting | audits, reviews | Two-way |
| Tax authorities | Tax & statutory filings | filings, assessments | Two-way |
| Banks & payment providers | Payables & expense management | payments, statements | Two-way |
| Banks & payment providers | Billing, collections & revenue reporting | receipts, statements | Two-way |
| Customers | Billing, collections & revenue reporting | invoices, payments | Two-way |
| Billing service provider | Billing, collections & revenue reporting | invoicing, card payments, sales tax | Two-way |
| Training & coaching providers | Marketing methods & training | external programmes | Two-way |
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

Product Teams are Business Support's customers. Every interface is a service they request or a published constraint with help to meet it. Hiring decisions, pricing within limits, customer relationships, marketing and analysis stay with the team. A team may buy a service from outside within limits; that provider then sits outside this map and its terms are translated at the team's own boundary.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Service catalog & service levels | service catalog, service levels | Two-way |
| Service usage & demand reporting | usage reports | Out to the team |
| Billing, collections & revenue reporting | billing data from each product | Into Business Support |
| Security operations & incident response | incident handling | Two-way |
| Marketing methods & training | marketing methods, training | Out to the team |
| Business analytics methods & training | analytics methods, training | Out to the team |
| Team accounting & financial reporting | team books | Out to the team |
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

The Technical Team builds or sources components and runs nothing in production. Its interfaces with Business Support are requirements, policies, access and coaching.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Service catalog & service levels | service catalog | Two-way |
| Product economics & profit participation | profit participation | Out to the team |
| Security policy & risk | security policies | Out to the team |
| Identity & access management | access requests | Two-way |
| Billing, collections & revenue reporting | billing requirements ⇄ standard billing service | Two-way |
| Data governance & stewardship | data catalog, stewardship | Two-way |
| Team & individual coaching | coaching | Two-way |

### Management Team

The Management Team sets the rules Business Support applies (profit rules, role and pay frameworks, TMLU procedures, and the limits for pricing, outside buying and delegated signature), runs payroll and benefits, manages cash flow, keeps original TMLUs for cases that lead to termination, and holds reserved decisions (contracts above delegated limits, IP assignment, escalated deadlocks). It also uses Business Support's marketing and analytics methods to produce its own.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Service catalog & service levels | service agreements | Two-way |
| Team accounting & financial reporting | financial statements & actuals | Out to the team |
| Product economics & profit participation | profit rules ⇄ allocations | Two-way |
| Consensus facilitation & escalation support | escalation: steps already taken | Out to the team |
| Service catalog & service levels | limits: outside buying, signature, pricing | Into Business Support |
| Billing, collections & revenue reporting | cash receipts for cash flow | Out to the team |
| Contract support | contracts above delegated limits | Out to the team |
| Team accounting & financial reporting | payroll costs by team | Into Business Support |
| Marketing methods & training | marketing methods, training | Out to the team |
| Business analytics methods & training | analytics methods, training | Out to the team |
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
2. Define each published message as a knowledge-catalog entry: the service catalog (with outside-buying limits), the billing and revenue reporting format, the profit participation statement, the delegated signature limits and the escalation summary.

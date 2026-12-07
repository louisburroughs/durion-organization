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
3. **Protect what is confidential.** Coaching content stays behind a confidentiality wall. Only anonymised patterns, agreed outcomes, and on escalation the list of steps already taken, cross it. Teams keep their own TMLU records.
4. **Tight inside, loose between.** Subdomains inside one domain may share a model. Between domains, only agreed messages cross.

## 1. Subdomain connections

Arrows point from the subdomain that provides something to the one that relies on it.

<a href="diagrams/subdomain-connections.svg"><img src="diagrams/subdomain-connections.svg" alt="Business Support subdomain connections: 70 links between 29 subdomains in nine domains" width="100%"></a>

Click the diagram to open it full size.

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Service catalog & service levels | Service usage & demand reporting | service usage | Requests are recorded as usage |
| Service usage & demand reporting | Service catalog & service levels | demand for capacity planning | Usage shows where capacity is needed |
| Service catalog & service levels | Team & individual coaching | coaching and conflict coaching services | Coaching is requested like any other service |
| Product economics & profit participation | Pricing, budgeting & expense advisory | product results | Advice is grounded in real product results |
| Regulatory & compliance advisory | Contract support | regulatory terms | Contracts carry the legal constraints |
| Contract support | Intellectual property support | IP clauses | Contracts decide who owns what |
| Regulatory & compliance advisory | Privacy & data protection | legal requirements | Privacy rules come from law |
| TMLU facilitation | Conflict coaching & advice | unfulfilled commitments | An unmet commitment goes to conflict coaching after direct discussion and renegotiation |
| Conflict coaching & advice | Consensus facilitation & escalation support | unresolved collective issues | Collective issues that conflict coaching can't settle need consensus facilitation, then escalation |
| Team & individual coaching | Conflict coaching & advice (both ways) | anonymised patterns | The two kinds of coaching learn from each other without naming people |
| People-practice training & materials | Team & individual coaching (both ways) | people-practice coaching | People-practice training and coaching reinforce each other |
| People-practice training & materials | Candidate screening support (both ways) | screening guides; screeners' feedback on the materials and guides back | Screening follows the same practices teams are trained in, and screeners' feedback improves them |
| Business analytics methods & training | Product economics & profit participation | reporting standards | Teams report the same way, so product economics compares like with like |
| People-practice training & materials | Marketing methods & training (both ways) | training approach | Training is designed the same way across people and marketing practice |
| Recruiting partner sourcing | Sourcing & purchasing advice (both ways) | partner requirements; sourcing advice back, listing vendors Procurement already holds | Recruiting partners are sourced with the same advice as any other service |
| Pricing, budgeting & expense advisory | Sourcing & purchasing advice | team budgets | Sourcing advice works within the team's budget |
| Sourcing & purchasing advice | Vendor management advice | vendors chosen | Advice follows a vendor from selection into the relationship |
| Sourcing & purchasing advice | Contract support (both ways) | vendor contracts | Vendor contracts are drafted with Legal |
| Security policy & risk | Vendor management advice | vendor security requirements | Vendors must meet security requirements |
| Data governance & stewardship | Privacy & data protection | data inventory | Privacy starts from knowing what data exists |
| Privacy & data protection | Records management & retention | retention rules | Retention follows privacy rules |
| Security policy & risk | Security operations & incident response | security policies | Operations enforce the policies |
| Security policy & risk | Identity & access management | access policies | Access follows policy |
| Identity & access management | Records management & retention | access to restricted records | Restricted records need controlled access |
| Security operations & incident response | Privacy & data protection | breach notification triggers | A breach may trigger notification duties |
| Regulatory & compliance advisory | Records management & retention | Legal hold requests, and requests to lift a hold (by the requester that placed it) | Legal may request a hold directly |
| Consensus decisions & escalation | Consensus facilitation & escalation support | the team's own failed consensus on any matter, for consensus facilitation | When Business Support cannot reach consensus on one of its own decisions, it follows the same route as a Product Team: consensus facilitation first, then escalation to the Management Team. Decided 7 December 2026: a Coaching & Advice member steps outside the debate and mediates |
| Service catalog & service levels | Consensus facilitation & escalation support | requests for consensus facilitation | Facilitation is requested through service request intake |
| Service catalog & service levels | Conflict coaching & advice | requests for conflict coaching | Conflict coaching is requested through service request intake |
| Service catalog & service levels | TMLU facilitation | requests for TMLU facilitation | TMLU facilitation is requested through service request intake |
| Service catalog & service levels | Contract support | the published delegated signature limit | The one limit check in signature routing reads the published limit |
| Marketing methods & training | Service catalog & service levels | review marks (keep, revise, retire) | Methods and training are reviewed like any other service |
| Business analytics methods & training | Service catalog & service levels | review marks (keep, revise, retire) | Methods and training are reviewed like any other service |
| Service usage & demand reporting | Marketing methods & training | usage evidence for the review | The review rests on usage |
| Service usage & demand reporting | Business analytics methods & training | usage evidence for the review | The review rests on usage |
| Candidate screening support | Service usage & demand reporting | screenings delivered, as usage only, no candidate data | Screening is recorded as usage without candidate data |
| Product economics & profit participation | Team budget & profit-share allocation | the effect of a profit-rule or pricing-limit change, explained before the effective date | Business Support's own team budget hears of a change before it applies, as every team does |
| Regulatory & compliance advisory | Marketing methods & training | confirmation of new or changed constraints | Methods follow the legal constraints |
| Privacy & data protection | Marketing methods & training | confirmation of new or changed constraints | Methods follow the privacy constraints |
| Marketing methods & training | Regulatory & compliance advisory | legal question referral | Legal questions go to Legal |
| Business analytics methods & training | Regulatory & compliance advisory | legal question referral | Legal questions go to Legal |
| People-practice training & materials | Regulatory & compliance advisory (both ways) | request for an explanation of a changed obligation, and the explanation back, on request only | Materials follow the obligations; Legal explains a change when asked |
| Privacy & data protection | People-practice training & materials | published privacy requirements; the Privacy officer's help on request | Materials follow the privacy requirements |
| Vendor management advice | People-practice training & materials | advice on training provider performance, renewal and exit, on request | Outside training providers are vendors |
| Team budget & profit-share allocation | People-practice training & materials | the Business Support Team's agreed budget, from which outside programmes are bought | Outside programmes are bought within the team's own budget |
| Privacy & data protection | Recruiting partner sourcing | privacy impact check result for a recruiting partner, a condition of engaging | A recruiting partner handles personal data |
| Records management & retention | Candidate screening support | retention schedule, disposal method and legal holds for applicant records, which the holder carries out | Applicant records are kept and disposed of under the retention rules |
| Candidate screening support | Membership & hiring | applicants and the applicant record from the first application; the screened shortlist only on request | Business Support's own hires use the same screening |
| Security policy & risk | Contract support | recommended vendor security terms | Vendor contracts carry the security terms |
| Privacy & data protection | Contract support | recommended vendor privacy terms | Vendor contracts carry the privacy terms |
| Records management & retention | Contract support | data rules for customer off-boarding | The off-boarding process carries the data rules |
| Vendor management advice | Contract support (both ways) | exit and data-return terms with a team's vendor | A vendor's exit is advised together with Legal |
| Security operations & incident response | Vendor management advice | summary of a vendor incident's outcome and the notification decision, without the incident record | Vendor advice learns of the incident without seeing its record |
| Security operations & incident response | Sourcing & purchasing advice | summary of a vendor incident's outcome and the notification decision, without the incident record | Sourcing advice learns of the incident without seeing its record |
| Security operations & incident response | Contract support | summary of a vendor incident's outcome and the notification decision, without the incident record | Vendor failure advice uses the outcome |
| Security policy & risk | Consensus facilitation & escalation support | an unfollowed path | A path that is not followed goes to facilitation |
| Data governance & stewardship | Consensus facilitation & escalation support | facilitation on an unfixed data problem, if the owner asks | The owner may ask for facilitation |
| Team & individual coaching | Sourcing & purchasing advice | the need for an outside coach, for Business Support's own capacity or expertise | Outside help is bought with the same advice as any other service |
| Team & individual coaching | Contract support | a contract with an outside coaching provider, routed for signature | Outside contracts are signed through Legal |
| Regulatory & compliance advisory | Sourcing & purchasing advice | the choice of an outside law firm, for Business Support's own capacity | Outside help is bought with the same advice as any other service |
| Team budget & profit-share allocation | Team & individual coaching | the team's own budget, within which outside help is bought | Outside help is bought within the team's own budget |
| Team budget & profit-share allocation | Regulatory & compliance advisory | the team's own budget, within which outside help is bought | Outside help is bought within the team's own budget |
| Team & individual coaching | Consensus decisions & escalation | an outside provider that did not deliver, returned to the choice of remedy | The team chooses the remedy |
| Regulatory & compliance advisory | Consensus decisions & escalation | an outside provider that did not deliver, returned to the choice of remedy | The team chooses the remedy |
| TMLU facilitation | Responsibilities & TMLUs | TMLU needs, negotiation and reviews for the team's own members, by a member not party | Business Support's own TMLUs are facilitated as a Product Team's are |
| Responsibilities & TMLUs | Consensus facilitation & escalation support | a first TMLU not agreed, for mediation by a member outside the debate | A first TMLU that cannot be agreed is mediated |
| Responsibilities & TMLUs | Conflict coaching & advice | an unmet commitment of the team's own member, for coaching by a member not party | Business Support's own commitments follow the same route |
| Responsibilities & TMLUs | Identity & access management | the member's handover done | Access is revoked after the handover |
| Team & individual coaching | Membership & hiring | coaching for a new member, on request | New members can ask for coaching |
| Project management | Team & individual coaching | a process improvement to show at a walk, process only | Business Support shares its own improvements at walks |

All five Team Management subdomains now have recorded links.

## 2. Domain coupling

<a href="diagrams/domain-coupling.svg"><img src="diagrams/domain-coupling.svg" alt="Business Support domain coupling: integration pattern between each pair of domains and with Product Teams" width="100%"></a>

Click the diagram to open it full size.

### Inside each domain

| Domain | Coupling | Shared model |
| --- | --- | --- |
| Service Management | Shared kernel | Service, service level, request, usage |
| Financial Advisory | Partnership | Product P&L, cost allocation, budget, pricing option |
| Legal | Shared kernel | Obligation, contract, clause, IP asset |
| Coaching & Advice | Partnership, behind a confidentiality wall | Engagement and case notes stay inside each subdomain; only anonymised patterns are shared |
| People Enablement | Partnership | Hiring practice, screening criteria |
| Marketing & Analytics Enablement | Partnership | Method, template, reporting standard, training |
| Procurement Advisory | Shared kernel | Vendor, sourcing option |
| Data Management & Security | Shared kernel | Data asset, classification, control, identity |
| Team Management | Partnership | Member, responsibility, commitment, work item, decision (as in a Product Team's Management domain) |

### Between domains

| Upstream → downstream | Pattern | Why |
| --- | --- | --- |
| Service Management → Product Teams | **Open host service**, Product Teams are customers | One published catalog and set of service levels for every team. Each team uses it in its own terms. |
| Financial Advisory → Product Teams | **Open host service** | Pricing, expense and budget advice, and each team's P&L explained. The team decides; advice never becomes approval. |
| Marketing & Analytics Enablement → Product Teams and Management Team | **Open host service** | Methods, templates and training are published once. Each team produces its own marketing and analysis with them. |
| Financial Advisory → Procurement Advisory | Customer–supplier | Sourcing advice works within the team's budget. The team buys, and the Management Team's Payables pays. |
| Legal ↔ Procurement Advisory | Partnership | Vendor contracts are drafted together. |
| People Enablement → Procurement Advisory | Customer–supplier | Recruiting partners are sourced like any other vendor. |
| People Enablement ↔ Coaching & Advice | Partnership | Training and coaching reinforce each other. |
| Coaching & Advice → Product Teams and Management Team | **ACL: confidentiality wall** | Business Support supports the process only. Teams keep their own TMLU records, and on escalation the Management Team learns which steps have been taken, never what was said. |
| Legal ↔ Data Management & Security | Partnership | Privacy is law turned into practice. |
| Data Management & Security → other domains | **Open host service, published language** | Security and data policies are published once and used by every domain. |
| Data Management & Security → Product Teams | **Conformist** | Security and privacy policies are non-negotiable. Business Support explains them and helps teams meet them. |

## 3. External parties

Every external interface goes through an anti-corruption layer: an outside party's terms (a law firm's templates, a vendor's contract, a regulator's notice) are translated at the edge and never become Business Support's model.

<a href="diagrams/context-map-external.svg"><img src="diagrams/context-map-external.svg" alt="Business Support external parties: 7 external parties and the subdomains they deal with" width="100%"></a>

Click the diagram to open it full size.

| External party | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Training & coaching providers | Marketing methods & training | external programmes | Two-way |
| External law firms | Contract support | specialist drafting | Two-way |
| External law firms | Regulatory & compliance advisory | specialist advice | Two-way |
| External law firms | Intellectual property support | specialist advice | Two-way |
| Patent & trademark offices | Intellectual property support | registrations | Two-way |
| Recruiting partners & agencies | Recruiting partner sourcing | partner services | Two-way |
| Recruiting partners & agencies | Candidate screening support | candidate shortlists | Into Business Support |
| Candidates | Candidate screening support | applications | Into Business Support |
| Training & coaching providers | People-practice training & materials | programmes, materials | Two-way |
| Training & coaching providers | Team & individual coaching | external coaching, including an outside coach the Business Support Team buys for its own case | Two-way |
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
| Security operations & incident response | incident handling | Two-way |
| Marketing methods & training | marketing methods, training | Out to the team |
| Business analytics methods & training | analytics methods, training | Out to the team |
| Product economics & profit participation | team P&L explained, profit participation | Out to the team |
| Pricing, budgeting & expense advisory | pricing, expense, budget and funding advice | Two-way |
| Contract support | contract drafts for deals | Two-way |
| Regulatory & compliance advisory | compliant-path design | Two-way |
| People-practice training & materials | people-practice training | Out to the team |
| Candidate screening support | screened candidates | Two-way |
| Team & individual coaching | coaching | Two-way |
| Conflict coaching & advice | conflict coaching | Two-way |
| TMLU facilitation | TMLU negotiation & reviews | Two-way |
| Sourcing & purchasing advice | sourcing and vendor advice | Out to the team |
| Security policy & risk | security policies | Out to the team |
| Identity & access management | access requests | Two-way |
| Privacy & data protection | privacy requirements | Out to the team |
| Contract support | The customer off-boarding process the team carries out | Out to the team |
| Records management & retention | Data rules for customer off-boarding (what is returned, kept or deleted) | Out to the team |
| Team & individual coaching | Kaizen and gemba walks for sharing process improvements between teams | Two-way |
| Data governance & stewardship | Help when customer data is lost or corrupted without a security breach | Out to the team |
| Privacy & data protection | Help with a non-breach data loss when personal data is involved | Out to the team |
| Contract support | Advice on what a contract obliges when a service credit or refund is considered | Out to the team |
| Pricing, budgeting & expense advisory | Advice on the financial effect of a service credit or refund | Out to the team |

### Technical Team

The Technical Team builds or sources components and runs nothing in production. Its interfaces with Business Support are requirements, policies, access and coaching.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Service catalog & service levels | service catalog | Two-way |
| Product economics & profit participation | profit participation | Out to the team |
| Security policy & risk | security policies | Out to the team |
| Identity & access management | access requests | Two-way |
| Data governance & stewardship | data catalog, stewardship | Two-way |
| Team & individual coaching | coaching | Two-way |
| Contract support | The customer off-boarding process the tools automate | Out to the team |
| Team & individual coaching | Kaizen and gemba walks for sharing process improvements between teams | Two-way |
| Consensus facilitation & escalation support | Consensus facilitation when the Technical Team's own hiring consensus fails | Two-way |

### Management Team

The Management Team sets the rules Business Support applies (profit rules, role and pay frameworks, TMLU procedures, and the limits for pricing, outside buying and delegated signature), runs payroll and benefits, handles finance transactions (revenue collection, the books, payables and tax), buys for the corporation, manages cash flow, keeps original TMLUs for cases that lead to termination, and holds reserved decisions (contracts above delegated limits, IP assignment, escalated deadlocks). It also uses Business Support's marketing and analytics methods to produce its own.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Service catalog & service levels | service agreements | Two-way |
| Product economics & profit participation | team books & actuals | Into Business Support |
| Product economics & profit participation | profit rules ⇄ allocations | Two-way |
| Consensus facilitation & escalation support | escalation: steps already taken | Out to the team |
| Consensus facilitation & escalation support | Coaching through the Management Team's own deadlocks | Two-way |
| Service catalog & service levels | limits: outside buying, signature, pricing | Into Business Support |
| Contract support | contracts above delegated limits | Out to the team |
| Marketing methods & training | marketing methods, training | Out to the team |
| Business analytics methods & training | analytics methods, training | Out to the team |
| Intellectual property support | IP assignments for approval | Out to the team |
| Regulatory & compliance advisory | obligations | Two-way |
| People-practice training & materials | role & pay frameworks | Into Business Support |
| TMLU facilitation | TMLU procedures | Into Business Support |
| Security policy & risk | security risk; risk insight back | Two-way |
| Privacy & data protection | privacy obligations | Two-way |
| Regulatory & compliance advisory | Legal advice and case support on disputes and litigation | Out to the team |
| Contract support | Contract drafting for vendors every product depends on | Out to the team |
| Security operations & incident response | Emergency referrals to the Management Team; its emergency declaration and coordination back | Two-way |
| Consensus decisions & escalation | Code of conduct and conflict-of-interest rule | Into Business Support |
| Team budget & profit-share allocation | Expense and company-card spend reported against the team's budget | Into Business Support |
| Team & individual coaching | Kaizen and gemba walks for sharing process improvements between teams | Two-way |
| Membership & hiring | A team member's resignation, passed on for the employment side | Out to the team |
| Records management & retention | Legal hold requests | Into Business Support |
| Records management & retention | Legal hold requests, also on behalf of Tax & statutory filings | Into Business Support |
| Identity & access management | The joiner signal and the accounts created in the Management Team's Workplace technology & support, so that access is granted, reviewed and revoked under the access policy | Into Business Support |
| Consensus decisions & escalation | Business Support's own hiring decisions escalated when consensus is still not reached after facilitation | Out to the team |

## Editing the diagrams

The diagrams are generated from the Graphviz sources in [`diagrams/`](diagrams/). Edit a `.dot` file, then regenerate its SVG from this folder:

```sh
dot -Tsvg diagrams/context-map-teams.dot -o diagrams/context-map-teams.svg
```

Keep the tables in this file in step with the `.dot` files.

## Next steps

When this map is agreed:
1. Add the connections above to [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml), which already holds the domains and subdomains.
2. Define each published message as a knowledge-catalog entry: the service catalog (with outside-buying limits), the profit participation statement, the delegated signature limits and the escalation summary.

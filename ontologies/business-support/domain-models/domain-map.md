---
id: bss:model/domain-map
status: draft
owner: TBD
sources: [mgmt:rag/organizational-operating-model]
---

# Business Support Team domain map

## Purpose

Durion's Product Teams are meant to approximate **autonomous enterprises**: each runs its own product end to end, bills its own customers, keeps its own profit-and-loss view and makes its own operational and commercial decisions. The Business Support Team is the shared back office those enterprises draw on. It brings finance, legal support, coaching and mediation, people enablement, procurement, and data management and security together as **services that Product Teams consume as customers**.

Its stance comes from the operating model: help teams achieve their objectives in financially sound and legally compliant ways, *not* restrict or review them by default. "If a path is blocked, help find a viable path forward. Do not simply say no." Enablers explain non-negotiable constraints and help teams meet them, but they do not gain routine veto authority by providing expertise.

<a href="diagrams/domain-map.svg"><img src="diagrams/domain-map.svg" alt="Business Support Team domain map: 25 subdomains grouped into seven domains" width="100%"></a>

## Domains and subdomains

### Service Management
How Product Teams find, request and pay for Business Support services. This is what lets Product Teams act as customers rather than reports.

| Subdomain | Responsibility |
| --- | --- |
| Service catalog & service levels | The published list of services, how to request them, and the service levels teams can expect |
| Internal charging & service accounts | What each team uses and is charged for, on transparent and consistent terms |

### Finance
Each Product Team's books and economics, plus the company-wide financial obligations.

| Subdomain | Responsibility |
| --- | --- |
| Team accounting & financial reporting | Per-team books and the consolidated ledger, the period close, and the financial statements and actuals sent to the Management Team. Product Teams bill their own customers; Finance records the results. |
| Product economics & profit participation | Product-level P&L with consistent cost allocation; calculating each team's profit participation under rules set by the Management Team |
| Budgeting & financial advisory | Operating budgets and, in the enablement spirit, finding funding, phasing, pricing or cost alternatives when a plan doesn't fit |
| Payables & expense management | Paying suppliers and handling expenses |
| Tax & statutory filings | Tax returns and other statutory financial filings |

### Legal
Helps teams design compliant paths. External contracts are signed, and IP assigned, by the Management Team.

| Subdomain | Responsibility |
| --- | --- |
| Contract support | Drafting and negotiating customer, partner and vendor contracts, ready for Management Team signature |
| Regulatory & compliance advisory | Explaining legal constraints and designing compliant alternatives with teams |
| Intellectual property support | Recording IP and preparing assignments and registrations for Management Team approval |

### Coaching & Mediation
Helps self-managing teams work without managers.

| Subdomain | Responsibility |
| --- | --- |
| Team & individual coaching | Management coaching for colleagues and teams, helping them build their own sustainable solutions |
| Mediation & conflict resolution | Resolving disagreements, including the mediation step when a TMLU commitment is not fulfilled |
| Consensus facilitation & escalation support | Helping teams reach consensus, and preparing a clear escalation to the Management Team when they can't |
| TMLU facilitation | Supporting teams through identifying needs, negotiating commitments and the quarterly reviews of the Team Member Letter of Understanding |

### People Enablement
People decisions stay with the Product Teams and the Management Team. Business Support equips them.

| Subdomain | Responsibility |
| --- | --- |
| People-practice training & materials | Training and materials on hiring, interviewing, onboarding and feedback, aligned with the Management Team's role and pay frameworks |
| Candidate screening support | Preliminary filtering of candidates at a team's request; the team makes the hiring decision |
| Recruiting partner sourcing | Finding and helping to engage outside recruiting partners |

### Procurement & Vendors

| Subdomain | Responsibility |
| --- | --- |
| Sourcing & purchasing | Turning team purchase requests into quotes and orders within approved spend |
| Vendor management | Vendor performance, renewals and relationships |

### Data Management & Security
Company-wide data and security, for every team including the Technical Team.

| Subdomain | Responsibility |
| --- | --- |
| Data governance & stewardship | Business data ownership, data catalog and quality (product ontologies stay with their teams) |
| Privacy & data protection | Privacy requirements, data protection impact checks and breach notification |
| Records management & retention | Retention rules and restricted repositories, including the access-controlled TMLU records |
| Security policy & risk | Security policies, standards and security risk assessment |
| Security operations & incident response | Monitoring and handling security incidents |
| Identity & access management | Granting, reviewing and revoking access across Durion |

## Scope decisions

| Area | Decision |
| --- | --- |
| Finance, legal, coaching, mediation | In scope (from the operating model) |
| People enablement | In scope, limited to training, materials, preliminary screening and finding recruiting partners. Hiring stays with Product Teams; role and pay frameworks and terminations stay with the Management Team. |
| Procurement & vendor relations | In scope |
| Data management & security | In scope, all of it. The Technical Team's poster entry "Security, identity & compliance" moves here. |
| Customer billing, collections and subscription revenue | Stays with each Product Team. Finance records the results. |
| Marketing services & brand, business analytics & reporting | **Removed** from Business Support (they were on the poster). Where they belong is an open question below. |

## Open questions and gaps

1. **Payroll and benefits administration.** People matters stay with the Product Teams and the Management Team, but someone has to run payroll and administer benefits. Is that Finance (as a payment), the Management Team, or an outside provider that Procurement sources?
2. **Treasury and cash management.** Day-to-day cash, bank accounts and payment runs: Business Support Finance, or the Management Team's capital planning?
3. **Billing data standard.** Each Product Team bills its own customers. Finance needs a common minimum set of revenue data from every team to keep comparable books. Who defines it, and can teams choose their own billing tools?
4. **Buying services outside.** If Product Teams are autonomous enterprises, may they buy a service (for example legal or coaching) from outside instead of from Business Support? If so, under what limits?
5. **Charging model.** Is Business Support funded only by its agreed percentage of total profits, or does it also charge teams for services? (Internal charging is modelled so usage is visible either way.)
6. **Contract signature thresholds.** All external contracts go to the Management Team for signature. Should low-value or standard vendor contracts have a delegated threshold?
7. **Confidentiality on escalation.** When mediation fails and an issue goes to the Management Team, what may be shared from coaching and mediation?
8. **TMLU record custody.** The operating model says to keep individual TMLUs in an access-controlled repository. This model assumes Business Support's records management holds it. Confirm.
9. **Removed poster areas.** Marketing services & brand and business analytics & reporting need a home (Product Teams, Management Team or nowhere). The poster and the Business Support knowledge graph still list them.
10. **Insurance.** Is buying insurance Procurement's job, or the Management Team's enterprise risk?

## Connections and coupling

How the subdomains connect, which domains are tightly coupled, where anti-corruption layers sit, and the interfaces with external parties and the other Durion teams are in [`context-map.md`](context-map.md).

---
id: bss:model/domain-map
status: draft
owner: TBD
sources: [mgmt:rag/organizational-operating-model]
---

# Business Support Team domain map

## Purpose

Durion's Product Teams are meant to approximate **autonomous enterprises**: each runs its own product end to end, bills its own customers, keeps its own profit-and-loss view and makes its own operational and commercial decisions. The Business Support Team is the shared back office those enterprises draw on. It brings finance (including central billing and collection), legal support, coaching and mediation, people enablement, marketing and analytics methods, procurement, and data management and security together as **services that Product Teams consume as customers**.

Its stance comes from the operating model: help teams achieve their objectives in financially sound and legally compliant ways, *not* restrict or review them by default. "If a path is blocked, help find a viable path forward. Do not simply say no." Enablers explain non-negotiable constraints and help teams meet them, but they do not gain routine veto authority by providing expertise.

<a href="diagrams/domain-map.svg"><img src="diagrams/domain-map.svg" alt="Business Support Team domain map: 28 subdomains grouped into eight domains" width="100%"></a>

## Domains and subdomains

### Service Management
How Product Teams find and request Business Support services. This is what lets Product Teams act as customers rather than reports. Business Support is funded by an agreed percentage of total company profits, so teams are **not charged** for services.

| Subdomain | Responsibility |
| --- | --- |
| Service catalog & service levels | The published list of services, how to request them, the service levels teams can expect, and the limits within which a team may buy a service from outside instead |
| Service usage & demand reporting | What each team uses, reported transparently, to plan Business Support's capacity (not to charge teams) |

### Finance
Each Product Team's books and economics, central billing and collection, and the company-wide financial obligations.

| Subdomain | Responsibility |
| --- | --- |
| Billing, collections & revenue reporting | Billing is automated inside each product through one standard billing service, most likely a third party that handles card payments (PCI) and sales tax; the Technical Team sources it. Finance collects all revenue centrally, reports revenue by team and passes cash receipts to the Management Team, which manages cash flow. Product Teams own pricing (within limits) and their customer relationships. |
| Team accounting & financial reporting | Per-team books and the consolidated ledger, including payroll costs reported by the Management Team; the period close; and the financial statements and actuals sent to the Management Team |
| Product economics & profit participation | Product-level P&L with consistent cost allocation; calculating each team's profit participation under rules set by the Management Team |
| Budgeting & financial advisory | Operating budgets and, in the enablement spirit, finding funding, phasing, pricing or cost alternatives when a plan doesn't fit |
| Payables & expense management | Paying suppliers and handling expenses |
| Tax & statutory filings | Tax returns and other statutory financial filings |

### Legal
Helps teams design compliant paths. External contracts are signed, and IP assigned, by the Management Team.

| Subdomain | Responsibility |
| --- | --- |
| Contract support | Drafting and negotiating customer, partner and vendor contracts. Contracts within delegated limits are signed under that authority; those above go to the Management Team for signature. |
| Regulatory & compliance advisory | Explaining legal constraints and designing compliant alternatives with teams |
| Intellectual property support | Recording IP and preparing assignments and registrations for Management Team approval |

### Coaching & Mediation
Helps self-managing teams work without managers.

| Subdomain | Responsibility |
| --- | --- |
| Team & individual coaching | Management coaching for colleagues and teams, helping them build their own sustainable solutions |
| Mediation & conflict resolution | Resolving disagreements, including the mediation step when a TMLU commitment is not fulfilled |
| Consensus facilitation & escalation support | Helping teams reach consensus. When an issue escalates, the Management Team talks with Business Support first to learn which earlier steps (direct discussion, renegotiation, mediation) have been taken; it learns the process history, not the content of coaching or mediation. |
| TMLU facilitation | Supporting teams through identifying needs, negotiating commitments and the quarterly reviews of the Team Member Letter of Understanding. Teams keep their own TMLU records; Business Support does not hold them. |

### People Enablement
People decisions stay with the Product Teams and the Management Team. Business Support equips them.

| Subdomain | Responsibility |
| --- | --- |
| People-practice training & materials | Training and materials on hiring, interviewing, onboarding and feedback, aligned with the Management Team's role and pay frameworks |
| Candidate screening support | Preliminary filtering of candidates at a team's request; the team makes the hiring decision |
| Recruiting partner sourcing | Finding and helping to engage outside recruiting partners |

### Marketing & Analytics Enablement
Business Support supplies the methods and the training. Product Teams, and the Management Team, produce their own marketing and their own analytics.

| Subdomain | Responsibility |
| --- | --- |
| Marketing methods & training | Shared marketing methods, templates and training that teams use to run their own marketing |
| Business analytics methods & training | Shared analytics methods, reporting standards and training that teams use to produce their own analysis |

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
| Records management & retention | Retention rules and restricted repositories for company records |
| Security policy & risk | Security policies, standards and security risk assessment |
| Security operations & incident response | Monitoring and handling security incidents |
| Identity & access management | Granting, reviewing and revoking access across Durion |

## Scope decisions

| Area | Decision |
| --- | --- |
| Finance, legal, coaching, mediation | In scope (from the operating model) |
| Billing and collection | Billing is automated. All revenue is reported and collected centrally by Finance. Product Teams set prices within limits and own their customers. |
| People enablement | In scope, limited to training, materials, preliminary screening and finding recruiting partners. Hiring stays with Product Teams. |
| Payroll and benefits | **Management Team**, not Business Support. Finance receives payroll costs by team for the books. |
| Marketing and business analytics | Business Support provides **methods and training** only. Product Teams and the Management Team produce their own marketing and analytics. |
| Procurement & vendor relations | In scope |
| Data management & security | In scope, all of it. The Technical Team's poster entry "Security, identity & compliance" moves here. |
| Funding | An agreed percentage of total company profits. No charges to teams. |
| Buying services from outside | Allowed, within limits. |
| Contract signature | Delegated authority within limits; above the limits, Management Team signature. |

## Decisions from review

| Question | Decision |
| --- | --- |
| Who sets the limits for outside buying, delegated signature and team pricing? | The **Management Team**. Business Support publishes them in the service catalog. |
| Who provides the billing automation? | The **Technical Team** sources one standard billing service, most likely a third party so card payments (PCI) and sales tax stay with the provider. Each product embeds it. The Technical Team runs nothing: each product runs its own billing, and Finance collects revenue centrally. |
| Treasury and cash management | The **Management Team** manages cash flow. Finance passes it the centrally collected receipts. |
| What is shared on escalation? | The Management Team talks with Business Support before mediation to learn which earlier steps have been taken. Only that process history is shared, not the content of coaching or mediation. |
| Who keeps TMLU records? | **Each team keeps its own.** The Management Team holds the original copy for cases that lead to termination. |
| Insurance | Part of the **Management Team's enterprise risk**, not Procurement. |

There are no open questions left from review. New ones will be added here as the model is used.

## Connections and coupling

How the subdomains connect, which domains are tightly coupled, where anti-corruption layers sit, and the interfaces with external parties and the other Durion teams are in [`context-map.md`](context-map.md).

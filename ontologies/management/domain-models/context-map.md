---
id: mgmt:model/context-map
status: draft
owner: TBD
---

# Management Team context map

How the Management Team's subdomains depend on each other, how each pair of domains integrates, and how the team connects to external parties and the other Durion teams. The domains and subdomains are defined in [`domain-map.md`](domain-map.md).

**The rule:** subdomains *inside* a domain may share a model and work closely together. *Between* domains, nothing crosses except an agreed, published message, and the receiving domain translates it into its own terms through an anti-corruption layer (ACL) wherever its meaning or data must not leak.

## 1. Subdomain connections

Arrows point from the subdomain that provides something (upstream) to the one that relies on it (downstream). A two-headed arrow is a two-way partnership.

<a href="diagrams/subdomain-connections.svg"><img src="diagrams/subdomain-connections.svg" alt="Management Team subdomain connections: 53 links between the 28 subdomains across six domains" width="100%"></a>

Click the diagram to open it full size.

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Governance | Strategy | Decision rights, approvals | Strategy is set within the authority governance grants |
| Strategy | Product portfolio management | Strategic themes and goals | The portfolio carries out the strategy |
| Strategy | Capital planning | Strategic priorities | Capital follows the priorities |
| Product portfolio management | Capital planning | Investment cases for products and teams | Funding is requested per product |
| Capital planning | Product portfolio management | Funding envelopes | The portfolio is shaped within the money available |
| Capital planning | New investor relations | Funding needs | Raises are sized to the plan |
| New investor relations | Existing investor relations | Investor handover once committed | One investor record from first contact to reporting |
| Capital planning | Existing investor relations | Use of capital, returns | Investors are told how their money is used |
| Product portfolio management | Existing investor relations | Portfolio progress | Investors follow product results |
| Existing investor relations | Strategy | Investor feedback | Investor expectations inform strategy |
| Governance | Existing investor relations | Disclosure policy | Controls what may be said to investors |
| Existing investor relations | Governance | The investors' board nominations | Board membership changes sit in Governance, which keeps the register of directors |
| Product portfolio management | Talent acquisition | Team capacity needs | Hiring follows the product teams' plans |
| Talent acquisition | Talent retention | New-hire handover | A hire becomes an employee to keep |
| Organizational well-being | Talent retention (both ways) | Engagement signals | Well-being and retention inform each other |
| Organizational well-being | Enterprise risk (both ways) | Aggregate people risk (no individual data); risk insight back | Burnout or attrition is an enterprise risk; insight goes back to every reporter (decided 7 December 2026) |
| Product portfolio management | Enterprise risk (both ways) | Product and delivery risk; risk insight back | Portfolio bets carry risk; insight goes back to every reporter (decided 7 December 2026) |
| Capital planning | Enterprise risk (both ways) | Financial exposure; risk insight back | Funding gaps and commitments are risk; insight goes back to every reporter (decided 7 December 2026) |
| Enterprise risk | Compliance (both ways) | Obligations; control status | Risks create obligations; controls report back |
| Enterprise risk | Governance | Risk appetite reporting; a position above appetite is reported at once | Governance drafts the risk appetite from Enterprise risk's input, and the board approves it (decided 7 December 2026) |
| Compliance | Standards | Regulatory requirements | Rules become working standards |
| Governance | Standards | Approval of standards | Standards carry governance authority |
| Standards | Shared services management | Service standards | Shared services are run to the standards |
| Compliance | Talent acquisition | Employment rules | Hiring must be lawful |
| Enterprise risk | Talent acquisition | Conditions insurers and the risk position require | Published conditions of employment draw on what insurers and risk require |
| Talent retention | Payroll & benefits | Pay and reward decisions | Payroll pays what retention decides |
| Compliance | Payroll & benefits | Payroll tax and employment rules | Pay must be lawful |
| Compliance | New investor relations | Securities and offering rules | Raising capital is regulated |
| Revenue collection & billing operations | Accounting & financial reporting | Revenue by team | Every product's revenue lands in its team's books |
| Revenue collection & billing operations | Capital planning | Cash receipts | Collected cash funds the cash-flow plan |
| Accounting & financial reporting | Capital planning | Actuals | Plans are tracked against actuals |
| Accounting & financial reporting | Existing investor relations | Financial statements | Investors receive the company's statements |
| Payables | Accounting & financial reporting | Payments | Every payment is recorded |
| Accounting & financial reporting | Tax & statutory filings | Financial records | Filings come from the books |
| Capital planning | Payables | Payment runs | Payments are made within the cash plan |
| Payroll & benefits | Accounting & financial reporting | Payroll costs | Payroll is recorded in each team's books |
| Compliance | Tax & statutory filings | Tax rules | Filings follow the law |
| Governance | Employment & separation | Original TMLUs for termination cases | A termination case draws on the original TMLU |
| Procurement | Payables | Purchases for payment | The corporation's purchases are paid through Payables |
| Procurement | Workplace technology & support | Devices and software | Workplace technology is bought through Procurement |
| Compliance | Accounting & financial reporting | Fraud-prevention strategy | Finance operates the fraud controls under Compliance's strategy |
| Compliance | Organizational well-being | Health and safety obligations; reporting back | Well-being runs health and safety day to day; Compliance tracks the obligations |
| Governance | Capital planning | Signing authority and the bank mandate | Capital planning operates the bank controls under the authority Governance records |
| Governance | Employment & separation | Code of conduct | Investigations measure conduct against the code Governance sets |
| Revenue collection & billing operations | Disputes & claims | Chargebacks the billing provider hands back | A chargeback handed back becomes a legal claim |
| Enterprise risk | Brand & corporate communications | Declared emergencies | Communications coordinates what Durion says outside during a declared emergency |
| Tax & statutory filings | Compliance | Facts and records for a government inquiry | Compliance leads every inquiry as the single contact |
| Payroll & benefits | Compliance | Facts and records for a government inquiry | Compliance leads every inquiry as the single contact |
| Membership & hiring | Employment & separation | A Management Team member's resignation | A resignation starts in the team and the employment side sits in Employment & separation |
| Governance | Employment & separation | Complaints about Management Team members, for investigation | Intake sits in Governance and investigation in Employment & separation, unless the complaint is about a C-level executive |
| Tax & statutory filings | Compliance | The need for a legal hold | Tax requests a legal hold through Compliance |
| Workplace technology & support | Payroll & benefits | Platform administration of the HR/payroll system (accounts, integrations, vendor contact) | Payroll & benefits owns the configuration and data; Workplace technology & support administers the platform |
| Workplace technology & support | Accounting & financial reporting | Platform administration of the finance system (accounts, integrations, vendor contact) | Accounting & financial reporting owns the configuration and data; Workplace technology & support administers the platform |
| Workplace technology & support | Revenue collection & billing operations | Staff accounts and access to the billing provider's console | The billing service is separate from the finance system; staff access to any company system sits in Workplace technology & support |

Four of the five Team Management subdomains have no recorded links yet (all but Membership & hiring).

## 2. Domain integration: tight coupling or anti-corruption layer

<a href="diagrams/domain-coupling.svg"><img src="diagrams/domain-coupling.svg" alt="Domain coupling: integration pattern between each pair of Management Team domains" width="100%"></a>

### Inside each domain: tightly coupled

| Domain | Coupling | Shared model |
| --- | --- | --- |
| Strategy & Governance | Shared kernel | Objectives, decisions and the product portfolio share one model of goals and authority |
| Finance & Investor Relations | Partnership | Capital plan and investor record. Investor relations reads the capital plan, but only disclosed figures leave the domain |
| Human Resources | Shared kernel | Person, role and team. Personal data stays inside this domain |
| Risk & Compliance | Shared kernel | Risk, obligation and control |
| Shared Operations | Partnership | Standards define what shared services must meet |
| Team Management | Partnership | Member, responsibility, commitment, work item, decision (as in a Product Team's Management domain) |

### Between domains

| Upstream → downstream | Pattern | Why an ACL (or why not) |
| --- | --- | --- |
| Strategy & Governance → Finance & Investor Relations | Customer–supplier, **ACL in Finance** | Product portfolio management and capital planning work closely, but through one published **investment case** (product, outcome, capacity, cost, timing). Finance translates it into its own capital-allocation terms. This stops "portfolio" in its product sense from bleeding into financial language, and stops financial models from shaping product decisions. |
| Strategy & Governance → Human Resources | Published language, **ACL in HR** | The portfolio asks for capacity (roles, skills, timing), never for named people. HR translates requests into its own hiring and team model, and no personal data flows back. |
| Strategy & Governance → Shared Operations | **Conformist** (no ACL) | Governance is the authority for standards. Shared Operations adopts approved standards as published, without translation. |
| All domains → Risk & Compliance | **ACL in Risk & Compliance** | Each domain reports in its own terms (a delivery slip, a funding gap, an attrition trend). Risk & Compliance translates these into its risk taxonomy, so other domains never have to adopt it. HR sends aggregates only. |
| Risk & Compliance → all domains | **Open host service, published language** | Obligations and required controls are published once in a stable form that every domain consumes as is. Changes are versioned in the knowledge catalog. |
| Finance & Investor Relations → investors and regulators | **ACL: disclosure gate** | Only information approved under the disclosure policy leaves the company. Internal plans and the portfolio model are never exposed directly. |
| Shared Operations → Business Support and Technical Teams | **Open host service, ACL at the team boundary** | Shared services management publishes services and standards for the other teams. Each team translates them into its own ontology, so the Management Team's model doesn't leak into theirs, and theirs doesn't leak back. |

### Patterns used

- **Shared kernel:** two subdomains share part of one model and change it together. This is the tightest coupling, so it's used only inside a domain.
- **Partnership:** two subdomains coordinate closely and evolve together, but each keeps its own model.
- **Customer–supplier:** the downstream side's needs shape what the upstream side provides.
- **Conformist:** the downstream side adopts the upstream model as it is.
- **Open host service and published language:** the upstream side publishes one stable, documented interface for many consumers.
- **Anti-corruption layer (ACL):** the downstream side translates incoming messages into its own model, so foreign terms and data never enter it.

## 3. External parties and other Durion teams

<a href="diagrams/context-map.svg"><img src="diagrams/context-map.svg" alt="Management Team context map: external parties on the left, Management Team domains and subdomains in the centre, other Durion teams on the right" width="100%"></a>

Click the diagram to open it full size. Blue arrows are external interfaces, and teal arrows are interfaces with the other Durion teams. Links between Management Team subdomains are in section 1.

### External parties

Every external interface goes through an anti-corruption layer. Outside models (a bank's covenant terms, a regulator's filing schema, a client's contract language) are translated at the edge and never become Management Team terms. Anything leaving the company passes the disclosure gate in Governance and Compliance.

| External party | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Board of directors & advisors | Governance | Oversight, approvals, board reporting (including approval of the risk appetite, and an immediate report when the risk position goes above it); complaints about a C-level executive, for which the board manages an external investigator | Two-way |
| Banks & lenders | Capital planning | Credit facilities, covenants, covenant reporting | Two-way |
| Prospective investors | New investor relations | Pitches, due diligence, term sheets | Two-way |
| Existing investors & shareholders | Existing investor relations | Reports, votes, feedback | Two-way |
| Securities regulators | New investor relations | Offering filings | Two-way |
| Securities regulators | Existing investor relations | Periodic disclosures | Two-way |
| Regulators & government agencies | Compliance | Filings, inspections, notices | Two-way |
| External auditors | Governance | Audit findings, management letters | Two-way |
| External auditors | Compliance | Control testing | Two-way |
| External legal counsel | Governance | Legal advice | Two-way |
| External legal counsel | Compliance | Regulatory advice | Two-way |
| Insurers | Enterprise risk | Coverage, claims, risk surveys | Two-way |
| Large clients & key accounts | Strategy | Strategic account input | Into the team |
| Large clients & key accounts | Product portfolio management | Roadmap commitments | Two-way |
| Large clients & key accounts | Enterprise risk | Revenue concentration risk | Into the team |
| Strategic partners | Strategy | Alliances, joint plans | Two-way |
| Industry analysts & associations | Strategy | Market intelligence | Into the team |
| Recruiters & candidates | Talent acquisition | Sourcing, interviews, offers | Two-way |
| Benefits & wellness providers | Organizational well-being | Benefits and well-being programmes | Two-way |
| Benefits & wellness providers | Talent retention | Rewards | Two-way |
| Benefits & wellness providers | Payroll & benefits | Benefit plans, enrolment | Two-way |
| Banks & lenders | Payroll & benefits | Payroll payments | Two-way |
| Standards & certification bodies | Standards | Certifications, audits | Two-way |
| Customers | Revenue collection & billing operations | Invoices, payments | Two-way |
| Billing service provider | Revenue collection & billing operations | Invoicing, card payments, sales tax | Two-way |
| Banks & lenders | Revenue collection & billing operations | Receipts | Two-way |
| Banks & lenders | Payables | Payments | Two-way |
| Tax authorities | Tax & statutory filings | Filings, assessments | Two-way |
| External auditors | Accounting & financial reporting | Financial audits | Two-way |
| Suppliers | Payables | Invoices, payments | Two-way |
| Suppliers | Procurement | Quotes, orders, renewals | Two-way |
| External legal counsel | Disputes & claims | Instructions on disputes and litigation; advice and representation back | Two-way |
| External auditors | Governance | The audit engagement Governance arranges; findings reported to the board | Two-way |
| Board of directors & advisors | Team budget & profit-share allocation | Larger items of the corporation's own capital spending, for approval | Two-way |
| Registered agent | Governance | Official mail and legal notices served on the corporation; the agent's appointment and contact details | Two-way |

### Other Durion teams

The Management Team publishes stable services and messages for the other teams. Each team translates them into its own ontology at the team boundary, so no team's model leaks into another's.

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Product Teams (Positivity, Product B, Product C) | Product portfolio management | Portfolio decisions, funding, capacity; product results back | Two-way |
| Product Teams | Strategy | Strategic themes | Out to the team |
| Product Teams | Standards | Standards | Out to the team |
| Product Teams | Enterprise risk | Delivery risk; risk insight back | Two-way |
| Product Teams | Revenue collection & billing operations | Billing data from each product's embedded billing | Into the Management Team |
| Product Teams | Product portfolio management | Proposals for new products or ontologies; decisions on new ventures, succession and failure | Two-way |
| Product Teams | Governance | Pricing, spending, outside-buying and signature limits out; contracts above delegated limits and escalated deadlocks in | Two-way |
| Product Teams | Payroll & benefits | Bonus allocations from the team's profit participation | Into the Management Team |
| Product Teams | Talent acquisition | Hiring procedures and published conditions of employment out; hires the team has selected back, approved at intake against those conditions only | Two-way |
| Product Teams | Payables | Purchases the team has made within its limits, for payment | Into the Management Team |
| Product Teams | Enterprise risk | Emergency referrals in; emergency declaration and coordination out | Two-way |
| Product Teams | Enterprise risk | Report of actions taken after customer data is lost or corrupted without a security breach | Into the Management Team |
| Product Teams | Product portfolio management | Cover for a product whose team cannot run it | Out to the team |
| Product Teams | Brand & corporate communications | Approved outside messages in a declared emergency, which the team delivers to its own customers | Out to the team |
| Product Teams | Shared services management | Mandatory cross-team changes and their dates out; progress back | Two-way |
| Product Teams | Procurement | Contracts with vendors every product depends on | Out to the team |
| Product Teams | Compliance | Trade-compliance programme and screening out; each product's classification back | Two-way |
| Product Teams | Revenue collection & billing operations | Status of service stopped or resumed for non-payment, for the team to see | Out to the team |
| Product Teams | Governance | Code of conduct and conflict-of-interest rule | Out to the team |
| Product Teams | Payables | Expense and company-card spend reported against the team's budget | Out to the team |
| Product Teams | Revenue collection & billing operations | Service credits and refunds the team has decided, to be issued through central billing | Into the Management Team |
| Product Teams | Employment & separation | A team member's resignation, passed on for the employment side | Into the Management Team |
| Product Teams | Standards | Requests for an exception to an approved standard; the decision back | Two-way |
| Product Teams | Enterprise risk | The risk from the team's own AI agents; risk insight back | Two-way |
| Business Support Team | Shared services management | Service agreements | Two-way |
| Business Support Team | Accounting & financial reporting | Team books and actuals, so Business Support can explain each team's numbers | Out to the team |
| Business Support Team | Accounting & financial reporting | Profit participation rules out; calculated allocations back | Two-way |
| Business Support Team | Governance | Delegated limits for outside buying, contract signature and team pricing | Out to the team |
| Business Support Team | Governance | TMLU procedures | Out to the team |
| Business Support Team | Governance | Contracts above delegated limits, for signature | Into the Management Team |
| Business Support Team | Governance | On escalation, the steps already taken (never the content of coaching) | Into the Management Team |
| Business Support Team | Product portfolio management | IP assignments for approval | Into the Management Team |
| Business Support Team | Brand & corporate communications | Marketing methods and training | Into the Management Team |
| Business Support Team | Strategy | Analytics methods and training | Into the Management Team |
| Business Support Team | Enterprise risk | Security risk; risk insight back | Two-way |
| Business Support Team | Talent acquisition | Role and pay frameworks out; people-practice training, candidate screening and recruiting-partner support back. Hiring decisions stay with the Product Teams. | Two-way |
| Business Support Team | Compliance | Legal obligations | Two-way |
| Business Support Team | Compliance | Privacy obligations | Two-way |
| Business Support Team | Disputes & claims | Legal advice and case support on disputes and litigation | Into the Management Team |
| Business Support Team | Procurement | Contract drafting for vendors every product depends on | Into the Management Team |
| Business Support Team | Enterprise risk | Emergency referrals in; emergency declaration and coordination out | Two-way |
| Business Support Team | Governance | Code of conduct and conflict-of-interest rule | Out to the team |
| Business Support Team | Payables | Expense and company-card spend reported against the team's budget | Out to the team |
| Business Support Team | Project management | Kaizen and gemba walks for sharing process improvements between teams | Two-way |
| Business Support Team | Employment & separation | A team member's resignation, passed on for the employment side | Into the Management Team |
| Business Support Team | Consensus decisions & escalation | Coaching through the Management Team's own deadlocks | Two-way |
| Business Support Team | Disputes & claims | Legal hold requests | Out to the team |
| Business Support Team | Compliance | Legal hold requests, also on behalf of Tax & statutory filings | Out to the team |
| Business Support Team | Workplace technology & support | The joiner signal and the accounts created, so that access is granted, reviewed and revoked under the access policy in Identity & access management | Out to the team |
| Business Support Team | Governance | Business Support's own hiring decisions escalated when consensus is still not reached after facilitation | Into the Management Team |
| Technical Team | Shared services management | Service agreements for research, tools and methods (the Technical Team runs nothing in production) | Two-way |
| Technical Team | Revenue collection & billing operations | Billing requirements out; the standard billing service back | Two-way |
| Technical Team | Standards | Technical standards | Out to the team |
| Technical Team | Product portfolio management | Technical priorities, including the billing component embedded in each product | Out to the team |
| Technical Team | Enterprise risk | Technical risk (security is Business Support's; each product runs and owns its own reliability); risk insight back | Two-way |
| Technical Team | Talent acquisition | New hires and developing employees placed in the Technical Team | Out to the team |
| Technical Team | Talent retention | Advancement and transfer outcomes | Into the Management Team |
| Technical Team | Standards | AI agent and backup-and-recovery requirements proposed for approval | Into the Management Team |
| Technical Team | Procurement | Selection of vendors every product depends on | Into the Management Team |
| Technical Team | Enterprise risk | Emergency referrals in; emergency declaration and coordination out | Two-way |
| Technical Team | Governance | Code of conduct and conflict-of-interest rule | Out to the team |
| Technical Team | Payables | Expense and company-card spend reported against the team's budget | Out to the team |
| Technical Team | Employment & separation | A team member's resignation, passed on for the employment side | Into the Management Team |
| Technical Team | Standards | Proposals to retire a standard, and advice on a team's request for an exception | Into the Management Team |
| Technical Team | Shared services management | The method for a mandatory change every team must make by a fixed date | Into the Management Team |
| Technical Team | Shared services management | The tooling for a mandatory change every team must make by a fixed date | Into the Management Team |
| Technical Team | Governance | The Technical Team's own hiring decisions escalated when consensus is still not reached after facilitation | Into the Management Team |

## Editing the diagrams

The diagrams are generated from the Graphviz sources in [`diagrams/`](diagrams/). Edit a `.dot` file, then regenerate its SVG from this folder:

```sh
dot -Tsvg diagrams/context-map.dot -o diagrams/context-map.svg
```

Keep the tables in this file in step with the `.dot` files.

## Next steps

When this map is agreed:
1. Add the external parties and the connections above to [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml), which already holds the domains and subdomains.
2. Define each published message (investment case, capacity request, risk report, obligation) as a knowledge-catalog entry.

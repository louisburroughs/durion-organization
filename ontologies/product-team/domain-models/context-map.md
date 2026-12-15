---
id: pt:model/context-map
status: draft
owner: TBD
sources: [mgmt:rag/organizational-operating-model]
---

# Product Team context map

How a Product Team's subdomains depend on each other, how its domains couple, and how it connects to external parties and the other Durion teams. The domains and subdomains are defined in [`domain-map.md`](domain-map.md).

Every interface with another Durion team here mirrors a link in that team's own context map, so the two sides can be checked against each other.

## Design principles

1. **The product ontology is the shared core.** Every part of the team works from the same approved catalog: development builds to it, support answers from it, marketing describes the product with it.
2. **The team adopts, it isn't handed down to.** Services from Business Support and practices and tooling from the Technical Team arrive as offers (open host service). The team translates them into its own way of working (an anti-corruption layer on the team's side) and adopts them on demonstrated value.
3. **A short list of conformist constraints.** The team accepts as given only Management-approved standards, Business Support's security and privacy policies, and legal and financial obligations.
4. **Reserved decisions are explicit.** The Management Team decides on ventures, succession, failure, terminations, IP and contracts above delegated limits. Everything else is the team's to decide by consensus.
5. **What is personal stays in the team.** TMLU records stay with the team, and coaching stays confidential.

## 1. Subdomain connections

Click a diagram to open it full size. There is one diagram per domain: its subdomains, the links among them, and its links with other domains' subdomains (grey stubs).

<!-- generated-diagrams:subdomain-links -->
**Product Development**

<a href="diagrams/subdomain-links-product-development.svg"><img src="diagrams/subdomain-links-product-development.svg" alt="Product Team subdomain links of Product Development: 4 links among its 4 subdomains and 30 links with 15 subdomains of other domains" width="100%"></a>

**Go-to-Market**

<a href="diagrams/subdomain-links-go-to-market.svg"><img src="diagrams/subdomain-links-go-to-market.svg" alt="Product Team subdomain links of Go-to-Market: 4 links among its 4 subdomains and 18 links with 10 subdomains of other domains" width="100%"></a>

**Customer Experience**

<a href="diagrams/subdomain-links-customer-experience.svg"><img src="diagrams/subdomain-links-customer-experience.svg" alt="Product Team subdomain links of Customer Experience: 2 links among its 4 subdomains and 21 links with 11 subdomains of other domains" width="100%"></a>

**Product Ontology**

<a href="diagrams/subdomain-links-product-ontology.svg"><img src="diagrams/subdomain-links-product-ontology.svg" alt="Product Team subdomain links of Product Ontology: 3 links among its 4 subdomains and 20 links with 11 subdomains of other domains" width="100%"></a>

**Management**

<a href="diagrams/subdomain-links-management.svg"><img src="diagrams/subdomain-links-management.svg" alt="Product Team subdomain links of Management: 5 links among its 4 subdomains and 21 links with 14 subdomains of other domains" width="100%"></a>

**Finance**

<a href="diagrams/subdomain-links-finance.svg"><img src="diagrams/subdomain-links-finance.svg" alt="Product Team subdomain links of Finance: 1 link among its 3 subdomains and 20 links with 12 subdomains of other domains" width="100%"></a>

**Product Evolution**

<a href="diagrams/subdomain-links-product-evolution.svg"><img src="diagrams/subdomain-links-product-evolution.svg" alt="Product Team subdomain links of Product Evolution: 2 links among its 4 subdomains and 26 links with 14 subdomains of other domains" width="100%"></a>
<!-- /generated-diagrams:subdomain-links -->

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Product design & UX | Product engineering | designs | The team builds what it has designed |
| Product engineering | DevOps | releases | The team deploys what it builds |
| DevOps | SRE | operational signals | Running the product shows how reliable it is |
| SRE | Product engineering | fixes, sandbox environments | Incidents become fixes, and SRE provides the sandboxes where changes are tried first |
| Marketing | Sales & customer contracts | leads | Marketing creates demand for sales |
| Pricing & subscriptions | Sales & customer contracts | plans & prices | Sales sells the plans and prices the team set |
| Sales & customer contracts | Customer success & accounts | new accounts | A sale starts a customer relationship |
| Business analytics | Marketing | insights | Analysis shows what works |
| Business analytics | Product roadmap & improvement | usage insights | Usage shapes the roadmap |
| Customer support | SRE | reported incidents | Support is often first to hear of a problem |
| Customer support | Customer feedback & discovery | questions & complaints | Questions reveal gaps |
| Customer success & accounts | Customer feedback & discovery | renewal & expansion signals | Renewals show what customers value |
| Customer feedback & discovery | Product roadmap & improvement | feedback & needs | Feedback drives improvement |
| Knowledge acquisition & practitioner research | Catalog stewardship & change control | evidence | Evidence becomes approved knowledge only through the catalog |
| Domain modeling & context mapping | Catalog stewardship & change control | agreed model | Agreed models are recorded in the catalog |
| Catalog stewardship & change control | Contracts & MCP tool catalog | rules to enforce | Contracts make catalog rules enforceable |
| Contracts & MCP tool catalog | Product engineering | contracts, MCP catalog | Code is built to the contracts; the MCP catalog is generated from them |
| Catalog stewardship & change control | Customer support | grounded answers | Support answers from the approved catalog |
| Catalog stewardship & change control | Marketing | accurate positioning | Marketing describes the product accurately |
| Catalog stewardship & change control | Customer onboarding & education | approved knowledge | Guides, help content and training are written from the approved catalog |
| Product roadmap & improvement | Domain modeling & context mapping | scope changes | A change of scope starts with the model |
| Membership & hiring | Responsibilities & TMLUs | new members | New members negotiate their commitments |
| Responsibilities & TMLUs | Consensus decisions & escalation | commitments & gaps | Commitments, gaps and overlaps inform team decisions |
| Consensus decisions & escalation | Product roadmap & improvement | team decisions | The roadmap is a collective decision |
| Pricing & subscriptions | Team budget & P&L | revenue expectations | Prices drive revenue expectations |
| Team budget & P&L | Purchasing & outside services | spend within budget | Purchases stay within the team budget |
| Purchasing & outside services | Project management | the team's own vendor risk result | An input to the team's one risk report (decided 9 December 2026, leftover L3) |
| Profit participation allocation | Marketing | marketing fund | The profit share can fund marketing |
| Profit participation allocation | Product roadmap & improvement | R&D fund | The profit share can fund R&D |
| Profit participation allocation | Responsibilities & TMLUs | bonus structure | The team sets its bonus structure within corporate rules |
| Product roadmap & improvement | Project management | roadmap items | Roadmap items are planned into work |
| Project management | Product engineering | planned work | The team plans and coordinates its own engineering work |
| Responsibilities & TMLUs | Project management | who does what | Plans follow the responsibilities members have committed to |
| Project management | Consensus decisions & escalation | progress & trade-offs | Progress and trade-offs inform collective decisions |
| Product engineering | Local innovation | discoveries | Innovation is often discovered while building |
| Local innovation | New product & ontology proposals | new product ideas | Some innovations become new products |
| New product & ontology proposals | Domain modeling & context mapping | proposed ontology | A new product starts with a proposed ontology |
| Product roadmap & improvement | Product succession & continuity | product health | Product health informs succession and continuity |
| Customer onboarding & education | Product engineering | Integration work for a new customer's setup | Customer onboarding & education leads customer-specific setup; Product engineering does the integrations |
| Customer onboarding & education | DevOps | Data migration and the environment for a new customer's setup | DevOps does the data migration and the environment |
| Sales & customer contracts | SRE | Service levels promised to each customer | SRE monitors against the promised levels kept in the contract register |
| Sales & customer contracts | Pricing & subscriptions | Service levels promised to each customer | Pricing & subscriptions reads the promised levels from the contract register |
| Product succession & continuity | Customer success & accounts | One off-boarding case per customer on a retirement | Steward survey decision Customer Experience 9 |
| Customer success & accounts | DevOps | Per-customer environment closure call | Steward survey decision Customer Experience 9 |
| DevOps | Team budget & P&L | Capacity cost | Steward survey decision Finance 6 |
| Product roadmap & improvement | Team budget & P&L | Agreed roadmap | Steward survey decision Finance 6 |
| Membership & hiring | Team budget & P&L | People the work needs | Steward survey decision Finance 6 |
| Profit participation allocation | Consensus decisions & escalation | The agreed split, for the team decision record | Steward survey decision Finance 4 |
| Product engineering | Purchasing & outside services | Model change notice | Steward survey decision Finance 18 |
| Pricing & subscriptions | Customer success & accounts | A failed activation after signature | Steward survey decision Go-to-Market 3 |
| Marketing | Customer support | Launch readiness request; the area's explicit confirmation back | Steward survey decision Go-to-Market 10 |
| Marketing | Customer onboarding & education | Launch readiness request; the area's explicit confirmation back | Steward survey decision Go-to-Market 10 |
| Consensus decisions & escalation | Marketing | The team's recorded consensus on a launch or a product brand (team decision record) | Steward survey decision Go-to-Market 10, 12 |
| Team budget & P&L | Marketing | The agreed operating budget available for campaigns before a profit share | Steward survey decision Go-to-Market 13 |
| Customer success & accounts | Pricing & subscriptions | A change or ending of a subscription asked for by the customer, or at off-boarding; moving an existing customer at renewal; the end date of a subscription central billing has ended | Steward survey decision Go-to-Market 14; open register 3, pt3-048; the end date added by the fifth open register, pt5-063 |
| Purchasing & outside services | DevOps | The decision to leave the vendor (the approved vendor exit plan) | Open register 3, pt3-032 (10 December 2026) |
| SRE | Consensus decisions & escalation | An incident needing a decision beyond the Incident coordinator, for referral or a declared emergency | Open register 3, pt3-047 (10 December 2026) |
| DevOps | Contracts & MCP tool catalog (both ways) | The regeneration of the MCP catalog in the pipeline; the result of the generation back | Open register 3, pt3-043.8 (10 December 2026) |
| Catalog stewardship & change control | Product engineering (both ways) | Gherkin specifications for stories; the stories back as evidence | Open register 3, pt3-043.12 (10 December 2026) |
| Responsibilities & TMLUs | Catalog stewardship & change control | Stewardship of each domain allocated as a responsibility, by role | Open register 3, pt3-045 (ontology bundle setup, open question 4; 10 December 2026) |
| Product roadmap & improvement | Customer feedback & discovery | The roadmap outcome, for closing the loop with the customers who gave the feedback | Open register 3, pt3-046 (code 56; 10 December 2026) |
| Product roadmap & improvement | Marketing (both ways) | What is released and when; the launch review back | Open register 3, pt3-048 (launch hand-over; 10 December 2026) |
| Sales & customer contracts | Customer success & accounts | Notice of a channel change for existing customers | Steward survey decision Go-to-Market 14 |
| SRE | Purchasing & outside services | Vendor services the product depends on; vendor failure notice | Steward survey decision Product Development 11 |
| SRE | Product succession & continuity | Vendor services the product depends on; vendor failure notice | Steward survey decision Product Development 11 |
| DevOps | Catalog stewardship & change control | Ontology check results from the pipeline | Steward survey decision Product Development 8 |
| Product design & UX | Project management | Checked design-system change, as work to plan | Steward survey decision Product Development 13 |
| Product design & UX | Customer success & accounts | Alignment of a design-system change with the agreed customer experience | Steward survey decision Product Development 13 |
| Consensus decisions & escalation | SRE | A declared emergency's binding decisions, to the Incident coordinator | Steward survey decision Product Development 1 |
| Knowledge acquisition & practitioner research | Product design & UX | Research privacy safeguards for usability session material | Steward survey decision Product Development 15 |
| Product engineering | Purchasing & outside services | Hosting or provider chosen, to buy | Steward survey decision Product Development 16 |
| Product engineering | Product roadmap & improvement | Assessment of an imposed change | Steward survey decision Product Evolution 3; open register pt-053 |
| Product succession & continuity | DevOps | Order to switch off a retired product | Steward survey decision Product Evolution 13 |
| Customer feedback & discovery | New product & ontology proposals | Evidence of customer needs | Steward survey decision Product Evolution 9 |
| Marketing | New product & ontology proposals | Market study, where one exists | Steward survey decision Product Evolution 9 |
| Catalog stewardship & change control | Product succession & continuity | Complete version history with holds | Steward survey decision Product Evolution 14, 15 |
| SRE | Product succession & continuity | Approved runbooks, on-call | Steward survey decision Product Evolution 14 |
| Team budget & P&L | Product roadmap & improvement | The team's P&L | Steward survey decision Product Evolution 19 |
| Customer success & accounts | Product roadmap & improvement | Account health, aggregated, without personal data | Steward survey decision Product Evolution 19 |
| Consensus decisions & escalation | Catalog stewardship & change control | The team's decision rights, and its consensus on the first model | Steward survey decision Product Ontology 1 |
| Consensus decisions & escalation | Domain modeling & context mapping | The team's consensus on the context map | Steward survey decision Product Ontology 1 |
| Consensus decisions & escalation | Contracts & MCP tool catalog | The team's consensus on an agent tool exposure | Steward survey decision Product Ontology 1 |
| Catalog stewardship & change control | DevOps | The pre-release report | Steward survey decision Product Ontology 11 |
| Customer support | Catalog stewardship & change control | Recurring questions the approved catalog does not answer, and suspected catalog errors | Steward survey decision Product Ontology 11 |
| Catalog stewardship & change control | Product roadmap & improvement | A rule needing remodeling, as a scope change | Steward survey decision Product Ontology 13 |
| DevOps | Catalog stewardship & change control | A rollback, with whether its meaning is withdrawn | Steward survey decision Product Ontology 14 |
| Domain modeling & context mapping | Product engineering | Links between Domain Decision Records and ADRs, both ways | Steward survey decision Product Ontology 3 |
| Product succession & continuity | Project management | The residual key-person dependency, an aggregate with no personal data, an input to the team's risk report | Open register decision pt-030 |
| Team budget & P&L | Project management | Financial risk report, an input to the team's risk report | Open register decision pt-031 |
| SRE | Project management | Periodic AI-agent risk (from production AI agent oversight), an input to the team's risk report | Open register decision pt-029 |
| DevOps | Project management | Periodic delivery risk (from release planning and rollback), an input to the team's risk report | Open register decision pt-029; open register 2, pt2-017 |
| Sales & customer contracts | Customer support | Service levels promised to each customer, read from the contract register | Steward survey decision Customer Experience 6; open register item pt-092 |
| Profit participation allocation | Local innovation | Trial funding: the R&D share committed to a trial once a profit share exists | Open register decision pt-093 |
| Team budget & P&L | Local innovation | Trial funding: the operating budget committed to a trial until a profit share exists | Open register decision pt-093 |
| Sales & customer contracts | Customer success & accounts | Customers' notice contacts, read from the customer contract register, for delivering an approved breach notice | Open register 2, pt2-019 |
| Consensus decisions & escalation | Responsibilities & TMLUs | The team's consensus on a member's TMLU, for the record | Coaching & Advice 13 |
| Consensus decisions & escalation | Sales & customer contracts | The team's recorded consensus on a discount beyond the discount range the team set but within the team pricing limit, or a plan exception (team decision record) | P-41 (pt4-083) |
| Consensus decisions & escalation | Purchasing & outside services | The team's consensus on a vendor exit plan, renegotiation or exit (team decision record) | R-37 (pt3-077); K-14 |
| Product succession & continuity | Purchasing & outside services | The product's end (retired, sold, spun off or transferred) and its date, so the team's vendor exits are planned; shared vendors are left untouched | Steward survey decision Finance & Investor Relations 8 (retirement execution ends the product's vendors); Finance 13 |

## 2. Domain coupling

<a href="diagrams/domain-coupling.svg"><img src="diagrams/domain-coupling.svg" alt="Product Team domain coupling: integration pattern between domains and with the Management, Business Support and Technical Teams" width="100%"></a>

Click the diagram to open it full size.

### Inside each domain

| Domain | Coupling | Shared model |
| --- | --- | --- |
| Product Development | Shared kernel | Release, environment, incident |
| Go-to-Market | Shared kernel | Customer, lead, plan, price |
| Customer Experience | Shared kernel | Customer, account, request, feedback |
| Product Ontology | Shared kernel | The product ontology itself: catalog, graph, RAG, contracts |
| Management | Partnership | Member, responsibility, commitment, work item, decision |
| Finance | Shared kernel | Budget, P&L, profit share, purchase |
| Product Evolution | Partnership | Roadmap item, innovation, proposal |

### Between domains

| Upstream → downstream | Pattern | Why |
| --- | --- | --- |
| Product Ontology ↔ Product Development | Partnership | The catalog guides code; what building reveals feeds back into the catalog. |
| Product Ontology → Go-to-Market and Customer Experience | **Published language** | Marketing and support speak the product's approved language, so what is sold and supported matches what is built. |
| Go-to-Market → Finance | Customer–supplier | Prices drive revenue expectations and the budget. |
| Finance → Product Evolution | Funding | The profit share can fund R&D (and marketing). |
| Customer Experience ↔ Product Evolution | Customer–supplier | Feedback and needs shape the roadmap, and the roadmap outcome comes back (fifth open register, pt5-051). |
| Product Evolution ↔ Product Development | Partnership | The roadmap sets priorities; building surfaces discoveries. |
| Product Evolution ↔ Go-to-Market | Partnership | Fifth open register, pt5-051: Product Evolution and Go-to-Market evolve together, each keeping its own model. |
| Product Evolution → Product Ontology | Customer–supplier | Scope changes and new proposals start with the model. |
| Management → Product Evolution | Consensus | The roadmap and proposals are collective decisions. |
| Business Support → Management | **ACL in the team** | Coaching and advice support the team's own process; the team keeps its own TMLUs. |
| Business Support → Finance | **Open host service** | Advice on pricing, expenses and budgets; the team decides. |
| Technical Team → Product Development and Product Ontology | **Open host service** | Methods, tooling and reusable assets, adopted by demonstrated value. The team stays accountable for its ontology and its product. |
| Management Team → Product Evolution | Reserved decisions | Ventures, succession and failure are decided by the Management Team. |
| Management Team → Product Development | **Conformist** | Approved standards and security and legal constraints only. |
| Product Evolution → Finance | Customer–supplier | A product's end drives the plan to exit the team's own vendors; Finance settles nothing itself, because final invoices go to Payables from Product succession & continuity. |

## 3. External parties

Every external interface goes through an anti-corruption layer: a customer's terms, a channel's formats or a provider's API are translated at the edge, and never become the product's model.

<!-- generated-diagrams:external -->
<a href="diagrams/context-map-external.svg"><img src="diagrams/context-map-external.svg" alt="Product Team external parties: 10 external parties with 15 interfaces to 11 subdomains" width="100%"></a>
<!-- /generated-diagrams:external -->

Click the diagram to open it full size.

| External party | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Customers | Sales & customer contracts | orders, contracts | Two-way |
| Customers | Customer support | support requests; feedback outcomes, told to the customer | Two-way |
| Customers | Customer success & accounts | renewals, reviews; feedback outcomes, told to the customer | Two-way |
| Prospects | Marketing | interest, leads | Two-way |
| Domain practitioners | Knowledge acquisition & practitioner research | interviews, observation | Two-way |
| Industry reference sources standards · manuals · regulations | Knowledge acquisition & practitioner research | reference material | Into the Product Team |
| Marketing channels & agencies | Marketing | campaigns | Two-way |
| Outside service providers | Purchasing & outside services | services within limits | Two-way |
| Candidates | Membership & hiring | applications, interviews | Two-way |
| Billing service provider | Pricing & subscriptions | subscriptions, invoices | Two-way |
| Cloud & technology providers | DevOps | hosting, services | Two-way |
| Customers | Customer onboarding & education | help content, from one source to the help centre and in-product help | Out to the external party |
| Customers | Customer onboarding & education | contact with a new customer's people, arranged for an integration | Two-way |
| Customers | Customer onboarding & education | training arranged with and delivered to customers | Two-way |
| Customers' systems | Product engineering | integration with a new customer's systems | Two-way |

## 4. Other Durion teams

Click a diagram to open it full size. There is one diagram per team.

<!-- generated-diagrams:teams -->
**Business Support Team**

<a href="diagrams/context-map-team-business-support.svg"><img src="diagrams/context-map-team-business-support.svg" alt="Product Team interfaces with the Business Support Team: 67 interfaces with 23 subdomains (1 more in the table not drawn)" width="100%"></a>

**Technical Team**

<a href="diagrams/context-map-team-technical.svg"><img src="diagrams/context-map-team-technical.svg" alt="Product Team interfaces with the Technical Team: 38 interfaces with 13 subdomains" width="100%"></a>

**Management Team**

<a href="diagrams/context-map-team-management.svg"><img src="diagrams/context-map-team-management.svg" alt="Product Team interfaces with the Management Team: 61 interfaces with 17 subdomains (1 more in the table not drawn)" width="100%"></a>
<!-- /generated-diagrams:teams -->

### Management Team

The Management Team sets direction, limits and standards, keeps the books, and holds reserved decisions. It is not a line manager.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Product roadmap & improvement | product results ⇄ portfolio decisions, funding, capacity | Two-way |
| Product roadmap & improvement | strategic themes | Into the Product Team |
| Product engineering | approved standards | Into the Product Team |
| Pricing & subscriptions | billing data, including each subscription's end at off-boarding or retirement | Out to the Management Team |
| New product & ontology proposals | proposals ⇄ venture, succession & failure decisions | Two-way |
| Consensus decisions & escalation | limits, contract signature; a matter the team still cannot agree after Business Support's facilitation, by a Coaching & Advice member outside the debate who helps the team reach consensus, for the Management Team's decision, with the team's withdrawal of the escalation when it reaches consensus itself (binding only on a decision that belongs to the team, once the team and Business Support's facilitation have both failed to reach consensus; on a hiring decision it is input, and the matter goes back to the team, which must still reach consensus), and the decision back, with the board of directors' answer on the Management Team's referral (The Board, E-0 to E-3, 10 December 2026) | Two-way |
| Profit participation allocation | bonus allocations ⇄ failing bonus items, with reasons | Two-way |
| Membership & hiring | hiring procedures & conditions ⇄ hires | Two-way |
| Purchasing & outside services | purchases for payment | Out to the Management Team |
| Consensus decisions & escalation | Emergency referrals to the Management Team; its emergency declaration and coordination back; the notice that the emergency is closed (open register 3, pt3-037) | Two-way |
| SRE | First and final reports of actions taken after customer data is lost or corrupted without a security breach | Out to the Management Team |
| Product succession & continuity | Cover for a product whose team cannot run it | Into the Product Team |
| Customer support | Approved outside messages in a declared emergency, which the team delivers to its own customers | Into the Product Team |
| Project management | Mandatory cross-team changes and their dates from the Management Team; progress back | Two-way |
| Purchasing & outside services | Contracts with vendors every product depends on, and the published list of shared vendors; the team orders under a shared vendor's contract through Procurement and holds no separate contract with that vendor for what it covers (no approval gate added) | Two-way |
| Product engineering | Trade-compliance programme from the Management Team; the product's classification back (the screening is on the Sales & customer contracts row; Q-032) | Two-way |
| Customer support | Status of service stopped or resumed for non-payment, for the team to see | Into the Product Team |
| Consensus decisions & escalation | Code of conduct and conflict-of-interest rule | Into the Product Team |
| Team budget & P&L | Expense, company-card and supplier spend reported against the team's budget | Into the Product Team |
| Customer success & accounts | Service credits and refunds the team has decided, to be issued through central billing | Out to the Management Team |
| Membership & hiring | A team member's resignation, passed on for the employment side | Out to the Management Team |
| Product engineering | Requests for an exception to an approved standard; the decision back | Two-way |
| SRE | The risk from the team's own AI agents; risk insight back | Two-way |
| SRE | Results of the team's recovery tests, to Enterprise risk, for the corporate continuity plan; a report, never a gate (fourth open register, mgmt4-056 row 3) | Out to the Management Team |
| Consensus decisions & escalation | The Management Team's decision on an escalated matter (binding only on a decision that belongs to the team, once the team and Business Support's facilitation have both failed to reach consensus; on a hiring decision it is input, and the matter goes back to the team, which must still reach consensus), the board of directors' answer on the Management Team's referral, and notice that the matter has stalled; direction on a risk treatment the team and Enterprise risk did not agree, returned to the team (Q-030) | Into the Product Team |
| Profit participation allocation | Corporate bonus rules | Into the Product Team |
| Team budget & P&L | The team's agreed budget, registered | Out to the Management Team |
| Team budget & P&L | Actuals from the books, including issued credits and refunds as costs | Into the Product Team |
| Team budget & P&L | Funding requests; the decision back | Two-way |
| Team budget & P&L | Budget items above the team limit, for decision | Out to the Management Team |
| Purchasing & outside services | Above-limit purchases for decision and signature; the decision (a recorded exception, or declined with reasons) and the signature result back (open register 3, pt3-031, conflict A11) | Two-way |
| Responsibilities & TMLUs | Request for emergency (break-glass) access to a critical account, authorised by a holder of a different role, to Workplace technology & support; the record of the use back (open register 3, mgmt3-041) | Two-way |
| Business analytics | Billing and revenue data for the team's own product only, as collected by the billing service (invoices, payments, subscriptions, credits and refunds, chargebacks, stops and resumptions), read-only; not the booked revenue, which comes from the books; customer personal data only as Business Support's privacy policy allows, from Revenue collection & billing operations (open register 3, pt3-048) | Into the Product Team |
| Sales & customer contracts | Above-limit customer contracts for signature; the signed contract or reasons back | Two-way |
| Sales & customer contracts | Trade-screening referrals; the result back | Two-way |
| Sales & customer contracts | Requests for chargeback evidence; the evidence back | Two-way |
| Pricing & subscriptions | Agreed prices and plans, and the withdrawal of a retired product's plans, for configuration in central billing, without re-checking the price; the acceptance of the hand-over (configured, or returned with reasons) back, from Revenue collection & billing operations' Billing service configuration (open register 2, pt2-030) | Two-way |
| Pricing & subscriptions | Requests for a price outside the team pricing limit; the answer back | Two-way |
| Customer success & accounts | End of a subscription stopped past the set period, for off-boarding | Into the Product Team |
| Customer success & accounts | Customer disputes that have become claims; requests for a service-credit decision in a settlement, and the decision back | Two-way |
| Customer support | A customer's dispute of a stop for non-payment | Out to the Management Team |
| Product succession & continuity | Final invoices of ended vendors, and the cards that pay them | Out to the Management Team |
| Purchasing & outside services | Requests to screen a vendor at selection | Out to the Management Team |
| Project management | The team's one approved risk report per cycle ("no risk" when none), with the team's own vendor risk and the periodic financial risk inside; risk insight back (decided 9 December 2026, leftover L3; the Management map's row is unchanged) | Two-way |
| Membership & hiring | Places offered to people affected by a collective measure | Out to the Management Team |
| Membership & hiring | Exit feedback in aggregate | Into the Product Team |
| Membership & hiring | An agreed move between teams, the member's agreement, or its withdrawal | Out to the Management Team |
| Membership & hiring | Requests for an unpublished role | Out to the Management Team |
| Membership & hiring | Notice that Product portfolio management is forming the team's first members or rebuilding the team, which starts the team's cooperation (The Board, 13 December 2026, contract-table review G1-104, G1-105) | Into the Product Team |
| Membership & hiring | Members' objections to a rebuild, with reasons; answers on record | Two-way |
| Membership & hiring | The team's account for a rebuild: how many members remain, which responsibilities are held or left uncovered, and what the product needs to stay supported; no member is named unless the account cannot be given otherwise (The Board, 13 December 2026) | Out to the Management Team |
| Membership & hiring | Each formed member who has joined the team: the person's identity and published role, once the joining is recorded (The Board, 13 December 2026) | Into the Product Team |
| Membership & hiring | Notice that the formation or rebuild has ended and membership decisions are the team's again: the team can reach consensus and the formed members' TMLUs are agreed (Strategy & Governance 12 and 4) (The Board, 13 December 2026) | Into the Product Team |
| Membership & hiring | Notice of any departure (in a termination, when the member is told) | Into the Product Team |
| Membership & hiring | The hire handed over on the first day, from Talent acquisition | Into the Product Team |
| Responsibilities & TMLUs | The fact of a long absence, and notice of return or non-return (never the reason) | Into the Product Team |
| Responsibilities & TMLUs | The original TMLU of a member when a termination case concerning the member starts, to Governance (the team keeps its own originals otherwise; the person covering the governance role stores it) (CONFIRMATIONS point 2, 10 December 2026) | Out to the Management Team |
| Responsibilities & TMLUs | Notice from Employment & separation that a termination case under the TMLU procedures concerning a member has started, sent after the member has been told, and that the original TMLU is to be handed to Governance; never the grounds; its own message, separate from the departure notice (Board answer C-01; Q-036, round 3) | Into the Product Team |
| Customer success & accounts | Above-limit credit or refund: the team's request, to Governance; Governance's recorded exception or decline back (Q-093) | Two-way |
| The subdomain that refers (named in the message) | A reserved matter the team refers itself to Compliance, after Business Support's compliant-path design named it reserved (Q-046; referred, not escalated) (fifth open register, mgmt5-015) | Out to the Management Team |
| Product succession & continuity | The report that a retirement's steps are done, to Product portfolio management; its confirmation that the retirement is complete (data kept under a legal hold or the retention schedule counted as done) back (Q-139) | Two-way |
| Product succession & continuity | The signed terms of a product's sale or spin-off that bind the hand-over (what transfers, to whom, and by when) and the approved IP assignment, from Product portfolio management; never the price or negotiation papers (fourth open register, pt4-066) | Into the Product Team |

### Business Support Team

The team is Business Support's customer. Everything here is a service the team requests, or a security or privacy policy with help to meet it.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Purchasing & outside services | service catalog, service levels | Two-way |
| Team budget & P&L | usage reports | Into the Product Team |
| Team budget & P&L | expense, budget and funding advice (pricing advice has its own rows; Q-089) | Two-way |
| Sales & customer contracts | contract drafts for deals | Two-way |
| Product roadmap & improvement | compliant-path design | Two-way |
| Membership & hiring | people-practice training ⇄ feedback on the materials, a new or rebuilding team's request for hiring readiness | Two-way |
| Membership & hiring | screened candidates; the team's request for screening and notice that its hiring has ended | Two-way |
| Responsibilities & TMLUs | coaching | Two-way |
| Consensus decisions & escalation | conflict coaching | Two-way |
| Responsibilities & TMLUs | TMLU negotiation & reviews; fact-only notice that the first TMLU is recorded | Two-way |
| Purchasing & outside services | sourcing and vendor advice; the team's optional request for budget and limit guidance, with its planned buying and, only if it chooses, its budget line and amount (fourth open register, pt4-052) | Two-way |
| Product engineering | security policies | Into the Product Team |
| DevOps | access requests | Two-way |
| Knowledge acquisition & practitioner research | privacy requirements | Into the Product Team |
| Marketing | marketing methods, templates, training | Into the Product Team |
| Business analytics | analytics methods, training | Into the Product Team |
| SRE | incident handling | Two-way |
| Customer success & accounts | The customer off-boarding process the team carries out | Into the Product Team |
| Customer success & accounts | Data rules for customer off-boarding (what is returned, kept or deleted), and the privacy policy that governs it | Into the Product Team |
| Project management | Kaizen and gemba walks for sharing process improvements between teams, and requests for a walk | Two-way |
| SRE | Help when customer data is lost or corrupted without a security breach | Into the Product Team |
| SRE | Help with a non-breach data loss when personal data is involved | Into the Product Team |
| Customer success & accounts | Advice on what a contract obliges when a service credit or refund is considered, and on customer renewals | Into the Product Team |
| Customer success & accounts | Advice on the financial effect of a service credit or refund | Into the Product Team |
| Team budget & P&L | team P&L explained and the issued profit participation (Profit participation allocation reads them there) (open register 2, bss2-021; Q-089) | Into the Product Team |
| Consensus decisions & escalation | Facilitation and a check of remaining steps, after the request through service request intake; notice that help has ended, back | Two-way |
| SRE | Agreed security events, forwarded through the team's observability | Out to the Business Support Team |
| SRE | Agent activity, for security monitoring | Out to the Business Support Team |
| SRE | Exception for data other than synthetic or masked data in a sandbox | Into the Product Team |
| Customer support | Customer security reports out of hours | Out to the Business Support Team |
| Product engineering | Dependency-watch findings and shipped-component inventory | Out to the Business Support Team |
| Product engineering | Single vulnerability notice | Into the Product Team |
| Product engineering | Requests for an exception to a security policy; the decision back | Two-way |
| Product engineering | Confirmation that a hardening closes the cause, while the incident is open | Into the Product Team |
| Customer success & accounts | Breach decision for customers; "notice delivered", or a failed delivery (after the retry on the account's other recorded contact), per customer back for the breach record (open register 2, pt2-019) | Two-way |
| Knowledge acquisition & practitioner research | Privacy referral of research or assessment work | Out to the Business Support Team |
| Knowledge acquisition & practitioner research | Retention schedule and legal holds for research records, from Records management & retention; the report that research records were kept or disposed of, back (fifth open register, pt5-065) | Two-way |
| Team budget & P&L | Dispute of a figure in an explained P&L (Q-095) | Out to the Business Support Team |
| Sales & customer contracts | Customer contracts for the check of the team's approval and the standard terms (no value limit); signature under delegated authority when the terms are standard, or routing to the Management Team when they are not; the signature result back, or the contract returned with the reason when a listed signer declines (open register 2, bss2-026) | Two-way |
| Purchasing & outside services | Vendor contracts for the signature-limit check, which confirms only that the results that apply to the route are on record, without judging them; a team's own vendor contract within its limits needs no Procurement supplier risk result (decided 9 December 2026, open point 2); signature within the limit, and the signature result back | Two-way |
| Purchasing & outside services | Requests for support with a single team vendor's exit | Out to the Business Support Team |
| DevOps | Notice to suspend disposal and the hold check at disposal (one list of holders per team), including legal holds to preserve before a product's switch-off | Into the Product Team |
| SRE | Retention periods for AI agent logs and decision telemetry, and legal holds that pause their disposal, from Records management & retention; the disposal record, back on request (The Board, 14 December 2026) | Two-way |
| Product succession & continuity | Signed contract-ending notices | Into the Product Team |
| Product succession & continuity | Approved data rules for a retirement | Into the Product Team |
| Product succession & continuity | Receivers' access granted, and the handing-over team's revoked | Into the Product Team |
| Contracts & MCP tool catalog | Security and privacy policies a provisional agent tool exposure is checked against | Into the Product Team |
| Catalog stewardship & change control | The approved inventory, for recording the bundle as Durion IP by notice; licence advice for the bundle, on the team's request (Q-129) | Two-way |
| Catalog stewardship & change control | The approved assessment of a wrong entry | Into the Product Team |
| Domain modeling & context mapping | Advice on authorizing reuse of a registered model | Two-way |
| Membership & hiring | Notice of the hand-over, which triggers the applicant-record transfer | Out to the Business Support Team |
| Membership & hiring | Member count, to Service usage & demand reporting, at the end of the reporting period, as a number only with no names, for the small-group rule; only yes or no ("fewer than 5") enters the usage report (fourth open register, bss4-056) | Out to the Business Support Team |
| Membership & hiring | Fitting recruiting partners with the sourcing advice and the check results (vendor security and privacy impact; passed, not passed or not yet done; no assessment detail); the team's request for a search or for engagement help back (open register 3, bss3-025); the agreed terms and the signed partner contract back (a terms summary and the contract record's reference, not the contract text) (fifth open register, bss5-054) | Two-way |
| Purchasing & outside services | Summary of an incident's outcome and the notification decision, without the incident record, from Security operations & incident response and Privacy & data protection; a conditional input, never a precondition | Into the Product Team |
| DevOps | What the vendor contract obliges on the return of data, from Contract ending and transfer support | Into the Product Team |
| Purchasing & outside services | Vendor management advice: supplier-risk guidance and checklist, on request, for the team's own vendor contract (advice only, no gate) | Into the Product Team |
| Purchasing & outside services | Licence advice, an optional input to a team's purchase (advice only, never a gate) | Into the Product Team |
| Membership & hiring | The single-holder flag from the privileged access register, for the team's side of a departure and its handover | Into the Product Team |
| Product design & UX | Notice to suspend disposal and the hold check at disposal (one list of holders per team) | Into the Product Team |
| DevOps | Quality expectations (advice) and data-problem assessments for customer data inside the product | Into the Product Team |
| The subdomain that asked (named in the message) | Compliant alternatives to a legal question raised in method help, from Regulatory & compliance advisory; one team-level row, the receiving subdomain named in the message (open register decision bss-064; open register 2, bss2-035) | Into the Product Team |
| Purchasing & outside services | Request for a vendor check and the vendor's evidence, to Security policy & risk; the signed-off result back, as advice before the team's choice and not an approval of the purchase (Q-100; Board answer C-27) | Two-way |
| New product & ontology proposals | Pricing advice for a proposed product, on request; the advice back (Q-089) | Two-way |
| Pricing & subscriptions | Pricing advice: the request from Price setting (and Revenue expectation forecasting); the advice back (Q-089) | Two-way |
| SRE | The AI agent's identity suspended by Identity & access management once triage confirms an incident, after the team's halt control has stopped the agent; the team's request to reinstate it, once the Security incident responder agrees, and the reinstatement back (DMS 3) | Two-way |
| Consensus decisions & escalation | Requests for a catalog service, to Service catalog & service levels (service request intake), raised by a person; acknowledgement and routing back (Coaching & Advice 4) | Two-way |
| Product roadmap & improvement | Request for compliant-path design, to Service catalog & service levels; acknowledgement and routing back | Two-way |
| Consensus decisions & escalation | Business Support's offer of consensus facilitation when a new team starts; the team accepts by a request through service request intake (Coaching & Advice 4) | Into the Product Team |

### Technical Team

The Technical Team runs nothing for the team. It provides practices, tooling, reusable assets and people, and generalizes what the team discovers.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Local innovation | innovations discovered locally ⇄ adoption report; from Generalization & validation through Product Team innovation intake, the outcome and credit of a shared innovation, the experiment's findings and the meaning query, with the team's answer back as advice (it does not bind the team to adopt the result) (open register 2, tech2-044 and pt2-054) | Two-way |
| Product engineering | packaged reusable assets; for a packaged innovation outside the maintained reusable set, a fault warning, then the corrected package or notice of withdrawal, from Packaging & dissemination; advice, the team decides (steward survey EI 3; open register, tech-046; The Board, R-47) | Into the Product Team |
| Product engineering | technology transfer support; the method for a mandatory change, as help to meet it (fourth open register, tech4-060) | Two-way |
| Domain modeling & context mapping | ontology methods, coaching | Into the Product Team |
| Knowledge acquisition & practitioner research | practitioner research methods ⇄ method pilots run in the team's research, de-identified findings | Two-way |
| Catalog stewardship & change control | specification & contract templates | Into the Product Team |
| Catalog stewardship & change control | ontology validation tooling ⇄ shared quality results and method experience, by the team's choice | Two-way |
| Knowledge acquisition & practitioner research | domain agent methods | Into the Product Team |
| Contracts & MCP tool catalog | MCP generators | Into the Product Team |
| Product engineering | reference architectures, and notice when one is withdrawn | Into the Product Team |
| Product engineering | technical standards; a request for a standard, a revision or a retirement, into the one intake (Q-123; open register 3, tech3-032) | Two-way |
| Product engineering | frameworks, standard billing integration | Into the Product Team |
| Product design & UX | design methods & systems | Into the Product Team |
| Domain modeling & context mapping | shared model registry; originating team governs; registry and data catalog difference notice to the governing team | Two-way |
| Catalog stewardship & change control | The product's proposed prefix, checked against the registry by the team, and the new prefix entry the team records there; the registry approves nothing (fourth open register, pt4-064) | Two-way |
| DevOps | pipeline tooling, CI checks and release practice (Q-126); lessons from release incidents back (DevOps capacity planning reaches the reliability and observability practices through this row and the SRE row); the tooling for a mandatory change, as help to meet it (fifth open register, mgmt5-026) | Two-way |
| DevOps | A warning of a fault in delivery tooling, from API documentation & contract tooling; advice, DevOps decides (fourth open register, tech4-056) | Into the Product Team |
| SRE | reliability and observability practices & tooling (recovery, incident and capacity-planning practice); lessons from incidents back | Two-way |
| Membership & hiring | members available for selection; for a member the team has selected and who consents to the move, the hand-over of the member's skills and remaining development needs, with the member taking part (C-29; fourth open register, tech4-070) | Into the Product Team |
| Customer success & accounts | Tools that automate customer off-boarding | Into the Product Team |
| Product engineering | Notice when an AI model provider changes a model or ends support | Into the Product Team |
| Catalog stewardship & change control | The method for checking that a rule is right | Into the Product Team |
| Catalog stewardship & change control | The method for correcting a wrong catalog entry (approved versions, including revised or withdrawn ones), offered after the team's rule correctness review, from Ontology engineering methods; using it is optional (open register 3, tech3-036) | Into the Product Team |
| SRE | A validation run the team chooses to host in its sandbox, from Generalization & validation: the item to validate and the checks to run in; the outcome of the run back (open register 3, tech3-034) | Two-way |
| SRE | Masked product material for a sandbox, with its masking statement, to Tools-development sandboxes (C-05, P-21; fifth open register, pt5-059, bss5-041) | Out to the Technical Team |
| SRE | Masked product material for reverse engineering, with its masking statement, to Ontology engineering methods; tooling reads inside the team's environment (C-05, P-69; fifth open register, pt5-059) | Out to the Technical Team |
| Purchasing & outside services | Requests for a build-or-buy evaluation and a vendor and licence assessment; the assessment back | Two-way |
| SRE | Agent evaluation tooling | Into the Product Team |
| Product engineering | Agent evaluation tooling | Into the Product Team |
| Local innovation | Harvested ontology of a retired product | Out to the Technical Team |
| Knowledge acquisition & practitioner research | Labelled draft proposals from a running product's code and stories, at the team's request | Into the Product Team |
| Product engineering | Architecture decision records the team chooses to share | Out to the Technical Team |
| Product engineering | Shipped-component records, read for adoption; component adoptions recorded in the recommendation and adoption register by the adopting team's Product engineer (R-28; fourth open register, pt4-061) | Out to the Technical Team |
| Membership & hiring | Views on advancement and transfer criteria | Out to the Technical Team |
| Membership & hiring | Requests for a mentor for a directly hired member; the mentoring service back | Two-way |
| Customer onboarding & education | Accessibility practice guidance for help content and training | Into the Product Team |
| SRE | Agent confirmation and halt controls from Automation & agent tooling, applied and operated by the team | Into the Product Team |
| Domain modeling & context mapping | Notice of every new version, fault or withdrawal of an adopted shared model, from Shared semantic model registry; the team decides when to act and records the risk, and the version it chooses goes back for the registry's record (Product Ontology 16; fourth open register, tech4-063) | Two-way |

## Candidate roles by domain

The candidate roles in the knowledge graph and the domains each works in: a solid line to the role's home domain, a dashed line to each other domain it also works in. None is agreed; the roles, their responsibilities and their capabilities are listed in [`role-map.md`](role-map.md).

<!-- generated-diagrams:roles -->
<a href="diagrams/role-map.svg"><img src="diagrams/role-map.svg" alt="Product Team roles by domain: 31 roles, 71 links to the domains they work in; all accepted" width="100%"></a>
<!-- /generated-diagrams:roles -->

## Editing the diagrams

The tables in this file are the source of the diagrams for subdomain links, external parties and other Durion teams, and [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml) is the source of the role diagram and of the subdomains' domains. These diagrams, and the image blocks above that show them, are generated: never edit them by hand. Edit the table (or the graph), then run from the repository root:

```sh
python3 scripts/generate_diagrams.py
```

It writes the `.dot` files in [`diagrams/`](diagrams/) and, where Graphviz is installed, their SVGs. Keep each table in step and with the matching rows in the other teams' context maps. Two diagrams stay hand-kept: `domain-map.dot` and `domain-coupling.dot`. After editing one, regenerate its SVG from the `diagrams/` folder:

```sh
dot -Tsvg domain-coupling.dot -o domain-coupling.svg
```

## Next steps

When this map is agreed:
1. Add the connections above to [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml), which already holds the domains and subdomains.
2. Record the delegated and reserved decisions, and the limits once they are set, as knowledge-catalog entries. They become the basis of the proposed team constitution.

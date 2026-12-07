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

<a href="diagrams/subdomain-connections.svg"><img src="diagrams/subdomain-connections.svg" alt="Product Team subdomain connections: 41 links between 27 subdomains in seven domains" width="100%"></a>

Click the diagram to open it full size.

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
| Customer Experience → Product Evolution | Customer–supplier | Feedback and needs shape the roadmap. |
| Product Evolution ↔ Product Development | Partnership | The roadmap sets priorities; building surfaces discoveries. |
| Product Evolution → Product Ontology | Customer–supplier | Scope changes and new proposals start with the model. |
| Management → Product Evolution | Consensus | The roadmap and proposals are collective decisions. |
| Business Support → Management | **ACL in the team** | Coaching and advice support the team's own process; the team keeps its own TMLUs. |
| Business Support → Finance | **Open host service** | Advice on pricing, expenses and budgets; the team decides. |
| Technical Team → Product Development and Product Ontology | **Open host service** | Methods, tooling and reusable assets, adopted by demonstrated value. The team stays accountable for its ontology and its product. |
| Management Team → Product Evolution | Reserved decisions | Ventures, succession and failure are decided by the Management Team. |
| Management Team → Product Development | **Conformist** | Approved standards and security and legal constraints only. |

## 3. External parties

Every external interface goes through an anti-corruption layer: a customer's terms, a channel's formats or a provider's API are translated at the edge, and never become the product's model.

<a href="diagrams/context-map-external.svg"><img src="diagrams/context-map-external.svg" alt="Product Team external parties: nine external parties and the subdomains they deal with" width="100%"></a>

Click the diagram to open it full size.

| External party | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Customers | Sales & customer contracts | orders, contracts | Two-way |
| Customers | Customer support | support requests | Two-way |
| Customers | Customer success & accounts | renewals, reviews | Two-way |
| Prospects | Marketing | interest, leads | Two-way |
| Domain practitioners | Knowledge acquisition & practitioner research | interviews, observation | Two-way |
| Industry reference sources standards · manuals · regulations | Knowledge acquisition & practitioner research | reference material | Into the Product Team |
| Marketing channels & agencies | Marketing | campaigns | Two-way |
| Outside service providers | Purchasing & outside services | services within limits | Two-way |
| Candidates | Membership & hiring | applications, interviews | Two-way |
| Billing service provider | Pricing & subscriptions | subscriptions, invoices | Two-way |
| Cloud & technology providers | DevOps | hosting, services | Two-way |

## 4. Other Durion teams

<a href="diagrams/context-map-teams.svg"><img src="diagrams/context-map-teams.svg" alt="Product Team interfaces with the Management, Business Support and Technical Teams" width="100%"></a>

Click the diagram to open it full size.

### Management Team

The Management Team sets direction, limits and standards, keeps the books, and holds reserved decisions. It is not a line manager.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Product roadmap & improvement | product results ⇄ portfolio decisions, funding, capacity | Two-way |
| Product roadmap & improvement | strategic themes | Into the Product Team |
| Product engineering | approved standards | Into the Product Team |
| DevOps | delivery risk; risk insight back | Two-way |
| Pricing & subscriptions | billing data | Out to the Management Team |
| New product & ontology proposals | proposals ⇄ venture, succession & failure decisions | Two-way |
| Consensus decisions & escalation | limits, contract signature, escalations | Two-way |
| Profit participation allocation | bonus allocations | Out to the Management Team |
| Membership & hiring | hiring procedures & conditions ⇄ hires | Two-way |
| Purchasing & outside services | purchases for payment | Out to the Management Team |
| Consensus decisions & escalation | Emergency referrals to the Management Team; its emergency declaration and coordination back | Two-way |
| SRE | Report of actions taken after customer data is lost or corrupted without a security breach | Out to the Management Team |
| Product succession & continuity | Cover for a product whose team cannot run it | Into the Product Team |
| Customer support | Approved outside messages in a declared emergency, which the team delivers to its own customers | Into the Product Team |
| Project management | Mandatory cross-team changes and their dates from the Management Team; progress back | Two-way |
| Purchasing & outside services | Contracts with vendors every product depends on | Into the Product Team |
| Product engineering | Trade-compliance programme and screening from the Management Team; the product's classification back | Two-way |
| Customer support | Status of service stopped or resumed for non-payment, for the team to see | Into the Product Team |
| Consensus decisions & escalation | Code of conduct and conflict-of-interest rule | Into the Product Team |
| Team budget & P&L | Expense and company-card spend reported against the team's budget | Into the Product Team |
| Customer success & accounts | Service credits and refunds the team has decided, to be issued through central billing | Out to the Management Team |
| Membership & hiring | A team member's resignation, passed on for the employment side | Out to the Management Team |
| Product engineering | Requests for an exception to an approved standard; the decision back | Two-way |
| SRE | The risk from the team's own AI agents; risk insight back | Two-way |

### Business Support Team

The team is Business Support's customer. Everything here is a service the team requests, or a security or privacy policy with help to meet it.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Purchasing & outside services | service catalog, service levels | Two-way |
| Team budget & P&L | usage reports | Into the Product Team |
| Profit participation allocation | team P&L explained, profit participation | Into the Product Team |
| Team budget & P&L | pricing, expense, budget and funding advice | Two-way |
| Sales & customer contracts | contract drafts for deals | Two-way |
| Product roadmap & improvement | compliant-path design | Two-way |
| Membership & hiring | people-practice training | Into the Product Team |
| Membership & hiring | screened candidates | Two-way |
| Responsibilities & TMLUs | coaching | Two-way |
| Consensus decisions & escalation | conflict coaching | Two-way |
| Responsibilities & TMLUs | TMLU negotiation & reviews | Two-way |
| Purchasing & outside services | sourcing and vendor advice | Into the Product Team |
| Product engineering | security policies | Into the Product Team |
| DevOps | access requests | Two-way |
| Knowledge acquisition & practitioner research | privacy requirements | Into the Product Team |
| Marketing | marketing methods, training | Into the Product Team |
| Business analytics | analytics methods, training | Into the Product Team |
| SRE | incident handling | Two-way |
| Customer success & accounts | The customer off-boarding process the team carries out | Into the Product Team |
| Customer success & accounts | Data rules for customer off-boarding (what is returned, kept or deleted) | Into the Product Team |
| Project management | Kaizen and gemba walks for sharing process improvements between teams | Two-way |
| SRE | Help when customer data is lost or corrupted without a security breach | Into the Product Team |
| SRE | Help with a non-breach data loss when personal data is involved | Into the Product Team |
| Customer success & accounts | Advice on what a contract obliges when a service credit or refund is considered | Into the Product Team |
| Customer success & accounts | Advice on the financial effect of a service credit or refund | Into the Product Team |

### Technical Team

The Technical Team runs nothing for the team. It provides practices, tooling, reusable assets and people, and generalizes what the team discovers.

| Subdomain | What flows | Direction |
| --- | --- | --- |
| Local innovation | innovations discovered locally | Out to the Technical Team |
| Product engineering | packaged reusable assets | Into the Product Team |
| Product engineering | technology transfer support | Two-way |
| Domain modeling & context mapping | ontology methods, coaching | Into the Product Team |
| Knowledge acquisition & practitioner research | practitioner research methods | Into the Product Team |
| Catalog stewardship & change control | specification & contract templates | Into the Product Team |
| Catalog stewardship & change control | ontology validation tooling | Into the Product Team |
| Knowledge acquisition & practitioner research | domain agent methods | Into the Product Team |
| Contracts & MCP tool catalog | MCP generators | Into the Product Team |
| Product engineering | reference architectures | Into the Product Team |
| Product engineering | technical standards | Into the Product Team |
| Product engineering | frameworks, standard billing integration | Into the Product Team |
| Product design & UX | design methods & systems | Into the Product Team |
| Domain modeling & context mapping | shared model registry; originating team governs | Two-way |
| DevOps | pipeline tooling, CI checks | Into the Product Team |
| SRE | observability practices & tooling | Into the Product Team |
| Membership & hiring | members available for selection | Into the Product Team |
| Customer success & accounts | Tools that automate customer off-boarding | Into the Product Team |
| Product engineering | Notice when an AI model provider changes a model or ends support | Into the Product Team |
| Catalog stewardship & change control | The method for checking that a rule is right | Into the Product Team |

## Editing the diagrams

The diagrams are generated from the Graphviz sources in [`diagrams/`](diagrams/). Edit a `.dot` file, then regenerate its SVG from this folder:

```sh
dot -Tsvg diagrams/context-map-teams.dot -o diagrams/context-map-teams.svg
```

Keep the tables in this file in step with the `.dot` files, and with the matching rows in the other teams' context maps.

## Next steps

When this map is agreed:
1. Add the connections above to [`../knowledge-graph/graph.yaml`](../knowledge-graph/graph.yaml), which already holds the domains and subdomains.
2. Record the delegated and reserved decisions, and the limits once they are set, as knowledge-catalog entries. They become the basis of the proposed team constitution.

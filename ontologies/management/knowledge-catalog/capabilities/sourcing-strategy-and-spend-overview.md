---
id: mgmt:catalog/capability/sourcing-strategy-and-spend-overview
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/sourcing-strategy-and-spend-overview]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement; Finance & Investor Relations, Payables; Decisions from review, "Who runs workplace technology and buys for the corporation?")
  - ontologies/management/domain-models/context-map.md (Procurement and Payables; Procurement and Workplace technology & support; Suppliers and Procurement; design rules on Product Teams)
  - ontologies/management/domain-models/journey-map.md (Managing a corporate vendor from selection to exit, stage 1; Reviewing company-wide vendor spend, stages 2 and 3)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, basis "proposal"; roles and journeys; none agreed)
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/vendor-sourcing-and-selection
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-083)
---

# Sourcing strategy and spend overview

Sets how the corporation approaches its buying categories and keeps a company-wide view of what is spent with which vendors.

## Where it sits

Procurement subdomain, Shared Operations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The graph records the capability on the basis of a proposal, not of the domain map's wording; the domain map gives Procurement "buying for the corporation and managing its vendors".

What sits elsewhere, by the graph edges of the capability:

- What was paid to each supplier: Payables (Finance & Investor Relations).
- A Product Team's own purchases and vendors: Purchasing & outside services (Product Team).
- Advice to Product Teams that uses the overview: Sourcing & purchasing (Business Support Team).
- Choosing a supplier for a need: vendor sourcing and selection (Procurement).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Corporate buyer (`mgmt:role/corporate-buyer`).
- Contributing: Workplace technology planner (`mgmt:role/workplace-technology-planner`; workplace technology buying categories from the plan).

## How it is done

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: the spend view is compiled by rule and AI can draft category approaches; a role holder approves the strategy.

## Starts when

- In *Managing a corporate vendor from selection to exit*, stage 1, "Requirements and sourcing": a corporate need calls for a new vendor (the journey's trigger), and the category approach and the spend overview are used beside vendor sourcing and selection.
- In *Reviewing company-wide vendor spend*, stages 2 and 3: a review point in the Management Team's own planning is reached, and payments and team purchases have been collected (stage 1).

## Ends when

A current spend overview is compiled and a category approach the Corporate buyer has approved stands (outcome of *Reviewing company-wide vendor spend*: "A current spend overview and category approach, shared with Business Support's procurement advice"). The sharing itself is the next stage of that journey.

## Exceptions

Settled by a recorded decision:

- A category approach is taken to bind a Product Team's own buying. It does not: Product Teams place their own orders and manage their own vendors within their limits ([buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md), point 2), and the only constraints a team must accept as they are, are Management-approved standards, Business Support's security and privacy policies, and legal and financial obligations (context-map design rules). The journey map records the same as a gap: any approach that would bind Product Teams' own buying needs a recorded decision.
- The capability is asked to choose a supplier, place an order or pay. None is done here: those are vendor sourcing and selection, corporate purchasing and Payables (same policy, points 1 and 3).
- A Product Team is asked to report its purchases for the overview. It is not: the overview shows team purchases from Payables' records, with no new duty on teams (decisions-steward-survey.md, Shared Operations 8; needs agreement from `pt-finance`).
- A risk is seen with a vendor a Product Team uses. It goes to Enterprise risk, and nothing about the team's vendor is decided here (Shared Operations 8).

Following from the capability's candidate mode (not a decision):

- The Corporate buyer has not approved a category approach, or declines it: no approach stands.

Not settled; each is an open question:

- What the buying categories are.
- How Payables' records, which hold what was paid and what the teams bought themselves, reach Procurement, and how a team vendor's risk reaches Enterprise risk: no context-map row carries either.
- To whom the overview may show a Product Team's own purchases.
- Whether sourcing for a need must follow the approved category approach.
- Whether a payee can be a person, so that the overview would carry personal data.

## Rules it depends on

- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): points 1, 2 and 3.
- [Spend is reported back to each team against its budget](../policies/spend-reported-back-to-each-team.md) (Management Team, draft). Linked for the neighbouring fact only: Payables reports each team's spend back to that team; nothing there makes it a source for a company-wide overview.
- The context-map design rules on Product Teams (Management context map; `CLAUDE.md`, "Context-map design rules"; no catalog entry): a category approach is not a constraint a Product Team must accept.
- The limits for outside buying (Governance; Management glossary, "Delegated limits"). Not yet defined, so no rule can be linked.

## Used by

- `mgmt:journey/corporate-vendor-lifecycle` (*Managing a corporate vendor from selection to exit*), stage 1, "Requirements and sourcing".
- Management journey map: *Reviewing company-wide vendor spend*, stage 2 "Consolidation of the overview" and stage 3 "Setting of the category approach".

## Specification

[`../specifications/sourcing-strategy-and-spend-overview.feature`](../specifications/sourcing-strategy-and-spend-overview.feature)

## Contract

[`../contracts/sourcing-strategy-and-spend-overview.md`](../contracts/sourcing-strategy-and-spend-overview.md) (draft). No cross-domain contract was written: no context-map row carries payments from Payables to Procurement, a team's own purchases from a Product Team to Procurement, or the overview from Procurement to Business Support.

## Open questions

1. No context-map row carries what was paid to each supplier from Payables to Procurement; the only row between them runs from Procurement to Payables ("Purchases for payment"). The graph has the source as an edge.
2. Decided (Shared Operations 8): a Product Team's own purchases are shown from Payables' records, with no new duty on teams. Needs agreement from `pt-finance`. No context-map row yet carries Payables' records to Procurement.
3. No context-map row carries the overview or the category approach from Procurement to Business Support's Sourcing & purchasing. Needs agreement from `bss-procurement-advisory`.
4. What the buying categories are, and whether the Workplace technology planner's categories are the only ones named: nothing is recorded.
5. Whether vendor sourcing and selection must follow the approved category approach, or only has it to hand. Stage 1 of *Managing a corporate vendor from selection to exit* names both capabilities with no order.
6. For what period the overview is compiled, how current it must be, and who may read it (the Management Team only, or every team).
7. Whether what the Business Support and Technical Teams buy for themselves is in the overview: the domain map's decision names Product Teams only (policy, open question 3).
8. Whether a payee can be a person (a sole proprietor, or an employee reimbursed through Payables), so that the overview would carry personal data; and whether reimbursed expenses and company-card spend are part of "what is spent with which vendors".
9. The approval rests on the candidate mode; whether the Corporate buyer alone approves a category approach, or the Management Team does by consensus as part of its own planning, is not recorded.
10. "Supplier" and "vendor" are used for the same parties (Management glossary, "Vendor").

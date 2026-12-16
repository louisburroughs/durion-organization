---
id: mgmt:catalog/contract/sourcing-strategy-and-spend-overview
status: accepted
steward: mgmt:role/corporate-buyer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/sourcing-strategy-and-spend-overview
graph_nodes: [mgmt:capability/sourcing-strategy-and-spend-overview]
sources:
  - mgmt:catalog/capability/sourcing-strategy-and-spend-overview
  - mgmt:catalog/specification/sourcing-strategy-and-spend-overview
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/vendor-sourcing-and-selection
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-083)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
---

# Sourcing strategy and spend overview: capability contract

Promises the Management Team a company-wide view of what is spent with which vendors, and a category approach that stands only when the Corporate buyer has approved it; and promises every Product Team that neither the overview nor an approach is a condition of its own buying. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| What was paid to each supplier | Amounts paid, by supplier, for the corporation's purchases | Payables, on the context-map row "Payment records, including teams' own purchases, for the spend overview" (Shared Operations 8) | *Proposed:* Open: a payee may be a person (entry, open question 8) | always |
| The teams' own purchases and vendors | What a Product Team bought for itself and from which vendors | Payables' records, on the same row (Shared Operations 8: no new duty on teams) | *Proposed:* Open: a payee may be a person (entry, open question 8) | always |
| The corporation's purchases and vendors | What Procurement ordered and which vendors it manages | Procurement (corporate purchasing; corporate vendor management) | no | always |
| The workplace technology buying categories | The categories the workplace technology plan calls for | Workplace technology planner (graph, contributing role; Workplace technology & support, same domain) | no | when a category approach covers workplace technology |
| *Proposed.* The review point | That a review is due in the Management Team's own planning | Open (trigger of *Reviewing company-wide vendor spend*) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The spend overview | What is spent with which vendors, company-wide | Procurement (held); Corporate buyer. *Proposed:* Open: other readers (entry, open question 6) | *Proposed:* Open, as the first input |
| The approved category approach | How the corporation approaches a buying category | Procurement (vendor sourcing and selection); *Proposed:* Workplace technology & support | no |
| *Proposed.* The overview and approach, for advice | The same facts, for use when advising Product Teams | Sourcing & purchasing, Business Support Team (graph edge; *Reviewing company-wide vendor spend*, stage 4). Open: no context-map row carries it | Open |
| *Proposed.* The declined category approach | That the Corporate buyer declined a drafted approach | Procurement | no |
| A team vendor's risk | A risk seen in the overview with a vendor a Product Team uses | Enterprise risk (Shared Operations 8). *Proposed:* Open: no context-map row carries it; under L3 a team vendor's risk reaches Enterprise risk in the team's own risk report, and how a risk seen in the overview reaches it is open | no |

## Preconditions

1. What was paid to each supplier for the corporation's purchases is available ("The spend overview shows what the corporation spent with which vendors"; graph edge to Payables).
2. For a category approach to be drafted: a spend overview has been compiled ("A category approach stands once the Corporate buyer has approved it"; *Reviewing company-wide vendor spend*, stage 2 before stage 3).
3. The category approach is for the corporation's own buying (`mgmt:catalog/policy/corporate-buying-sits-in-procurement`, points 1 and 2).

## Guarantees

1. The spend overview shows what the corporation spent with which vendors, compiled from what was paid ("The spend overview shows what the corporation spent with which vendors"). *Proposed:* That it is compiled by rule rests on the candidate secondary mode.
2. *Proposed.* The category approach that stands for a buying category is one the Corporate buyer approved ("A category approach stands once the Corporate buyer has approved it"). Rests on the capability's candidate mode.
3. *Proposed.* No category approach stands before the Corporate buyer has approved it, and a declined one does not stand ("No category approach stands before the Corporate buyer has approved it").
4. Neither the overview nor a category approach is a condition of a Product Team's own buying, and no Product Team's purchase is approved or declined here ("A category approach does not bind a Product Team's own buying").
5. Compiling the overview or approving an approach places no order, chooses no supplier and pays nothing (first scenario; `mgmt:catalog/policy/corporate-buying-sits-in-procurement`, points 1 and 3).
6. The overview shows the teams' own purchases from Payables' records, and no Product Team is asked to supply anything for it (Shared Operations 8; "Team purchases are shown from Payables' records").
7. A risk seen with a vendor a Product Team uses is passed to Enterprise risk; nothing is decided about the team's vendor here (Shared Operations 8; "A team vendor's risk goes to Enterprise risk").

## Error behaviour

Codes marked (existing) are in the Management `contracts/errors.md`; the others are new in this run and reported in its notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The overview is to be compiled and what was paid to suppliers is not available | `mgmt.not-ready.supplier-payments-not-available-for-overview` | No overview is compiled from partial facts presented as whole | Asks again once the payments are available |
| A category approach is to be drafted and no spend overview has been compiled | `mgmt.not-ready.spend-overview-not-compiled` | No approach is drafted | Has the overview compiled first |
| *Proposed.* The category approach is asked for and the Corporate buyer has approved none for the category | `mgmt.not-ready.category-approach-not-approved` | No approach stands (guarantee 3) | Takes the drafted approach to the Corporate buyer |
| *Proposed.* The Corporate buyer declines a drafted approach | `mgmt.declined.category-approach-declined` | The approach does not stand; an earlier approved approach: Open | Changes the draft and proposes again |
| *Proposed.* A category approach is asked about and none has been drafted for the category | `mgmt.not-found.category-approach-not-found` | Nothing is returned | Checks the category asked about |
| A category approach is applied as a condition of a Product Team's own purchase | `mgmt.not-permitted.category-approach-binds-no-product-team` | The Product Team's purchase is not approved or declined here (guarantee 4) | The Product Team buys within its limits; a binding approach needs a recorded decision |
| The capability is asked to choose a supplier or place an order | `mgmt.not-permitted.spend-overview-places-no-order` | Nothing is chosen or ordered (guarantee 5) | Takes the need to vendor sourcing and selection or corporate purchasing |
| *Proposed.* It is needed what the buying categories are | `mgmt.undecided.buying-categories-not-defined` | Open | Stops and raises the open question (entry, open question 4) |
| *Proposed.* It is needed for what period the overview is compiled or who may read it | `mgmt.undecided.spend-overview-period-and-readers` | Open | Stops and raises the open question (entry, open question 6) |
| *Proposed.* The overview or an approach is to be passed to Business Support's procurement advice | `mgmt.undecided.spend-overview-sharing-not-agreed` | Nothing is passed on an assumed link | Stops and raises the open question (entry, open question 3) |
| *Proposed.* It is needed whether sourcing for a need must follow the approved category approach | `mgmt.undecided.category-approach-in-sourcing` | Open | Stops and raises the open question (entry, open question 5) |
| *Proposed.* A payee in the payments is a person and no rule says whether the overview may show it | `mgmt.undecided.person-as-payee-in-spend-overview` | Nothing about the person is shown meanwhile. *Proposed shape:* no scenario covers it | Stops and raises the open question (entry, open question 8) |

## Rules enforced

- `mgmt:catalog/policy/corporate-buying-sits-in-procurement` (points 1, 2 and 3): precondition 3, guarantees 4 and 5 and the two not-permitted errors.
- The context-map design rules on Product Teams (Management context map; no catalog entry): guarantee 4.

## Related capabilities

Edges to other capabilities of `mgmt:journey/corporate-vendor-lifecycle` only.

None reported. Vendor sourcing and selection (`mgmt:capability/vendor-sourcing-and-selection`) is in the same stage. No source shows whether the two run side by side or one follows the other, and whether sourcing must follow the category approach is open (entry, open question 5), so no edge is reported. The later stages (screening, contracting, vendor management) rest on the chosen supplier, not on this capability.

## Links

- Capability entry: [`../capabilities/sourcing-strategy-and-spend-overview.md`](../capabilities/sourcing-strategy-and-spend-overview.md)
- Specification: [`../specifications/sourcing-strategy-and-spend-overview.feature`](../specifications/sourcing-strategy-and-spend-overview.feature)
- Rules: [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review: "Who runs workplace technology and buys for the corporation?"
- Cross-domain contracts it relies on: none written. Payment records, including teams' own purchases, come from Payables on a context-map row (Shared Operations 8); no row carries the overview to Business Support, and a team purchase reaches the overview only through Payables.

## Open questions

1. Decided (Shared Operations 8): payment records, including the teams' own purchases, come from Payables on a context-map row; nothing comes from the Product Teams directly. `mgmt.undecided.spend-overview-sources-not-agreed` and `mgmt.undecided.team-purchases-in-spend-overview` are no longer used (confirm-apply, point 16, 10 December 2026). Still open: the hand-over to Business Support's Sourcing & purchasing has no context-map row (entry, open question 3).
2. Decided (Shared Operations 8): the teams' own purchases are shown from Payables' records, with no new duty on teams, and a team vendor's risk goes to Enterprise risk. Agreement from `pt-finance` given on 9 December 2026 (pt-083): the overview is built from Payables' records of team purchases, adds no reporting duty to the team, and guarantee 10 of the Product Team's `product-purchasing` stands. The row to Enterprise risk is still missing.
3. Guarantees 2 and 3 rest on a candidate mode; who approves a category approach is open (entry, open question 9).
4. Whether a later declined draft leaves an earlier approved approach standing: not recorded.
5. Whether the overview carries personal data (entry, open question 8).
6. What the buying categories are, and the period and readers of the overview (entry, open questions 4 and 6).

---
id: pt:catalog/contract/product-results-reporting
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/product-results-reporting
graph_nodes: [pt:capability/product-results-reporting]
sources:
  - pt:catalog/capability/product-results-reporting
  - pt:catalog/specification/product-results-reporting
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/operating-budget-planning
  - pt:catalog/contract/product-roadmap-improvement-to-product-portfolio-management-product-results
  - mgmt:catalog/capability/capital-allocation
  - mgmt:catalog/contract/investment-case-management
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 19)
---

# Product results reporting: capability contract

Promises the Management Team's Product portfolio management that the product results it receives from a Product Team are the ones the team's accountable role approved, and promises the team that the portfolio decisions, funding and capacity it holds are exactly what the Management Team passed to it. Written for `pt:journey/budget-revision`, stage 4 ("Request for additional funding from the Management Team"); the capability's other journeys were read for inputs and triggers only. The capability sits in **Product roadmap & improvement** (`pt:subdomain/product-roadmap-improvement`). It is a draft of a candidate capability; all roles named are candidates, and the name "product results report" and the grouping into an outward and an inward part are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The product's figures | The figures the report is compiled from. Open: which results, and for which period (open question 2) | Team budget & P&L: the team's P&L reaches Product roadmap & improvement as an agreed message from Team budget & P&L, its one landing point (Product Evolution 19). The context-map row is not yet written (open question 3) | no | always, for a report |
| Usage and results analysis | The team's own analysis of product usage and results for the report | Business analytics; Business analyst (graph; context-map row "usage insights") | no (*Proposed*: stated by kind; open question 7) | Open (open question 2) |
| The role holder's decision on the draft | That the Roadmap steward approves, or declines, the drafted report | Roadmap steward (`pt:role/roadmap-steward`) | no | always, before a report is handed over |
| Portfolio decisions, funding and capacity | What the Management Team has decided about the product in its portfolio, the funding it has set and the capacity it has agreed. Open: what each contains | Product portfolio management (Management Team), over the row "product results ⇄ portfolio decisions, funding, capacity" | no (*Proposed*: capacity names no person; open question 7) | when the Management Team passes them |
| The unplanned need, its cost and the team's decision on reprioritization | The outcome of stages 1 to 3 of `pt:journey/budget-revision` | Team budget & P&L; Team finance steward. Open: no context-map row carries it here, and whether it crosses this link at all is not recorded (open question 1) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The product results report | The product's results, as the Roadmap steward approved them | Product portfolio management (Management Team), over the same row (`pt:catalog/contract/product-roadmap-improvement-to-product-portfolio-management-product-results`) | no |
| Portfolio decisions, funding and capacity, as received | The same facts, recorded as they came | Product roadmap & improvement (kept there) | no |
| Funding and capacity received, for the operating budget | The same facts, read when the team revises its budget | Team budget & P&L. Open: no context-map row carries it (open question 3) | no |
| A request for funding beyond the team's budget | Open: not recorded what it is, or that this capability sends it (open question 1) | Open | no |

## Preconditions

1. Before a report is handed to the Management Team: the Roadmap steward has approved the draft (scenarios "Approved product results go to Product portfolio management" and "A draft the Roadmap steward has not approved does not go to the Management Team"; graph, mode and mode reason; candidate).
2. Before anything is recorded as a portfolio decision, funding or capacity: it has come from Product portfolio management (scenario "Portfolio decisions, funding and capacity are held as they were received"; Management domain map, Product portfolio management; both context maps).

Which inputs must be present before a report is drafted, and whether the team must agree the report by consensus, are Open: no source makes either a condition (open questions 2 and 4).

## Guarantees

1. The product results report handed to Product portfolio management is the one the Roadmap steward approved, and it goes to Product portfolio management and nowhere else (scenario "Approved product results go to Product portfolio management"; context-map row).
2. A draft that is not approved, or is declined, is never handed to the Management Team and does not stand as the report; a report handed over earlier stands as it was sent (scenarios "A draft the Roadmap steward has not approved does not go to the Management Team" and "A draft the Roadmap steward declines does not stand").
3. Portfolio decisions, funding and capacity are held as they were received. The capability never makes, changes or interprets them (scenario "Portfolio decisions, funding and capacity are held as they were received").
4. Recording funding as received changes no budget: the team's operating budget is unchanged until the team agrees a revised budget by consensus (scenario "Funding received does not by itself revise the operating budget"; `pt:catalog/contract/operating-budget-planning`; `pt:catalog/invariant/consensus-not-voting`).

It promises nothing about which results a report holds or how often one is made, about what the Management Team decides or by when, about whether a portfolio decision binds the roadmap, or about how a team asks for funding beyond its budget (open questions 1, 2, 3 and 5). It decides no funding, sets no funding envelope and agrees no budget.

## Error behaviour

New codes are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A report is to be handed over and the Roadmap steward has not approved the draft (precondition 1) | `pt.not-ready.product-results-report-not-approved` | Nothing is handed over (guarantee 2) | Have the draft approved |
| The Roadmap steward declines the draft | `pt.declined.product-results-report-not-accepted` | The draft does not stand; nothing is handed over (guarantee 2) | Change the draft and propose it again |
| A report is looked for and none exists | `pt.not-found.product-results-report-not-found` | Nothing is returned as a report | Have one drafted |
| Portfolio decisions, funding or capacity are looked for and none has been received | `pt.not-found.portfolio-decisions-not-received` | Nothing is returned as received | Open: whether and how the team asks the Management Team (open question 5) |
| Something is put forward for recording as a portfolio decision, funding or capacity and it did not come from Product portfolio management (precondition 2) | `pt.not-permitted.portfolio-decision-not-from-portfolio-management` | It is not recorded as received (guarantee 3) | Take the matter to Product portfolio management |
| A report is to be drafted and it cannot be said which results it must hold or which period it covers | `pt.undecided.product-results-content-undefined` | Open: nothing is fixed | Stop and raise the open question (open question 2) |
| A request for funding beyond the team's budget is to be sent to the Management Team | `pt.undecided.funding-request-route-not-defined` | Open: nothing is sent as a funding request; the product results report is unaffected | Stop and raise the open question (open question 1) |
| Funding or capacity received is to be supplied to Team budget & P&L | `pt.undecided.portfolio-decisions-handover-to-budget-not-agreed` | Open: no context-map row carries it; nothing is passed on an unrecorded link | Stop and raise the open question (open question 3) |
| The team disagrees with a portfolio decision it has received | `pt.undecided.portfolio-decision-contested-by-team` | The decision is held as received (guarantee 3) | Stop and raise the open question (open question 5) |
| The product is not yet profitable and its funding is in question | `pt.undecided.funding-of-unprofitable-product` (existing code) | Open | Stop and raise the open question (Product Team domain map, open question 4) |
| The Management Team has no results to work from | `mgmt.not-ready.product-results-missing` (Management Team's code, investment case management) | No investment case is drafted on assumed results | Have a report drafted, approved and handed over |
| A funding envelope is to change between planning rounds | `mgmt.undecided.funding-envelope-change-between-rounds` (Management Team's code, capital allocation) | Open, on the Management Team's side | Stop and raise the open question |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 4.
- Preconditions 1 and guarantees 1 and 2 rest on the capability's candidate mode in the graph, not on a catalog rule. Precondition 2 and guarantee 3 rest on the Management domain map's wording of Product portfolio management and on both context maps, not on a catalog rule.

## Related capabilities

Edges within `pt:journey/budget-revision` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/operating-budget-planning` | precedes | `pt:capability/product-results-reporting` | Stage 3 before stage 4. Mere order: no precondition here rests on the stage 3 decision (open question 1) |
| `pt:capability/consensus-decision-making` | precedes | `pt:capability/product-results-reporting` | Stage 3 before stage 4. Mere order |
| `pt:capability/trade-off-reporting` | precedes | `pt:capability/product-results-reporting` | Stage 3 before stage 4. Mere order |
| `pt:capability/product-results-reporting` | parallel_with | `mgmt:capability/capital-allocation` | Both in stage 4; the journey's gap says which Management capability decides is not stated, so no source shows either using the other's output |
| `pt:capability/product-results-reporting` | parallel_with | `mgmt:capability/team-spending-decisions` | Both in stage 4; whether that capability applies to Product Teams is unconfirmed (journey map, gap) |
| `pt:capability/product-results-reporting` | precedes | `pt:capability/team-decision-record` | Stage 4 before stage 5. Mere order |

Not reported: a `requires` edge in either direction between this capability and the Management Team's two stage 4 capabilities. The Management Team's capital allocation takes investment cases, not product results, and the investment case is drafted in a capability that is not in this journey.

## Links

- Capability entry: [`../capabilities/product-results-reporting.md`](../capabilities/product-results-reporting.md)
- Specification: [`../specifications/product-results-reporting.feature`](../specifications/product-results-reporting.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): none recorded for this capability.
- Cross-domain contracts it relies on: [`product-roadmap-improvement-to-product-portfolio-management-product-results.md`](product-roadmap-improvement-to-product-portfolio-management-product-results.md) (written with this contract; the Product Team owns the product results it exposes).

## Open questions

For the steward:

1. **How a team asks for funding beyond its budget, and which Management capability decides it** (journey map, gap on stage 4). Whether the statement of the need and its cost travels with the product results, as its own message, or not over this link is not recorded; the Management Team's capital allocation allocates on investment cases only and leaves a change between planning rounds open. The answer would change the stage's capabilities, the fourth output and whether a scenario for a funding request is written. Needs agreement from `mgmt-strategy-governance`, `mgmt-finance-investor-relations` and `pt-finance`.

Parked:

2. **Which results a report holds, how often and for which period**, and which inputs must be present before one is drafted.
3. **No context-map row runs between Product roadmap & improvement and Team budget & P&L**, in either direction. *Partly settled (Product Evolution 19):* the team's P&L comes in as an agreed message from Team budget & P&L; the row is still to be added. Funding and capacity received going out remain open.
4. **Whether the team must agree a report by consensus** before it is handed over, or the Roadmap steward's approval is enough.
5. **What the team may do about a portfolio decision**: ask for one, contest one, or wait; and whether a portfolio decision binds the roadmap (roadmap prioritization contract, open question 5).
6. **"Product results": one meaning or two** across the Business Support and Management glossaries; the Product Team glossary has none.
7. **Whether usage analysis or the capacity received can identify a customer or a person.** If so, the personal-data columns above change. Not reviewed by Data Management & Security.
8. **Whether referrals of a reserved change, risk reports and completion reports** that other journeys send through this capability are product results or their own messages.
9. **What becomes of an earlier report** when a new one is handed over, and how long reports and received decisions are kept. No retention period is recorded.

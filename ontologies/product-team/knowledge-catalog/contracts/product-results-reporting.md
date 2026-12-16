---
id: pt:catalog/contract/product-results-reporting
status: accepted
steward: pt:role/roadmap-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (9)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-01; P-56)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-36; C-08; pt4-032)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-25)
---

# Product results reporting: capability contract

Promises the Management Team's Product portfolio management that the product results it receives from a Product Team are the ones the team's accountable role approved, and promises the team that the portfolio decisions, funding and capacity it holds are exactly what the Management Team passed to it. First written for `pt:journey/budget-revision`, stage 4 ("Request for additional funding from the Management Team"); it is decided that extra funding is a separate funding request to Product portfolio management, where it is decided with Capital planning, so this capability leaves that stage (decisions from the steward survey, Finance 9). The capability's other journeys were read for inputs and triggers only. The capability sits in **Product roadmap & improvement** (`pt:subdomain/product-roadmap-improvement`). The capability and the roles named are accepted (approval rounds 3 and 4a); the name "product results report" and the grouping into an outward and an inward part are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The product's figures | The figures the report is compiled from. *Proposed:* Open: which results, and for which period (open question 2) | Team budget & P&L: the team's P&L reaches Product roadmap & improvement as an agreed message from Team budget & P&L, its one landing point (Product Evolution 19). Context-map row "The team's P&L" (Product Evolution 19) | no | always, for a report |
| *Proposed.* Usage and results analysis | The team's own analysis of product usage and results for the report | Business analytics; Business analyst (graph; context-map row "usage insights") | no (*Proposed*: stated by kind; open question 7) | Open (open question 2) |
| The role holder's decision on the draft | That the Roadmap steward approves, or declines, the drafted report | Roadmap steward (`pt:role/roadmap-steward`) | no | always, before a report is handed over |
| Portfolio decisions, funding and capacity | What the Management Team has decided about the product in its portfolio, the funding it has set and the capacity it has agreed. *Proposed:* Open: what each contains | Product portfolio management (Management Team), over the row "product results ⇄ portfolio decisions, funding, capacity" | *Proposed:* no (*Proposed*: capacity names no person; open question 7) | when the Management Team passes them |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The product results report | The product's results, as the Roadmap steward approved them | Product portfolio management (Management Team), over the same row (`pt:catalog/contract/product-roadmap-improvement-to-product-portfolio-management-product-results`) | no |
| Portfolio decisions, funding and capacity, as received | The same facts, recorded as they came | Product roadmap & improvement (kept there) | no |
| *Proposed.* Funding and capacity received, for the operating budget | The same facts, read when the team revises its budget | Team budget & P&L. Open: no context-map row carries it (open question 3) | no |

## Preconditions

1. Before a report is handed to the Management Team: the Roadmap steward has approved the draft (scenarios "Approved product results go to Product portfolio management" and "A draft the Roadmap steward has not approved does not go to the Management Team"; graph, mode and mode reason; candidate).
2. Before anything is recorded as a portfolio decision, funding or capacity: it has come from Product portfolio management (scenario "Portfolio decisions, funding and capacity are held as they were received"; Management domain map, Product portfolio management; both context maps).

Which inputs must be present before a report is drafted, and whether the team must agree the report by consensus, are Open: no source makes either a condition (open questions 2 and 4).

## Guarantees

1. The product results report handed to Product portfolio management is the one the Roadmap steward approved, and it goes to Product portfolio management and nowhere else (scenario "Approved product results go to Product portfolio management"; context-map row).
2. A draft that is not approved, or is declined, is never handed to the Management Team and does not stand as the report; a report handed over earlier stands as it was sent (scenarios "A draft the Roadmap steward has not approved does not go to the Management Team" and "A draft the Roadmap steward declines does not stand").
3. Portfolio decisions, funding and capacity are held as they were received. The capability never makes, changes or interprets them (scenario "Portfolio decisions, funding and capacity are held as they were received").
4. Recording funding as received changes no budget: the team's operating budget is unchanged until the team agrees a revised budget by consensus (scenario "Funding received does not by itself revise the operating budget"; `pt:catalog/contract/operating-budget-planning`; `pt:catalog/invariant/consensus-not-voting`).
5. It sends no request for funding beyond the team's budget, and a product results report is never treated as one: extra funding is a separate funding request to Product portfolio management, where it is decided with Capital planning (scenario "A request for extra funding does not travel as product results"; Finance 9).

6. A product that is not yet profitable is reported against its own funding envelope, which the Management Team set at the investment decision from the costed business model and releases in phases, reviewing it at each one (third open register P-01, bss3-049, 10 December 2026; draft). A report that shows missed milestones, losses beyond the envelope over a set number of periods, or a team that cannot keep the product supported is input to a review in Product portfolio management, never an automatic decision (P-56, pt3-061). The figures are set per venture at authorization; unless the authorization says otherwise, the review opens when losses exceed the envelope for two consecutive quarters or a milestone is missed by more than one quarter (fourth open register P-36 and C-08, The Board, 11 December 2026; draft; figures not checked against a Durion number; the default kept by fifth open register P-25, pt5-070, The Board, 11 December 2026, and rechecked after the first venture's results). The report states the results; it opens no review and closes nothing itself (scenario "A product not yet profitable is reported against its own envelope", fourth open register pt4-032).

It promises nothing about which results a report holds or how often one is made, about what the Management Team decides or by when, or about whether a portfolio decision binds the roadmap (open questions 2, 3 and 5). It decides no funding, sets no funding envelope and agrees no budget. `pt.undecided.funding-of-unprofitable-product` is no longer raised here (P-01).

## Error behaviour

New codes are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A report is to be handed over and the Roadmap steward has not approved the draft (precondition 1) | `pt.not-ready.product-results-report-not-approved` | Nothing is handed over (guarantee 2) | Have the draft approved |
| The Roadmap steward declines the draft | `pt.declined.product-results-report-not-accepted` | The draft does not stand; nothing is handed over (guarantee 2) | Change the draft and propose it again |
| *Proposed.* A report is looked for and none exists | `pt.not-found.product-results-report-not-found` | Nothing is returned as a report | Have one drafted |
| *Proposed.* Portfolio decisions, funding or capacity are looked for and none has been received | `pt.not-found.portfolio-decisions-not-received` | Nothing is returned as received | Open: whether and how the team asks the Management Team (open question 5) |
| Something is put forward for recording as a portfolio decision, funding or capacity and it did not come from Product portfolio management (precondition 2) | `pt.not-permitted.portfolio-decision-not-from-portfolio-management` | It is not recorded as received (guarantee 3) | Take the matter to Product portfolio management |
| *Proposed.* A report is to be drafted and it cannot be said which results it must hold or which period it covers | `pt.undecided.product-results-content-undefined` | Open: nothing is fixed | Stop and raise the open question (open question 2) |
| *Proposed.* Funding or capacity received is to be supplied to Team budget & P&L | `pt.undecided.portfolio-decisions-handover-to-budget-not-agreed` | Open: no context-map row carries it; nothing is passed on an unrecorded link | Stop and raise the open question (open question 3) |
| *Proposed.* The team disagrees with a portfolio decision it has received | `pt.undecided.portfolio-decision-contested-by-team` | The decision is held as received (guarantee 3) | Stop and raise the open question (open question 5) |
| *Proposed.* The Management Team has no results to work from | `mgmt.not-ready.product-results-missing` (Management Team's code, investment case management) | No investment case is drafted on assumed results | Have a report drafted, approved and handed over |
| *Proposed.* A funding envelope is to change between planning rounds | `mgmt.undecided.funding-envelope-change-between-rounds` (Management Team's code, capital allocation) | Open, on the Management Team's side | Stop and raise the open question |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 4.
- Preconditions 1 and guarantees 1 and 2 rest on the capability's candidate mode in the graph, not on a catalog rule. Precondition 2 and guarantee 3 rest on the Management domain map's wording of Product portfolio management and on both context maps, not on a catalog rule.

## Related capabilities

Edges in the graphs.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/financial-risk-reporting` | parallel_with | `pt:capability/product-results-reporting` | Management journey map. Both in stage 1; no source shows either using the other's output |
| `pt:capability/product-health-assessment` | parallel_with | `pt:capability/product-results-reporting` | Management journey map. Both at stage 1; both draw on the product's results; no source shows the judgement using the report or travelling in it |
| `pt:capability/innovation-sharing` | precedes | `pt:capability/product-results-reporting` | Product Team journey map (Retiring a product). Journey stage 8 before stage 9; mere order |
| `pt:capability/product-p-l-review` | precedes | `pt:capability/product-results-reporting` | Product P&L review contract; this contract, open question 3. Stage 1 before stage 2. Not requires: no context-map row carries the reading to Product roadmap & improvement |
| `pt:capability/account-health-monitoring` | parallel_with | `pt:capability/product-results-reporting` | Product Team journey map. Both stage 1 of Reviewing product health and continuity; neither uses the other's output |
| `mgmt:capability/business-model-development` | parallel_with | `pt:capability/product-results-reporting` | `mgmt:journey/business-model-revision` stage 1. Both are used in stage 1; no source gives an order |

The edges first reported here were all within `pt:journey/budget-revision`, which this capability leaves (Finance 9): any edge the graph holds between it and `pt:capability/operating-budget-planning`, `pt:capability/consensus-decision-making`, `pt:capability/trade-off-reporting`, `mgmt:capability/capital-allocation`, `mgmt:capability/team-spending-decisions` or `pt:capability/team-decision-record` for that journey is to be removed in the graph.

## Links

- Capability entry: [`../capabilities/product-results-reporting.md`](../capabilities/product-results-reporting.md)
- Specification: [`../specifications/product-results-reporting.feature`](../specifications/product-results-reporting.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): none recorded for this capability.
- Cross-domain contracts it relies on: [`product-roadmap-improvement-to-product-portfolio-management-product-results.md`](product-roadmap-improvement-to-product-portfolio-management-product-results.md) (written with this contract; the Product Team owns the product results it exposes).

## Open questions

For the steward:

1. *Settled (Finance 9):* extra funding is a separate funding request to Product portfolio management, where it is decided with Capital planning; it does not cross as product results and this capability leaves stage 4 of the budget revision journey (guarantee 5). Which Product Team capability sends the request is not named. *Confirmed by The Board (open register 2, confirmation 9, 10 December 2026):* Product portfolio management answers the request with Capital planning, and the event and its Product Team receiver are named; the request is sent from Team budget & P&L (`budget-tracking-and-variance` and `operating-budget-planning` emit `extra-funding-requested`), whose agent `pt-finance` names the receiver; this capability is not the receiver unless that naming says so, and the row "Funding or capacity received is to be supplied to Team budget & P&L" (`pt.undecided.portfolio-decisions-handover-to-budget-not-agreed`) stays open for the funding envelope and the capacity received. Earlier text: **How a team asks for funding beyond its budget, and which Management capability decides it** (journey map, gap on stage 4). Whether the statement of the need and its cost travels with the product results, as its own message, or not over this link is not recorded; the Management Team's capital allocation allocates on investment cases only and leaves a change between planning rounds open. The answer would change the stage's capabilities, the fourth output and whether a scenario for a funding request is written. Needs agreement from `mgmt-strategy-governance`, `mgmt-finance-investor-relations` and `pt-finance`.

Parked:

2. **Which results a report holds, how often and for which period**, and which inputs must be present before one is drafted.
3. **No context-map row runs between Product roadmap & improvement and Team budget & P&L**, in either direction. *Partly settled (Product Evolution 19):* the team's P&L comes in as an agreed message from Team budget & P&L; the row "The team's P&L" carries it. Funding and capacity received going out remain open.
4. **Whether the team must agree a report by consensus** before it is handed over, or the Roadmap steward's approval is enough.
5. **What the team may do about a portfolio decision**: ask for one, contest one, or wait; and whether a portfolio decision binds the roadmap (roadmap prioritization contract, open question 5).
6. **"Product results": one meaning or two** across the Business Support and Management glossaries; the Product Team glossary has none.
7. **Whether usage analysis or the capacity received can identify a customer or a person.** If so, the personal-data columns above change. Not reviewed by Data Management & Security.
8. **Whether referrals of a reserved change, risk reports and completion reports** that other journeys send through this capability are product results or their own messages.
9. **What becomes of an earlier report** when a new one is handed over, and how long reports and received decisions are kept. No retention period is recorded.

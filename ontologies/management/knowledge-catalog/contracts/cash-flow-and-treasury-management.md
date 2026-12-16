---
id: mgmt:catalog/contract/cash-flow-and-treasury-management
status: accepted
steward: mgmt:role/treasurer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/cash-flow-and-treasury-management
graph_nodes: [mgmt:capability/cash-flow-and-treasury-management]
sources:
  - mgmt:catalog/capability/cash-flow-and-treasury-management
  - mgmt:catalog/specification/cash-flow-and-treasury-management
  - mgmt:catalog/contract/capital-allocation
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations other 19)
---

# Cash flow and treasury management: capability contract

Promises capital allocation and the rest of Finance & Investor Relations that the forecast of available cash and funding sources is a cash forecast built from the cash receipts, the actuals and the headroom on the credit facilities and approved by a role holder, and promises Enterprise risk that a funding gap or commitment the forecast shows is reported to it as financial exposure, at once when a shortfall is above the risk appetite (Finance & Investor Relations 4). It covers the forecast, its tracking and that report; it moves no cash.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The cash receipts | Collected cash (context map: "Cash receipts") | Revenue collection & billing operations (same domain) | no | always |
| The actuals | Spending and results as recorded in the books (Management glossary; context map: "Actuals"). *Proposed:* Open: whether figures of an open period may be used (entry, open question 5) | Accounting & financial reporting (same domain) | no | always |
| The borrowing capacity of the credit facilities in place | Facility headroom, which the forecast tracks (Finance & Investor Relations 4). *Proposed:* Open: in what form it enters (entry, open question 3) | Capital planning (credit facility management; same subdomain) | no | always |
| The risk appetite | The appetite a shortfall is measured against (Governance drafts, the board approves; Management Decisions from review, 7 December 2026) | Governance, through Enterprise risk | no | when a shortfall shows |
| The approval, or *Proposed:* the decline, of a prepared forecast | A role holder's decision on the forecast | Treasurer (`mgmt:role/treasurer`). *Proposed:* Open: who may approve (entry, open question 7) | no | always, before a forecast stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved cash forecast | The forecast of available cash and funding sources (`mgmt:journey/portfolio-capital-allocation`, stage 2). *Proposed:* Open: what it contains (entry, open question 2) | Capital planning (held there; used by capital allocation, capital allocation contract, Inputs) | no |
| The cash plan against cash receipts and actuals | The tracking of the plan (context map: "Plans are tracked against actuals") | Treasurer | no |
| Financial exposure | A funding gap or a commitment the forecast shows, in Finance's own terms (context map: "Financial exposure") | Enterprise risk (cross-domain contract below) | no |
| *Proposed.* The cash plan payment runs are made within | Open: payment runs are scheduled in payment run planning; what it takes from the forecast is not written here | Capital planning (payment run planning; same subdomain) | no |

No input or output is a fact about a named customer or a named person (entry, Personal data).

## Preconditions

1. The cash receipts have been supplied (context map, Revenue collection & billing operations to Capital planning; specification, "No forecast is built without the cash receipts and the actuals").
2. The actuals have been supplied from the books (context map, Accounting & financial reporting to Capital planning; same scenario).
3. For a report of financial exposure: an approved cash forecast exists (specification, "A funding gap or commitment is reported to Enterprise risk as financial exposure").
4. The headroom on the credit facilities in place has been supplied (Finance & Investor Relations 4; specification, "The forecast tracks receipts, facility headroom and shortfalls").

## Guarantees

1. Once a role holder has approved it, the cash forecast built from the cash receipts and the actuals is the forecast of available cash and funding sources and is available to capital allocation ("An approved cash forecast is available to capital allocation").
2. *Proposed.* A prepared forecast does not stand, and is given to nobody as the cash forecast, until a role holder has approved it ("A prepared forecast does not stand until a role holder approves it"; rests on the capability's candidate mode).
3. No cash forecast is built without both the cash receipts and the actuals ("No forecast is built without the cash receipts and the actuals").
4. The cash plan stands against the cash receipts and actuals supplied after it; the tracking never changes the cash receipts or the actuals ("The cash plan is tracked against cash receipts and actuals").
5. A funding gap or a commitment an approved forecast shows is passed to Enterprise risk as financial exposure, in Finance's own terms, once a role holder has approved the report ("A funding gap or commitment is reported to Enterprise risk as financial exposure").
6. Nothing in this contract moves cash; the release of a payment run sits in Treasury controls administration (Finance & Investor Relations 4).
7. The forecast tracks receipts, facility headroom and shortfalls ("The forecast tracks receipts, facility headroom and shortfalls").
8. A shortfall above the risk appetite is reported at once, not left to the next periodic report ("A shortfall above the risk appetite is reported at once").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The cash receipts or the actuals have not been supplied | `mgmt.not-ready.cash-receipts-or-actuals-missing` | No forecast is built (guarantee 3) | Obtains the missing input, then starts again |
| The cash forecast is to be reported from, or, *Proposed:* is asked for or is to be relied on, and no role holder has approved it | `mgmt.not-ready.cash-forecast-not-approved` | Nothing is given as the cash forecast (guarantee 2) | Takes the prepared forecast to approval |
| *Proposed.* The role holder declines a prepared forecast | `mgmt.declined.cash-forecast-not-approved` | The forecast does not stand; an earlier approved forecast, if any, stays as it was | Has the forecast prepared again and proposes it |
| *Proposed.* The cash forecast is asked for and none has been prepared | `mgmt.not-found.cash-forecast-not-prepared` | Nothing is returned as a forecast | Asks for a forecast to be prepared |
| A movement of cash is asked for | None: it is passed to Treasury controls administration (Finance & Investor Relations 4) | No cash is moved here (guarantee 6) | Asks Treasury controls administration |
| *Proposed.* What the forecast must contain (horizon, periods, how a credit facility's capacity enters it) is needed and not defined | `mgmt.undecided.cash-forecast-content-not-defined` | Nothing is assumed | Stops and raises the open question (entry, open questions 2 and 3) |
| *Proposed.* The actuals supplied are for a period that is not closed | `mgmt.undecided.open-period-figures-in-forecast` | Open | Stops and raises the open question (entry, open question 5) |
| The forecast shows a shortfall above the risk appetite | None: the report is made at once (guarantee 8) | The exposure is reported to Enterprise risk at once; the immediate report to Governance follows on Enterprise risk's side | Nothing further here |
| *Proposed.* What counts as financial exposure, or when it is reported, is needed and not defined | `mgmt.undecided.financial-exposure-content-not-defined` | Nothing is assumed | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- Management context map, section 1, "Cash receipts" and "Actuals" to Capital planning (no catalog entry): preconditions 1 and 2, guarantees 3 and 4.
- Management context map, section 1, Capital planning to Enterprise risk, "Financial exposure" (no catalog entry): guarantee 5.
- The capability's candidate mode (graph: "a role holder approves the forecast and any movement of cash"): guarantee 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Allocating capital and funding envelopes across the product portfolio*.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Capital allocation (`mgmt:capability/capital-allocation`) | requires | Cash flow and treasury management | Its precondition 3 (a forecast of available cash and funding sources exists) holds only because this capability produced the approved forecast (capital allocation contract; journey stage 2) |
| Cash flow and treasury management | requires | Credit facility management (`mgmt:capability/credit-facility-management`) | Precondition 4: the forecast takes in facility headroom (Finance & Investor Relations 4). Replaces the earlier `parallel_with` |
| Investment case management (`mgmt:capability/investment-case-management`) | precedes | Cash flow and treasury management | Order only: stage 1 comes before stage 2 in the journey map; nothing is handed over |

## Links

- Capability entry: [`../capabilities/cash-flow-and-treasury-management.md`](../capabilities/cash-flow-and-treasury-management.md)
- Specification: [`../specifications/cash-flow-and-treasury-management.feature`](../specifications/cash-flow-and-treasury-management.feature)
- Rules: none in the catalog; the context-map rows above.
- Decisions: Management domain map, Decisions from review, "Who keeps the corporation's own records and the list of who may bind it": Capital planning operates the bank controls under Governance's authority.
- Cross-domain contracts it relies on: [`capital-planning-to-enterprise-risk-financial-exposure`](capital-planning-to-enterprise-risk-financial-exposure.md) (draft). The link Governance to Capital planning ("Signing authority and the bank mandate") has no contract; it is Governance's to write.

## Open questions

1. Release of cash sits in Treasury controls administration, by a role separate from scheduling and paying (Finance & Investor Relations 4); this contract no longer raises `mgmt.undecided.cash-movement-authority-not-defined`.
2. What the forecast contains beyond receipts, facility headroom and shortfalls, and in what form the headroom enters (entry, open questions 2 and 3).
3. The inputs from Revenue collection & billing operations and Accounting & financial reporting, and the outputs to capital allocation and payment run planning, stay inside Finance & Investor Relations, which may share a model; no cross-domain contract is needed for them.
4. Who may approve a forecast, and what a planning round does after a decline (entry, open question 7 and Exceptions).
5. Whether this contract holds for the capability's other uses (payment runs, payroll, profit share funding, wind-down, continuity planning): not written here.
6. The immediate report of a shortfall above appetite reaches Enterprise risk on the existing "Financial exposure" row; the cross-domain contract carries it in its Exposed row.

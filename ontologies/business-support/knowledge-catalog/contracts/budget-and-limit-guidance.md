---
id: bss:catalog/contract/budget-and-limit-guidance
status: accepted
steward: bss:role/sourcing-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/budget-and-limit-guidance
graph_nodes: [bss:capability/budget-and-limit-guidance]
sources:
  - bss:catalog/capability/budget-and-limit-guidance
  - bss:catalog/specification/budget-and-limit-guidance
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/policy/alternatives-when-a-plan-does-not-fit
  - bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
  - bss:catalog/contract/pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance other 16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-054)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-034)
  - ontologies/management/domain-models/decisions-steward-survey.md (D-07, R-31)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (bss4-020)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-052)
---

# Budget and limit guidance: capability contract

Promises a team that asks for it guidance on how what it plans to buy fits within its budget and within the outside-buying limits the Management Team sets, handed back as advice. It never promises, and never returns, an approval, a refusal, an order, a payment or a change to a limit. Written for `pt:journey/operating-budget-setting`, stage 4; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for guidance | That a team asks for budget and limit guidance (entry, "Starts when") | Purchasing & outside services (Product Team), over the row "sourcing and vendor advice", sent by the team's optional `pt:operation/product-purchasing/request-budget-and-limit-guidance` (fourth open register pt4-052). In this journey the stage names the Team finance steward, whose budget work sits in Team budget & P&L (Open question 3) | no | always |
| Planned buying | What the team plans to buy from outside and what it expects it to cost (specification, Background) | Purchasing & outside services (Product Team) | no. A vendor may be a sole trader, recorded by trading name only, with privacy requirements applying (C-02, bss5-061); whether that changes this flag is open (Open question 7) | always |
| The team's budget | Only the budget line and amount the team shares with its request (glossary, "Team budget (for sourcing advice)"). While the budget is being set, the team's draft (guarantee 8; Finance 5) | The team itself, with its request (Purchasing & outside services, Product Team). Nothing of a team's budget passes automatically from Pricing, budgeting & expense advisory (third open register bss3-034, 10 December 2026) | no. Whether a budget shows any member's own pay is not recorded (row "team budgets" contract, open question 4) | when the team shares it; when missing, the budget part is "not given, values missing" (guarantee 7) |
| The published outside-buying limits | The limits within which a team may buy from outside, as the service catalog publishes them (domain map, Decisions from review) | Service catalog & service levels (Business Support). No context-map row carries them to this subdomain (Open question 5) | no | when they have values; they have none yet, and the limits part is then "not given, values missing" (guarantee 6) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Guidance on fit within the budget | How the planned buying fits within the team's budget, including that it does not fit when it does not | Purchasing & outside services (Product Team) | no |
| Guidance on fit within the limits | How the planned buying fits within the published outside-buying limits, each limit stated as published | Purchasing & outside services (Product Team) | no |
| Pointer to alternatives | When the buying does not fit the budget: that funding, phasing or cost alternatives are available from Financial Advisory. The alternatives themselves come from Funding and phasing options (`bss:capability/funding-and-phasing-options`) | Purchasing & outside services (Product Team) | no |
| Above a limit, with the route | When the planned buying is above a published outside-buying limit: that it is above that limit, and that a purchase above the limit is decided as one recorded exception by the Management Team's Above-limit purchase decision (`mgmt:capability/above-limit-purchase-decision`), where the CEO decides and the Corporate secretary records the exception and returns it to the team (D-07; R-31) | Purchasing & outside services (Product Team) | no |
| Guidance not given, values missing | That the guidance on the limits, the budget or both was not given because the values are missing; the journey goes on (decisions-steward-survey.md, Procurement Advisory 2) | Purchasing & outside services (Product Team) | no |
| *Proposed.* Record of the guidance | Open (entry, open question 10), except that a "not given, values missing" result is recorded (Procurement Advisory 2) | Open | Open |

## Preconditions

1. The team has asked for the guidance. Nothing requires a team to ask (policy `procurement-advice-is-advisory`; context map, "Enable, don't gate").
2. The team has stated what it plans to buy (specification, Background).

The team's budget and the published outside-buying limits are not preconditions: when either is missing, that part of the guidance is recorded as "not given, values missing" and the journey goes on (Procurement Advisory 2; guarantees 6 and 7). The limits are published by Delegated limits publication (`bss:capability/delegated-limits-publication`, no catalog entry yet), from limits the Management Team sets; the budget reaches this subdomain only as the budget line and amount the team shares with its request, and nothing of it passes automatically (bss3-034).

## Guarantees

1. The team receives guidance on how its planned buying fits within its budget and within the published outside-buying limits. Scenario: "A team is shown how its planned buying fits within its budget and the published limits".
2. The decision on what to buy, and the order, stay with the team; the capability ends with guidance, never an approval or a refusal, and no approval from Business Support is needed for a purchase within the team's limits. Scenario: "The team buys; the guidance approves nothing and orders nothing".
3. It places no order, pays nothing and charges the team nothing for the guidance. Same scenario; domain map, scope decisions "Procurement" and "Funding".
4. Each outside-buying limit is stated as the service catalog publishes it; the guidance never sets, changes or waives a limit. Scenario: "Guidance states the limits as published and changes none"; domain map, Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?".
5. Planned buying that does not fit the budget is stated as such and comes with a pointer to the funding, phasing or cost alternatives Financial Advisory sets out; the choice among them stays with the team. Scenario: "Planned buying that does not fit the budget leads to alternatives, not a refusal".
6. When the outside-buying limits have no values, the guidance on the limits is recorded as "not given, values missing", no purchase is presented as within or above a limit, and the journey goes on. Scenario: "Limits with no values are recorded as not given and the journey goes on"; Procurement Advisory 2.
7. When no budget exists to guide within, the guidance on the budget is recorded as "not given, values missing", no fit within a budget is stated, and the journey goes on. Scenario: "No budget to guide within is recorded as not given and the journey goes on"; Procurement Advisory 2.
8. While the operating budget is being set, the guidance is given on the team's draft budget (drafted in Team budget & P&L) and before the team agrees the budget by consensus. Product Team decisions-steward-survey.md, Finance 5. No scenario yet.
9. No guidance is given to the team until the Sourcing advisor has reviewed it; the review is of the guidance and never of the team's purchase, order or budget. Scenario: "The guidance is reviewed by a person before the team receives it"; Product Team decision Finance other 16; open register bss-054.
10. Where the planned buying is above a published outside-buying limit, the guidance states that, and points the team to the route for a decision above its limit: the team sends the purchase to the Management Team's Above-limit purchase decision, where the CEO approves that one case as a recorded exception or declines it, and the Corporate secretary records it and returns it to the team (Management decisions D-07 and R-31; fourth open register bss4-020). The guidance sends nothing on the team's behalf, never presents the purchase as approved or refused, and waives no limit; the alternatives of guarantee 5 stay open to the team. Scenario: "Planned buying above a limit is pointed to the above-limit route".

"Does not fit the budget" (guarantee 5), "above a limit, with the route" (guarantee 10) and "not given, values missing" (guarantees 6 and 7) are outputs, not errors.

## Error behaviour

Codes are defined in [`errors.md`](errors.md) where marked existing; the others are new and in this run's notes. No scenario covers any of these; the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The team has not stated what it plans to buy (precondition 2) | `bss.not-ready.planned-buying-not-stated` | No guidance is given; nothing is decided for the team | States the planned buying, then asks again |
| *Proposed.* The request comes from a team that is not a Product Team | `bss.undecided.advice-for-other-teams` (existing) | Open | Open: entry open question 8 |
| *Proposed.* The review afterwards finds guidance already given to be wrong | `bss.undecided.guidance-found-wrong-at-review` | Open; the team's decision stays its own | Open: Open question 4 |
| *Proposed.* Guidance is looked for and none has been given | `bss.not-found.no-budget-and-limit-guidance-given` | Nothing is returned as guidance | Asks for the guidance |

A budget the team has not shared is not an error either: `bss.undecided.team-budget-handover-to-sourcing` is retired (bss3-034); the team shares the budget line and amount with its request, or the budget part is "not given, values missing". Limits with no values and a missing budget are no longer errors: they give the output "not given, values missing" (guarantees 6 and 7). Which budget to guide within while the budget is being set is no longer an error either: it is the team's draft (guarantee 8; Finance 5). Planned buying above a published limit is no longer an error: the route is recorded (D-07, R-31) and the guidance points to it (guarantee 10), so `bss.undecided.purchase-above-outside-buying-limit` is no longer cited here (fourth open register bss4-020).

## Rules enforced

- `bss:catalog/policy/procurement-advice-is-advisory`: precondition 1, guarantees 2, 3 and 4.
- `bss:catalog/policy/alternatives-when-a-plan-does-not-fit`: guarantee 5 (this capability points to the alternatives; Financial Advisory sets them out).
- `pt:catalog/invariant/consensus-not-voting`: guarantee 2, where the team's decision is a collective one on its budget.

## Related capabilities

Edges within `pt:journey/operating-budget-setting`, and the two rows marked for `bss:journey/purchase-advice`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/budget-and-limit-guidance` | parallel_with | `bss:capability/budget-planning-advice` | Same stage 4, "Budget advice from Business Support"; neither is named as the other's input |
| `bss:capability/budget-and-limit-guidance` | parallel_with | `bss:capability/expense-advice` | Same stage 4. Nothing of a team's budget passes from Expense advice automatically; the team shares the budget line and amount with its request (bss3-034), so not `requires` |
| `bss:capability/budget-and-limit-guidance` | parallel_with | `bss:capability/funding-and-phasing-options` | Same stage 4. Guarantee 5 points to it; not `triggers`, because asking for alternatives is the team's choice |
| `pt:capability/operating-budget-planning` | precedes | `bss:capability/budget-and-limit-guidance` | Stage 3, drafting of the operating budget, before stage 4: the guidance is given on the draft (Finance 5) |
| `pt:capability/commitment-and-capacity-matching` | precedes | `bss:capability/budget-and-limit-guidance` | Stage 2 comes before stage 4; no output of it is named as a precondition |
| `bss:capability/team-usage-reporting` | precedes | `bss:capability/budget-and-limit-guidance` | Stage 2 comes before stage 4; no output of it is named as a precondition |
| `bss:capability/budget-and-limit-guidance` | precedes | `pt:capability/product-purchasing` | `bss:journey/purchase-advice`: guidance on limits (stage 6) before the team places its order (stage 7). Basis: decisions-steward-survey.md, Procurement Advisory 2 (guidance is its own stage after the comparison; if values are missing it is recorded as "not given, values missing" and the journey goes on), so not `requires` |
| `bss:capability/budget-and-limit-guidance` | precedes | `pt:capability/consensus-decision-making` | `bss:journey/purchase-advice`: guidance on limits (stage 6) before the team decides (stage 7). Basis: decisions-steward-survey.md, Procurement Advisory 2; the decision stays the team's, so not `requires` |
| `bss:capability/quote-comparison` | precedes | `bss:capability/budget-and-limit-guidance` | `bss:journey/purchase-advice`: the guidance is its own stage after the comparison (Procurement Advisory 2) |

In `bss:journey/purchase-advice` the guidance is its own stage after the comparison of vendor quotes (Procurement Advisory 2): `bss:capability/quote-comparison` precedes this capability there.

Stage 2 collects "purchasing costs", which is where the planned buying (precondition 2) would come from, but no capability at stage 2 produces them, so no `requires` edge is reported.

## Links

- Capability entry: [`../capabilities/budget-and-limit-guidance.md`](../capabilities/budget-and-limit-guidance.md)
- Specification: [`../specifications/budget-and-limit-guidance.feature`](../specifications/budget-and-limit-guidance.feature)
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md); [`../policies/alternatives-when-a-plan-does-not-fit.md`](../policies/alternatives-when-a-plan-does-not-fit.md); [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Business Support domain map, scope decisions "Procurement", "Funding" and "Buying services from outside"; Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?" and "Who buys, and who advises?"
- Cross-domain contracts it relies on: [`sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md), over the row "sourcing and vendor advice" (written in this run); [`pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets.md`](pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets.md), over the row "team budgets" (exists; under bss3-034 nothing passes automatically, only what the team shares with its request). The published limits reach the team over [`service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md`](service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md); no row brings them to this subdomain.

## Open questions

For the steward (the answer would change a stage or a specification outcome):

1. Settled: the budget to guide within while the next is being set is the team's draft (guarantee 8; Finance 5). Where no budget exists, Procurement Advisory 2 settles it: "not given, values missing" and the journey goes on.
2. Settled: what follows when planned buying is above an outside-buying limit. The team may send it to the Management Team's Above-limit purchase decision (D-07; the CEO decides, the Corporate secretary records and returns it, R-31); guarantee 10 and one scenario state it (fourth open register bss4-020; entry, open question 4). Stage 3 of `bss:journey/over-limit-purchase-advice` is settled (fifth open register): the `uses` edge to `mgmt:capability/team-spending-decisions` goes, `above-limit-purchase-decision` stays as the decision with `above-limit-contract-signature` beside it as the step that follows (bss5-049), and `mgmt:role/financial-controller` leaves the stage, the CEO deciding the exception and the Corporate secretary recording it and returning it to the team (The Board, R-05, bss5-072). The graph change is the steward's.
3. Where the guidance arrives in the team: the row lands in Purchasing & outside services, while the budget is drafted in Team budget & P&L (entry, open question 2). Who gives it is settled: stage 4 names the Sourcing advisor beside the Pricing and budget advisor (round 4b).
4. Settled in part: the guidance reaches the team after a person has reviewed it (guarantee 9; open register bss-054). What follows when the review finds guidance wrong stays open (entry, open question 5).

Parked:

5. No context-map row carries the published limits from Service catalog & service levels to Sourcing & purchasing advice (entry, open question 4).
6. Whether this capability also guides on pricing limits, and which teams may ask (entry, open questions 7 and 8).
7. Whether a planned purchase can name an individual; if so, the input is personal data (entry, open question 9).
8. The record of the guidance and the service level (entry, open question 10).

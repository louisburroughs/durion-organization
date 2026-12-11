---
id: bss:catalog/capability/budget-and-limit-guidance
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/budget-and-limit-guidance]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/product-team/knowledge-graph/graph.yaml
  - bss:catalog/policy/procurement-advice-is-advisory
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance other 16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-054)
  - ontologies/management/domain-models/decisions-steward-survey.md (D-07, R-31)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (bss4-020)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-052)
---

# Budget and limit guidance

Advises a team on how to buy within its budget and the outside-buying limits the Management Team sets. The guidance informs the team; what to buy, from whom, and whether to buy at all stay with the team.

This entry is a draft of a **candidate** capability (`props.status: candidate`, `basis: map` in the graph). Nothing here is agreed until the steward approves it.

## Where it sits

Subdomain **Sourcing & purchasing advice**, in the **Procurement Advisory** domain of the Business Support Team (`bss:subdomain/sourcing-purchasing`). The domain map gives the subdomain "Helping a team work out what to buy and how: sourcing options, comparing quotes and buying within its budget and limits". (A subdomain says where the responsibility sits; it does not act.)

The graph relates the capability to three other places:

- **Pricing, budgeting & expense advisory** (Business Support, Financial Advisory), "source of the team budget the advice works within". The context map carries the row "team budgets" ("Sourcing advice works within the team's budget"); its cross-domain contract exists. Nothing of a team's budget passes over it automatically: this capability gets only the budget line and amount the team shares with its request (third open register bss3-034, 10 December 2026).
- **Service catalog & service levels** (Business Support, Service Management), "publication of the outside-buying limits". No row of the Business Support context map runs from that subdomain to this one (Open questions, 5).
- **Purchasing & outside services** (Product Team, Finance), "destination of the guidance; buying within its limits". Both teams' context maps carry the row "sourcing and vendor advice", out to the team.

## Roles

All roles are candidates from the graph; none is agreed.

- **Accountable:** Sourcing advisor (`bss:role/sourcing-advisor`).
- **Contributing:** Procurement guidance curator (`bss:role/procurement-guidance-curator`), for the "Plain-language guide to buying within the published outside-buying limits".
- **On the team's side** (in this journey): the stage names the Team finance steward (`pt:role/team-finance-steward`); the Team purchasing coordinator (`pt:role/team-purchasing-coordinator`) is the role that buys "within the team's buying limits and budget" (graph). The stage names the Pricing and budget advisor on Business Support's side and not the Sourcing advisor (Open questions, 2).

## How it is done

Mode **AI-led and human-approved**, with **deterministic** as secondary mode; provider **in-house** (open register bss-054, confirmed 9 December 2026, citing Product Team decision Finance other 16: a person reviews Business Support's budget, expense and spend advice before it reaches a team; the graph's earlier mode was AI-autonomous). The limits and the budget are checked by code (the deterministic part); AI prepares the explanation of how a purchase fits within them; the Sourcing advisor reviews the guidance before it is given to the team. The review is of the guidance only, never of the team's purchase, order or budget, so it is not a gate on the team's buying (policy `procurement-advice-is-advisory`). The graph's `props.mode` and `mode_reason` are changed by the Business Support steward (see the notes file).

## Starts when

A team asks how planned buying fits within its budget and the outside-buying limits. In `pt:journey/operating-budget-setting` (stage 3, "Budget advice from Business Support") the guidance is given on the team's draft budget, drafted in Team budget & P&L, and before the team agrees the budget by consensus (Product Team decisions-steward-survey.md, Finance 5). The journey's stages still put the drafting at stage 4, after this guidance; reordering them is a Product Team graph change. In `bss:journey/purchase-advice` the guidance is its own stage, after the comparison of vendor quotes, not part of the comparison (decisions-steward-survey.md, Procurement Advisory 2).

## Ends when

The team has been shown, as guidance, how what it plans to buy fits within its budget and within the published outside-buying limits, and takes its own decision. The capability ends with guidance handed to the team, never with an approval, a refusal, an order or a payment.

## Exceptions

- **The outside-buying limits have no values.** They are set by the Management Team and published in the service catalog; none is defined yet (Management glossary, "Delegated limits"). Until they are, no purchase is presented as within or above a limit: the guidance on limits is recorded as "not given, values missing" and the journey goes on (decisions-steward-survey.md, Procurement Advisory 2). The team is not held up.
- **The planned buying does not fit the budget.** The guidance says so, and the team is pointed to funding, phasing or cost alternatives, which Financial Advisory sets out (`bss:capability/funding-and-phasing-options`). Source: glossary, "Plan that does not fit" (it names a purchase); policy "When a plan does not fit, alternatives are set out, not a refusal"; `bss:journey/over-limit-purchase-advice`, stages 1 and 2.
- **The planned buying is above an outside-buying limit.** The guidance says so and points the team to the route: the team may send the purchase to the Management Team's Above-limit purchase decision (`mgmt:capability/above-limit-purchase-decision`; Management decision D-07), where the CEO approves that one case as a recorded exception or declines it and the Corporate secretary records it and returns it to the team (R-31). The guidance sends nothing for the team, decides nothing and waives no limit; the alternatives stay open (fourth open register bss4-020; Open questions, 4).
- **No budget exists to guide within.** The guidance on the budget is recorded as "not given, values missing" and the journey goes on; the stage is not skipped and does not wait (Procurement Advisory 2). In `pt:journey/operating-budget-setting` the budget to guide within is the team's draft (Finance 5).
- **The team decides against the guidance.** A decision that is the team's to take stands; the Management Team's limits stay in force (rules below).
- **The review afterwards finds the guidance wrong.** What follows is not recorded (Open questions, 6).

## Rules it depends on

- [Procurement advice is advisory: the team buys](../policies/procurement-advice-is-advisory.md) (`bss:catalog/policy/procurement-advice-is-advisory`, draft, written with this entry): advice and guidance only; the team places its own orders within its limits; the Management Team's Payables pays; the limits are the Management Team's.
- [When a plan does not fit, alternatives are set out, not a refusal](../policies/alternatives-when-a-plan-does-not-fit.md) (`bss:catalog/policy/alternatives-when-a-plan-does-not-fit`, draft): a Financial Advisory rule; this capability only points to it.
- [Financial advice is advisory](../policies/financial-advice-is-advisory.md) (`bss:catalog/policy/financial-advice-is-advisory`, draft): governs the budget side, which comes from Financial Advisory.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft): the team's decision on its budget is taken by consensus.

Not rule entries, but recorded in the domain map: teams are not charged for the guidance (scope decision "Funding"); buying services from outside is "Allowed, within limits" (scope decision "Buying services from outside"); the Management Team sets the limits and Business Support publishes them in the service catalog (Decisions from review).

## Used by

- `pt:journey/operating-budget-setting`, "Setting the team's operating budget", **stage 3**, "Budget advice from Business Support", with Budget planning advice, Expense advice and Funding and phasing options.
- Other Product Team journeys: `pt:journey/budget-revision` (stage 2), `pt:journey/price-and-plan-change` (3), `pt:journey/pricing-limit-change` (2).
- Business Support journeys: `bss:journey/purchase-advice` (5 in the graph; to follow the comparison at 6 under Procurement Advisory 2), `bss:journey/over-limit-purchase-advice` (1), `bss:journey/outside-buying-clarification` (3), `bss:journey/expense-advice` (2), `bss:journey/buying-rule-change-propagation` (2), `bss:journey/delegated-limits-publication` (4).
- Management Team journey: `mgmt:journey/delegated-limit-setting` (1). Technical Team journey: `tech:journey/operating-budget-cycle` (2).

Only the first was examined for this draft.

## Specification

[`../specifications/budget-and-limit-guidance.feature`](../specifications/budget-and-limit-guidance.feature)

## Contract

[`../contracts/budget-and-limit-guidance.md`](../contracts/budget-and-limit-guidance.md) (draft). The guidance crosses to the team under [`../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md`](../contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md) (draft, written with this entry).

## Open questions

1. **Settled: which budget the guidance works within when the budget is being set.** The team's draft budget: the guidance is given on the draft and before the team's consensus (Finance 5). Where no budget exists, the budget part is recorded as "not given, values missing" and the journey goes on (Procurement Advisory 2). The journey's stages (guidance at stage 3, drafting at stage 4) still follow the old order until the Product Team graph is changed.
2. **Who gives it in this stage.** The graph makes the Sourcing advisor accountable; the journey's stage 3 names the Pricing and budget advisor and the Team finance steward only. Whether the Sourcing advisor takes part in the stage, or the guidance reaches the team through Financial Advisory's advice, is not recorded.
3. **Where the guidance arrives in the team.** The context-map row lands in Purchasing & outside services; the budget is drafted in Team budget & P&L. No row runs from Sourcing & purchasing advice to Team budget & P&L. Needs agreement from `pt-finance`.
4. **Settled: a planned purchase above an outside-buying limit** (fourth open register bss4-020). D-07 routes it to `mgmt:capability/above-limit-purchase-decision` and R-31 names the CEO as decider with the Corporate secretary recording; the guidance points to that route (contract guarantee 10). Stage 3 of `bss:journey/over-limit-purchase-advice` is settled (fifth open register): the `uses` edge to `mgmt:capability/team-spending-decisions` goes, `above-limit-purchase-decision` stays as the decision with `above-limit-contract-signature` beside it as the step that follows (bss5-049), and `mgmt:role/financial-controller` leaves the stage, the CEO deciding the exception and the Corporate secretary recording it and returning it to the team (The Board, R-05, bss5-072). The graph change is the steward's.
5. **How the published limits reach this capability.** The graph names Service catalog & service levels as their publication; the Business Support context map has no row from it to Sourcing & purchasing advice. Whether reading the published catalog needs a row is not recorded. Needs agreement from `bss-service-management`.
6. **Settled in part: the review.** A person reviews the guidance before it reaches the team (open register bss-054; Finance other 16). What follows when the review finds the guidance wrong, and what the review covers beyond "sound guidance", is not recorded.
7. **Settled: how the team's budget reaches it.** Nothing of a team's budget passes automatically; the guidance gets only the budget line and amount the team shares with its request, and `bss.undecided.team-budget-handover-to-sourcing` is retired (third open register bss3-034, 10 December 2026).
8. **Pricing limits.** `pt:journey/price-and-plan-change` and `pt:journey/pricing-limit-change` use this capability at a price-setting stage. The graph description covers buying and the outside-buying limits only; whether this capability also guides on pricing limits (Financial Advisory's Pricing advice does) is not recorded.
9. **Which teams may use it.** The domain map scopes Procurement Advisory to Product Teams; the Technical Team's `tech:journey/operating-budget-cycle` and the Management Team's `mgmt:journey/delegated-limit-setting` also use it.
10. **Partly settled: whether a planned purchase can be or name an individual.** Yes: a vendor may be one person, a sole trader, recorded by trading name only, and privacy requirements apply to that vendor record (The Board, C-02, bss5-061). Still open, for Privacy & data protection: whether a trading-name-only record makes an input here personal data.
11. **Is the guidance recorded, and where, and for how long** (Records management & retention); the service level (service catalog); and the candidate role names.

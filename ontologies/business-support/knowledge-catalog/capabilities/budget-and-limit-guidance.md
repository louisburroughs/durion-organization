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
---

# Budget and limit guidance

Advises a team on how to buy within its budget and the outside-buying limits the Management Team sets. The guidance informs the team; what to buy, from whom, and whether to buy at all stay with the team.

This entry is a draft of a **candidate** capability (`props.status: candidate`, `basis: map` in the graph). Nothing here is agreed until the steward approves it.

## Where it sits

Subdomain **Sourcing & purchasing advice**, in the **Procurement Advisory** domain of the Business Support Team (`bss:subdomain/sourcing-purchasing`). The domain map gives the subdomain "Helping a team work out what to buy and how: sourcing options, comparing quotes and buying within its budget and limits". (A subdomain says where the responsibility sits; it does not act.)

The graph relates the capability to three other places:

- **Pricing, budgeting & expense advisory** (Business Support, Financial Advisory), "source of the team budget the advice works within". The context map carries the row "team budgets" ("Sourcing advice works within the team's budget"); its cross-domain contract exists and is mostly open.
- **Service catalog & service levels** (Business Support, Service Management), "publication of the outside-buying limits". No row of the Business Support context map runs from that subdomain to this one (Open questions, 5).
- **Purchasing & outside services** (Product Team, Finance), "destination of the guidance; buying within its limits". Both teams' context maps carry the row "sourcing and vendor advice", out to the team.

## Roles

All roles are candidates from the graph; none is agreed.

- **Accountable:** Sourcing advisor (`bss:role/sourcing-advisor`).
- **Contributing:** Procurement guidance curator (`bss:role/procurement-guidance-curator`), for the "Plain-language guide to buying within the published outside-buying limits".
- **On the team's side** (in this journey): the stage names the Team finance steward (`pt:role/team-finance-steward`); the Team purchasing coordinator (`pt:role/team-purchasing-coordinator`) is the role that buys "within the team's buying limits and budget" (graph). The stage names the Pricing and budget advisor on Business Support's side and not the Sourcing advisor (Open questions, 2).

## How it is done

Candidate, from the graph: mode **AI-autonomous**, with **deterministic** as secondary mode; provider **in-house**. Reason given there: "Limits and budgets are published rules that can be checked by code; AI explains how a purchase fits within them." Under this mode the guidance reaches the team without a prior review and a role reviews it afterwards; that is a proposal in the graph, not a decision (Open questions, 6).

## Starts when

A team asks how planned buying fits within its budget and the outside-buying limits. In `pt:journey/operating-budget-setting` (stage 3, "Budget advice from Business Support") the guidance is given on the team's draft budget, drafted in Team budget & P&L, and before the team agrees the budget by consensus (Product Team decisions-steward-survey.md, Finance 5). The journey's stages still put the drafting at stage 4, after this guidance; reordering them is a Product Team graph change. In `bss:journey/purchase-advice` the guidance is its own stage, after the comparison of vendor quotes, not part of the comparison (decisions-steward-survey.md, Procurement Advisory 2).

## Ends when

The team has been shown, as guidance, how what it plans to buy fits within its budget and within the published outside-buying limits, and takes its own decision. The capability ends with guidance handed to the team, never with an approval, a refusal, an order or a payment.

## Exceptions

- **The outside-buying limits have no values.** They are set by the Management Team and published in the service catalog; none is defined yet (Management glossary, "Delegated limits"). Until they are, no purchase is presented as within or above a limit: the guidance on limits is recorded as "not given, values missing" and the journey goes on (decisions-steward-survey.md, Procurement Advisory 2). The team is not held up.
- **The planned buying does not fit the budget.** The guidance says so, and the team is pointed to funding, phasing or cost alternatives, which Financial Advisory sets out (`bss:capability/funding-and-phasing-options`). Source: glossary, "Plan that does not fit" (it names a purchase); policy "When a plan does not fit, alternatives are set out, not a refusal"; `bss:journey/over-limit-purchase-advice`, stages 1 and 2.
- **The planned buying is above an outside-buying limit.** What follows is not recorded (Open questions, 4).
- **No budget exists to guide within.** The guidance on the budget is recorded as "not given, values missing" and the journey goes on; the stage is not skipped and does not wait (Procurement Advisory 2). In `pt:journey/operating-budget-setting` the guidance comes at stage 3 and the budget is drafted at stage 4; whether the current period's agreed budget counts as a budget to guide within while the next is set is still open (Open questions, 1).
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

1. **Which budget the guidance works within when the budget is being set.** In this journey the guidance is at stage 3 and the operating budget is drafted at stage 4 and agreed at stage 5. Where no budget exists, the budget part is recorded as "not given, values missing" and the journey goes on (Procurement Advisory 2). Whether the current period's agreed budget counts as the budget to guide within while the next is being set is not recorded.
2. **Who gives it in this stage.** The graph makes the Sourcing advisor accountable; the journey's stage 3 names the Pricing and budget advisor and the Team finance steward only. Whether the Sourcing advisor takes part in the stage, or the guidance reaches the team through Financial Advisory's advice, is not recorded.
3. **Where the guidance arrives in the team.** The context-map row lands in Purchasing & outside services; the budget is drafted in Team budget & P&L. No row runs from Sourcing & purchasing advice to Team budget & P&L. Needs agreement from `pt-finance`.
4. **A planned purchase above an outside-buying limit.** The domain map says buying outside is allowed "within limits" and records what happens above the limit for contract signature only. Whether such a purchase goes to the Management Team, is split, or cannot be made is not recorded. Needs agreement from `mgmt-shared-operations` and `pt-finance`.
5. **How the published limits reach this capability.** The graph names Service catalog & service levels as their publication; the Business Support context map has no row from it to Sourcing & purchasing advice. Whether reading the published catalog needs a row is not recorded. Needs agreement from `bss-service-management`.
6. **The review afterwards.** What a role reviews after the guidance has reached the team, and what follows when it finds the guidance wrong, is not recorded. Its three neighbours in the same stage have three different modes (AI-led and human-approved, AI-autonomous, AI-assisted).
7. **How the team's budget reaches it.** The cross-domain contract for the row "team budgets" leaves open what is passed on, when, and whether the team must agree; meanwhile the team states its budget itself.
8. **Pricing limits.** `pt:journey/price-and-plan-change` and `pt:journey/pricing-limit-change` use this capability at a price-setting stage. The graph description covers buying and the outside-buying limits only; whether this capability also guides on pricing limits (Financial Advisory's Pricing advice does) is not recorded.
9. **Which teams may use it.** The domain map scopes Procurement Advisory to Product Teams; the Technical Team's `tech:journey/operating-budget-cycle` and the Management Team's `mgmt:journey/delegated-limit-setting` also use it.
10. **Whether a planned purchase can name an individual** (an outside provider who is one person). If so, an input here is personal data. Not recorded.
11. **Is the guidance recorded, and where, and for how long** (Records management & retention); the service level (service catalog); and the candidate role names.

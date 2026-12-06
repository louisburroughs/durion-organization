---
id: bss:catalog/capability/product-results-explanation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/product-results-explanation]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
---

# Product results explanation

Walks a team through its numbers, explaining what drove the period's results and how its profit participation was derived. It explains figures that already exist; it changes none of them and decides nothing.

This entry is a draft of a **candidate** capability (`props.status: candidate`, `basis: proposal` in the graph). Nothing here is agreed until the steward approves it. It was written for `bss:journey/profit-rule-or-limit-change-impact`, stage 3; the capability's other journeys were not examined.

## Where it sits

Subdomain **Product economics & profit participation**, in the **Financial Advisory** domain of the Business Support Team (`bss:subdomain/product-economics-profit-participation`). The domain map gives the subdomain "Explaining each team's numbers: product-level P&L with consistent cost allocation, built from the books the Management Team keeps, and calculating each team's profit participation under the Management Team's rules".

The graph relates the capability to two other places:

- **Team budget & P&L** (Product Team, Finance), the "destination of the explanation". The context-map row that carries it is "team P&L explained, profit participation", out to the team; the Product Team context map ends that row in **Profit participation allocation**, not in Team budget & P&L (Open questions, 2).
- **Pricing, budgeting & expense advisory** (Business Support, same domain), the "destination of product results, to ground advice" (context-map row "product results").

At domain level the Business Support context map gives the pattern as an open host service: "Financial Advisory → Product Teams ... each team's P&L explained. The team decides; advice never becomes approval."

## Roles

All roles are candidates from the graph; none is agreed.

- **Accountable:** Product economics analyst (`bss:role/product-economics-analyst`).
- **Contributing:** Profit participation calculator (`bss:role/profit-participation-calculator`), for the "explanation of how the team's profit participation was derived"; Pricing and budget advisor (`bss:role/pricing-and-budget-advisor`), for the "link from the period's results to the team's budget and pricing choices".
- **On the receiving side** in `bss:journey/profit-rule-or-limit-change-impact`, stage 3: Team finance steward (`pt:role/team-finance-steward`) and Pricing steward (`pt:role/pricing-steward`), both Product Team.

## How it is done

Candidate, from the graph: mode **AI-autonomous**, secondary mode **AI-assisted**, provider **in-house**. Reason given there: "AI can explain drivers and derivations from the reported figures on demand; a person steps in when a team disputes its numbers." What "steps in" consists of, and where a disputed figure goes, is not recorded in any rule (Open questions, 4).

## Starts when

In `bss:journey/profit-rule-or-limit-change-impact` (stage 3, "Explanation to each affected team"): the Management Team has changed the profit rules or a delegated limit (stage 1) and the effect of the change has been modelled per team (stage 2, with Profit participation calculation, Pricing advice and Budget planning advice).

Outside this journey the graph uses it when a period's product-level P&L has been built (`bss:journey/product-pl-explanation`, stage 5), when a profit participation figure has been issued (`bss:journey/profit-participation-calculation`, stage 6), and when a team questions a figure.

## Ends when

Each affected team holds an explanation of what the change does to its numbers, with the changed rule or limit stated as the Management Team set it. The capability ends with an explanation given: never with a figure, a rule or a limit changed, and never with a decision on the team's prices or budget. What the team adjusts afterwards (stage 4) is the team's own decision.

## Exceptions

- **There is no figure to explain.** No product-level P&L view has been built, or no profit participation has been calculated and approved. Nothing is explained as if it existed.
- **No profit participation rule is in force, or the limit has no value.** The limits have no values yet (Management glossary, "Delegated limits"), and the profit rules are in no knowledge catalog (journey map, `bss:journey/profit-participation-calculation`, stage 1 gap). The effect of a change cannot then be stated.
- **The team disputes its numbers.** The graph's reason for the mode has a person step in; where the dispute goes is the journey `bss:journey/profit-participation-query` (a candidate), and where a disagreement with the rule itself goes is open there. Not settled (Open questions, 4).
- **The affected team is not a Product Team.** The profit rules apply to every team; the context map carries "profit participation" to the Technical Team and nothing explained to the Technical, Business Support or Management Teams (Open questions, 3).
- **The change is to the outside-buying or signature limit.** The journey names the pricing limit and the outside-buying limit; what "its numbers" are for a limit on buying or signature is not recorded.

## Rules it depends on

- [Profit participation rules are set by Management and applied by Business Support](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md) (Management Team, draft): the explanation states a rule; it never decides, changes or supplies one.
- [Delegated limits are set by the Management Team and published in the service catalog](../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md) (`bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog`, draft): the explanation states a limit as published; it never sets, changes or waives one.
- [Financial advice is advisory](../policies/financial-advice-is-advisory.md) (`bss:catalog/policy/financial-advice-is-advisory`, draft): the team decides what it does about its numbers.
- [The team allocates its own profit participation](../../../product-team/knowledge-catalog/policies/team-allocates-its-own-profit-participation.md) (Product Team, draft): the explanation says how the team's share was derived, never how the team should allocate it.

Not rule entries, but recorded in the domain map: finance transactions are handled by the Management Team (Decisions from review, "Who handles finance transactions?"), so an explanation never corrects the books; and teams are not charged for Business Support's services (scope decision "Funding").

## Used by

- `bss:journey/profit-rule-or-limit-change-impact`, "Advising teams on a change in profit rules or limits", **stage 3**, "Explanation to each affected team".
- Other Business Support journeys (journey map; not examined): `bss:journey/product-pl-explanation` (stage 5), `bss:journey/profit-participation-calculation` (6), `bss:journey/profit-participation-query` (2), `bss:journey/cost-allocation-method-upkeep` (3), and the journeys whose stages read "Explanation of the effect on results and participation", "Final profit participation and its explanation" and "Explanation of the figures to the team".
- The Management Team and Product Team graphs also use it in journeys of their own (not examined).

## Specification

[`../specifications/product-results-explanation.feature`](../specifications/product-results-explanation.feature)

## Contract

[`../contracts/product-results-explanation.md`](../contracts/product-results-explanation.md) (draft)

## Open questions

1. **What the explanation in this journey rests on.** Stage 2 models the effect per team with three capabilities; no source says what each hands to this capability, or that an effect is modelled before the changed rule has been applied to a real period.
2. **Where the explanation arrives.** The graph says Team budget & P&L; the Product Team context map ends the row "team P&L explained, profit participation" in Profit participation allocation; in this journey the Pricing steward (Pricing & subscriptions) also receives it, over no row. Needs agreement from `pt-finance` and `pt-go-to-market`.
3. **Which teams are explained to.** The journey says "each affected team"; rows exist only for Product Teams ("team P&L explained, profit participation") and the Technical Team ("profit participation", with nothing explained). The journey map records the same gap for Business Support's own share.
4. **What happens when a team disputes its numbers**: who steps in, where the dispute is recorded, and where a disagreement with the rule itself goes (journey map, `bss:journey/profit-participation-query`, stage 5 gap).
5. **Whether an explanation is given without being asked** (to every affected team on a change, as this journey implies) or only on request (the mode's "on demand").
6. **Whether the explanation is reviewed by a person**, and when. The candidate mode is AI-autonomous; nothing records a review, and an explanation of figures that feed people's pay may warrant one before the team receives it.
7. **Personal data.** The explanation is per team; whether it can ever name a member (for example in a small team) is not recorded (the profit participation contract asks the same).
8. **Is the explanation recorded, and for how long?** Retention would sit with Records management & retention (`bss-data-management-security`).
9. **The capability, its mode and the role names** are candidates.

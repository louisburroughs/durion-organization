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
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-055)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-069)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-080)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-035, P-31)
---

# Product results explanation

Walks a team through its numbers, explaining what drove the period's results and how its profit participation was derived. It explains figures that already exist; it changes none of them and decides nothing.

This entry is a draft of a **candidate** capability (`props.status: candidate`, `basis: proposal` in the graph). Nothing here is agreed until the steward approves it. It was written for `bss:journey/profit-rule-or-limit-change-impact`, stage 3; the capability's other journeys were not examined.

## Where it sits

Subdomain **Product economics & profit participation**, in the **Financial Advisory** domain of the Business Support Team (`bss:subdomain/product-economics-profit-participation`). The domain map gives the subdomain "Explaining each team's numbers: product-level P&L with consistent cost allocation, built from the books the Management Team keeps, and calculating each team's profit participation under the Management Team's rules".

The graph relates the capability to two other places:

- **Team budget & P&L** (Product Team, Finance), the "destination of the explanation". It was decided on 7 December 2026 (steward survey, Financial Advisory 3) that Financial Advisory's explanations and analyses reach a Product Team as one message, "team P&L explained", landing in Team budget & P&L; Profit participation allocation and Pricing & subscriptions read it there. The Product Team context map still ends the row in Profit participation allocation and is to be changed (needs agreement from `pt-finance` and `mgmt-finance-investor-relations`).
- **Pricing, budgeting & expense advisory** (Business Support, same domain), the "destination of product results, to ground advice" (context-map row "product results").

At domain level the Business Support context map gives the pattern as an open host service: "Financial Advisory → Product Teams ... each team's P&L explained. The team decides; advice never becomes approval."

## Roles

All roles are candidates from the graph; none is agreed.

- **Accountable:** Product economics analyst (`bss:role/product-economics-analyst`).
- **Contributing:** Profit participation calculator (`bss:role/profit-participation-calculator`), for the "explanation of how the team's profit participation was derived"; Pricing and budget advisor (`bss:role/pricing-and-budget-advisor`), for the "link from the period's results to the team's budget and pricing choices".
- **On the receiving side** in `bss:journey/profit-rule-or-limit-change-impact`, stage 3: Team finance steward (`pt:role/team-finance-steward`) and Pricing steward (`pt:role/pricing-steward`), both Product Team.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**, secondary mode **AI-assisted**, provider **in-house**. Reason given there: "AI explains drivers and derivations from the reported figures; a Business Support role reviews explanations of figures that feed pay before issue, and a person steps in when a team disputes its numbers (steward survey Financial Advisory 9)."

It was decided on 7 December 2026 (Financial Advisory 9) that figures that feed people's pay are reviewed by a Business Support role and confirmed against the books by Accounting & financial reporting before issue, and that a team disputing a figure takes it first to Product economics & profit participation, then to Accounting & financial reporting on the rules. An explanation of a team's profit participation carries such figures, so it is reviewed before the team receives it. The tool design shows the review as two operations, `propose-results-explanation` and `approve-results-explanation` (approval before the effect), decided on 9 December 2026 (open register bss-080).

## Starts when

In `bss:journey/profit-rule-or-limit-change-impact` (stage 3, "Explanation to each affected team"): the Management Team has changed the profit rules or the team pricing limit (stage 1) and the effect of the change has been modelled per team (stage 2, with Profit participation calculation, Pricing advice and Budget planning advice). It was decided on 7 December 2026 (Financial Advisory 11) that every affected team is told, that the effect is explained before the effective date on a modelled figure that states the date, and that a calculated participation is required only for a profit-rule change, not for a change to the pricing limit.

Outside this journey the graph uses it when a period's product-level P&L has been built (`bss:journey/product-pl-explanation`, stage 5), when a profit participation figure has been issued (`bss:journey/profit-participation-calculation`, stage 6), and when a team questions a figure.

## Ends when

Each affected team holds an explanation of what the change does to its numbers, with the changed rule or limit stated as the Management Team set it. The capability ends with an explanation given: never with a figure, a rule or a limit changed, and never with a decision on the team's prices or budget. What the team adjusts afterwards (stage 4) is the team's own decision.

## Exceptions

- **There is no figure to explain.** No product-level P&L view has been built, or no profit participation has been calculated and approved. Nothing is explained as if it existed.
- **No profit participation rule is in force, or the limit is not published.** The limits' values were set by The Board on 10 December 2026 (third open register, P-31) but are not yet published in the service catalog, and the profit rules are in no knowledge catalog (journey map, `bss:journey/profit-participation-calculation`, stage 1 gap). The effect of a change cannot then be stated.
- **The team disputes its numbers.** The dispute comes first to Product economics & profit participation; a dispute about the rules then goes to Accounting & financial reporting (Financial Advisory 9). The journey is `bss:journey/profit-participation-query` (a candidate).
- **The affected team is not a Product Team.** A change in the profit rules or the pricing limit is explained to every affected team (Financial Advisory 11), so the Technical, Business Support and Management Teams are told as well. The rows exist (open register bss-069): the receiving subdomain is Team budget & profit-share allocation in the Technical, Business Support and Management Teams; only a wording fix to line 295 of the Business Support context map remains. No link is drawn between a team pricing limit and the operating budget or profit share (bss-055): the notice of a change to the limit is the row above, nothing more. An explanation of a period's results, by contrast, is given to Product Teams only: another team's question about its own share of company profits is a profit participation query (`bss:journey/profit-participation-query`; for the Technical Team, the Q-054 contract), decided 10 December 2026 (third open register, bss3-035).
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

1. *Decided 7 December 2026 (Financial Advisory 11):* the effect is explained before the effective date on a modelled figure that states the date; a calculated participation is needed only for a profit-rule change. What each stage 2 capability hands over is still not recorded.
2. *Decided 7 December 2026 (Financial Advisory 3):* the explanation arrives in Team budget & P&L as "team P&L explained"; Profit participation allocation and Pricing & subscriptions read it there. Needs agreement from `pt-finance` and `mgmt-finance-investor-relations`; the Product Team context-map row is still to be changed.
3. *Decided 7 December 2026 (Financial Advisory 11):* every affected team is told of a change in the profit rules or the pricing limit, including the Technical, Business Support and Management Teams. *Decided 9 December 2026 (open register bss-069):* it lands in Team budget & profit-share allocation in each of those teams; the rows exist.
4. *Decided 7 December 2026 (Financial Advisory 9):* a dispute goes first to Product economics & profit participation, then to Accounting & financial reporting on the rules. Where the dispute is recorded is not stated.
5. **Whether an explanation of a period's results is given without being asked** or only on request (the mode's "on demand"). For a change in rules or the pricing limit, every affected team is told (Financial Advisory 11).
6. *Decided 7 December 2026 (Financial Advisory 9):* an explanation of figures that feed pay is reviewed by a Business Support role before issue, after Accounting & financial reporting has confirmed the figures. Whether an explanation of a period's results with no pay-related figure is also reviewed before issue is not stated.
7. **Personal data.** The explanation is per team; whether it can ever name a member (for example in a small team) is not recorded (the profit participation contract asks the same).
8. **Is the explanation recorded, and for how long?** Retention would sit with Records management & retention (`bss-data-management-security`).
9. **The capability, its mode and the role names** are candidates.

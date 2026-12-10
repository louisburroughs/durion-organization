---
status: draft
owner: pt-go-to-market
sources: ["BOARD-ANSWERS.md (D-07, D-13)", "apply-2/d-07-stage-proposal.md", "ontologies/_schemas/README.md (Branches)", "ontologies/management/knowledge-catalog/contracts/above-limit-price-decision.md", "ontologies/management/knowledge-catalog/capabilities/above-limit-price-decision.md"]
---

# D-13: the journey stage for Above-limit price decision (Proposal)

**Proposal** by `pt-go-to-market`; needs agreement from `mgmt-strategy-governance`, then The Board's confirmation (D-13). Nothing here is applied; no graph, catalog or tools file was edited. It follows the D-07 pattern as The Board confirmed it: a branch at one existing stage, no role variant.

## What was read

- Journeys that use `pt:capability/price-setting`: `pt:journey/price-and-plan-change` (home journey of Pricing & subscriptions; stage 3 "Setting of prices with pricing advice" and **stage 4 "Check against the team pricing limit"**, roles pricing steward and service-catalog owner, gap "The pricing limit's value is not defined."), `pt:journey/pricing-limit-change` (stage 2, a review against a new limit, not a request above it), `bss:journey/pricing-advice` (stage 5), `bss:journey/profit-rule-or-limit-change-impact` (stage 4) and `mgmt:journey/product-billing-setup` (stage 1). Only `price-and-plan-change` has a stage where a price is found to be outside the limit.
- `pt:capability/price-setting` `precedes` `mgmt:capability/above-limit-price-decision`, condition "Only for a price, credit or refund outside the team pricing limit; most prices never leave the team" (Product Team graph).
- Contract `mgmt:catalog/contract/above-limit-price-decision`: one case at a time; approval is a recorded exception and the limit is unchanged (guarantees 1, 5); a decline returns with reasons (guarantee 3, `mgmt.declined.above-limit-price-not-approved`); a price within the limit is not decided there (guarantee 4).

## Proposed change (one journey, one stage, a branch)

| Item | Value |
|---|---|
| Journey | `pt:journey/price-and-plan-change` |
| Stage | 4, "Check against the team pricing limit" (existing; no new stage, no renumbering) |
| Branch (`props.branches`) | `key: above-limit-price`; `when: "A proposed price is outside the team pricing limit"`; `from_stage: 4`; `to_stage: 4`; `rejoins: 5`; `decision:` empty until The Board confirms D-13 |
| Edge | `pt:journey/price-and-plan-change` `uses` `mgmt:capability/above-limit-price-decision`, `props: {stage: 4, branch: above-limit-price, adds: true}` |
| Stage 4 `variants` | none (as D-07) |
| Stage 4 gap (replaces the current one) | "The pricing limit's value is not defined. Outside the limit only: Governance approves the one price as a recorded exception, and the limit is unchanged, or declines it with reasons, and the team revises the price at stage 3. The accountable Governance role is not agreed (Management open question 13; the contract names the chief executive officer as a candidate), so the stage's roles are unchanged." |

**Why `adds: true`, not `replaces`.** The team's own check at stage 4 (`delegated-limit-setting`, `delegated-limits-publication`, `service-catalog-publication` and the second `price-setting` edge) still happens on the branch; the decision is added after it. An approved price rejoins at stage 5, team agreement. A decline is shown only in the gap: showing it would need a loop back to stage 3, which branches cannot express, and no decision names one.

**Not proposed here:** the service credit or refund route (`pt:capability/service-credit-and-refund-decisions` `precedes` the same capability, Q-093). That sits in Customer success & accounts; any branch in its journey is for `pt-customer-experience` to propose.

## Open points

1. Needs agreement from `mgmt-strategy-governance`.
2. Fallback if The Board prefers no branch: the same `uses` edge at stage 4 without `branch`/`adds`, with the gap above.

---
status: draft
owner: pt-finance
sources: ["BOARD-ANSWERS.md (C-15, D-06, D-07)", "apply-2/mgmt-strategy-governance.md", "ontologies/_schemas/README.md (Branches)"]
---

# D-07: the journey stage for Above-limit purchase decision (Proposal)

**Proposal** by `pt-finance`; needs agreement from `mgmt-strategy-governance`, then The Board's confirmation (D-07). Nothing here is applied; no graph, catalog or tools file was edited.

## What was read

- `pt:journey/product-purchase-to-payment` (home journey of Purchasing & outside services): stage 1 check against budget and buying limits, 2 build-or-buy, 3 sourcing, **4 Ordering (`pt:capability/product-purchasing`)**, 5 submission for payment, 6 payment (`mgmt:capability/team-purchase-payment`), 7 spend report.
- Other journeys using `product-purchasing` (`pt:journey/marketing-campaign`, `capacity-and-cost-cycle`, `production-environment-establishment`, `rag-source-lifecycle`, and Business Support and Management journeys) use it as a step and do not model limits. `team-purchase-payment` is also used in `pt:journey/team-vendor-dispute` (stage 2) and Technical journeys. Neither group needs the new capability.
- `mgmt:capability/above-limit-contract-signature` has its own journey (`pt:journey/above-limit-contract-signature`, stage 3 "Decision and signature by the Management Team", roles CEO and corporate secretary as candidates).
- `mgmt:capability/above-limit-price-decision` is **in no journey stage either**. It is reached only through conditional `precedes` edges (from `price-setting` and `service-credit-and-refund-decisions`, `condition: "Only for ... outside the team pricing limit"`). So there is no stage to copy. D-07 asks for more than that pattern gives.

## Proposed change (one journey, one stage, a branch)

| Item | Value |
|---|---|
| Journey | `pt:journey/product-purchase-to-payment` |
| Stage | 4, "Ordering of the good or service" (existing; no new stage, no renumbering) |
| Branch (`props.branches`) | `key: above-limit-purchase`; `when: "The purchase is above the team's outside-buying limit"`; `from_stage: 4`; `to_stage: 4`; `rejoins: 5`; `decision:` empty until The Board confirms D-07 (cite D-06/D-07 then) |
| Edge | `pt:journey/product-purchase-to-payment` `uses` `mgmt:capability/above-limit-purchase-decision`, `props: {stage: 4, branch: above-limit-purchase, adds: true}` |
| Stage 4 `variants` | `branch: above-limit-purchase`, roles `["pt:role/team-purchasing-coordinator", "pt:role/team-finance-steward", "mgmt:role/chief-executive-officer", "mgmt:role/corporate-secretary"]` |
| Stage 4 gap | "Above the outside-buying limit only: Governance records the purchase as an exception or declines it, and the limit is unchanged. The accountable Governance role is not agreed (Management open question 13); the Management roles shown on that route are candidates. A declined request ends the journey with no order." |

**Why a branch, not a plain `uses` edge.** A plain edge would put Governance's decision on every purchase, against D-06's "only above the limit" and the Product Team's autonomy (most purchases never leave the team). The Branches rule lets any journey use `props.branches` where a recorded decision names the branch; D-06 names it. The branch adds one capability at the stage where the team's request is made (D-06: `product-purchasing` `precedes` the decision), and the approved purchase then goes back to the main route at stage 5. Stage 6 needs no change: Payables already pays an above-limit purchase only with the recorded decision (`mgmt.not-ready.above-limit-purchase-not-decided`). The declined case is shown only in the gap. Showing it would need a second branch with `omits` for stages 5 to 7, and no decision names one.

**Fallback (if The Board prefers no branch here):** the same `uses` edge at stage 4 without `branch`/`adds`, with the gap above starting "Only above the outside-buying limit:". That is the less exact option.

## Fit with `mgmt-strategy-governance`

It fits. That agent drew the node with no journey stage ("none named by a source"), and said it can live with `product-purchasing` `precedes` the decision (now D-06). It named `pt:subdomain/purchasing-outside-services` as where requests come from, and CEO and corporate secretary as candidate callers only. This Proposal uses those same candidates and flags them in the gap. It does not change the capability, its contract or the limit.

## Open points

1. Needs agreement from `mgmt-strategy-governance` on the stage-4 variant roles.
2. Knock-on, not decided here: `above-limit-price-decision` also has no journey stage. A matching branch at stage 4 of `pt:journey/price-and-plan-change` is for `pt-go-to-market` and `mgmt-strategy-governance` to propose.

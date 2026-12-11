---
id: bss:catalog/capability/profit-share-allocation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/profit-share-allocation]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/policy/profit-sharing-follows-team-membership
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/contract/bonus-payout
  - bss:catalog/contract/consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 11)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 11)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 2)
---

# Profit-share allocation

Allocating among members the Business Support Team's agreed percentage of total company profits.

This entry is written for the journey *Paying the bonuses a team allocates* (`mgmt:journey/profit-share-bonus-payout`), stage 2, "Allocation of bonuses by the team". The allocation is the team's own decision, reached by consensus. Nobody outside the team approves it, and paying it out is not an approval of it.

## Where it sits

Subdomain **Team budget & profit-share allocation**, in the Business Support Team's **Team Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map: "The team's operating budget, and allocating its agreed percentage of total company profits".

The graph relates the capability to two other subdomains: **Product economics & profit participation** (Business Support Team, Financial Advisory: "calculation of the team's profit participation") and **Payroll & benefits** (Management Team: "payout of what the team allocates"). Neither relation has a context-map row for the Business Support Team's own share (open questions 3 and 4).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Business Support budget steward (`bss:role/bss-budget-steward`): "preparing the proposal for allocating its agreed share of company profits for the team's consensus decision". The steward prepares the proposal and keeps the agreed allocation; the steward does not decide it.
- **Contributing:** Business Support consensus steward (`bss:role/bss-consensus-steward`): "Convening of the team's consensus decision on the allocation proposal".
- **In the journey, stage 2:** the Business Support budget steward, beside the other teams' stewards for their own allocations.

## How it is done

Candidate, from the graph: mode **human-only**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "Dividing the share among members is a fairness decision they must own; the arithmetic after it is rule-based."

## Starts when

The team's profit participation for a period has been calculated (stage 1, "Calculation of the team's profit share"; trigger of `bss:journey/profit-share-allocation`).

## Ends when

The team has reached consensus on how its share is allocated among its members, and the agreed allocation is kept in the team's own records (`bss:journey/profit-share-allocation`, stages 3 and 4). In the Management journey the allocation is then received by payroll (stage 3, "Receipt and check of the allocation"), by the one route every team's allocation takes, with the team's recorded decision (Management steward survey, Human Resources 13); no context-map row carries it yet (open question 3).

## Exceptions

Settled by a source:

- **No consensus.** A majority never decides and no vote or tie-breaker settles the matter; without consensus there is no allocation (`pt:catalog/invariant/consensus-not-voting`, as extended to this team; Consensus decision-making contract, guarantees 1 to 3).
- **Outside the operating budget.** The profit share stays outside the team's operating budget, in its own allocation: it is neither part of the budget nor among the actuals compared with it (steward survey, Team Management 11, 7 December 2026).
- **Base pay.** An allocation changes no base pay: base pay stays the published rate for the role, and more than base pay comes only through profit sharing (`mgmt:catalog/policy/profit-sharing-follows-team-membership`, point 1; `mgmt:catalog/policy/published-roles-and-base-pay`).
- **One route to payout.** Bonus payout takes every team's allocation by one route, with the team's recorded decision; the allocation stays with the team, and nothing is paid while consensus fails (Management steward survey, Human Resources 13, 7 December 2026).
- **A failed consensus goes to facilitation, then to the Management Team for a decision.** A Coaching & Advice member who steps outside the debate helps the team reach consensus; then the Business Support consensus steward sends the matter to the Management Team, whose decision binds the team (an allocation is not a hiring decision) and is recorded as the Management Team's, not as the team's consensus. The team sends nothing to the board of directors (The Board, E-0 to E-3, 10 December 2026, `open-register-3/REVISIT.md`, changing the outcome of Technical steward survey, Team Management 2, and Coaching & Advice 1).
- **A profit-rule change is explained first.** Financial Advisory tells the team the effect of a profit-rule change before its effective date, on a modelled figure that states the date (steward survey, Financial Advisory 11).

Not settled; each is an open question:

- Whether the share may be used for anything other than payments to members.
- A person who joined or left the team during the period: P-08 applies (fourth open register, The Board): what the team allocates to a person who joined or left during the period is paid by Bonus payout pro rata by calendar days of employment and membership in the period, and the unpaid rest stays in the team's share (fifth open register, bss5-052).
- Every member has a personal stake in an allocation among members; the conflict-of-interest rule is not in a catalog. Settled in part (The Board, K-24, 10 December 2026): at the meeting a member with a personal stake gives facts when asked, then leaves (P-40); what is recorded follows P-27; both apply in every team. Governance's conflict-of-interest rule itself is still not in a catalog.
- An allocation that adds up to more, or less, than the team's calculated share.

## Rules it depends on

No new rule is written for this capability.

- [Which profits a member shares in follows the team the member belongs to](../../../management/knowledge-catalog/policies/profit-sharing-follows-team-membership.md) (Management Team, draft), points 1 and 4. Point 4 rests on the domain maps and the operating model, not on a "Decisions from review" row.
- [Profit participation rules set by Management, applied by Business Support](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md) (Management Team, draft): the calculation this capability starts from.
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft).
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft), as the Business Support domain map and the operating model extend it to this team.
- [Tax withholding on a bonus](../../../management/knowledge-catalog/policies/tax-withholding-on-a-bonus.md) and [Bonus and the regular rate of pay](../../../management/knowledge-catalog/policies/bonus-and-the-regular-rate-of-pay.md) (Management Team, draft; external constraints, US federal and Canada federal only): they bind the payout in Payroll & benefits, not this capability. This entry states no law.

## Used by

- `mgmt:journey/profit-share-bonus-payout`, "Paying the bonuses a team allocates", stage 2, Allocation of bonuses by the team. The journey this entry is written for.
- `bss:journey/profit-share-allocation`, "Allocating the team's profit share", stage 3, Consensus on the allocation among members. The capability's own journey; read for this entry, not taken through phase 5.

## Specification

[`../specifications/profit-share-allocation.feature`](../specifications/profit-share-allocation.feature)

## Contract

[`../contracts/profit-share-allocation.md`](../contracts/profit-share-allocation.md) (draft)

## Personal data

Yes. Which member is allocated which part of the team's share is personal data about each member. It is held in Team budget & profit-share allocation, in the team's own records, and, once passed on for payout, in Payroll & benefits (Management Team). No amount for a person appears in the catalog, the graph or a tool design. Whether the team's decision log holds the amounts or only the fact of the decision is open (open question 8).

## Open questions

1. **What the share may be used for.** The graph and the journey say "among members"; the domain map says only "allocating its agreed percentage of total company profits". A Product Team may use its fund for marketing, bonuses or research and development (operating model), and the Management Team's share may be used for "whatever the team decides" (Management domain map, Decisions from review). Nothing is recorded for the Business Support Team.
2. **The percentage** is not recorded (the profit it applies to is settled: the profit is company-wide distributable profit for the financial year, the same base as the Management and Technical Teams' shares, paid once a year after the year-end close and the outside audit (P-12, fourth open register; fifth open register, bss5-052)), and no "Decisions from review" row states the team's share (`mgmt:catalog/policy/profit-sharing-follows-team-membership`, open questions).
3. **The context-map row for the payout.** It is decided that Bonus payout takes every team's allocation by one route (Management steward survey, Human Resources 13), but the only context-map row for bonus allocations is still from Product Teams ("Bonus allocations from the team's profit participation"), and the Bonus payout contract still covers a Product Team's allocations only.
4. **How the calculated share reaches this subdomain.** Product economics & profit participation and Team budget & profit-share allocation are in different domains of the same team; a new internal row carries the calculated participation between them, as a fourth `emits` entry of `profit-participation-issued` under its own contract (fifth open register, bss5-052; contract `bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-bss-profit-participation`, written by `bss-financial-advisory`). A portion held back stays in the team's profit share and is carried into the team's next allocation, which the team splits by consensus as usual; it is not recalculated and does not change the next period's participation; the time limit after which it lapses back to the company is not set (P-28, option A, fifth open register). Whether the figures are also explained to the team is a recorded gap (`bss:journey/profit-share-allocation`, stage 2). Needs agreement from `bss-financial-advisory`.
5. Settled; no longer open: **a person who joined or left during the period**: P-08 applies (fourth open register, The Board): what the team allocates to a person who joined or left during the period is paid by Bonus payout pro rata by calendar days of employment and membership in the period, and the unpaid rest stays in the team's share (fifth open register, bss5-052).
6. **Personal stake.** Each member decides on an allocation that includes the member's own part. What Governance's conflict-of-interest rule requires is not recorded (Consensus decision-making contract, open question 3).
7. Partly settled: a failed consensus on the allocation goes to facilitation, then to the Management Team, whose decision binds the team (The Board, E-0 to E-3, 10 December 2026). Still open: whether a Management Team decision on the allocation goes to Bonus payout in place of the team's recorded decision (Human Resources 13). Settled: the Management Team decides only when the team and facilitation cannot agree, and an allocation the team agrees needs no outside approval (The Board, K-06, 10 December 2026).
8. **What the decision log holds** of the allocation, and how long the allocation record is kept.
9. **Whether anybody checks the allocation against corporate bonus rules.** They are not defined (Bonus payout contract, open question 2).
10. **The secondary mode.** The graph says the arithmetic after the decision is rule-based; what that arithmetic is (for example turning agreed proportions into amounts) is not recorded.
11. **Law.** Which rules of US federal law, of the states where members work (not known) and of Canada bear on how a team divides profit share among its members is not in the RAG.
12. **Role question, parked:** who holds the Business Support budget steward role.

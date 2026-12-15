---
id: mgmt:catalog/capability/profit-share-allocation
status: accepted
steward: mgmt:role/management-budget-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/profit-share-allocation]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Human Resources, hiring and pay model; Team Management, Team budget & profit-share allocation; Decisions from review on profit sharing; open question 5)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/policy/profit-sharing-follows-team-membership
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - mgmt:catalog/capability/consensus-decision-making
  - mgmt:catalog/capability/board-reporting
  - mgmt:catalog/capability/bonus-payout
  - mgmt:catalog/capability/profit-participation-rule-setting
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 11)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-047, P-12, C-04)
---

# Profit-share allocation

Allocating the Management Team's share of corporate profits to whatever the team decides, with the board's approval.

Candidate in the graph (`basis: map`); not agreed.

## Where it sits

Team budget & profit-share allocation subdomain (`mgmt:subdomain/team-budget`), Team Management domain, Management Team: the team's own self-management. (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to Accounting & financial reporting ("the profit participation rules the allocation follows"), to Payroll & benefits ("payout of what the team allocates") and to Business Support's Product economics & profit participation ("calculation of the team's profit participation under Management's rules").

It allocates the Management Team's own share only. Each other team allocates its own (`pt:capability/profit-share-allocation`, `bss:capability/profit-share-allocation`, `tech:capability/profit-share-allocation`).

## Roles

- Accountable: Management Team budget steward (`mgmt:role/management-budget-steward`), whose description is "preparing the team's profit-share allocation decision for board approval".
- Contributing: Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`), "Facilitation of the team's allocation decision before board approval"; Board member (`mgmt:role/board-member`), "Approval by the board as a group of the Management Team's profit-share allocation".
- In `mgmt:journey/mgmt-profit-share-allocation`, stage 3, the Corporate secretary (`mgmt:role/corporate-secretary`) is a role of the stage in which the allocation goes to the board.
- The members of the Management Team decide; the graph has no role for a team member as such.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: human-only, with an AI-assisted secondary mode. Provider: in-house. Reason given in the graph: "Members decide how their own profit share is used and seek board approval; AI can only model options."

## Starts when

The Management Team's share of corporate profits for a period is available (trigger of `mgmt:journey/mgmt-profit-share-allocation`, candidate). In `mgmt:journey/profit-share-bonus-payout` it is stage 2, "Allocation of bonuses by the team", after the team's profit share has been calculated (stage 1).

## Ends when

The share is allocated as the team decided and the board has approved the allocation; what is allocated to members as bonuses has passed to Payroll & benefits to be paid (outcome of `mgmt:journey/mgmt-profit-share-allocation`: "allocated as the team decided, approved by the board, and paid out or applied").

## Exceptions

Settled by the sources:

- **No board approval.** An allocation the board has not approved does not stand: the allocation is made "with the board's approval" (domain map, Team budget & profit-share allocation row). What the team may do after the board declines is open.
- **Uses other than payments to members.** They are allowed: the share may be used for whatever the team decides (Decisions from review, "What may the Management Team's profit share be used for?").

- **No consensus, no payout.** The allocation is the team's recorded consensus decision; nothing is passed to payroll while consensus fails (steward survey decision, Human Resources 13). A deadlock follows the team's own route, Business Support's coaching and then the CEO or the CTO, whose answer on this finance matter is direction back to the team (Team Management 2, Board decision).
- **One route to payout.** Approved bonuses go to Bonus payout by the one route it takes for every team's allocation, with the recorded decision; the Management Team's are paid only under board-approved profit rules (Human Resources 13).
- **A profit-rule change is explained first.** When a profit rule changes, Financial Advisory tells the team the effect before the effective date, on a modelled figure that states the date (steward survey decision, Financial Advisory 11).

Open:

- A member has a personal stake: members decide an allocation that may benefit themselves (gap in `mgmt:journey/mgmt-profit-share-allocation`, stage 2).
- The share for the period is not set or not calculated.
- A member joins or leaves during the period.

## Rules it depends on

- [Which profits a member shares in follows the team the member belongs to](../policies/profit-sharing-follows-team-membership.md) (Management Team, draft), point 3: the Management Team is included in corporate profit sharing, and its share may be used for whatever the team decides.
- [Profit participation rules are set by the Management Team and applied by Business Support](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md) (Management Team, draft): the rules the calculated share rests on, and the board's approval of the rules the Management Team is paid under.
- "With the board's approval" (Management domain map, Team budget & profit-share allocation row): recorded in the domain map; no catalog policy states the board's approval of the allocation itself (the policy above covers the rules).
- [Consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft), through the Management Team's [consensus decision-making](consensus-decision-making.md).
- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft): a bonus changes no base pay.

## Used by

- `mgmt:journey/profit-share-bonus-payout`, "Paying the bonuses a team allocates", stage 2, Allocation of bonuses by the team. The stage records the gap: "How the board's approval of the Management Team's allocation reaches payroll is not modelled."
- `mgmt:journey/mgmt-profit-share-allocation`, "Allocating the Management Team's profit share", stage 2, Decision on the allocation.
- `mgmt:journey/profit-participation-determination`, stage 4; `mgmt:journey/board-reporting-cycle`, stage 2.

Only the first has been taken through this run. All are candidates.

## Specification

[`../specifications/profit-share-allocation.feature`](../specifications/profit-share-allocation.feature)

## Contract

[`../contracts/profit-share-allocation.md`](../contracts/profit-share-allocation.md) (draft)

## Personal data

An allocation to members names who is allocated which bonus: personal data. It is held in Team budget & profit-share allocation until passed on, and in Payroll & benefits once received. No amount or name is recorded in this repository.

## Open questions

1. **How the share is set.** *Partly settled (The Board, 10 December 2026):* a percentage of distributable profit, which the Management Team proposes yearly and the board sets; no percentage is proposed until the profit definitions are agreed (third open register P-42, mgmt3-082). The board agrees it; the Management Team budget steward prepares and the Financial controller supplies the figures (role answer R-23, mgmt3-100). Which capability holds the team's yearly proposal is not placed, and the percentage is not set. *Settled (The Board, fourth open register P-12 and C-04, 11 December 2026):* the percentage is taken of company-wide distributable profit for the financial year (all products' distributable profit minus corporate costs not allocated to a product), measured once before any team's participation is deducted, on the same base as the Business Support and Technical shares; it is paid once a year, after the year-end close and the outside audit; no percentage is proposed until the first audited yearly accounts. Profit is Business Support Financial Advisory's definition (operating profit less a reserve share, losses carried forward). *Settled (bss4-047):* the share is calculated in Profit participation calculation, approved by a different person, confirmed by Accounting & financial reporting and issued to this subdomain on `profit-participation-issued`; nothing is calculated until P-42's percentage and the profit definitions are set. The capability allocates a share it is given; it does not set it. A Management Team question about its own share is a profit participation query to Business Support (bss3-035, option B); no context-map row carries it yet.
2. **The route to the board.** How the allocation is put to the board is not modelled (gap in `mgmt:journey/mgmt-profit-share-allocation`, stage 3). The context-map row between the board and this subdomain names only "larger items of the corporation's own capital spending"; the board's approvals otherwise cross at Governance, in [board reporting](board-reporting.md). Needs agreement from `mgmt-strategy-governance`.
3. **The route to payroll.** *Partly settled (steward survey decision, Human Resources 13):* Bonus payout takes every team's allocation, the Management Team's included, by one route with the recorded decision. The context-map row "Bonus allocations from the team's profit participation" is still from Product Teams only.
4. **Personal stake.** Every member has a stake in an allocation that may pay members. How the conflict-of-interest rule set in Governance applies is not recorded; the board's approval is the only check the sources name.
5. **Other uses.** Allocations to uses other than payments to members have no named path beyond team spending (gap in `mgmt:journey/mgmt-profit-share-allocation`, stage 4).
6. **After the board declines.** Whether the team may put a changed allocation forward again, and what happens to the share meanwhile, is not recorded.
7. **Law.** Tax withholding on a bonus and the effect of a bonus on overtime pay are in the Management catalog as external constraints (US federal, and Canada federal for withholding); they bind the payout, not this decision. Whether a profit share paid to Management Team members raises any further point (for example for directors or officers of a Delaware corporation, or by US state or Canadian province) is not in the RAG; no law is stated here.
8. **Role question, parked:** who holds the budget steward role (Management domain map, open question 7).

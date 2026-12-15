---
id: pt:catalog/capability/bonus-structure-design
status: accepted
steward: pt:role/profit-participation-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/bonus-structure-design]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-050)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management other 18)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 2)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-025)
---

# Bonus structure design

Setting the team's bonus structure within corporate rules and sending the resulting bonus allocations to be paid.

## Where it sits

Subdomain **Profit participation allocation**, in the Product Team's **Finance** domain (`pt:subdomain/profit-participation-allocation`). The domain map gives the subdomain "allocating the team's share of distributable profit, as Business Support Financial Advisory defines it (C-04), to marketing, bonuses or R&D, and setting its bonus structure within corporate rules".

The graph relates the capability to three other subdomains:

- **Responsibilities & TMLUs** (Product Team, Management domain): destination of the bonus structure, alongside members' responsibilities.
- **Payroll & benefits** (Management Team, Human Resources): payout of the bonus allocations.
- **Governance** (Management Team): the corporate rules the structure must stay within.

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Profit participation steward (`pt:role/profit-participation-steward`). The role prepares the team's decision and passes the agreed bonus structure and allocations on to be paid within corporate rules. It does not decide the structure: the team does.
- **Contributing:** Membership coordinator (`pt:role/membership-coordinator`): membership changes affecting who the bonus structure covers.
- **In the journey "Setting the bonus structure and sending bonuses for payout":**
  - Stage 1 ("Reading of the corporate bonus rules"): Profit participation steward, with the stage's Management roles as the graph names them (which roles stay at the stage is a role question). The corporate bonus rules are set in Governance (steward survey, Finance 3). Decided 9 December 2026 (pt-050): the capability that sets them is the candidate `mgmt:capability/corporate-bonus-rule-setting` (Governance), used at stage 1 of `pt:journey/bonus-structure-and-payout`; the rule text is policy content. Decided 10 December 2026 (pt2-025, Board answer 6): stage 1 no longer uses `mgmt:capability/role-and-pay-frameworks`, which sets roles and base pay only and holds no bonus rules; it uses `corporate-bonus-rule-setting` and keeps `bss:capability/role-and-pay-framework-alignment`, and the team designs its bonus structure within the corporate rules.
  - Stage 2 (design or update of the bonus structure): Profit participation steward, Membership coordinator, TMLU steward (`pt:role/tmlu-steward`).
  - Stage 3 (agreement by consensus): Consensus facilitator (`pt:role/consensus-facilitator`), Profit participation steward.
  - Stage 4 (submission of bonus allocations for payout): Profit participation steward, with the Payroll and benefits administrator (Management Team, `mgmt:role/payroll-and-benefits-administrator`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** AI-assisted, with deterministic as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "Fairness and trust between members need people to set the structure; calculating and sending allocations is then rule-based."

## Starts when

From the trigger of the journey (candidate):

- The team agrees the bonus portion of its profit share (the outcome of `pt:journey/profit-share-allocation`), or
- the team decides to change its bonus structure.

A membership change that affects who the structure covers reaches the capability through the Membership coordinator (graph); whether it starts a redesign by itself is not recorded (open question 6).

## Ends when

- The team has agreed a standing bonus structure by consensus, within corporate rules, and the structure is available to Responsibilities & TMLUs (Product Team context map, link "bonus structure"). Only members take part. The structure stands until the team agrees a new one; a rebuilt team keeps the existing structure until it agrees a new one (steward survey, Finance 1).
- The per-member bonus allocations have been worked out by rule from the standing structure and the agreed bonus portion, kept in Profit participation allocation's own record, and sent to Payroll & benefits to be paid (stage 4; context map, "bonus allocations | Out to the Management Team"). They need no consensus of their own each period: only the structure and the period's split of the profit share are agreed by consensus (Finance 1 and 4). The team decision record holds only the structure and the split, never a member's allocation (Finance 4). Paying them, with tax withheld, is not this capability: it is `mgmt:capability/bonus-payout`, `mgmt:capability/payroll-processing` and `mgmt:capability/payroll-tax-withholding` (stage 4).
- When nothing is allocated for a period, "nothing allocated" is reported to Payroll & benefits and the bonus portion is held (Finance 4).

## Exceptions

- **The team does not reach consensus on the structure.** No new structure is set; an earlier agreed structure stands. Nothing is settled by a vote or a tie-breaker; the common route applies: Business Support's facilitation, then the Consensus facilitator sends the matter to the Management Team for a decision, which binds the team once the team and facilitation have both failed (K-03); the team never sends it to the board of directors (invariant Consensus, never voting; domain map, Consensus decisions & escalation; escalation path E-0 to E-3, `ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`, The Board, 10 December 2026, superseding the route to Governance). Nothing goes to Bonus payout while consensus fails (Human Resources 13).
- **The draft structure does not stay within corporate rules.** It is not set (domain map: "within corporate rules"). Governance sets the corporate bonus rules (Finance 3); their content is not recorded, so today nothing can be checked against them (open question 1).
- **A person who is not a member of the team would take part in defining the structure.** Only members take part (Finance 1).
- **A member's own interest.** A stake every member shares (in the structure, the split or the allocations that follow from them) is declared but does not stop the decision. Only a stake particular to one member counts under Governance's conflict-of-interest rule (Finance 2); that member declares it and stands aside (Management other 18).
- **The bonus portion of the profit share has not been agreed.** A structure can still be designed, but no allocations can be calculated or sent.
- **Nothing is allocated for the period**, or no allocation is made: "nothing allocated" is reported and the share is held (Finance 4).
- **An allocation is withdrawn or corrected before payment.** It goes back to the team's consensus only if it changes the split of the profit share; otherwise the corrected allocations are sent (Finance 4).
- **Payroll & benefits returns a failing item.** Payroll checks only facts (that the consensus decision is recorded, current employee and payroll status, member of the team, total within the bonus portion) and returns only the failing item, with reasons; no role approves the team's choice (Finance 3; Human Resources 13). Allocations reach Bonus payout by the one route every team uses, carrying the ids of the recorded consensus decisions they rest on (Human Resources 13).

## Rules it depends on

- [The team sets its own bonus structure, within corporate rules](../policies/bonus-structure-within-corporate-rules.md) (`pt`, policy; new with this entry).
- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant): the structure and the allocations are agreed by consensus.
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (`mgmt`, policy), point 6: base pay stays the published rate; profit sharing adds to it. The bonus structure does not change base pay.

Recorded statements this capability rests on, for which no catalog rule entry exists yet and which this entry does not turn into rules:

- "Code of conduct and conflict-of-interest rule" reaches the team from Governance (Product Team context map, Management Team; Management domain map, Decisions from review). Only a stake particular to one member counts under it for the bonus decision (Finance 2), and that member declares it and stands aside (Management other 18); the rest of its content is not recorded.
- The corporate bonus rules are set in Governance (Finance 3). Their content is not recorded.
- Payroll & benefits pays "the bonuses teams allocate from their profit participation" (Management domain map). The rule would belong to the Management Team.
- "Base salary, team profit participation and shareholder equity are distinct" (operating model, "Profit participation and compensation"; evidence only).

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/bonus-structure-and-payout`, Setting the bonus structure and sending bonuses for payout | 2, Design or update of the bonus structure |
| `pt:journey/bonus-structure-and-payout`, Setting the bonus structure and sending bonuses for payout | 4, Submission of bonus allocations for payout |
| `mgmt:journey/profit-share-bonus-payout`, Paying the bonuses a team allocates (Management graph) | 2, Allocation of bonuses by the team |

## Specification

[`../specifications/bonus-structure-design.feature`](../specifications/bonus-structure-design.feature)

## Contract

[`../contracts/bonus-structure-design.md`](../contracts/bonus-structure-design.md) (draft). Cross-domain contracts: [`bonus allocations` to Payroll & benefits](../contracts/profit-participation-allocation-to-payroll-benefits-bonus-allocations.md); [`bonus structure` to Responsibilities & TMLUs](../contracts/profit-participation-allocation-to-responsibilities-tmlus-bonus-structure.md).

## Open questions

1. **The content of the corporate rules a bonus structure must stay within is not recorded.** Governance sets them (Finance 3) through the candidate capability `mgmt:capability/corporate-bonus-rule-setting` (decided 9 December 2026, pt-050), which stage 1 of the journey uses; Role and pay frameworks is no longer used there (pt2-025). No catalog entry holds their content yet (policy content, not put to teams). Until the content is recorded, "within corporate rules" cannot be checked and no scenario states what a rule requires.
2. Settled (Finance 2; Management other 18): a stake every member shares is declared but does not stop the decision; a member with a stake particular to them declares it and stands aside.
3. Settled (Finance 1): allocations follow by rule from the standing structure; only the structure and the period's split are agreed by consensus.
4. **What the allocations must add up to.** A nil allocation is reported as "nothing allocated" and the share is held (Finance 4); Payroll checks that the total is within the bonus portion (Finance 3). Settled (fifth open register, P-28 option A; fourth open register, C-04 and P-37; draft): a held portion stays in the team's share and is carried into its next allocation, split by consensus; losses are carried forward. The time limit after which a held share lapses to the company is not set (P-28).
5. **What a bonus structure may be based on** (role, responsibility, TMLU commitments, equal shares, anything else) is not recorded. The context map sends the structure to Responsibilities & TMLUs and the journey names the TMLU steward at stage 2, but no source says how responsibilities or TMLUs enter the structure, or whether the structure is written into TMLUs.
6. **Who the structure covers** when membership changes within a period (a member who joins, leaves the team, is removed from the team, resigns or is on a long absence). Payroll returns an allocation for a person who is not a current employee or not a member of the team as a failing item (Finance 3); what the structure says for part of a period is not recorded.
7. **Timing.** How often a structure is set, for which period allocations are made, and by when they must reach Payroll, are not recorded (operating model: "payout timing" is listed as still to define).
8. **Legal constraints on a bonus structure and on bonus pay** are not in the RAG: US federal and state law (the states where members work are not listed), and Canada. Listed as evidence needed in the review notes; no legal point is stated here.
9. Settled (Finance 4): this capability sends the allocations at stage 4, from Profit participation allocation's own record of per-member allocations.
10. **The role "Profit participation steward" is a candidate.** Who holds it is a role question, parked in the Management domain map's open questions.

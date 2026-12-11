---
id: pt:catalog/policy/bonus-structure-within-corporate-rules
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [pt:capability/bonus-structure-design, pt:subdomain/profit-participation-allocation]
rule_kind: application-policy
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 3)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-025)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-26, P-47, P-58, P-59)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-08)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-28)
---

# The team sets its own bonus structure, within corporate rules

Draft. Not agreed until the steward approves it.

Deciding a Product Team's bonus structure is delegated to that team, within corporate rules. The team decides the structure; the bonuses are paid by the Management Team.

## Statement

1. A Product Team decides its own bonus structure, within corporate rules. The corporate bonus rules are set in Governance (Management Team).[^1][^6]
2. Bonuses are one of the three uses (marketing, bonuses, R&D) to which the team may allocate its share of net subscription profits.[^2]
3. Membership in the Product Team is required to take part in defining its bonus structure; only members take part.[^3][^6]
4. The bonus structure is a standing structure, a collective decision of the team made by consensus ([`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)). Per-member allocations follow from it by rule and need no consensus of their own; the period's split of the profit share is agreed by consensus. A rebuilt team keeps the existing structure until it agrees a new one.[^4][^6]
5. The team does not pay bonuses. The bonuses it allocates from its profit participation are paid in Payroll & benefits (Management Team), which checks only facts and approves nothing of the team's choice.[^5][^6]

## Standing of this entry

A policy, not an invariant: a choice of the operating model that a recorded decision could change. The domain maps it cites are themselves `status: draft`.

- Points 3 and 4 were confirmed by the steward survey decision Finance 1 (7 December 2026); point 1's source of the rules and point 5's check by Finance 3.

## Depends on rules held elsewhere

- Consensus, never voting: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md).
- Published roles and base pay: [`../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), point 6: base pay stays the published rate for the role, and team members can add to their earnings through profit sharing.
- The corporate rules themselves, set in Governance (Finance 3). Their content was decided by The Board on 10 December 2026 (third open register, P-58; draft) but is not yet in Governance's catalog entry: a bonus is paid only from the team's allocated bonus share; the structure and the per-member split are set by consensus; current members and leavers are covered pro rata (counted in calendar days of employment and membership in the period, with paid leave counted as employed and the unpaid rest staying in the team's share: fourth open register, P-08 option A, The Board, 11 December 2026; draft); bonuses are paid through Payroll with withholding; the structure is published before the period; nothing is recovered except as decided (P-47: until the law is known, a paid bonus is never recovered); nothing is promised for a future period. The rules are reviewed yearly (P-26). Payroll counts every corporate bonus toward overtime for hourly staff (P-59; US federal). What happens to the held unpaid rest is settled (fifth open register, P-28 option A, The Board, 11 December 2026; draft): it is carried into the team's next allocation of its profit share, split by consensus as usual; the time limit after which it lapses to the company is not set.

## Governs

- [`../capabilities/bonus-structure-design.md`](../capabilities/bonus-structure-design.md)

## Open questions

1. What the corporate bonus rules contain: decided by The Board (third open register, P-58, 10 December 2026; draft), listed under "Depends on rules held elsewhere"; still to be written into Governance's own catalog entry. P-58's "per-member split by consensus" reads differently from point 4 here (allocations follow by rule from the structure, Finance 1), and "leavers pro rata" from Payroll's check of facts (Finance 3); "leavers pro rata" was confirmed by The Board on 10 December 2026 (K-15): P-58 governs and bonus payout guarantee 6 changes to match; the first reading stays listed for The Board's confirmation. Governance sets them (Finance 3) in the candidate capability `mgmt:capability/corporate-bonus-rule-setting` (pt-050). Decided 10 December 2026 (pt2-025, Board answer 6): stage 1 of `pt:journey/bonus-structure-and-payout` reads them there, "Reading of the corporate bonus rules", and no longer from Role and pay frameworks, which sets roles and base pay only; the team designs its bonus structure within the corporate rules.
2. Whether a person who is not a member (an adviser from Business Support, for example) may contribute without taking part in the decision. Only members take part (Finance 1).
3. Whether this entry is an `application-policy` or, once the corporate rules are set as parameters, a `configurable-policy`.

[^1]: `ontologies/product-team/domain-models/domain-map.md`, "What the team decides, and what is reserved", delegated column: "decide its bonus structure within corporate rules"; Finance, Profit participation allocation row: "setting its bonus structure within corporate rules". Product Team context map, link Profit participation allocation to Responsibilities & TMLUs: "The team sets its bonus structure within corporate rules".
[^2]: Same domain map, Finance, Profit participation allocation row; operating model (`mgmt:rag/organizational-operating-model`), "Profit participation and compensation".
[^3]: Operating model, "Profit participation and compensation": "Membership in a Product Team is required to participate in defining its bonus structure."
[^4]: `ontologies/product-team/domain-models/domain-map.md`, Purpose.
[^5]: `ontologies/management/domain-models/domain-map.md`, Human Resources, Payroll & benefits row: "including paying the bonuses teams allocate from their profit participation"; Product Team context map, Management Team: "Profit participation allocation | bonus allocations | Out to the Management Team".
[^6]: `ontologies/product-team/domain-models/decisions-steward-survey.md`, Finance 1 and Finance 3 (confirmed by The Board, 7 December 2026).

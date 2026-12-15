---
id: tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
status: accepted
steward: tech:role/talent-pathway-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [tech:capability/transfer-candidate-availability, tech:capability/member-transfer-handover, tech:subdomain/advancement-transfer-pathways]
rule_kind: application-policy
sources:
  - ontologies/technical/domain-models/domain-map.md
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-29)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-049)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-26)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-045)
---

# A transfer needs selection by the receiving team

A Technical Team member moves to another team only when that team selects the member. The Technical Team makes ready members available; it does not decide a transfer.

## Statement

1. A member of the Technical Team moves to another team only when the member has been **selected** by a Product Team or by the Business Support Team, by Product portfolio management under point 3, or, through the Management Team's own hiring like any other candidate, by the Management Team.
2. Being ready, and being made available for selection, is not a transfer and does not decide one.
3. When Product portfolio management forms the first members of a new Product Team, or rebuilds a team that has lost most of its people, it may select a member from the same view of members available that a selecting team is given, with the member's agreement. This never replaces a running team's own selection of its members.

## Where it comes from

- Technical Team domain map, Decisions from review: "Who decides a transfer? The member must be **selected** by a Product Team or the Business Support Team." (`ontologies/technical/domain-models/domain-map.md`).
- Technical Team domain map, Talent Development, subdomain *Advancement & transfer pathways*: "Moving to another team needs that team to select the member: a Product Team, or the Business Support Team."
- Operating model (evidence, not policy): "A member moves to another team when a Product Team or the Business Support Team selects them." (`mgmt:rag/organizational-operating-model`).

- C-29 (The Board, 10 December 2026; open-register-2 `BOARD-ANSWERS.md` and `ROUND-3-OUTCOME.md`, Q-126) with Human Resources 10, written into the Statement as point 3 and the end of point 1 by the third open register (tech3-049, option A, agreed by `tech-talent-development`, `mgmt-strategy-governance` and `pt-management`, 10 December 2026).
- K-26 (The Board; Technical `decisions-steward-survey.md`, open-register-3 `CONFIRMATIONS-3.md`): A9, a Technical member moving into the Management Team, is "Allowed, through the Management Team's own hiring like any other candidate", written into the end of point 1. tech5-045 (fifth open register, `FINAL-SET.md`) widened the K-26 row to two-way, with the contract `advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over`.

Point 2 is the same decision read from the Technical Team's side; no source states it in one sentence.

## Standing of this entry

A policy, not an invariant: a choice of the operating model that a recorded decision could change. The domain map it cites is itself `status: draft`.

## Not settled by this rule

- How a receiving team selects a member from the Technical Team (Product Team journey map, *Technical Team member selection*, stage 1, gap).
- Whether the member may decline to be put forward (Technical journey map, *Answering a team's request for Technical Team candidates*, stage 3, gap). A member may decline the move itself (tech4-071, tech5-043).
- A move to the Management Team: which Management role receives the hand-over (K-26 leaves it open).
- A member exchange (`pt:capability/member-exchange`): how the receiving team's selection applies to it is not stated here.

## Depends on rules held elsewhere

- The team selects its own members (Product Team): [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md).

## Governs

- [`../capabilities/transfer-candidate-availability.md`](../capabilities/transfer-candidate-availability.md)
- [`../capabilities/member-transfer-handover.md`](../capabilities/member-transfer-handover.md) (its contract enforces this rule)

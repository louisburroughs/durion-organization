---
id: mgmt:catalog/capability/board-membership-changes
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/board-membership-changes]
sources:
  - ontologies/management/domain-models/domain-map.md (Governance; Decisions from review on board membership changes, the C-level roles and the board member role)
  - ontologies/management/domain-models/context-map.md (Existing investor relations to Governance, the investors' board nominations)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/board-membership-changes-sit-in-governance
  - mgmt:catalog/capability/corporate-records-keeping
---

# Board membership changes

Takes a change to the board's membership, adding or removing a board member, from nomination to the register of directors, and keeps the board's membership current.

It prepares and carries the change; it does not choose who sits. The graph's reason for the mode: "The board and investors decide who sits".

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Decided: "**Governance**, which keeps the register of directors. Existing investor relations contributes the investors' board nominations." (Management domain map, Decisions from review). The register itself is kept by [Corporate records keeping](corporate-records-keeping.md), in the same subdomain.

## Roles

- Accountable: Corporate secretary (`mgmt:role/corporate-secretary`).
- Contributing: Board member (`mgmt:role/board-member`; "Part of the board as a group in a change to its own membership"); Governance rules steward (`mgmt:role/governance-rules-steward`; "Check of an incoming member against the conflict-of-interest rule").
- In the journeys, the Investor relations officer (`mgmt:role/investor-relations-officer`) brings the investors' board nominations.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: "The board and investors decide who sits; AI prepares the resolutions and register updates for an officer to approve."

## Starts when

A board member is nominated, or a change to the board's membership is proposed: investors nominate a member, a capital raise brings new investors with board seats, or a member is to be added or removed (`mgmt:journey/board-membership-change`, trigger and stage 1; `mgmt:journey/capital-raise`, stage 8).

## Ends when

The change is recorded in the register of directors and the board's membership is current (graph description; `mgmt:journey/board-membership-change`, stage 4). Notice of the change to investors and the teams is given by other capabilities (same journey, stage 5: Investor reporting, Corporate communications).

## Exceptions

Settled by a recorded decision or a map:

- An investors' nomination reaches Governance through Existing investor relations (context-map row "The investors' board nominations").
- Nothing changes in the register of directors without a decision on the change (Corporate records keeping, `mgmt.not-ready.register-change-not-decided`) and, by the candidate mode, without the accountable role holder's approval of what was prepared.

Not settled; each is an open question:

- How the change is approved: a board resolution, a shareholder vote or an investor agreement.
- A nominee does not pass the check against the conflict-of-interest rule. The rule's content is decided ([policy](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md), points 4 to 8; P-27, P-40); whether it reaches a board nominee, and what a finding then does, is not recorded.
- The removal of a member, and its grounds.
- A capital raise closes with board seats agreed and no nomination has been passed on.

## Rules it depends on

- [Changes to the board's membership sit in Governance](../policies/board-membership-changes-sit-in-governance.md) (Management Team, draft).
- The conflict-of-interest rule, set in Governance ([Conflict-of-interest rule setting](conflict-of-interest-rule-setting.md)); its content is in the policy, points 4 to 8; its text is not yet published.
- No external constraint is linked. What Delaware law (US, for the entity) and the corporate documents require for electing, appointing or removing a director has no source in the RAG; where Canada would differ is not researched (see the run's notes, `evidence_needed`).

## Used by

- `mgmt:journey/capital-raise`, stage 8, "Recording of new shareholders and handover to existing investor relations".
- `mgmt:journey/board-membership-change`, stages 1, 3 and 4.

## Specification

[`../specifications/board-membership-changes.feature`](../specifications/board-membership-changes.feature)

## Contract

[`../contracts/board-membership-changes.md`](../contracts/board-membership-changes.md) (draft)

## Personal data

The identity of a nominee or a board member, and the outcome of a check of that person against the conflict-of-interest rule, are personal data. They are held in Governance, with the corporate records, outside this repository.

## Open questions

1. How a change to the board is approved (board resolution, shareholder vote or investor agreement), and so who gives the decision this capability waits for (gap in `mgmt:journey/board-membership-change`, stage 3).
2. The board's size, the investors' nomination rights and the grounds for removal (same journey, stage 1).
3. What the check of a nominee against the conflict-of-interest rule tests and what a finding does. The journey stages the check on Conflict-of-interest rule setting, which sets the rule; no capability applies it to a nominee.
4. In `mgmt:journey/capital-raise`, stage 8, whether new investors' board seats are agreed in the term sheet and reach Governance as a nomination through Existing investor relations, or by another route. The context-map row comes from Existing investor relations only; New investor relations has no row to Governance.
5. Where the shareholder register is kept (gap in `mgmt:journey/capital-raise`, stage 8). It is not this capability's, which covers directors only.
6. What the law requires (Delaware, US, for the entity; then Canada): not in the RAG.
7. Role question, parked: whether an officer of the corporation must hold the Corporate secretary role (Management domain map, open question 7).

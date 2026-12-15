---
id: mgmt:catalog/policy/board-membership-changes-sit-in-governance
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/board-membership-changes, mgmt:subdomain/governance, mgmt:subdomain/existing-investor-relations]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
---

# Changes to the board's membership sit in Governance

1. **Governance holds the change.** Adding and removing board members sits in Governance, which keeps the register of directors.[^1]
2. **Investors' nominations come through Existing investor relations.** Existing investor relations contributes the investors' board nominations; it does not change the board's membership.[^2]
3. **Who sits, to start.** To start, the board is the founders and whoever the investors decide to put on it.[^3]
4. **The board member is a role.** Its home domain is Strategy & Governance.[^4]

## Classification

`application-policy`: a choice Durion has made about where a responsibility sits, recorded in the Management domain map's Decisions from review. It states no law. What Delaware law (US, for the entity) or the corporate documents require for electing or removing a director is not in the RAG and is not stated here.

## Open questions

- *Settled* (S&G 1): the board approves a change to its membership. Whether a shareholder vote or an investor agreement is also needed is not recorded (gap in `mgmt:journey/board-membership-change`, stage 3).
- The board's size, the investors' nomination rights and the grounds for removing a member are not recorded (same journey, stage 1).
- Whether an incoming member is checked against the conflict-of-interest rule before the change, and what a finding does, is not recorded; the rule's content is not in a catalog.

[^1]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Where do changes to the board's membership (adding and removing board members) sit?".
[^2]: Same decision; `ontologies/management/domain-models/context-map.md`, section 1, Existing investor relations to Governance, "The investors' board nominations".
[^3]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who sets the C-level roles?".
[^4]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Are the board member, the outside auditor and the registered agent roles?".

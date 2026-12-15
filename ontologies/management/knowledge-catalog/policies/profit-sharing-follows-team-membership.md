---
id: mgmt:catalog/policy/profit-sharing-follows-team-membership
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/profit-participation-rule-setting, mgmt:subdomain/accounting-financial-reporting]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - mgmt:rag/organizational-operating-model
---

# Which profits a member shares in follows the team the member belongs to

*Proposed:* the title and the grouping of these decisions into one entry; each numbered point is a recorded decision or a domain-map statement.

1. **More than base pay comes only through profit sharing.** Team members can earn more than base pay through profit sharing, team and corporate. Base pay stays the published rate for the role.[^1]
2. **Product Team members.** They share in their own product's profits only, and not in corporate profits.[^2]
3. **The Management Team.** It is included in corporate profit sharing. Its share may be used for whatever the team decides and is not limited to payments to members.[^3]
4. **The Business Support Team and the Technical Team.** Each allocates an agreed percentage of total company profits.[^4]
5. **A member who leaves mid-period.** Settled (The Board, P-08, fourth open register, 11 December 2026; mgmt4-068): a person who leaves mid-period gets a part of their team's bonus, counted in calendar days: the days the person was both employed and a member of the team in the period, divided by the days in the period, from the later of the period's first day and the day they joined the team to the earlier of its last day and their last day of employment or membership. Draft; the Product Team code `pt.undecided.bonus-coverage-on-membership-change` is no longer needed for the part period (the Product Team steward retires it).

## Classification

`application-policy`: choices recorded by decision, which a later decision could change.

## Open questions

- How profit share is apportioned in the year a member moves from a team that shares in corporate profits to a Product Team, or the reverse, is not decided in the profit participation rules (gap in `mgmt:journey/employee-transfer-between-teams`, stage 3). This entry says which profits a member of a team shares in; it says nothing about a period in which the person was a member of two teams in turn.
- Point 4 rests on the Business Support and Technical domain maps (Team budget & profit-share allocation rows) and on the operating model, which is evidence and not policy; no "Decisions from review" row states it.
- The percentages are not recorded. The profit they apply to is Business Support Financial Advisory's definition (C-04; see the profit participation rules, point 4).

[^1]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "How can team members earn more than base pay?".
[^2]: Same file, Decisions from review, "Do Product Team members share in corporate profits?".
[^3]: Same file, Decisions from review, "Is the Management Team included in corporate profit sharing?" and "What may the Management Team's profit share be used for?"; Team Management, Team budget & profit-share allocation row ("with the board's approval").
[^4]: `ontologies/business-support/domain-models/domain-map.md` and `ontologies/technical/domain-models/domain-map.md`, Team budget & profit-share allocation rows; `mgmt:rag/organizational-operating-model`, "Profit participation and compensation".

---
id: mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:capability/capital-allocation, mgmt:capability/corporate-capital-spending-planning, mgmt:subdomain/capital-planning, mgmt:subdomain/team-budget]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-39, mgmt3-079)
---

# Portfolio capital is planned apart from the corporation's own capital spending

Draft. Not agreed until the steward approves it.

Capital for the product portfolio and the corporation's own capital spending are planned in two different places, and neither is planned in the other.

1. **Portfolio capital.** Capital allocation and funding envelopes for the product portfolio sit in Capital planning (Finance & Investor Relations).[^1]
2. **The corporation's own capital spending.** It is planned in the Management Team's own Team budget & profit-share allocation subdomain, like any team's budget, and not in Capital planning. Capital planning stays with the portfolio.[^2]
3. **Approval of the corporation's own capital spending.** Split by size: routine spending is decided inside the Management Team; larger items go to the board.[^3]
4. **Corporate retained funds.** They belong to Capital planning.[^4]
5. **The line to the board (draft, The Board, third open register, 10 December 2026, P-39).** Items in the board-approved annual budget are routine. To the board go anything outside that budget, any single commitment above 5% of the annual operating budget, and any commitment longer than 12 months. Whether the "annual operating budget" includes the corporation's own capital spending, and whether it is the one Operating budget planning sets, is not recorded.

## Classification

`application-policy`: a choice recorded by decision, which a later decision could change.

## Open questions

- *Set in draft on 10 December 2026 (P-39, point 5):* the line to the board. Still open: whether it is the same line that separates items needing no collective decision (`team-spending-decisions`).
- What "liaison on retained funds" between Capital planning and Team budget & profit-share allocation carries (the graph names the liaison on a candidate role; no context-map row carries it).
- Where the approval of the portfolio's capital allocation sits is not recorded (gap in `mgmt:journey/portfolio-capital-allocation`, stage 5). This policy says nothing about it.

[^1]: `ontologies/management/domain-models/domain-map.md`, Finance & Investor Relations, Capital planning row.
[^2]: Same file, Capital planning row ("planned in the Management Team's own budget, not here") and Decisions from review, "Who plans the corporation's own capital spending?".
[^3]: Same file, Decisions from review, "Where does approval of the corporation's own capital spending sit?".
[^4]: Same file, Team Management, Team budget & profit-share allocation row ("Corporate retained funds belong to Capital planning").

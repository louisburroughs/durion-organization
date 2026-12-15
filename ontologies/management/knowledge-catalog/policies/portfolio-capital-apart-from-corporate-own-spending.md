---
id: mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
status: accepted
steward: mgmt:role/treasurer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/capital-allocation, mgmt:capability/corporate-capital-spending-planning, mgmt:subdomain/capital-planning, mgmt:subdomain/team-budget]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-39, mgmt3-079)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-037, mgmt4-044, C39; C-08, P-07, P-36)
---

# Portfolio capital is planned apart from the corporation's own capital spending

Capital for the product portfolio and the corporation's own capital spending are planned in two different places, and neither is planned in the other.

1. **Portfolio capital.** Capital allocation and funding envelopes for the product portfolio sit in Capital planning (Finance & Investor Relations).[^1] Setting an envelope takes two steps (draft, The Board, fourth open register, 11 December 2026, C-08 with P-36): Capital planning sets the funding envelope for the whole portfolio, meaning the capital available for ventures and any conditions on its use; Product portfolio management (Strategy & Governance) sets each venture's envelope (amount, time box and milestones) within it at the investment decision (P-56). A venture envelope that would go beyond the portfolio envelope or its conditions goes back to Capital planning first. No figure is set.[^5]
2. **The corporation's own capital spending.** It is planned in the Management Team's own Team budget & profit-share allocation subdomain, like any team's budget, and not in Capital planning. Capital planning stays with the portfolio.[^2]
3. **Approval of the corporation's own capital spending.** Split by size: routine spending is decided inside the Management Team; larger items go to the board.[^3]
4. **Corporate retained funds.** They belong to Capital planning.[^4]
5. **The line to the board (draft, The Board, third open register, 10 December 2026, P-39).** Items in the board-approved annual budget are routine. To the board go anything outside that budget, any single commitment above 5% of the annual operating budget, and any commitment longer than 12 months. The board-approved annual budget is the Management Team's own operating budget, set in Operating budget planning and approved by the board. It includes the corporation's own capital spending. The 5% is taken of its total. It does not include the portfolio's funding envelopes, corporate retained funds (both Capital planning) or other teams' budgets. Once approved, it is registered once in Accounting & financial reporting, as every team's agreed budget is (conflict 6), and Payables reads it from there (fourth open register, mgmt4-044 (a), consent).[^5] P-39 governs the corporation's own purchases; the team limit for outside buying (P-31) does not bind them (mgmt4-037).[^5]

## Classification

`application-policy`: a choice recorded by decision, which a later decision could change.

## Open questions

- *Set in draft on 10 December 2026 (P-39, point 5):* the line to the board. *Answered* (fourth open register, P-07, 11 December 2026): it is not the same line. An item needs no collective decision only if it is in a line of the board-approved operating budget the team already agreed and meets P-07's short list (among them a single item at or below 0.5% of the annual operating budget, a Proposal figure not checked); that rule sits with `team-spending-decisions`, not here.
- *Answered* (point 5, mgmt4-044): which budget the 5% is taken of.
- What "liaison on retained funds" between Capital planning and Team budget & profit-share allocation carries (the graph names the liaison on a candidate role; no context-map row carries it).
- Where the approval of the portfolio's capital allocation sits is not recorded (gap in `mgmt:journey/portfolio-capital-allocation`, stage 5). This policy says nothing about it.

[^1]: `ontologies/management/domain-models/domain-map.md`, Finance & Investor Relations, Capital planning row.
[^2]: Same file, Capital planning row ("planned in the Management Team's own budget, not here") and Decisions from review, "Who plans the corporation's own capital spending?".
[^3]: Same file, Decisions from review, "Where does approval of the corporation's own capital spending sit?".
[^4]: Same file, Team Management, Team budget & profit-share allocation row ("Corporate retained funds belong to Capital planning").
[^5]: `ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md`: mgmt4-037, mgmt4-044 and C39 (Management table); C-08, P-07 and P-36 (The Board's answers, `BOARD-ANSWERS.md`).

---
id: mgmt:catalog/contract/capital-allocation
status: accepted
steward: mgmt:role/treasurer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/capital-allocation
graph_nodes: [mgmt:capability/capital-allocation]
sources:
  - mgmt:catalog/capability/capital-allocation
  - mgmt:catalog/specification/capital-allocation
  - mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmation 9)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-022)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (C39; C-08, P-36)
---

# Capital allocation: capability contract

Promises Product portfolio management, and the rest of Finance & Investor Relations, that the product portfolio has a funding envelope (the capital available for ventures and any conditions on its use) agreed by the Management Team's consensus and approved by the board, within which Product portfolio management sets each venture's envelope (C-08), from the strategic priorities and the published investment cases, and that the corporation's own capital spending is never allocated here.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The strategic priorities | The themes and goals capital follows (context map: "Strategic priorities") | Strategy | no | always |
| The investment case for a product and team | The one published message: product, outcome, capacity, cost, timing (context map, section 2). Capacity is roles, skills and timing, never named people | Product portfolio management | no | always, one for each product and team to be funded |
| The actuals | Spend and results from the books (context map: "Actuals") | Accounting & financial reporting | no | always |
| The forecast of available cash and funding sources | A forecast (`mgmt:journey/portfolio-capital-allocation`, stage 2) | Capital planning (cash flow and treasury management; same subdomain) | no | always |
| *Proposed.* The corporation's own capital spending plan and retained funds | Open: what the liaison carries (graph, candidate role edge; no context-map row) | Team budget & profit-share allocation | no | Open |
| The Management Team's agreement of the allocation | That the Management Team has agreed it by consensus (Finance & Investor Relations 2) | Consensus decisions & escalation (Team Management) | no | always |
| The board's approval of the allocation | That the board approved it, brought back through Board reporting (Finance & Investor Relations 2) | Governance (Board reporting) | no | always |
| A team's funding request, as passed on for Capital planning's part | The need, its cost and, for a running team, the shortfall against its agreed budget (Product Team Finance 9) | Product portfolio management (`mgmt:capability/investment-case-management`, operation `record-funding-request-decision`) | no | when Product portfolio management asks for Capital planning's part in the answer (Confirmation 9, 10 December 2026) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The funding envelope for the portfolio | Funding envelope: the capital available for ventures and any conditions on its use (C-08, fourth open register, 11 December 2026, draft). Each venture's envelope (amount, time box and milestones) is set within it by Product portfolio management (P-56, P-36) | Product portfolio management (context map: "Funding envelopes") | no |
| The decided capital allocation | The allocation the envelopes come from | Capital planning (held there); Accounting & financial reporting for recording in the books (`mgmt:journey/portfolio-capital-allocation`, stage 6; same domain) | no |
| Funding needs | What the plan cannot fund from available capital (context map: "Funding needs") | New investor relations (same domain) | no |
| Use of capital | How capital is used (context map: "Use of capital, returns") | Existing investor relations (same domain; only disclosed figures leave the domain) | no |
| The allocation, for the board | The agreed allocation put to the board (Finance & Investor Relations 2) | Governance (Board reporting) | no |
| Capital planning's part in the answer on a funding request | Whether, and how much, the funding envelopes allow for the request; event `mgmt:event/capital-allocation/funding-request-part-given` (draft name, Confirmation 17). It decides nothing: Product portfolio management decides and sends the decision back to the requesting team's Team budget & P&L (Confirmation 9) | Product portfolio management (on the funding envelopes link) | no |
| *Proposed.* The funding envelope, to Human Resources | Open: no context-map row carries it (entry, open question 2). Teams and Financial Advisory receive it through Product portfolio management, not from here (Finance & Investor Relations 1) | Open | no |

## Preconditions

1. The strategic priorities are set (`mgmt:capability/strategic-theme-setting`; context map, Strategy to Capital planning; specification, "The portfolio has a funding envelope").
2. An investment case has been received from Product portfolio management for each product and team to be funded, in its published form (`mgmt:capability/investment-case-management`; context map, section 2; specification, "Funding is asked for through the investment case and translated in Finance").
3. Actuals from the books and a forecast of available cash and funding sources exist (context map, Accounting & financial reporting to Capital planning; `mgmt:journey/portfolio-capital-allocation`, stage 2; specification, "The allocation is drawn up against actuals from the books").
4. For recording the allocation: the Management Team has agreed it by consensus and the board has approved it through Board reporting (Finance & Investor Relations 2; specification, "The portfolio has a funding envelope").

## Guarantees

1. The portfolio has a funding envelope, the capital available for ventures and any conditions on its use, when the allocation is decided; no venture's own envelope is set here (C-08; "The portfolio has a funding envelope").
2. The portfolio envelope has passed to Product portfolio management, which sets each venture's envelope within it at the investment decision (P-56; "The portfolio has a funding envelope"; context map, Capital planning to Product portfolio management).
3. The investment case is taken as published and translated into capital-allocation terms inside Capital planning; the allocation never changes the investment case ("Funding is asked for through the investment case and translated in Finance").
4. No funding envelope is ever set for the corporation's own capital spending ("The corporation's own capital spending is not allocated here").
5. No funding envelope is set until the Management Team has agreed the allocation by consensus and the board has approved it; prepared scenarios and figures decide nothing ("Scenarios and figures do not decide the allocation"; "An allocation the board has not approved sets no envelope"; "An allocation without the Management Team's consensus does not go to the board"; Finance & Investor Relations 2).
6. The allocation is set against the actuals supplied from the books ("The allocation is drawn up against actuals from the books").
7. Funding envelopes leave Capital planning only to Product portfolio management, which carries them to teams and Financial Advisory ("A funding envelope reaches a team only through Product portfolio management"; Finance & Investor Relations 1).
8. A team's separate request for further funding goes to Product portfolio management, which decides it together with Capital planning ("A team's request for further funding is decided with Capital planning"; Product Team decision Finance 9). Capital planning gives its part in the answer, whether and how much the funding envelopes allow, only to Product portfolio management; it sends nothing to the team, and its part changes no envelope and no team budget (Confirmation 9, 10 December 2026; guarantee 7).
9. A venture envelope that would go beyond the portfolio envelope or its conditions comes back to Capital planning first ("A venture envelope beyond the portfolio envelope comes back to Capital planning first"; C-08; FINAL-SET, C39). Then Capital planning (Treasurer) widens the portfolio envelope or returns the case with the room left, and records which; it never resizes a venture envelope itself. A widening outside the board-approved budget, or above P-39's line, goes to the board first (P-39) (fifth open register, mgmt5-002, 11 December 2026, by consent, draft). Who in the Management Team signs a widening is a role question, not settled (open question 3).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The strategic priorities are not set | `mgmt.not-ready.strategic-priorities-not-set` | No allocation is drawn up | Wait for Strategy's priorities |
| No investment case has been received for a product or team, or funding is asked for by another route | `mgmt.not-ready.investment-case-not-received` | No funding envelope is set for that product or team | Ask Product portfolio management for the investment case |
| Actuals or the forecast of available cash are missing | `mgmt.not-ready.actuals-or-cash-forecast-missing` | No allocation is drawn up | Obtain the missing input, then start again |
| The corporation's own capital spending is put forward for allocation | `mgmt.not-permitted.corporate-own-capital-spending` | No funding envelope is set for it (guarantee 4) | Take it to Team budget & profit-share allocation |
| Funding envelopes are asked for or to be handed over and the allocation is not decided | `mgmt.not-ready.capital-allocation-not-decided` | Nothing is given out as a funding envelope (guarantee 5) | Wait for the decision |
| A funding envelope is asked for a product or team that has none | `mgmt.not-found.funding-envelope-not-set` | Nothing is returned as an envelope | Ask Product portfolio management whether an investment case exists |
| The allocation is to be recorded and the board has not decided it | `mgmt.not-ready.board-decision-not-given` | No funding envelope is set (guarantee 5) | Wait for the board's decision through Board reporting |
| The board did not approve the allocation | `mgmt.declined.board-approval-not-given` | No funding envelope is set (guarantee 5) | *Proposed:* Open: what follows a refusal is not recorded |
| The allocation is to be put to the board and the Management Team has not agreed it by consensus | `mgmt.not-ready.management-consensus-not-reached` | Nothing is put to the board and no funding envelope is set (guarantee 5) | Take it to the Management Team's consensus |
| *Proposed.* The capital available does not cover the investment cases received | `mgmt.undecided.capital-short-of-investment-cases` | Open: no rule ranks the cases beyond "capital follows the priorities" | Stops and raises the open question (entry, open question 5) |
| Capital planning's part on a funding request is asked for a product or team that has no funding envelope | `mgmt.not-found.funding-envelope-not-set` | No part is given | Product portfolio management checks whether an investment case exists for it |
| *Proposed.* An envelope is to be changed, released or transferred between planning rounds | `mgmt.undecided.funding-envelope-change-between-rounds` | Open | Stops and raises the open question (entry, open question 6) |
| *Proposed.* A funding envelope is asked for from a subdomain or team that no context-map row names as receiving it | `mgmt.undecided.funding-envelope-recipient-not-agreed` | Nothing leaves the domain on an unrecorded link (guarantee 7) | A team or Financial Advisory asks Product portfolio management; for Human Resources, stops and raises the open question (entry, open question 2) |

## Rules enforced

- `mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending`: guarantee 4 and the error `mgmt.not-permitted.corporate-own-capital-spending`.
- Management context map, section 2 (Strategy & Governance to Finance & Investor Relations; no catalog entry yet): precondition 2 and guarantee 3.

## Related capabilities

Edges to other capabilities of the journey *Setting the people strategy and workforce plan*.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Capital allocation | requires | Strategic theme setting (`mgmt:capability/strategic-theme-setting`) | Precondition 1 holds only because Strategy has set the priorities capital follows (context map, Strategy to Capital planning) |
| Capital allocation | requires | Investment case management (`mgmt:capability/investment-case-management`) | Precondition 2 holds only because the investment case has been sent (context map, Product portfolio management to Capital planning) |
| Capital allocation | precedes | People strategy (`mgmt:capability/people-strategy`) | Order only: funding envelopes are taken in at stage 1 and the people strategy drafted at stage 3 (journey map). No context-map row makes it a requirement |
| Capital allocation | requires | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | Precondition 4: the Management Team agrees the allocation by consensus (Finance & Investor Relations 2). Now in the graph |
| Capital allocation | requires | Board reporting (`mgmt:capability/board-reporting`) | Precondition 4: the board approves through Board reporting (Finance & Investor Relations 2). Now in the graph |

No `requires` edge runs from Investment case management to Capital allocation: it would make a cycle with the `requires` edge above (Strategy & Governance 12), and the proposed row is withdrawn (second confirmation cycle, Q-022, 10 December 2026). The decision back on a funding request waits for Capital planning's part only between operations: `mgmt:operation/investment-case-management/record-funding-request-decision` consumes `mgmt:event/capital-allocation/funding-request-part-given`, carried by precondition 4 of the investment case management contract and `mgmt.not-ready.funding-request-capital-planning-part-missing`.

## Links

- Capability entry: [`../capabilities/capital-allocation.md`](../capabilities/capital-allocation.md)
- Specification: [`../specifications/capital-allocation.feature`](../specifications/capital-allocation.feature)
- Rules: [`../policies/portfolio-capital-apart-from-corporate-own-spending.md`](../policies/portfolio-capital-apart-from-corporate-own-spending.md)
- Decisions: Management domain map, Decisions from review, "Where does product portfolio management sit?", "Who plans the corporation's own capital spending?" and "Where does approval of the corporation's own capital spending sit?"
- Cross-domain contracts it relies on: [`capital-planning-to-product-portfolio-management-funding-envelopes`](capital-planning-to-product-portfolio-management-funding-envelopes.md). The contract for the opposite link (investment cases, owned by Product portfolio management) is for Strategy & Governance to write.

## Open questions

1. Approval is settled (Finance & Investor Relations 2): Management Team consensus, then the board through Board reporting. The row Capital planning – Governance carries the allocation for board approval after consensus; no row carries the consensus from Team Management; what follows a board refusal is not recorded.
2. No context-map row carries a funding envelope to Talent acquisition (entry, open question 2). Teams receive it through Product portfolio management (Finance & Investor Relations 1).
3. *Answered in part* (C-08, fourth open register): the portfolio envelope is the capital available for ventures and its conditions; each venture's envelope is set in Product portfolio management. Settled since (fifth open register, 11 December 2026, by consent, draft): only Product Team ventures have a funding envelope; the Business Support, Technical and Management Teams work from their operating budgets (mgmt5-004 (b)). When a venture envelope comes back beyond the portfolio envelope, Capital planning widens the portfolio envelope or returns the case with the room left, and records which (mgmt5-002; guarantee 9). The case is refused upstream with `mgmt.not-ready.venture-envelope-beyond-portfolio-envelope`, kept (mgmt5-003 (b)). Still open: which role signs a widening, and which operation here records "widened" or "returned with the room left"; no source names either.
4. The inputs from cash flow and treasury management and the outputs to the investor relations subdomains and to the books stay inside Finance & Investor Relations, which may share a model; no cross-domain contract is needed for them.
5. Whether this capability reports financial exposure to Enterprise risk (entry, open question 10).
6. Capital planning's part in the answer on a funding request (Confirmation 9): what it holds beyond "whether, and how much, the envelopes allow", and whether granting extra funding changes an envelope between planning rounds (which `mgmt.undecided.funding-envelope-change-between-rounds` still covers), are not recorded.

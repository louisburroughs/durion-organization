---
id: mgmt:catalog/contract/product-portfolio-management-to-accounting-financial-reporting-venture-envelope
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/product-portfolio-management
  to: mgmt:subdomain/accounting-financial-reporting
  carries: "Retirement decision with its end date; discretionary credits once the team is gone; the venture envelope set at authorization (amount, time box, milestones)"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/product-portfolio-management
  - mgmt:subdomain/accounting-financial-reporting
  - mgmt:capability/new-venture-authorization
  - mgmt:capability/funding-envelope-accounting
sources:
  - ontologies/management/domain-models/context-map.md (Product portfolio management to Accounting & financial reporting)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-001, mgmt5-002, mgmt5-003, mgmt5-004, pt5-040)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (C-08, P-36)
  - mgmt:catalog/contract/new-venture-authorization
  - mgmt:catalog/contract/funding-envelope-accounting
---

# Product portfolio management to Accounting & financial reporting, venture envelope: cross-domain contract

Promises Accounting & financial reporting that when the Management Team authorizes a Product Team venture, it receives a copy of the venture's funding record: the amount, the time box and the milestones set at authorization. It covers the venture envelope only; the same row also carries retirement decisions and discretionary credits, which this contract does not govern.

## Context-map link realized

- Management context map (`ontologies/management/domain-models/context-map.md`): Product portfolio management | Accounting & financial reporting | "Retirement decision with its end date; discretionary credits once the team is gone". The row is widened to carry also "The venture envelope set at authorization (amount, time box, milestones)" (mgmt5-001 (a), fifth open register, 11 December 2026).

Both subdomains are in the Management Team, in different domains (Strategy & Governance; Finance & Investor Relations), so only this agreed message crosses.

## Owner

Product portfolio management subdomain, Strategy & Governance domain, Management Team. It sets and owns the funding record (pt5-040). Accounting & financial reporting (Finance & Investor Relations domain) is the other side: it keeps the copy it receives and tracks spending against it.

Source capability: `mgmt:capability/new-venture-authorization` (`record-venture-envelope`). Receiving capability: `mgmt:capability/funding-envelope-accounting` (`record-funding-envelope`).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The venture envelope set at authorization | The venture's amount, time box and milestones, set within the portfolio funding envelope at the investment decision (C-08, P-36), as event `mgmt:event/new-venture-authorization/venture-envelope-set` | no | When a Product Team venture is authorized and its envelope is set (new venture authorization contract, guarantee 12) |

## Required

None. Accounting & financial reporting sends nothing back on this message.

## Permitted interactions

Kind of interface: an agreed message (event) between domains.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product portfolio management | Set and send the venture envelope of an authorized Product Team venture | Send an envelope for the Business Support, Technical or Management Teams, which have none (mgmt5-004 (b)); send one beyond the portfolio funding envelope or its conditions |
| Accounting & financial reporting | Keep the copy, track spending against it, and let the first operating budget cite it by venture (pt5-040) | Change or resize the envelope; treat it as a budget line (pt5-040) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Venture envelope | Management (under "Funding envelope") | The amount, time box and milestones of one venture (C-08); defined under "Funding envelope" (C-08) |
| Portfolio funding envelope | Management (under "Funding envelope") | The capital available for ventures and its conditions, set in Capital planning (C-08) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The venture envelope would go beyond the portfolio funding envelope or its conditions | `mgmt.not-ready.venture-envelope-beyond-portfolio-envelope` | Nothing is sent; Capital planning widens the portfolio envelope or returns the case with the room left (mgmt5-002) |
| *Proposed.* An envelope is asked for a proposal that was declined | `mgmt.declined.venture-not-authorized` | Nothing is recorded in the books for it |

## Links

- Capability contracts on each side: [`new-venture-authorization`](new-venture-authorization.md); [`funding-envelope-accounting`](funding-envelope-accounting.md).

## Open questions

1. *Settled:* `record-funding-envelope` consumes the event under this contract (funding envelope accounting tool design).
2. The row's other two messages (retirement decision, discretionary credits) have no contract here.

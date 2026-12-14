# Recheck notes: Team Management (tech:domain/team-management), class supporting

14 December 2026. Counts: before 10 buy, 9 build, 4 manual... see table; after 14 open_source, 5 build, 5 manual... (counts below).

| capability | was | now | reason |
| --- | --- | --- | --- |
| budget-tracking | buy | open_source | Supporting class: open-source budgeting platform plus team rules; avoids a subscription holding the team's financial data. |
| commitment-matching | build | build | Distinctive behaviour; small piece. |
| conduct-and-conflict-of-interest-application | manual | manual | Human-only judgement; legal reading from Legal. |
| cross-team-improvement-sharing | buy | open_source | Open-source wiki is enough. |
| emergency-referral-and-response | build | build | Small piece on the shared register; cheaper than adapting a platform. |
| escalation-to-management | build | open_source | Open-source workflow/case platform, own route added. |
| hiring-within-corporate-procedures | buy | open_source | Applicant data and hiring workflow should not sit in a full SaaS; employment-law judgement stays with HR and Legal. |
| member-selection | not_decided | manual | Human-only. |
| membership-change-handling | build | open_source | Register on an open-source records platform. |
| placed-person-admission | build | build | Kept: confirmed decision tech-070; small team-specific step. |
| profit-share-allocation | manual | manual | Human-only. |
| progress-tracking | buy | open_source | Open-source work tracker. |
| responsibility-allocation | build | open_source | A register on the records platform. |
| responsibility-cover-planning | build | build | Distinctive; no platform offers it. |
| team-decision-record-keeping | build | open_source | Plain records on an open-source platform. |
| team-process-improvement | buy | open_source | Same work-tracking or wiki platform. |
| team-risk-reporting | buy | open_source | Enterprise risk register SaaS out of scale; follow Management's risk register. |
| team-work-planning | buy | open_source | Open-source planning platform. |
| tmlu-negotiation | manual | manual | Human-only. |
| tmlu-record-keeping | buy | open_source | Personnel-related records stay in Durion's hands. |
| tmlu-review | manual | manual | Conversation; record store only. |
| work-coordination | buy | open_source | Same planning platform. |

Totals: before 10 buy, 8 build, 0 open_source, 0 provider_handover, 4 manual... corrected: before = 9 buy, 8 build, 4 manual, 1 not_decided (22 in all? 9+8+4+1 = 22 yes); after = 14 open_source, 4 build, 5 manual... see recount: open_source 13, build 4, manual 5.

## Questions for The Board

None.

## Cross-team points

- The open-source work-planning, records and workflow platform is one shared platform across the Team Management designs. It should be chosen once by Component sourcing (`tech-architecture-standards`) and, for team-risk-reporting, aligned with the risk register that `mgmt-risk-compliance` uses.
- Hiring and TMLU records hold personal data; needs the Business Support data and privacy policies (`bss-data-management-security`) applied to the platform.

## Proposals

- One shared open-source records and workflow platform for all Team Management capabilities (labelled proposal; no product named).

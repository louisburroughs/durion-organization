# Notes: Team Management (bss:domain/team-management), recheck of 14 December 2026

Class: supporting. All 25 capabilities are in-house. Before: 9 buy, 9 build, 7 manual. After: 11 open_source, 7 build, 7 manual, 0 buy.

| capability | was | now | reason |
| --- | --- | --- | --- |
| budget-to-actuals-tracking | buy | open_source | Deterministic comparison; open-source reporting platform fed from the accounting export, no subscription. |
| consensus-decision-making | manual | manual | Human-only. |
| cross-team-improvement-sharing | manual | manual | Human-only, low volume. |
| escalation-to-management-team | build | build | Small, rare hand-over record in the team register. |
| hiring-under-corporate-procedures | buy | open_source | Open-source applicant tracking or workflow platform; applicant data stays with Durion. |
| member-departure-handover | build | build | Small team-specific checklist on the team register. |
| member-selection | manual | manual | Human-only. |
| new-member-onboarding | build | open_source | Checklist and reminder flow; open-source workflow platform shared with other onboarding. |
| operating-budget-management | buy | open_source | Small team budget; full planning SaaS not justified. |
| profit-share-allocation | manual | manual | Human-only. |
| progress-tracking | buy | open_source | Plain work-item status on the shared open-source work-planning platform. |
| resignation-receipt | manual | manual | Human-only, rare. |
| responsibility-allocation | build | manual | Human-only; the record is held by TMLU record keeping. |
| responsibility-cover-planning | build | build | Distinctive (own commitments); small; human approves. |
| staffing-needs-identification | build | build | Distinctive and small. |
| team-capacity-planning | build | open_source | Capacity views are standard in open-source planning platforms. |
| team-decision-log | build | build | Simple append-only record; cheaper to build. |
| team-process-improvement | buy | open_source | Ordinary work items on the same platform. |
| team-risk-reporting | buy | open_source | A register or tracker is enough; no enterprise risk SaaS. |
| team-work-planning | buy | open_source | Generic work; open-source platform plus Durion's commitment rules. |
| tmlu-negotiation | manual | manual | Human-only. |
| tmlu-record-keeping | buy | open_source | Sensitive records stay in Durion's hands; open-source record store with access control. |
| tmlu-review | manual | build | Mode is AI-assisted, so light reminders and comparison help; small to build. |
| vacancy-definition | buy | open_source | Same applicant-tracking platform as hiring readiness. |
| work-to-commitment-matching | build | build | Distinctive to self-managing teams; built on the planning platform. |

## Questions for The Board

None.

## Cross-team points

- The open-source work-planning platform (team work planning, progress tracking, capacity planning, process improvement) and the applicant-tracking or workflow platform (hiring readiness, vacancy definition, onboarding) are meant as one shared platform each. Needs agreement from `bss-people-enablement` and `mgmt-human-resources` for the applicant-tracking one, so Durion does not run several. Employment-law judgement in hiring stays with `mgmt-human-resources` and Legal.
- Budget-to-actuals and operating budget read the accounting export: depends on `mgmt-finance-investor-relations`.
- Team risk reporting feeds the Management Team's risk process: depends on `mgmt-risk-compliance`.

## Proposals

- Proposal: the "team register Durion builds" (decision log, escalation, departure handover, cover planning, staffing needs, TMLU review, commitment matching) could be one small application on an open-source store, so these builds share one base. Builds on the current five-application grouping; adopting it needs a Technical Team decision.

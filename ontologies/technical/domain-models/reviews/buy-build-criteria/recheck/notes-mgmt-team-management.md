# Recheck notes: Team Management (mgmt:domain/team-management), class supporting (14 December 2026)

Before: 7 buy, 10 build, 6 manual, 2 not_decided. After: 11 open_source, 7 build, 7 manual.

| capability | was | now | reason |
| --- | --- | --- | --- |
| budget-spend-tracking | buy | open_source | Supporting, deterministic; open-source budgeting platform plus own rules; no new subscription. |
| code-of-conduct-application | manual | manual | Human-only judgement. |
| commitment-matching | build | build | Distinctive to TMLU model; small. |
| corporate-capital-spending-planning | buy | open_source | Same budgeting platform as the team budget; holds core financial plans, so no full SaaS. |
| cross-team-improvement-sharing | buy | open_source | Publishing and discussion; open-source wiki-type platform. |
| decision-conflict-handling | manual | manual | Human-only. |
| key-person-dependency-management | build | build | Small analysis over the register's own data. |
| member-departure-handover | build | build | Small piece tied to the register; employment-law steps stay elsewhere. |
| member-resignation-intake | manual | manual | Human-only, rare. |
| member-selection | not_decided | manual | Human-only judgement; record sits in the slot's hiring and decision records. |
| member-tmlu-agreement | manual | manual | Consensus conversation; result stored by record keeping. Mode is ai-assisted, but the agreement itself is people's; see Questions. |
| member-tmlu-record-keeping | build | open_source | Personal-data records; open-source records platform Durion runs, TMLU rules added. |
| new-member-onboarding | build | open_source | Checklist workflow; open-source workflow platform. |
| own-deadlock-handling | manual | manual | Human-only. |
| profit-share-allocation | manual | manual | Human-only, rare. |
| progress-tracking | buy | open_source | Standard work-planning function; open-source platform. |
| responsibility-allocation | build | build | Distinctive core of the register. |
| responsibility-coverage-review | build | build | Distinctive, small, over own data. |
| responsibility-deputy-cover | build | build | Small rule over own data. |
| team-decision-recording | build | open_source | Dated records are what a records platform does; Durion adds format. |
| team-hiring-within-procedures | buy | open_source | Applicant data stays in Durion's hands; open-source applicant-tracking or workflow platform; employment-law judgement stays with outside experts. |
| team-process-improvement | buy | open_source | Same work-planning platform. |
| team-risk-reporting | not_decided | open_source | Use the one risk register platform of Enterprise risk. |
| team-spending-decisions | build | build | Small rule layer over the budget platform's published interfaces. |
| team-work-planning | buy | open_source | Generic plumbing; open-source planning platform. |

## Questions for The Board

None. Member TMLU agreement (ai-assisted, kept `manual`) is a judgement call under F5's reading; if The Board wants ai-assisted capabilities never to be `manual`, it would become `build`. Recommendation: keep `manual`.

## Cross-team points

- **One work-planning platform** serves progress tracking, team work planning, team process improvement and cross-team improvement sharing (one application, one platform, not four). Same likely platform class as the Product Team's planning; needs agreement from `pt-management`.
- **One budgeting platform** serves budget spend tracking, corporate capital spending planning and (through its interfaces) team spending decisions; `mgmt-finance-investor-relations` and `bss-team-management` / `tech-team-management` have similar team budget tools, so the choice should be shared. Needs agreement from `mgmt-finance-investor-relations`.
- **Team risk reporting** depends on the risk register platform chosen by `mgmt-risk-compliance` (and the Product Team's pt-038).
- **Member TMLU record keeping** was `build` here and is modelled on the other teams' TMLU record store; the other teams' agents may keep `build`. The two should be one choice (`bss-coaching-advice`, `bss-team-management`, `tech-team-management`).
- **Team hiring within procedures** and **new member onboarding** should use the same applicant-tracking and workflow platforms as `mgmt-human-resources`.

## Proposals

None beyond the realization values themselves (each a proposal until The Board confirms).

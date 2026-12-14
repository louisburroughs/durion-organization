# Recheck notes: Product Team, Management (supporting)

14 December 2026. 26 tool designs. Before: 11 buy, 8 build, 7 manual. After: 10 open_source, 8 build, 8 manual, 0 buy.

| capability | was | now | reason |
| --- | --- | --- | --- |
| commitment-and-capacity-matching | build | open_source | Open-source work-planning platform exists; matching built on top. |
| conflict-of-interest-handling | build | build | Small record on the team register; no legal judgement. |
| consensus-decision-making | manual | manual | Human-only. |
| cross-team-improvement-sharing | buy | open_source | Supporting; avoid a new subscription. |
| deadlock-escalation | build | build | Small record on the team register. |
| emergency-referral-and-response | buy | open_source | Open-source alerting and incident platform; no full SaaS needed. |
| facilitation-and-mediation-requests | buy | manual | Human-only; uses Business Support's own request desk; no coaching content recorded. |
| long-absence-cover | build | build | Small record on the team register. |
| mandatory-change-planning | buy | open_source | Same work-planning platform. |
| member-departure-handling | build | build | Small team record; employment stays with Management. |
| member-exchange | manual | manual | Human-only, rare. |
| member-removal-from-team | manual | manual | Human-only, rare. |
| member-selection-and-hiring | buy | open_source | Open-source applicant tracking; personal data stays in Durion's hands. |
| new-member-onboarding | build | build | Small checklist and record on the team register. |
| progress-tracking | buy | open_source | Same work-planning platform. |
| responsibility-allocation | build | build | Small record; distinctive to Durion. |
| team-decision-record | build | build | Distinctive to consensus decision-making; team's own data. |
| team-process-improvement | buy | open_source | Same work-planning platform. |
| team-rebuild-cooperation | manual | manual | Human-only, rare. |
| team-risk-reporting | buy | build | Team must own its draft apart from Enterprise risk's register; small piece; the earlier conditions are kept in the note. |
| technical-team-member-selection | manual | manual | Rare, judgement-led; mode is ai-assisted, so a record tool could help later. |
| tmlu-negotiation | manual | manual | Human-only. |
| tmlu-record-keeping | buy | open_source | Personal records the team owns; open-source store Durion runs. |
| tmlu-review | manual | manual | Periodic conversation; record updated afterwards. |
| trade-off-reporting | buy | open_source | Same work-planning platform. |
| work-planning | buy | open_source | Same work-planning platform. |

## Questions for The Board

None.

## Cross-team points

- **team-risk-reporting** was a `buy` as use of Enterprise risk's single risk register application (`mgmt-risk-compliance`). I moved it to `build` so the team owns its draft. If Enterprise risk's choice differs, the hand-over of the agreed report is the only link. Needs agreement from `mgmt-risk-compliance`.
- **Work-planning platform** (ten capabilities): one shared open-source platform for the team's work planning. The Technical Team (Component sourcing, `tech-architecture-standards`) should confirm the platform kind.
- **member-selection-and-hiring**: applicant records are personal data; `bss-data-management-security` should confirm the privacy flags. The Business Support recruiting side may also use applicant tracking.
- **facilitation-and-mediation-requests**: relies on Business Support's own request desk (`bss-coaching-advice`).

## Proposals

- Treat the ten `open_source` Management capabilities as one application, "team work planning and records", so the build-or-buy record is made once per component, not once per capability.

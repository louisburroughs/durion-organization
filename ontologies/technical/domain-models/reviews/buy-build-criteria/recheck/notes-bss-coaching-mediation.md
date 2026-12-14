# Recheck notes: Coaching & Advice (bss:domain/coaching-mediation), class supporting (14 December 2026)

| capability | was | now | reason |
| --- | --- | --- | --- |
| anonymised-pattern-sharing | manual | manual | Confidential material; only a person can judge identifiability; no component needed. |
| complaint-route-signposting | manual | open_source | Deterministic lookup of published routes (F5: manual does not fit deterministic); open-source publishing platform Durion runs. |
| consensus-facilitation | manual | manual | Human facilitation; request receipt rides on existing service request intake. |
| disagreement-mediation | manual | manual | Human-only, confidential. |
| escalation-process-history | buy | open_source | Only records that a step took place; open-source case tracker plus Durion's thin query; avoids a subscription and sensitive process records in a vendor's hands. |
| escalation-readiness-guidance | buy | open_source | Compares an account with a fixed list of steps; open-source platform plus Durion's logic; hosted model only with an approved data-handling entry. |
| external-coach-engagement | provider_handover | provider_handover | Outside coaching expertise; graph provider is third-party. |
| individual-management-coaching | manual | manual | Person's work; nothing said is stored. |
| kaizen-and-gemba-walk-organization | buy | open_source | Plain scheduling and invitations; open-source calendar or work-planning platform, possibly shared with the team work planning application. |
| mediation-suitability-screening | manual | manual | Human-only judgement; whether any record is kept is open. |
| quarterly-tmlu-review-facilitation | manual | manual | Person's work; teams keep their own TMLUs. |
| team-coaching | manual | manual | Person's work; nothing said is stored. |
| tmlu-commitment-negotiation-support | manual | manual | Person's work; Business Support holds no TMLUs. |
| tmlu-needs-identification | manual | manual | Facilitator's work; nothing stored. |
| tmlu-procedure-guidance | buy | open_source | Explains Governance's published procedures; open-source publishing platform plus own flow with facilitator approval; employment-law questions go to Legal. |
| unresolved-issue-handover | manual | manual | Human-only fixed message. |

Counts: before: manual 11, buy 4, provider_handover 1. After: manual 10, open_source 5, provider_handover 1.

## Questions for The Board

None.

## Cross-team points

- The service request desk several of these rely on is Service Management's service request intake (`bss-service-management`); the manual choices assume it records receipt of a request.
- kaizen-and-gemba-walk-organization may share a platform with the team work planning application; needs agreement from the Technical Team and `bss-service-management`.
- escalation-process-history and escalation-readiness-guidance may share one open-source case or form platform; needs agreement from `bss-team-management` (it escalates to the Management Team).
- tmlu-procedure-guidance: procedures come from `mgmt-strategy-governance`; any employment-law content goes through `bss-legal`.

## Proposals

- Proposal: the three open-source choices in Consensus facilitation & escalation support could run on one shared open-source case platform. Builds on this review; adopting it needs agreement from the Technical Team's Component sourcing.

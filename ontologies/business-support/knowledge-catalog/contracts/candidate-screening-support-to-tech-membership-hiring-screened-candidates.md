---
id: bss:catalog/contract/candidate-screening-support-to-tech-membership-hiring-screened-candidates
status: accepted
steward: bss:role/candidate-screener
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/candidate-screening-support
  to: tech:subdomain/membership-hiring
  carries: a screening request from the Technical Team's Membership & hiring; the screened candidates back
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md]
graph_nodes: [bss:subdomain/candidate-screening-support, tech:subdomain/membership-hiring]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md, bss:catalog/capability/preliminary-candidate-screening, bss:catalog/contract/preliminary-candidate-screening, bss:catalog/policy/screening-is-advisory, bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates, mgmt:catalog/contract/common-member-selection, ontologies/business-support/domain-models/decisions-steward-survey.md (bss3-028), ontologies/management/domain-models/reviews/open-register-4/register-business-support.md (bss4-014), ontologies/management/domain-models/reviews/open-register-4/ROUND-2-OUTCOME.md (C11), ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-044), ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (R-04)]
---

# Candidate screening support to Membership & hiring (Technical Team), screened candidates: cross-domain contract

Promises the Technical Team, when it asks for it, a preliminary screening of the candidates for its own open vacancy, handed back for the team to decide. It is the same service a Product Team gets, on the Technical Team's own row (third open register, bss3-028). Written in the fourth open register (bss4-014).

## Context-map link realized

- Business Support context map, Technical Team: "Candidate screening support | A screening request from the Technical Team's Membership & hiring; the screened candidates back (open register 3, bss3-028) | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Technical context map, Business Support Team: "Membership & hiring | A screening request, to Candidate screening support; the screened candidates back (open register 3, bss3-028) | Two-way" (`ontologies/technical/domain-models/context-map.md`).

The two maps agree.

## Owner

Candidate screening support (Business Support Team, People Enablement) owns the meaning of "screened candidates". Membership & hiring (Technical Team) is its customer and owns its request and its selection. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Screened candidates, with the reasons each passed | The result of filtering the candidates for the team's own vacancy. Event `bss:event/preliminary-candidate-screening/screened-candidates`, emitted by `approve-screening-result` (one `events` entry per contract, as bss4-044 A) | yes; held in Candidate screening support, and by the team once handed back | When the filtering is done and approved, after a request |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Screening request | That the team has an open vacancy and asks for screening; no candidate data | no | To start; no request, no screening. The Technical Team's own event, from its own selection capability (bss3-028): `tech:event/member-selection/candidate-screening-requested` (fifth open register, tech5-044 A; emitted by `tech-team-management`'s `member-selection.yaml`). Sent by `tech:role/membership-coordinator` after the team's consensus to ask (The Board, R-04, 11 December 2026) |
| Screening criteria for the role | What candidates are filtered against | no | Before screening starts, agreed with the team and checked against the published hiring practices and US federal equal-employment rules (Team Management 2) |
| *Proposed.* End of the hiring | That the hiring for the vacancy has ended, so non-hire records fall under the retention schedule | no | The Technical Team's end event is not named (open question 2) |

## Permitted interactions

This is a **service the team requests**. Business Support approves nothing about the request, and screening is never a condition of the selection (`bss:catalog/policy/screening-is-advisory`; `mgmt:catalog/contract/common-member-selection`, precondition 3 and guarantee 2).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Membership & hiring (Technical Team) | Ask for screening, or not; use the result as it sees fit; make the hiring decision by consensus | Hand the hiring decision to Business Support |
| Candidate screening support | Filter candidates and hand the result back | Select or reject a candidate on the team's behalf; make screening a condition of hiring; carry out a background check or a reference check |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Screened candidates | Business Support | |
| Preliminary screening | Business Support | It never includes a background check |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The team has no open vacancy | `bss.not-ready.role-not-open` | Opens the vacancy, then asks again |
| The request asks Business Support to select or reject | `bss.declined.selection-stays-with-team` | Decides itself, by consensus |
| The request asks for a background check | `bss.declined.background-check-not-in-screening` | Nothing: it sits in Human Resources after selection |
| The request asks for a reference check | `bss.declined.reference-check-not-in-screening` | Makes any reference check itself, as part of its selection |
| *Proposed.* No criteria are agreed | `bss.undecided.screening-criteria` | Raises the open question |

## Links

- Capability contract: [`preliminary-candidate-screening.md`](preliminary-candidate-screening.md). Technical side: `ontologies/technical/tools/operations/member-selection.yaml`, written by `tech-team-management` (tech5-044 A).
- The Product Team's version: [`candidate-screening-support-to-membership-hiring-screened-candidates.md`](candidate-screening-support-to-membership-hiring-screened-candidates.md).
- Rule: [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md).

## Open questions

1. *Settled 11 December 2026 (fifth open register, tech5-044 A, bss5-026):* the Technical Team's request event is `tech:event/member-selection/candidate-screening-requested`; `preliminary-candidate-screening.yaml` consumes it.
2. Which Technical Team event tells Candidate screening support that its hiring has ended is not named.
3. *Decided 11 December 2026 (The Board, R-04):* `tech:role/membership-coordinator` is accountable for the request and calls it, after the team's consensus to ask; `tech:role/talent-pathway-steward` contributes input on mentor and capability needs.

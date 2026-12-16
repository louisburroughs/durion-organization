---
id: bss:catalog/contract/candidate-screening-support-to-bss-membership-hiring-screened-candidates
status: accepted
steward: bss:role/candidate-screener
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/candidate-screening-support
  to: bss:subdomain/membership-hiring
  carries: a screening request from the team itself; the screened shortlist back, only on request
  maps: [ontologies/business-support/domain-models/context-map.md]
graph_nodes: [bss:subdomain/candidate-screening-support, bss:subdomain/membership-hiring]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/preliminary-candidate-screening, bss:catalog/contract/preliminary-candidate-screening, bss:catalog/policy/screening-is-advisory, bss:catalog/contract/member-selection, bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates, ontologies/business-support/domain-models/decisions-steward-survey.md (bss3-028), ontologies/management/domain-models/reviews/open-register-4/register-business-support.md (bss4-014)]
---

# Candidate screening support to Membership & hiring (Business Support Team), screened candidates: cross-domain contract

Promises the Business Support Team, when it hires for itself and asks for it, a preliminary screening of the candidates for its own open vacancy, handed back for the team to decide. It is the same service a Product Team gets (`candidate-screening-support-to-membership-hiring-screened-candidates`), on the Business Support Team's own rows (third open register, bss3-028). Written in the fourth open register (bss4-014).

## Context-map link realized

- Business Support context map, links between domains: "Membership & hiring | Candidate screening support | a screening request from the team itself" and "Candidate screening support | Membership & hiring | applicants and the applicant record from the first application; the screened shortlist only on request" (`ontologies/business-support/domain-models/context-map.md`).

Both subdomains are in the Business Support Team, so the link appears in one map only.

## Owner

Candidate screening support (People Enablement) owns the meaning of "screened candidates". Membership & hiring (Team Management) is its customer and owns its request and its selection. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Screened candidates, with the reasons each passed | The result of filtering the candidates for the team's own vacancy. Event `bss:event/preliminary-candidate-screening/screened-candidates`, emitted by `approve-screening-result` (the same event as for a Product Team; one `events` entry per contract, as bss4-044 A) | yes; held in Candidate screening support, and by the team once handed back | When the filtering is done and approved, after a request |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Screening request | That the team has an open vacancy and asks for screening; no candidate data | no | To start; no request, no screening. The team's own event `bss:event/member-selection/screening-requested`, from `bss:operation/member-selection/request-screening` (event id named in the fourth open register, bss4-014; emitted by `bss-team-management`'s `member-selection.yaml`) |
| Screening criteria for the role | What candidates are filtered against | no | Before screening starts, agreed with the team and checked against the published hiring practices and US federal equal-employment rules (Team Management 2) |
| End of the hiring | That the hiring for the vacancy has ended, so non-hire records fall under the retention schedule | no | *Proposed:* As for a Product Team (bss3-027); the Business Support Team's end event is not named (open question 2) |

## Permitted interactions

This is a **service the team requests**. Business Support approves nothing about the request, and screening is never a condition of the selection (`bss:catalog/policy/screening-is-advisory`; bss3-028).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Membership & hiring (Business Support Team) | Ask for screening, or not; use the result as it sees fit; make the hiring decision by consensus; a member who screened takes part as an ordinary member (Team Management 3) | Hand the hiring decision to Candidate screening support |
| Candidate screening support | Filter candidates and hand the result back | Select or reject a candidate on the team's behalf; make screening a condition of hiring; carry out a background check or a reference check |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Screened candidates | Business Support | |
| Preliminary screening | Business Support | It never includes a background check |
| Selection (of a member) | Business Support | The team's consensus choice |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The team has no open vacancy | `bss.not-ready.role-not-open` | Opens the vacancy, then asks again |
| The request asks Candidate screening support to select or reject | `bss.declined.selection-stays-with-team` | Decides itself, by consensus |
| The request asks for a background check | `bss.declined.background-check-not-in-screening` | Nothing: it sits in Human Resources after selection |
| The request asks for a reference check | `bss.declined.reference-check-not-in-screening` | Makes any reference check itself, as part of its selection |
| *Proposed.* No criteria are agreed | `bss.undecided.screening-criteria` | Raises the open question |

## Links

- Capability contracts: [`preliminary-candidate-screening.md`](preliminary-candidate-screening.md); [`member-selection.md`](member-selection.md) (the team's side).
- The Product Team's version: [`candidate-screening-support-to-membership-hiring-screened-candidates.md`](candidate-screening-support-to-membership-hiring-screened-candidates.md).
- Rule: [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md).

## Open questions

1. The event id `bss:event/member-selection/screening-requested` mirrors the Product Team's and the Management Team's (mgmt4-043). *Settled:* `bss-team-management` has added the `emits` entry to `member-selection.yaml` and agrees the id.
2. Which Business Support event tells Candidate screening support that the team's hiring has ended is not named; until it is, non-hire record disposal for the team's own hiring has no start event.
3. Who tells candidates not selected the outcome stays open (`member-selection` contract open question 6).

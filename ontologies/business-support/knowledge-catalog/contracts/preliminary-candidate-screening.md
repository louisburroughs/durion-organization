---
id: bss:catalog/contract/preliminary-candidate-screening
status: accepted
steward: bss:role/candidate-screener
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/preliminary-candidate-screening
graph_nodes: [bss:capability/preliminary-candidate-screening]
sources: [bss:catalog/capability/preliminary-candidate-screening, bss:catalog/specification/preliminary-candidate-screening, bss:catalog/policy/screening-is-advisory, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 1 and 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 2), ontologies/product-team/domain-models/decisions-steward-survey.md (Management 3 and 4), ontologies/business-support/domain-models/decisions-steward-survey.md (bss3-028)]
---

# Preliminary candidate screening: capability contract

Promises a team that asks for it a filtering of the candidates for its open role, handed back as a screened shortlist with the reasons each candidate passed, for the team to decide. It sits in Candidate screening support. The hiring decision is the team's.

The hand-over of the screened shortlist is part of this contract: it was a separate candidate capability and was folded in by the steward's decision of 4 December 2026.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Screening request | That a team with an open role asks for screening; for a Product Team, its own event `pt:event/member-selection-and-hiring/screening-requested` (second confirmation cycle, Q-112) | The requesting team's Membership & hiring (Product, Business Support, Technical or Management Team; bss3-028), straight to Candidate screening support; not through Service request intake (People Enablement 1). The other teams' events: `bss:event/member-selection/screening-requested` (bss4-014), `tech:event/member-selection/candidate-screening-requested` (tech5-044 A), `mgmt:event/member-selection/screening-requested` (mgmt4-043) | no | always |
| Applications | What candidates submit for the role | Candidates (external party, through an anti-corruption layer) | yes; held in Candidate screening support | when candidates apply directly |
| Candidate shortlist | The candidates a recruiting partner the team engaged puts forward | Recruiting partners & agencies (external party, through an anti-corruption layer) | yes; held in Candidate screening support | when the team uses a partner |
| Screening guides | The practices screening follows | People-practice training & materials | no | always |
| Screening criteria | What candidates are filtered against | Candidate screening support (`bss:capability/screening-criteria-definition`), agreed with the team and checked (Team Management 2) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Screened candidates | The result of the filtering, covering direct and partner-sourced candidates | The requesting team's Membership & hiring | yes; held in Candidate screening support, and by the team once handed back |
| Reasons each candidate passed | Why each screened candidate passed the filter, against the screening criteria. Open: what they must contain | The requesting team's Membership & hiring | yes; held as above |
| Records of the candidates screened | Applicant records created by the screening | Stay in Candidate screening support, for `bss:capability/non-hire-record-disposal` | yes; held in Candidate screening support |
| Record of the handover | That the shortlist was handed over, as a screening outcome | Stays in Candidate screening support, for `bss:capability/applicant-record-keeping` | yes; held in Candidate screening support |
| Screening delivered | That a screening was delivered to the requesting team, for usage recording after delivery; no candidate data | Service usage & demand reporting (`bss:capability/service-usage-recording`; People Enablement 1) | no |

## Preconditions

1. The team has an open role (scenario "A team asks for screening and gets the result back"); the vacancy is opened at stage 3 of `pt:journey/member-hiring`.
2. The team has asked for screening. No request, no screening (policy, point 1; scenario "No request, no screening").

## Guarantees

1. The result is handed back to the requesting team (scenario "A team asks for screening and gets the result back").
2. Candidates from a recruiting partner the team engaged are filtered for the same role and covered by the result (scenario "Candidates put forward by a recruiting partner are screened with the rest").
3. Business Support neither selects a candidate nor rejects one on the team's behalf; the selection is the team's (scenario "Screening does not decide who is hired").
4. It is never a gate: a team needs no screening result to decide (scenario "No request, no screening").
5. No background check is carried out as part of screening (scenario "Screening does not include a background check"; decision of 4 December 2026).
6. The requesting team holds the screened candidates and, for each, the reasons it passed the filter (scenario "The requesting team receives the screened candidates with reasons").
7. No reason rests on a background check and no result of one is handed over (scenario "The handover carries nothing from a background check"; decision of 4 December 2026).
8. The request is taken straight into Candidate screening support, and the service desk holds no candidate data: after delivery, the screening passes to Service usage recording as usage only (scenarios "A screening request comes straight to Candidate screening support" and "The delivered screening is recorded as usage without candidate data"; People Enablement 1).
9. Candidate screening support holds the applicant records the screening creates and carries out Records management & retention's rules on them (scenario "Candidate screening support keeps the records the screening creates"; People Enablement 2).
10. No reference check is carried out as part of screening and no result of one is handed over; any reference check is part of the team's selection in Membership & hiring (scenario "Screening does not include a reference check"; Product Team steward survey Management 4).
11. No candidate is filtered against criteria that have not been checked against the published hiring practices and US federal equal-employment rules (scenario "Screening starts only against checked criteria"; Team Management 2; the check sits in `bss:capability/screening-criteria-definition`).
12. The shortlist carries no applicant record onward: the selected person's record goes from Candidate screening support to Human Resources only on the team's hand-over notice, under `bss:capability/applicant-record-keeping` (Management 3).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has no open role | `bss.not-ready.role-not-open` | No screening starts | Opens the vacancy within corporate hiring procedures, then asks again |
| The team has not asked for screening | `bss.not-ready.screening-not-requested` | No screening starts and nothing is handed over | Asks for screening if it wants it; it needs none to decide |
| The request asks Business Support to select or reject a candidate | `bss.declined.selection-stays-with-team` | The result is still handed back as a filter only | Makes the decision itself, by consensus |
| The request asks for a background check, or for the result of one with the shortlist | `bss.declined.background-check-not-in-screening` | No background check is made and none is handed over; screening goes on without it | Nothing: it sits in Human Resources after selection |
| The request asks for a reference check, or for the result of one with the shortlist | `bss.declined.reference-check-not-in-screening` | No reference check is made and none is handed over; screening goes on without it | Makes any reference check itself, as part of its selection (Management 4) |
| *Proposed.* No criteria are agreed for the role | `bss.undecided.screening-criteria` | Open | Raises the open question |
| *Proposed.* No candidate passed the filter | `bss.undecided.no-candidate-passed-filter` | Open: no source says what is handed over | Raises the open question; the team's decision is unaffected |
| *Proposed.* The team asks about candidates who did not pass | `bss.undecided.candidates-not-passed` | Open | Raises the open question (policy, open question 3) |
| *Proposed.* The team challenges a result or its reasons | `bss.undecided.screening-result-challenge` | The result does not bind the team in any case | Decides as it sees fit; raises the open question |

## Rules enforced

- `bss:catalog/policy/screening-is-advisory`: precondition 2, guarantees 1, 3 and 4.
- `pt:catalog/policy/team-selects-its-own-members` and `pt:catalog/invariant/consensus-not-voting`: guarantee 3 (the Product Team's rules, cited; the Business Support domain map mirrors the Product Team's self-management in its Team Management domain).
- `mgmt:catalog/policy/hiring-within-corporate-procedures`: precondition 1 (the Management Team's rule, cited).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/preliminary-candidate-screening` | precedes | `pt:capability/member-selection-and-hiring` | Stage 5 before stage 6; selection starts "with or without" screening, so it is not required |
| `bss:capability/preliminary-candidate-screening` | parallel_with | `bss:capability/recruiting-partner-search` | Both at stage 4; screening can run on direct applications alone |
| `mgmt:capability/hiring-procedures` | precedes | `bss:capability/preliminary-candidate-screening` | The vacancy is opened at stage 3 |
| `bss:capability/preliminary-candidate-screening` | precedes | `bss:capability/member-selection` | In `bss:journey/member-hiring`, stage 5 before stage 6. Not `requires`: the team needs no shortlist to select (guarantee 4) |
| `bss:capability/applicant-record-keeping` | parallel_with | `bss:capability/preliminary-candidate-screening` | Screening steps, the handover among them, are recorded as they happen (graph mode reason of applicant record keeping; same row in its contract) |
| `bss:capability/preliminary-candidate-screening` | triggers | `bss:capability/service-usage-recording` | A screening request is recorded as usage after delivery; the service desk holds no candidate data (People Enablement 1, decided 7 December 2026) |

## Links

- Capability entry: [`../capabilities/preliminary-candidate-screening.md`](../capabilities/preliminary-candidate-screening.md)
- Specification: [`../specifications/preliminary-candidate-screening.feature`](../specifications/preliminary-candidate-screening.feature)
- Rules: [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md); [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md); [`../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); [`../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md)
- Decisions: Business Support domain map, Decisions from review, "Is a background check part of Business Support's preliminary candidate screening?" (4 December 2026).
- Cross-domain contracts it relies on: for a Product Team, [`candidate-screening-support-to-membership-hiring-screened-candidates.md`](candidate-screening-support-to-membership-hiring-screened-candidates.md); for the Business Support, Technical and Management Teams' own hiring, [`candidate-screening-support-to-bss-membership-hiring-screened-candidates.md`](candidate-screening-support-to-bss-membership-hiring-screened-candidates.md), [`candidate-screening-support-to-tech-membership-hiring-screened-candidates.md`](candidate-screening-support-to-tech-membership-hiring-screened-candidates.md) and [`candidate-screening-support-to-mgmt-membership-hiring-screened-candidates.md`](candidate-screening-support-to-mgmt-membership-hiring-screened-candidates.md) (fourth open register, bss4-014). See open question 8.

## Open questions

1. *Decided 7 December 2026 (Product Team steward survey Management 4):* a reference check is not part of screening (guarantee 10).
2. *Settled:* the criteria come from `bss:capability/screening-criteria-definition`, agreed with the team and checked before screening starts (guarantee 11; Team Management 2; entry, open question 2).
3. Whether human review of each result is required by law: US federal law and the states involved, which are not listed; Canada after (entry, open question 1).
4. Privacy requirements for candidate data are not written (Privacy & data protection). *Decided 7 December 2026 (People Enablement 2):* Candidate screening support holds applicant records during screening and carries out Records management & retention's rules on them; the Management domain map, open question 8, second point, still asks how that fits Human Resources' rule on personal data.
5. Whether the team may consider a candidate the filter did not pass, and what it is told about such candidates (policy, open question 3; entry, open question 7).
6. What the reasons must contain, and whether they are part of the applicant record (entry, open question 8).
7. A screening where no candidate passed: what is handed over (entry, open question 9).
8. *Settled in part 10 December 2026 (third open register, bss3-028):* the Business Support, Technical and Management Teams ask for screening as a Product Team does (Q-112), from their own selection capability with their own `request-screening` event, on new rows from each team's Membership & hiring to Candidate screening support; Business Support approves nothing about the request. *Settled in part 11 December 2026 (fourth open register, bss4-014 and mgmt4-043):* the rows are drawn and their cross-domain contracts written; this capability consumes the Business Support Team's `bss:event/member-selection/screening-requested` (id named in bss4-014) and the Management Team's `mgmt:event/member-selection/screening-requested` (mgmt4-043). *Settled 11 December 2026 (fifth open register, tech5-044 A, bss5-026; The Board, R-04):* the Technical Team's event is `tech:event/member-selection/candidate-screening-requested`, consumed here, sent by `tech:role/membership-coordinator`.

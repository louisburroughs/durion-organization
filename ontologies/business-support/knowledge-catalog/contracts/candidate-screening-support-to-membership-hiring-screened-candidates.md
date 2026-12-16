---
id: bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates
status: accepted
steward: bss:role/candidate-screener
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/candidate-screening-support
  to: pt:subdomain/membership-hiring
  carries: screened candidates
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/candidate-screening-support, pt:subdomain/membership-hiring]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/preliminary-candidate-screening, bss:catalog/specification/preliminary-candidate-screening, bss:catalog/policy/screening-is-advisory, pt:catalog/capability/member-selection-and-hiring, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 1), ontologies/product-team/domain-models/decisions-steward-survey.md (Management 3 and 4), ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 2)]
---

# Candidate screening support to Membership & hiring, screened candidates: cross-domain contract

Promises a Product Team that asks for it a preliminary screening of the candidates for its open role, handed back for the team to decide.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Candidate screening support | screened candidates; the team's request for screening and notice that its hiring has ended | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Membership & hiring | screened candidates; the team's request for screening and notice that its hiring has ended | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word it the same. Both maps name the request and the end-of-hiring notice in, the screened candidates back. The request comes straight to Candidate screening support, not through Service request intake, and the service desk holds no candidate data (decided 7 December 2026, steward survey People Enablement 1).

## Owner

Candidate screening support (Business Support Team, People Enablement) owns the meaning of "screened candidates". Membership & hiring (Product Team) is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Screened candidates | The result of filtering the candidates for the team's role, direct and partner-sourced | yes; held in Candidate screening support, and by the team once handed back | When the filtering is done, after a request |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Screening request | That the team has an open role and asks for screening | no | To start; no request, no screening. The team's own event `pt:event/member-selection-and-hiring/screening-requested`, from `request-screening` (second confirmation cycle, Q-112) |
| Screening criteria for the role | What candidates are filtered against | no | Before screening starts, agreed with the team and checked against the published hiring practices and US federal equal-employment rules (Team Management 2); how they travel is open (capability entry, open question 2) |
| End of the hiring | That the hiring for a vacancy has finally ended, so non-hire records fall under the retention schedule; the vacancy only, no personal data about the candidates | no | When the selected person has been taken on (on Human Resources' hand-back of the employee, after eligibility is verified; not at an approval at intake), nobody is selected and the vacancy is given up, or the vacancy is withdrawn; never at the hand-over of the selected hire. The team's event `pt:event/member-selection-and-hiring/hiring-ended`, from `record-hiring-ended` (second confirmation cycle, Q-113 and C-06). A hiring given up with nobody selected ends with the same event, reason "given up with nobody selected", once the team's consensus to end it is recorded (bss3-027) |
| Notice of the hand-over | That the team has handed its selected person over; it carries no applicant record and triggers the transfer of the selected person's record from Candidate screening support to Human Resources | no | When the team hands over (decided 7 December 2026, Product Team steward survey Management 3) |

## Permitted interactions

This is a **service the team requests**. It is never a routine approval gate (context-map design rules; `bss:catalog/policy/screening-is-advisory`, point 3).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Membership & hiring (Product Team) | Ask for screening, or not; use the result as it sees fit; make any reference check as part of its own selection (Management 4); make the hiring decision by consensus | Hand the hiring decision to Business Support |
| Candidate screening support | Filter candidates and hand the result back; on the team's hand-over notice, transfer the selected person's applicant record directly to Human Resources (Management 3) | Select a candidate or reject one on the team's behalf; make screening a condition of hiring; carry out a background check (decision of 4 December 2026) or a reference check (Management 4) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Screened candidates | Business Support | |
| Preliminary screening | Business Support | "It never includes a background check." |
| Candidate (person) | Product Team | Not a *candidate* capability or role |
| Selection (of a member) | Product Team | The team's consensus choice; distinct from employment |
| Candidate shortlist | Business Support | From a recruiting partner the team engaged |
| *Proposed.* Non-hire record | Business Support | The Product Team journey says "unsuccessful candidates"; one term is still to be chosen |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The team has no open role | `bss.not-ready.role-not-open` | Opens the vacancy within corporate hiring procedures, then asks again |
| The request asks Business Support to select or reject | `bss.declined.selection-stays-with-team` | Decides itself, by consensus |
| The request asks for a background check | `bss.declined.background-check-not-in-screening` | Nothing: it sits in Human Resources after selection |
| The request asks for a reference check | `bss.declined.reference-check-not-in-screening` | Makes any reference check itself, as part of its selection (Management 4) |
| *Proposed.* No criteria are agreed | `bss.undecided.screening-criteria` | Raises the open question |
| *Proposed.* The team challenges a result | `bss.undecided.screening-result-challenge` | Decides as it sees fit; raises the open question |

## Links

- Capability contracts on each side: [`preliminary-candidate-screening.md`](preliminary-candidate-screening.md); [`non-hire-record-disposal.md`](non-hire-record-disposal.md); Product Team side: the contract for `pt:capability/member-selection-and-hiring`, written by the Product Team's agent (entry: [`../../../product-team/knowledge-catalog/capabilities/member-selection-and-hiring.md`](../../../product-team/knowledge-catalog/capabilities/member-selection-and-hiring.md)).
- Specifications: [`../specifications/preliminary-candidate-screening.feature`](../specifications/preliminary-candidate-screening.feature); [`../../../product-team/knowledge-catalog/specifications/member-selection-and-hiring.feature`](../../../product-team/knowledge-catalog/specifications/member-selection-and-hiring.feature)
- Rules: [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md); [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md)
- Decisions: Business Support domain map, Scope decisions, "People enablement"; Decisions from review, 4 December 2026 (background check never in screening).

## Open questions

1. *Settled:* both maps now say what each direction of "Two-way" carries (Context-map link realized).
2. *Decided 7 December 2026 (Management 4):* a reference check is not part of screening; it is part of the team's selection.
3. *Settled in part (second confirmation cycle, Q-113 and C-06, 10 December 2026):* Candidate screening support learns that a hiring has ended from the team's event `hiring-ended` (Required, "End of the hiring"). A hiring given up with nobody selected ends with the same event, reason "given up with nobody selected", once the team's consensus to end it is recorded (bss3-027; open question 8 of `pt:catalog/contract/member-selection-and-hiring`). Who tells candidates who were not hired the outcome stays open (Product Team entry, open question 7).
4. Privacy requirements for candidate data crossing this link are not written (Privacy & data protection); runs into the Management domain map, open question 8, second point.
5. *Settled in part 10 December 2026 (third open register, bss3-028):* the Business Support, Technical and Management Teams ask for screening the same way as a Product Team (Q-112): from their own selection capability, with their own `request-screening` event, on new rows from each team's Membership & hiring to Candidate screening support; Business Support approves nothing about the request. This contract stays the Product Team's; each new row needs its own cross-domain contract, and each team's event ids are its own to name. *Settled in part 11 December 2026 (fourth open register, bss4-014):* the three contracts are written (`candidate-screening-support-to-bss-membership-hiring-screened-candidates`, `-to-tech-` and `-to-mgmt-`); the Technical Team's request event is `tech:event/member-selection/candidate-screening-requested` (tech5-044 A; R-04).

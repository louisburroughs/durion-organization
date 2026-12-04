---
id: bss:catalog/contract/preliminary-candidate-screening
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/preliminary-candidate-screening
graph_nodes: [bss:capability/preliminary-candidate-screening]
sources: [bss:catalog/capability/preliminary-candidate-screening, bss:catalog/specification/preliminary-candidate-screening, bss:catalog/policy/screening-is-advisory, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/journey-map.md]
---

# Preliminary candidate screening: capability contract

Promises a team that asks for it a filtering of the candidates for its open role, handed back for the team to decide. It sits in Candidate screening support. The hiring decision is the team's.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Screening request | That a team with an open role asks for screening | Membership & hiring (Product Team) | no | always |
| Applications | What candidates submit for the role | Candidates (external party, through an anti-corruption layer) | yes; held in Candidate screening support | when candidates apply directly |
| Candidate shortlist | The candidates a recruiting partner the team engaged puts forward | Recruiting partners & agencies (external party, through an anti-corruption layer) | yes; held in Candidate screening support | when the team uses a partner |
| Screening guides | The practices screening follows | People-practice training & materials | no | always |
| Screening criteria | What candidates are filtered against | Open (entry, open question 2) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Screened candidates | The result of the filtering, covering direct and partner-sourced candidates | Membership & hiring (Product Team) | yes; held in Candidate screening support, and by the team once handed back |
| Records of the candidates screened | Applicant records created by the screening | Stay in Candidate screening support, for `bss:capability/non-hire-record-disposal` | yes; held in Candidate screening support |

## Preconditions

1. The team has an open role (scenario "A team asks for screening and gets the result back"); the vacancy is opened at stage 3 of `pt:journey/member-hiring`.
2. The team has asked for screening. No request, no screening (policy, point 1; scenario "No request, no screening").

## Guarantees

1. The result is handed back to the requesting team (scenario "A team asks for screening and gets the result back").
2. Candidates from a recruiting partner the team engaged are filtered for the same role and covered by the result (scenario "Candidates put forward by a recruiting partner are screened with the rest").
3. Business Support neither selects a candidate nor rejects one on the team's behalf; the selection is the team's (scenario "Screening does not decide who is hired").
4. It is never a gate: a team needs no screening result to decide (scenario "No request, no screening").
5. No background check is carried out as part of screening (scenario "Screening does not include a background check"; decision of 4 December 2026).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has no open role | `bss.not-ready.role-not-open` | No screening starts | Opens the vacancy within corporate hiring procedures, then asks again |
| The request asks Business Support to select or reject a candidate | `bss.declined.selection-stays-with-team` | The result is still handed back as a filter only | Makes the decision itself, by consensus |
| The request asks for a background check | `bss.declined.background-check-not-in-screening` | No background check is made; screening goes on without it | Nothing: it sits in Human Resources after selection |
| The request asks for a reference check | `bss.undecided.reference-check-in-screening` | No rule exists; none is assumed either way | Raises the open question (decision of 4 December 2026) |
| No criteria are agreed for the role | `bss.undecided.screening-criteria` | Open | Raises the open question |
| The team challenges a result | `bss.undecided.screening-result-challenge` | The result does not bind the team in any case | Decides as it sees fit; raises the open question |

## Rules enforced

- `bss:catalog/policy/screening-is-advisory`: precondition 2, guarantees 1, 3 and 4.
- `pt:catalog/policy/team-selects-its-own-members` and `pt:catalog/invariant/consensus-not-voting`: guarantee 3 (the Product Team's rules, cited).
- `mgmt:catalog/policy/hiring-within-corporate-procedures`: precondition 1 (the Management Team's rule, cited).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/preliminary-candidate-screening` | precedes | `pt:capability/member-selection-and-hiring` | Stage 4 before stage 5; selection starts "with or without" screening, so it is not required |
| `bss:capability/preliminary-candidate-screening` | parallel_with | `bss:capability/recruiting-partner-search` | Both at stage 4; screening can run on direct applications alone |
| `mgmt:capability/hiring-procedures` | precedes | `bss:capability/preliminary-candidate-screening` | The vacancy is opened at stage 3 |

## Links

- Capability entry: [`../capabilities/preliminary-candidate-screening.md`](../capabilities/preliminary-candidate-screening.md)
- Specification: [`../specifications/preliminary-candidate-screening.feature`](../specifications/preliminary-candidate-screening.feature)
- Rules: [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md); [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md); [`../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); [`../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md)
- Decisions: Business Support domain map, Decisions from review, "Is a background check part of Business Support's preliminary candidate screening?" (4 December 2026).
- Cross-domain contracts it relies on: [`candidate-screening-support-to-membership-hiring-screened-candidates.md`](candidate-screening-support-to-membership-hiring-screened-candidates.md)

## Open questions

1. Whether a reference check is part of screening (left open by the decision of 4 December 2026). The answer would change the specification.
2. Screening criteria, and whether they are checked against equal-employment rules first (entry, open question 2).
3. Whether human review of each result is required by law: US federal law and the states involved, which are not listed; Canada after (entry, open question 1).
4. Privacy requirements for candidate data are not written (Privacy & data protection). Business Support holding applicant records during screening runs into the Management domain map, open question 8, second point.
5. Whether the team may consider a candidate the filter did not pass (policy, open question 3).

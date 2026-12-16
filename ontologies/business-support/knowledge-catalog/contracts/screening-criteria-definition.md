---
id: bss:catalog/contract/screening-criteria-definition
status: accepted
steward: bss:role/candidate-screener
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/screening-criteria-definition
graph_nodes: [bss:capability/screening-criteria-definition]
sources: [bss:catalog/capability/screening-criteria-definition, bss:catalog/specification/screening-criteria-definition, bss:catalog/policy/screening-is-advisory, bss:catalog/policy/people-practice-materials-follow-management-frameworks, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 2)]
---

# Screening criteria definition: capability contract

Promises a team that has asked for screening that candidates for its open role are filtered only against criteria agreed with it beforehand. It sits in Candidate screening support. The capability is a proposal in the graph; no domain map names it.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Screening request | That a team with an open role asks for screening | The requesting team's Membership & hiring; in `bss:journey/member-hiring`, Membership & hiring (Business Support Team) | no | always |
| The role's requirements | What the team needs of a person in the role | The requesting team's Membership & hiring | no | always |
| Screening guides | The practices screening follows | People-practice training & materials | no | always |
| The requesting team's agreement | That the team agrees the criteria drawn up | The requesting team's Membership & hiring | no | always, to end |
| *Proposed.* Published hiring practices | The practices the criteria are checked against (Team Management 2) | Not named by the decision | no | always, before screening starts |
| Advice on a criterion | Regulatory & compliance advisory's view on whether a criterion meets equal-employment rules | Regulatory & compliance advisory | no | only when the screening role is unsure (Team Management 2) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Agreed screening criteria | What candidates for the role are filtered against, as agreed with the team | Stay in Candidate screening support, for `bss:capability/preliminary-candidate-screening`; known to the requesting team | no |

## Preconditions

1. The team has an open role (scenario "Criteria are agreed with the requesting team before screening starts").
2. The team has asked for screening. No request, no criteria (scenario "No request, no criteria"; policy, point 1).

## Guarantees

1. Candidates for the role are filtered only against criteria agreed with the requesting team, and none is filtered before they are agreed (scenario "Criteria are agreed with the requesting team before screening starts").
2. The criteria rest on the requirements of the role the team has given and follow the screening guides (scenario "The criteria rest on the role's requirements and the screening guides"; context map, section 1, "screening guides").
3. Agreeing criteria is never a gate: without agreed criteria no candidate is filtered, and the team needs neither criteria nor a screening result to decide (scenario "No agreed criteria, no screening, and the team still decides").
4. Agreeing criteria selects and rejects nobody; the hiring decision is the team's (policy, point 2).
5. Before screening starts, the criteria are checked against the published hiring practices and US federal equal-employment rules by the screening role in Candidate screening support, which asks Regulatory & compliance advisory only when unsure; no candidate is filtered against criteria not checked (scenarios "Criteria are checked against equal-employment rules before screening starts" and "Regulatory & compliance advisory is asked only when the screening role is unsure"; steward survey Team Management 2).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has no open role | `bss.not-ready.role-not-open` | No criteria are drawn up | Opens the vacancy within corporate hiring procedures, then asks again |
| The team has not asked for screening | `bss.not-ready.screening-not-requested` | No criteria are drawn up | Asks for screening if it wants it; it needs none to decide |
| Screening is to start and the team has not agreed the criteria | `bss.not-ready.screening-criteria-not-agreed` | No candidate is filtered | Agrees the criteria, or goes on with its own hiring |
| Screening is to start and the criteria have not been checked against the published hiring practices and US federal equal-employment rules | `bss.not-ready.screening-criteria-not-checked` | No candidate is filtered | The screening role checks them, asking Regulatory & compliance advisory if unsure (guarantee 5) |
| *Proposed.* The team and Business Support cannot agree on a criterion | `bss.undecided.criteria-disagreement` | No candidate is filtered; the team's decision is unaffected | Raises the open question |
| *Proposed.* The criteria are to change while screening is under way | `bss.undecided.criteria-change-during-screening` | Open | Stops and raises the open question |
| The criteria are asked to select or reject a candidate | `bss.declined.selection-stays-with-team` | Criteria remain a filter only | Decides itself, by consensus |

## Rules enforced

- `bss:catalog/policy/screening-is-advisory`: precondition 2, guarantees 3 and 4.
- `bss:catalog/policy/people-practice-materials-follow-management-frameworks`: guarantee 2 (through the screening guides).
- `pt:catalog/policy/team-selects-its-own-members`: guarantee 4 (the Product Team's rule, cited; whether it reads for every team is open).

## Related capabilities

Edges to capabilities of `bss:journey/member-hiring`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/preliminary-candidate-screening` | requires | `bss:capability/screening-criteria-definition` | Guarantee 1: screening filters against the agreed criteria; the screening contract's input "Screening criteria" was open until this capability |
| `bss:capability/vacancy-definition` | precedes | `bss:capability/screening-criteria-definition` | Stage 3 before stage 5; precondition 1 and the role's requirements |
| `bss:capability/screening-criteria-definition` | parallel_with | `bss:capability/application-intake` | Neither needs the other's output: applications can arrive while criteria are agreed |

## Links

- Capability entry: [`../capabilities/screening-criteria-definition.md`](../capabilities/screening-criteria-definition.md)
- Specification: [`../specifications/screening-criteria-definition.feature`](../specifications/screening-criteria-definition.feature)
- Rules: [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md); [`../policies/people-practice-materials-follow-management-frameworks.md`](../policies/people-practice-materials-follow-management-frameworks.md); [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md)
- Decisions: Business Support domain map, Scope decisions, "People enablement".
- Cross-domain contracts it relies on: for a Product Team, [`candidate-screening-support-to-membership-hiring-screened-candidates.md`](candidate-screening-support-to-membership-hiring-screened-candidates.md); for the Business Support, Technical and Management Teams' own hiring (fourth open register, bss4-014), [`candidate-screening-support-to-bss-membership-hiring-screened-candidates.md`](candidate-screening-support-to-bss-membership-hiring-screened-candidates.md), [`candidate-screening-support-to-tech-membership-hiring-screened-candidates.md`](candidate-screening-support-to-tech-membership-hiring-screened-candidates.md) and [`candidate-screening-support-to-mgmt-membership-hiring-screened-candidates.md`](candidate-screening-support-to-mgmt-membership-hiring-screened-candidates.md).

## Open questions

1. *Settled:* context-map rows link the Business Support Team's own Membership & hiring and Candidate screening support (open register 3, bss3-028).
2. *Decided 7 December 2026 (Team Management 2):* the check before screening (guarantee 5). Still open: which publication holds the published hiring practices (input "Not named"), state rules (states not listed), and Canada.
3. Whether criteria must stay within the competencies the Management Team publishes for the role (entry, open question 2); needs agreement from `mgmt-human-resources`.
4. Disagreement on a criterion, and a change of criteria during screening (entry, open questions 3 and 4).
5. Whether the agreed criteria are part of the applicant record and how long they are kept (entry, open question 5).
6. *Settled:* the screening contract's input "Screening criteria" now names this capability as its source (Team Management 2).

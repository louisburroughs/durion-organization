---
id: bss:catalog/contract/application-intake
status: accepted
steward: bss:role/candidate-screener
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/application-intake
graph_nodes: [bss:capability/application-intake]
sources: [bss:catalog/capability/application-intake, bss:catalog/specification/application-intake, bss:catalog/policy/screening-is-advisory, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 1)]
---

# Application intake: capability contract

Promises a team with an open role that the applications candidates send and the shortlists its recruiting partner sends are received and filed against that role, with no judgement made about any candidate. It sits in Candidate screening support. The capability is a proposal in the graph; no domain map names it.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Open role | That a team has an open role candidates may apply for | The requesting team's Membership & hiring; in `bss:journey/member-hiring`, Membership & hiring (Business Support Team) | no | always |
| Applications | What candidates submit for the role | Candidates (external party, through an anti-corruption layer) | yes; held in Candidate screening support | when candidates apply directly |
| Candidate shortlist | The candidates a recruiting partner the team engaged puts forward | Recruiting partners & agencies (external party, through an anti-corruption layer) | yes; held in Candidate screening support | when the team uses a partner |
| *Proposed.* Privacy requirements for candidate data | What may be collected and what a candidate is told; not written | Privacy & data protection | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Filed applications | The applications and partner-sourced candidates received for the role, each with its origin (direct, or the partner it came from) | Stay in Candidate screening support, for `bss:capability/applicant-record-keeping` and `bss:capability/preliminary-candidate-screening` | yes; held in Candidate screening support |

## Preconditions

1. The team has an open role (scenario "A candidate's application is received for a team's open role"); in `bss:journey/member-hiring` the vacancy is defined at stage 3 (`bss:capability/vacancy-definition`), within corporate hiring procedures.
2. For a shortlist: the recruiting partner is one the team has engaged (scenario "A recruiting partner's shortlist is received for the same role"; `bss:capability/recruiting-partner-engagement-support`).

## Guarantees

1. An application received for the open role is filed against that role and held in Candidate screening support, not in this repository (scenario "A candidate's application is received for a team's open role").
2. A partner's candidates are filed against the same role as the direct applications, and the shortlist is recorded as coming from that partner (scenario "A recruiting partner's shortlist is received for the same role").
3. Intake filters out, selects and rejects nobody; the hiring decision remains the team's (scenario "Intake does not filter or decide").
4. For every open role of the Business Support Team, intake runs and the applicant record starts at the first application, whether or not the team has asked for screening; screening is added only when the team asks (scenario "Intake runs for every open role of the Business Support Team"; steward survey Team Management 1).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The team has no open role | `bss.not-ready.role-not-open` | Nothing is filed against a role. Open: what happens to what was received | The team opens the vacancy within corporate hiring procedures |
| *Proposed.* A shortlist arrives from a partner the team has not engaged | `bss.undecided.shortlist-from-unengaged-partner` | Open | Stops and raises the open question |
| *Proposed.* The role is open, it is another team's role (not the Business Support Team's own), and the team has not asked for screening | `bss.undecided.intake-without-screening-request` | Open: no rule says whether intake runs. For the Business Support Team's own roles intake runs (guarantee 4) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A rule on what may be collected or what the candidate is told is needed | `bss.undecided.candidate-privacy-requirements` | No requirement is assumed | Raises the open question with Privacy & data protection |
| Intake is asked to filter, select or reject | `bss.declined.selection-stays-with-team` | Nothing but receipt and filing is done | Filtering is preliminary screening; the decision is the team's |

## Rules enforced

- `bss:catalog/policy/screening-is-advisory`: guarantee 3.
- `mgmt:catalog/policy/hiring-within-corporate-procedures`: precondition 1 (the Management Team's rule, cited).

## Related capabilities

Edges to capabilities of `bss:journey/member-hiring`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/vacancy-definition` | precedes | `bss:capability/application-intake` | Stage 3 before stage 4; precondition 1. Not `requires`: the same intake serves other teams' open roles |
| `bss:capability/recruiting-partner-engagement-support` | precedes | `bss:capability/application-intake` | Shortlists come from engaged partners (precondition 2); direct applications need no partner |
| `bss:capability/application-intake` | triggers | `bss:capability/applicant-record-keeping` | The applicant record is opened when applications for a role are received (`bss:journey/applicant-record-lifecycle`, trigger) |
| `bss:capability/preliminary-candidate-screening` | requires | `bss:capability/application-intake` | The screening contract's inputs "Applications" and "Candidate shortlist" are in Candidate screening support only because intake received them |

## Links

- Capability entry: [`../capabilities/application-intake.md`](../capabilities/application-intake.md)
- Specification: [`../specifications/application-intake.feature`](../specifications/application-intake.feature)
- Rules: [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md); [`../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md)
- Decisions: Business Support domain map, Scope decisions, "People enablement".
- Cross-domain contracts it relies on: none exists for the two external-party rows (applications; candidate shortlists), and none for the open role as such: the Business Support, Technical and Management Teams' rows with Candidate screening support carry screening requests, not the open role. See open questions 1 and 2.

## Open questions

1. No cross-domain contract carries "applications" from Candidates or "candidate shortlists" from Recruiting partners & agencies into Candidate screening support. The context-map rows exist (section 3), but the external party owns what is sent, so none was written here.
2. Context-map rows now link the Business Support Team's own Membership & hiring and Candidate screening support (open register 3, bss3-028). The open role itself is not named in those rows.
3. Whether intake runs without a screening request: decided for the Business Support Team's own roles (guarantee 4; Team Management 1); still open for other teams' roles (entry, open question 1).
4. An application or shortlist for a role that is not open, or from a partner not engaged (entry, open question 3).
5. Privacy requirements for candidate data are not written (Privacy & data protection); US federal and the states involved, which are not listed; Canada after.
6. Where job adverts are published is not placed in any domain map (entry, open question 2).

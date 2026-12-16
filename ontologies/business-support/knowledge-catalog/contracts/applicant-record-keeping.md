---
id: bss:catalog/contract/applicant-record-keeping
status: accepted
steward: bss:role/candidate-screener
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/applicant-record-keeping
graph_nodes: [bss:capability/applicant-record-keeping]
sources: [bss:catalog/capability/applicant-record-keeping, bss:catalog/specification/applicant-record-keeping, bss:catalog/policy/access-follows-access-policy, bss:catalog/contract/non-hire-record-disposal, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 1), ontologies/product-team/domain-models/decisions-steward-survey.md (Management 3)]
---

# Applicant record keeping: capability contract

Promises that, for each role a team asks to have screened, there is a record of the applications received, the screening steps taken and their outcomes, held in Candidate screening support and never in this repository, and that the requesting team can see the record for its own role. The capability is a proposal in the graph; no domain map names it.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Filed applications | The applications and partner-sourced candidates received for the role, each with its origin | Already in Candidate screening support (`bss:capability/application-intake`) | yes; held in Candidate screening support | always |
| Screening steps and outcomes | What was done in screening and what came of it, including the handover of the shortlist | Already in Candidate screening support (`bss:capability/preliminary-candidate-screening`) | yes; held in Candidate screening support | as they happen |
| End of the hiring | That the team's hiring for the role has ended | The requesting team's Membership & hiring | no | to end |
| Notice of the hand-over | That the team has handed its selected person over; it carries no applicant record (Product Team steward survey Management 3) | The requesting team's Membership & hiring | no | when the team hands a selected person over |
| Legal hold | That a hold covers the record, or has been lifted | Records management & retention | no | when a hold is requested |
| *Proposed.* Privacy requirements for candidate data | What the record must meet; not written | Privacy & data protection | no | Open |
| *Proposed.* Access rules for applicant records | Who may see the record; not written | Identity & access management, under the access policy | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Applicant record | For one screened role: the applications received, the screening steps taken and their outcomes | Stays in Candidate screening support | yes; held in Candidate screening support |
| *Proposed.* Sight of the record for its own role | The applicant record of the requesting team's own role | The requesting team's Membership & hiring | yes; held in Candidate screening support |
| Non-hire records | The records of candidates who were not hired, once the hiring has ended | Stay in Candidate screening support, for `bss:capability/non-hire-record-disposal` | yes; held in Candidate screening support |
| The selected person's applicant record | The applicant record of the person the team handed over, transferred directly on the team's hand-over notice (Management 3) | Talent acquisition (Human Resources, Management Team), through new-hire intake (context map) | yes; held by Human Resources once transferred |

## Preconditions

1. A team has asked to have candidates screened for its open role, or the role is an open role of the Business Support Team, whose record starts at the first application without a screening request (scenarios "The record of a screened role covers applications, steps and outcomes" and "The record of a Business Support Team role starts at the first application"; graph description; Team Management 1).
2. Applications for that role have been received (same scenario; made true by `bss:capability/application-intake`).

## Guarantees

1. The applicant record for the role shows the applications received, the screening steps taken and their outcomes (scenario "The record of a screened role covers applications, steps and outcomes").
2. The record is held in Candidate screening support and never in this repository (same scenario; `CLAUDE.md`, working agreements).
3. Partner-sourced candidates are in the record with the partner they came from (scenario "Partner-sourced applications are recorded with their origin").
4. *Proposed.* The requesting team sees the record for its own role and not that of another team's role (scenario "The requesting team sees the record for its own role only").
5. When the hiring has ended, the records of candidates who were not hired are kept under the retention schedule; this capability disposes of nothing (scenario "Records of candidates not hired pass to retention and disposal").
6. A record under a legal hold is still kept and can be produced (scenario "A record under a legal hold stays available").
7. Candidate screening support is the record's holder during screening and carries out Records management & retention's rules on it; the record is not moved to a restricted repository held by Records management & retention (scenario "Candidate screening support holds the record and carries out the retention rules"; steward survey People Enablement 2).
8. When the team's notice of its hand-over arrives, the selected person's applicant record is transferred directly from Candidate screening support to Human Resources; it does not pass through the team (scenario "The selected person's record goes to Human Resources on the team's hand-over notice"; Product Team steward survey Management 3).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* No applicant record is held for the role (the team ran its own hiring, or nothing was received) | `bss.not-found.no-applicant-record-held` | Nothing is shown or changed | A team that kept its own records carries out the rules for them itself |
| *Proposed.* A team asks to see the record of another team's role | `bss.not-permitted.applicant-record-of-another-team` | Nothing is shown | Asks for its own role's record |
| *Proposed.* Someone other than the requesting team asks to see a record and no access rule covers it | `bss.undecided.applicant-record-access-rules` | Nothing is shown on an assumed rule | Raises the open question with Identity & access management |
| *Proposed.* A rule on what the record must meet, or a candidate's request about their data, is needed | `bss.undecided.candidate-privacy-requirements` | No requirement is assumed | Raises it with Privacy & data protection (`bss:journey/privacy-request-handling`) |
| Disposal of the record is asked for here | `bss.declined.disposal-not-in-record-keeping` | Nothing is disposed of | Uses non-hire record disposal, under the retention schedule |
| A change that would remove a record under a legal hold is asked for | `bss.declined.records-under-legal-hold` | The record is kept while the hold applies | Waits for Records management & retention to lift the hold |

## Rules enforced

No rule entry of People Enablement's own (entry, "Rules it depends on"):

- The retention schedule and legal holds reach everything Durion holds; whoever holds the record carries out the rule (domain map, Records management & retention; Decisions from review): guarantees 5, 6 and 7. Not yet a catalog entry; owned in Data Management & Security. Candidate screening support is the holder of applicant records (steward survey People Enablement 2).
- `bss:catalog/policy/access-follows-access-policy`: guarantee 4 and the access errors (the access policy's content is not written).

## Related capabilities

Edges to capabilities of `bss:journey/member-hiring`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/application-intake` | triggers | `bss:capability/applicant-record-keeping` | Precondition 2: there is a record only because applications were received; the record is opened when they are (trigger of `bss:journey/applicant-record-lifecycle`, as in the graph edge) |
| `bss:capability/non-hire-record-disposal` | requires | `bss:capability/applicant-record-keeping` | The disposal contract's input "Non-hire records ... already held in Candidate screening support" holds only because the record was kept (guarantee 5) |
| `bss:capability/applicant-record-keeping` | parallel_with | `bss:capability/preliminary-candidate-screening` | Screening steps are recorded as they happen (graph mode reason) |
| `bss:capability/member-selection` | precedes | `bss:capability/applicant-record-keeping` | Only for its end: who was not hired is known once the team has selected (stage 6 before stage 8) |
| `pt:capability/member-selection-and-hiring` | triggers | `bss:capability/applicant-record-keeping` | Guarantee 8: the team's hand-over notice triggers the transfer of the selected person's record (Management 3; proposed by `pt-management`, now in the graph) |

## Links

- Capability entry: [`../capabilities/applicant-record-keeping.md`](../capabilities/applicant-record-keeping.md)
- Specification: [`../specifications/applicant-record-keeping.feature`](../specifications/applicant-record-keeping.feature)
- Rules: [`../policies/access-follows-access-policy.md`](../policies/access-follows-access-policy.md); the retention and legal-hold rules are not yet catalog entries.
- Decisions: Business Support domain map, Decisions from review, "How far do legal holds and the retention schedule reach?", "Who may request a legal hold?" and "Is a background check part of Business Support's preliminary candidate screening?" (4 December 2026).
- Cross-domain contracts it relies on: none exists. See open questions 1 to 3.

## Open questions

1. *Decided (Management 3):* the selected person's record goes directly to Human Resources on the team's hand-over notice (guarantee 8). The receiving subdomain and the context-map link are settled: Talent acquisition, through new-hire intake (Business Support context map). Still open: no cross-domain contract or event carries the notice or the record; whether a Business Support Team hand-over (from its own Membership & hiring) sends the same notice.
2. The retention schedule, disposal method and legal holds now reach Candidate screening support on a context-map row from Records management & retention. No context-map row carries privacy requirements from Privacy & data protection or access control from Identity & access management to Candidate screening support. Contracts for these are for `bss-data-management-security`.
3. The Business Support Team's own Membership & hiring has sight of the record on a context-map row ("applicant record from the first application"). No row carries the end of its hiring to Candidate screening support.
4. *Settled:* the journey uses this capability at stages 4 and 8 (entry, "Used by"; `bss:journey/member-hiring`, accepted in round 4b).
5. What the record contains, and whether records of the impact of screening by group are kept (entry, open questions 5 and 6).
6. Which system holds the record (entry, open question 4). Which subdomain holds it is decided: Candidate screening support (People Enablement 2).
7. How long a record is kept is the retention schedule's question. For a candidate not hired it is set: 2 years from the end of the hiring, unless a legal hold applies (The Board, third open register P-18; carried out in non-hire record disposal). Whether law requires another period is evidence still owed (bss3-089): US federal can be checked; the states involved are not listed; Canada after.

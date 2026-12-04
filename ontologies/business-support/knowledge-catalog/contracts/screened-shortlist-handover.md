---
id: bss:catalog/contract/screened-shortlist-handover
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/screened-shortlist-handover
graph_nodes: [bss:capability/screened-shortlist-handover]
sources: [bss:catalog/capability/screened-shortlist-handover, bss:catalog/specification/screened-shortlist-handover, bss:catalog/policy/screening-is-advisory, bss:catalog/contract/preliminary-candidate-screening, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md]
---

# Screened shortlist handover: capability contract

Promises a team that asked for screening that it receives the screened candidates, each with the reasons it passed the filter, for the team to decide. It sits in Candidate screening support. The capability is a proposal in the graph; no domain map names it.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Screening request | That a team with an open role asked for screening | The requesting team's Membership & hiring; in `bss:journey/member-hiring`, Membership & hiring (Business Support Team) | no | always |
| Screening result | The outcome of filtering the candidates for the role | Already in Candidate screening support (`bss:capability/preliminary-candidate-screening`) | yes; held in Candidate screening support | always |
| Agreed screening criteria | What the candidates were filtered against | Already in Candidate screening support (`bss:capability/screening-criteria-definition`) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Screened candidates | The candidates who passed the filter, direct and partner-sourced | The requesting team's Membership & hiring | yes; held in Candidate screening support, and by the team once handed over |
| Reasons each candidate passed | Why each screened candidate passed the filter, against the agreed criteria. Open: what they must contain | The requesting team's Membership & hiring | yes; held as above |
| Record of the handover | That the shortlist was handed over, as a screening outcome | Stays in Candidate screening support, for `bss:capability/applicant-record-keeping` | yes; held in Candidate screening support |

## Preconditions

1. The team has asked for screening (scenario "The requesting team receives the screened candidates with reasons"; policy, point 1).
2. The candidates for the role have been filtered (same scenario; made true by `bss:capability/preliminary-candidate-screening`).

## Guarantees

1. The requesting team holds the screened candidates and, for each, the reasons it passed the filter (scenario "The requesting team receives the screened candidates with reasons").
2. Business Support neither selects a candidate nor rejects one on the team's behalf; the selection is the team's (scenario "The handover does not decide who is hired").
3. No reason rests on a background check and no result of one is handed over (scenario "The handover carries nothing from a background check"; decision of 4 December 2026).
4. The handover is never a gate: a team needs no shortlist to decide (policy, point 3).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not asked for screening | `bss.not-ready.screening-not-requested` | Nothing is handed over | Asks for screening if it wants it; it needs none to decide |
| The candidates for the role have not yet been filtered | `bss.not-ready.screening-not-completed` | Nothing is handed over | Waits for the screening, or goes on with its own hiring |
| The handover is asked to select or reject a candidate | `bss.declined.selection-stays-with-team` | The shortlist is handed over as a filter only | Makes the decision itself, by consensus |
| A background-check result is asked for with the shortlist | `bss.declined.background-check-not-in-screening` | None is handed over | Nothing: it sits in Human Resources after selection |
| A reference-check result is asked for with the shortlist | `bss.undecided.reference-check-in-screening` | No rule exists; none is assumed either way | Raises the open question |
| No candidate passed the filter | `bss.undecided.no-candidate-passed-filter` | Open: no source says what is handed over | Raises the open question; the team's decision is unaffected |
| The team asks about candidates who did not pass | `bss.undecided.candidates-not-passed` | Open | Raises the open question (policy, open question 3) |
| The team challenges the shortlist or its reasons | `bss.undecided.screening-result-challenge` | The shortlist does not bind the team in any case | Decides as it sees fit; raises the open question |

## Rules enforced

- `bss:catalog/policy/screening-is-advisory`: precondition 1, guarantees 2 and 4.
- `pt:catalog/policy/team-selects-its-own-members` and `pt:catalog/invariant/consensus-not-voting`: guarantee 2 (the Product Team's rules, cited; the Business Support domain map mirrors the Product Team's self-management in its Team Management domain).

## Related capabilities

Edges to capabilities of `bss:journey/member-hiring`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/screened-shortlist-handover` | requires | `bss:capability/preliminary-candidate-screening` | Precondition 2 holds only because screening filtered the candidates |
| `bss:capability/screened-shortlist-handover` | precedes | `bss:capability/member-selection` | Stage 5 before stage 6. Not `requires`: the team needs no shortlist to select (guarantee 4) |
| `bss:capability/screened-shortlist-handover` | triggers | `bss:capability/applicant-record-keeping` | The handover is a screening outcome the applicant record keeps (graph description of applicant record keeping) |

## Links

- Capability entry: [`../capabilities/screened-shortlist-handover.md`](../capabilities/screened-shortlist-handover.md)
- Specification: [`../specifications/screened-shortlist-handover.feature`](../specifications/screened-shortlist-handover.feature)
- Rules: [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md); [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md); [`../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Business Support domain map, Decisions from review, "Is a background check part of Business Support's preliminary candidate screening?" (4 December 2026).
- Cross-domain contracts it relies on: for a Product Team, [`candidate-screening-support-to-membership-hiring-screened-candidates.md`](candidate-screening-support-to-membership-hiring-screened-candidates.md); for the Business Support Team's own hiring, none exists. See open question 2.

## Open questions

1. Overlap with `bss:catalog/contract/preliminary-candidate-screening`, guarantee 1 ("The result is handed back to the requesting team"): two capabilities promise the same hand-over (entry, open question 1). The answer would change both specifications.
2. No context-map row carries "screened candidates" from Candidate screening support to the Business Support Team's own Membership & hiring. The existing cross-domain contract is with Product Teams only, and its own open question 5 asks whether it serves other teams.
3. What the reasons must contain, and whether they are part of the applicant record (entry, open question 3).
4. Candidates who did not pass, and a screening where none passed (entry, open questions 2 and 5).
5. Whether the law requires a role to review each result: US federal and the states involved, which are not listed; Canada after (entry, open question 4).
6. Whether a reference check is part of screening (left open by the decision of 4 December 2026).

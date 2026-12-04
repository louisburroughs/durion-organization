---
id: bss:catalog/capability/screened-shortlist-handover
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/screened-shortlist-handover]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:rag/research-note-selection-and-applicant-records]
---

# Screened shortlist handover

Passes screened candidates to the requesting team with the reasons each one passed the filter.

This capability is `basis: proposal` in the graph: no domain map names it. The domain map and the context map record what it carries: "screened candidates", handed to the team that asked, which makes the hiring decision.

## Where it sits

Candidate screening support, in the People Enablement domain of the Business Support Team. The shortlist goes to the requesting team's Membership & hiring, where the decision is made. (A subdomain says where the responsibility lives; it does not act.)

## Roles

Candidates from the graph; none is agreed.

- Accountable: `bss:role/candidate-screener`.
- Contributing: none recorded on the capability.
- On the requesting team's side, in `bss:journey/member-hiring` stage 5: `bss:role/bss-membership-coordinator`.

## How it is done

Candidate, from the graph: **AI-led and human-approved**, with **deterministic** as a secondary mode; **in-house**. "AI writes the reasons each candidate passed; a role approves them before the team sees them, and delivery itself is rule-based."

## Starts when

Preliminary screening has filtered the candidates for a role a team asked to have screened ([preliminary candidate screening](preliminary-candidate-screening.md)).

## Ends when

The requesting team holds the screened candidates, each with the reasons it passed the filter. What the team then decides is outside this capability.

## Exceptions

- The handover does not bind the team. Business Support does not select a candidate or reject one on the team's behalf.
- Nothing from a background check is in the handover: preliminary screening never includes one (decision of 4 December 2026).
- Not decided, so not specified: what the team is told about candidates who did not pass the filter, and whether it may consider them; a screening in which no candidate passed; a challenge to the shortlist or its reasons; whether any reference-check result is in the handover.

## Rules it depends on

- [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md) (bss, draft)
- [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (pt)
- [`../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (pt)

## Used by

- `bss:journey/member-hiring`, stage 5, "Preliminary screening of candidates (on request)"
- `bss:journey/candidate-screening-request`, stage 5
- `bss:journey/new-team-hiring-readiness`, stage 3
- `mgmt:journey/mgmt-member-hiring`, stage 4
- `tech:journey/member-hiring`, stage 5

## Specification

[`../specifications/screened-shortlist-handover.feature`](../specifications/screened-shortlist-handover.feature)

## Contract

[`../contracts/screened-shortlist-handover.md`](../contracts/screened-shortlist-handover.md) (draft)

## Evidence

Evidence is not policy. US federal level only.

- [`bss:rag/research-note-selection-and-applicant-records`](../../rag/sources/research-notes/selection-and-applicant-records.md): finding 9 (US federal: a selection practice with disparate impact must be job-related and consistent with business necessity), which bears on what "reasons" would need to show; finding 15 (US federal: hiring records an employer makes or keeps are preserved for a minimum period), which bears on the reasons once written.

Still missing: the US states and Canadian provinces involved; any rule on human review of an automated screening result (research note, Gaps).

## Open questions

1. **Overlap with preliminary candidate screening.** That capability's contract already guarantees "the result is handed back to the requesting team", and its tool design hands "Screened candidates" to the team on approval. This capability does the same hand-over, adding the reasons. Either screening ends at a filtered result and this capability alone hands it over, or the two are one. The answer would change both specifications.
2. What the team is told about candidates who did not pass, and whether it may consider them (policy, open question 3).
3. What "reasons" must contain, and whether they are kept in the applicant record. They are personal data about each candidate.
4. Whether a role must review each result by law. The graph's mode has a role approve the reasons before the team sees them; no source in the RAG states a legal requirement. US federal and the states involved, which are not listed; Canada after.
5. A screening in which no candidate passed the filter: no source says what is handed over.
6. A challenge to the shortlist (`bss:journey/screening-challenge-review`, stage 1 gap: no capability receives one).
7. For the Business Support Team's own hiring, no context-map row carries "screened candidates" to its own Membership & hiring; the row and the cross-domain contract are with Product Teams only.

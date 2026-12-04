---
id: bss:catalog/capability/preliminary-candidate-screening
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/preliminary-candidate-screening]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, mgmt:rag/organizational-operating-model, bss:rag/research-note-selection-and-applicant-records, mgmt:rag/research-note-background-checks]
---

# Preliminary candidate screening

Filters candidates at a team's request and hands the result back for the team to decide. The hiring decision is the team's.

## Where it sits

Candidate screening support, in the People Enablement domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

Candidates from the graph; none is agreed.

- Accountable: `bss:role/candidate-screener`.
- Contributing: `bss:role/recruiting-partner-liaison` ("Hand-off of partner-sourced candidates into screening").
- On the team's side, in `pt:journey/member-hiring` stage 4: `pt:role/membership-coordinator`.

## How it is done

Candidate, from the graph: **AI-led and human-approved**, **in-house**. "AI filters against agreed criteria; a role reviews each result for fairness, and human review may be required by law (jurisdiction to check)." The last clause is a question, not a recorded rule (see Open questions).

## Starts when

A team with an open role asks Business Support to screen candidates for it. Applications from candidates and shortlists from recruiting partners come into Candidate screening support (context map, section 3).

## Ends when

The result of the filtering has been handed back to the requesting team. What the team then decides is outside this capability.

## Exceptions

- No request from the team: no screening. Screening is a service a team asks for, not a step every hire passes through.
- The result does not bind the team. Business Support does not select a candidate or reject one on the team's behalf.
- Not decided, so not specified: a challenge to a screening result; a change of framework or law while a screening is under way; whether any reference check is part of preliminary screening (all recorded as gaps in the Business Support journeys).

## Rules it depends on

- [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md) (bss, draft)
- [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (pt)
- [`../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (pt)
- [`../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (mgmt)

## Used by

- `pt:journey/member-hiring`, stage 4, "Sourcing and preliminary screening of candidates"
- `bss:journey/candidate-screening-request`, stage 4
- `bss:journey/framework-or-law-change-realignment`, stage 4
- `bss:journey/new-team-hiring-readiness`, stage 3
- `bss:journey/member-hiring`, stage 5
- `mgmt:journey/mgmt-member-hiring`, stage 4
- `tech:journey/graduate-intake`, stage 1
- `tech:journey/member-hiring`, stage 5

## Specification

[`../specifications/preliminary-candidate-screening.feature`](../specifications/preliminary-candidate-screening.feature)

## Contract

[`../contracts/preliminary-candidate-screening.md`](../contracts/preliminary-candidate-screening.md) (draft)

## Evidence

Outside evidence gathered on 4 December 2026 (how-to step 17), at US federal and Canadian federal level only. Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it.

- [`bss:rag/research-note-selection-and-applicant-records`](../../../business-support/rag/sources/research-notes/selection-and-applicant-records.md): research note on selection of candidates and applicant records, with its sources listed in the Business Support RAG manifest.
- [`mgmt:rag/research-note-background-checks`](../../../management/rag/sources/research-notes/background-checks.md): research note on background checks on a person to be hired, with its sources listed in the Management RAG manifest.

Still missing: the US states and Canadian provinces involved, so no state, provincial or local rule is covered.

## Open questions

1. Is human review of each screening result required by law, and where? The graph raises it; no source is in the RAG. It depends on US federal law and on the states where candidates and the role are located, which are not listed; Canada to be checked after.
2. What criteria candidates are filtered against, and whether criteria are checked against equal-employment rules before screening starts, is not decided (gap in `bss:journey/candidate-screening-request`; the criteria sit in the candidate capability `bss:capability/screening-criteria-definition`).
3. *Decided (4 December 2026):* a background check is never part of preliminary screening; it sits in the Management Team's Human Resources domain, after the team has selected ([pre-employment background check](../../../management/knowledge-catalog/capabilities/pre-employment-background-check.md)). Whether a reference check is part of screening is not decided.
4. Privacy & data protection supplies "privacy requirements for candidate data" (graph). Those requirements are not written; they belong to the Data Management & Security domain (`bss-data-management-security`).
5. `pt:journey/member-hiring` stage 4 uses this capability but not the candidate capabilities it relies on (`screening-criteria-definition`, `application-intake`, `screened-shortlist-handover`, `applicant-record-keeping`). Either the stage should use them or this capability's description should be read as covering them.
6. Where job adverts are published, and where that sits, is not placed in any domain map.
7. May the team consider a candidate the filter did not pass? See the policy's open questions.

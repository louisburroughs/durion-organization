---
id: bss:catalog/capability/application-intake
status: accepted
steward: bss:role/candidate-screener
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/application-intake]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:rag/research-note-selection-and-applicant-records, ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 1)]
---

# Application intake

Receives applications from candidates and shortlists from recruiting partners for a team's open role.

This capability is `basis: proposal` in the graph: no domain map names it. The context map records the two flows it receives (see Starts when).

## Where it sits

Candidate screening support, in the People Enablement domain of the Business Support Team. Shortlists come from partners engaged through Recruiting partner sourcing; the privacy requirements for candidate data come from Privacy & data protection (Data Management & Security). (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/candidate-screener`.
- Contributing: `bss:role/recruiting-partner-liaison` ("Shortlists received from engaged recruiting partners").
- On the requesting team's side, in `bss:journey/member-hiring`: `bss:role/bss-membership-coordinator`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **deterministic**, **in-house**. "Receiving, acknowledging and filing applications and partner shortlists against an open role follows fixed rules with no judgement." The fixed rules themselves are not written (see Open questions).

## Starts when

An application from a candidate, or a candidate shortlist from a recruiting partner, arrives for a team's open role. Both flows are recorded in the context map, section 3: "Candidates | Candidate screening support | applications | Into Business Support" and "Recruiting partners & agencies | Candidate screening support | candidate shortlists | Into Business Support". Both come through an anti-corruption layer.

For every open role of the Business Support Team, intake and the applicant record start at the first application, whether or not the team has asked for screening; Candidate screening support is added only when the team asks (decided 7 December 2026, steward survey Team Management 1).

## Ends when

The application or shortlist has been filed against the open role in Candidate screening support, where the applicant record is kept ([applicant record keeping](applicant-record-keeping.md)).

## Exceptions

- Intake makes no judgement: it neither filters candidates nor selects or rejects one. Filtering is [preliminary candidate screening](preliminary-candidate-screening.md); the hiring decision is the team's.
- Applications are never stored in this repository.
- Not decided, so not specified: an application or shortlist that arrives for a role that is not open; a shortlist from a partner the team has not engaged; whether intake runs for another team's role that the team has not asked to have screened (for the Business Support Team's own roles it does: Team Management 1); what a candidate is told on receipt.

## Rules it depends on

- [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md) (bss, draft): intake decides nothing about a candidate.
- [`../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (mgmt): the role is open only within corporate hiring procedures.

The privacy requirements for candidate data (graph edge to Privacy & data protection) are not written as catalog entries; they belong to the Data Management & Security domain.

## Used by

- `bss:journey/member-hiring`, stage 4, "Sourcing of candidates and application intake"
- `pt:journey/member-hiring`, stage 4, "Sourcing of candidates and application intake"
- `tech:journey/member-hiring`, stage 4
- `mgmt:journey/mgmt-member-hiring`, stage 4
- `bss:journey/candidate-screening-request`, stage 3
- `bss:journey/recruiting-partner-engagement`, stage 7

## Specification

[`../specifications/application-intake.feature`](../specifications/application-intake.feature)

## Contract

[`../contracts/application-intake.md`](../contracts/application-intake.md) (draft)

## Evidence

Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it. US federal and Canadian federal level only.

- [`bss:rag/research-note-selection-and-applicant-records`](../../rag/sources/research-notes/selection-and-applicant-records.md), finding 7 (US federal, agency guidance): pre-employment information should be limited to what is essential to judge whether someone is qualified. Finding 8 (US federal): applicants with disabilities must receive reasonable accommodation in the application process. Findings 15 and 17 (US federal): application records an employer makes or keeps are preserved for a minimum period. Finding 20 (Canada federal): PIPEDA applies to employee information only in federally regulated businesses; the page does not address applicants.

Still missing: the US states and Canadian provinces involved, so no state, provincial or local rule is covered.

## Open questions

1. *Decided 7 December 2026 for the Business Support Team's own roles (Team Management 1):* intake and the applicant record run for every open role of the Business Support Team from the first application, and screening is added only on request, which matches `bss:journey/member-hiring` (intake at stage 4, screening "on request" at stage 5). For other teams' roles that are not to be screened it is still open.
2. Where job adverts are published, and where that sits, is not placed in any domain map (gap in `bss:journey/candidate-screening-request`, stage 3). Without it, how a candidate's application reaches intake is not described.
3. What happens to an application or shortlist that arrives for a role that is not open, or from a partner the team has not engaged. It holds personal data, so the answer depends on the privacy requirements (Privacy & data protection) and on the jurisdiction.
4. What a candidate is told on receipt (acknowledgement, privacy notice) and what may be collected: privacy requirements are not written. US federal and the states involved, which are not listed; Canada after.
5. How an applicant asks for an accommodation in the application process, and where that request is handled (evidence, finding 8; US federal). Not placed in any map.
6. Which system holds applications is not decided (gap in `bss:journey/applicant-record-lifecycle`, stage 1).
7. For the Business Support Team's own hiring, no context-map row links Membership & hiring (Team Management) to Candidate screening support; the only "screened candidates" row is with Product Teams.

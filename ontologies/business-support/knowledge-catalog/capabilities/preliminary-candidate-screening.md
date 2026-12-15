---
id: bss:catalog/capability/preliminary-candidate-screening
status: accepted
steward: bss:role/candidate-screener
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/preliminary-candidate-screening]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, mgmt:rag/organizational-operating-model, bss:rag/research-note-selection-and-applicant-records, mgmt:rag/research-note-background-checks, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 1 and 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 1 and 2), ontologies/product-team/domain-models/decisions-steward-survey.md (Management 3 and 4)]
---

# Preliminary candidate screening

Filters candidates at a team's request and hands the screened shortlist back, with the reasons each candidate passed, for the team to decide. The hiring decision is the team's.

The hand-over of the screened shortlist is part of this capability: it was a separate candidate capability and was folded in by the steward's decision of 4 December 2026.

## Where it sits

Candidate screening support, in the People Enablement domain of the Business Support Team. The shortlist goes to the requesting team's Membership & hiring, where the decision is made. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/candidate-screener`.
- Contributing: `bss:role/recruiting-partner-liaison` ("Hand-off of partner-sourced candidates into screening").
- On the team's side, in `pt:journey/member-hiring` stage 5: `pt:role/membership-coordinator`.
- On the requesting team's side, in `bss:journey/member-hiring` stage 5: `bss:role/bss-membership-coordinator`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, **in-house**. "AI filters against agreed criteria; a role reviews each result for fairness, and human review may be required by law (jurisdiction to check)." The last clause is a question, not a recorded rule (see Open questions).

For the hand-over, also from the graph: "AI writes the reasons each candidate passed; a role approves them before the team sees them".

## Starts when

A team with an open role asks Business Support to screen candidates for it. The request goes straight to Candidate screening support, not through Service request intake (decided 7 December 2026, steward survey People Enablement 1). Applications from candidates and shortlists from recruiting partners come into Candidate screening support (context map, section 3).

## Ends when

The result of the filtering has been handed back to the requesting team: the team holds the screened candidates, each with the reasons it passed the filter. What the team then decides is outside this capability. After delivery, Service usage recording records the screening as usage; the service desk holds no candidate data (People Enablement 1). Candidate screening support holds the applicant record during screening and carries out Records management & retention's rules on it (People Enablement 2; [applicant record keeping](applicant-record-keeping.md)).

## Exceptions

- No request from the team: no screening. Screening is a service a team asks for, not a step every hire passes through.
- The result does not bind the team. Business Support does not select a candidate or reject one on the team's behalf.
- Nothing from a background check is in the shortlist or its reasons: preliminary screening never includes one (decision of 4 December 2026).
- No reference check is part of preliminary screening: any reference check is part of the team's selection in Membership & hiring, and Business Support takes no part in selection (decided 7 December 2026, Product Team steward survey Management 4).
- Screening starts only against criteria checked against the published hiring practices and US federal equal-employment rules ([screening criteria definition](screening-criteria-definition.md); Team Management 2).
- For the Business Support Team's own roles, intake and the applicant record run from the first application; screening is added only when the team asks (Team Management 1).
- The selected person's applicant record goes to Human Resources from Candidate screening support on the team's hand-over notice, not with the shortlist and not through the team ([applicant record keeping](applicant-record-keeping.md); Management 3).
- Not decided, so not specified: a challenge to a screening result or its reasons; a change of framework or law while a screening is under way (recorded as gaps in the Business Support journeys); what the team is told about candidates who did not pass the filter, and whether it may consider them; a screening in which no candidate passed.

## Rules it depends on

- [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md) (bss, draft)
- [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (pt)
- [`../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (pt)
- [`../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (mgmt)

## Used by

- `pt:journey/member-hiring`, stage 5, "Preliminary screening of candidates (on request)"
- `bss:journey/candidate-screening-request`, stages 4 and 5 (stage 5 is the hand-over)
- `bss:journey/framework-or-law-change-realignment`, stage 4
- `bss:journey/new-team-hiring-readiness`, stage 3
- `bss:journey/member-hiring`, stage 5, "Preliminary screening of candidates (on request)"
- `mgmt:journey/mgmt-member-hiring`, stage 5
- `tech:journey/graduate-intake`, stage 1
- `tech:journey/member-hiring`, stage 5

## Specification

[`../specifications/preliminary-candidate-screening.feature`](../specifications/preliminary-candidate-screening.feature)

## Contract

[`../contracts/preliminary-candidate-screening.md`](../contracts/preliminary-candidate-screening.md) (draft)

## Evidence

Outside evidence gathered on 4 December 2026 (how-to step 17), at US federal and Canadian federal level only. Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it.

- [`bss:rag/research-note-selection-and-applicant-records`](../../../business-support/rag/sources/research-notes/selection-and-applicant-records.md): research note on selection of candidates and applicant records, with its sources listed in the Business Support RAG manifest. For the reasons handed over with the shortlist: finding 9 (US federal: a selection practice with disparate impact must be job-related and consistent with business necessity), which bears on what "reasons" would need to show; finding 15 (US federal: hiring records an employer makes or keeps are preserved for a minimum period), which bears on the reasons once written.
- [`mgmt:rag/research-note-background-checks`](../../../management/rag/sources/research-notes/background-checks.md): research note on background checks on a person to be hired, with its sources listed in the Management RAG manifest.

Still missing: the US states and Canadian provinces involved, so no state, provincial or local rule is covered; any rule on human review of an automated screening result (research note, Gaps).

## Open questions

1. Is human review of each screening result required by law, and where? The graph raises it, and its mode has a role approve the result and the reasons before the team sees them; no source in the RAG states a legal requirement. It depends on US federal law and on the states where candidates and the role are located, which are not listed; Canada to be checked after.
2. The criteria sit in the candidate capability `bss:capability/screening-criteria-definition`. *Decided 7 December 2026 (Team Management 2):* they are checked against the published hiring practices and US federal equal-employment rules before screening starts, by the screening role in Candidate screening support, which asks Regulatory & compliance advisory only when unsure. State rules are not covered (states not listed); Canada after.
3. *Decided (4 December 2026):* a background check is never part of preliminary screening; it sits in the Management Team's Human Resources domain, after the team has selected ([pre-employment background check](../../../management/knowledge-catalog/capabilities/pre-employment-background-check.md)). *Decided 7 December 2026 (Product Team steward survey Management 4):* a reference check is not part of screening either; any reference check is part of the team's selection.
4. Privacy & data protection supplies "privacy requirements for candidate data" (graph). Those requirements are not written; they belong to the Data Management & Security domain (`bss-data-management-security`). *Decided 7 December 2026 (People Enablement 2):* Candidate screening support, not a restricted repository held by Records management & retention, holds the applicant record during screening.
5. `pt:journey/member-hiring` stage 5 uses this capability but not `screening-criteria-definition`, which the Business Support, Technical and Management hiring journeys use at the same stage. Either the stage should use it or this capability's description should be read as covering it.
6. Where job adverts are published, and where that sits, is not placed in any domain map.
7. May the team consider a candidate the filter did not pass, and what is it told about such candidates? See the policy's open questions.
8. What the "reasons" must contain, and whether they are kept in the applicant record. They are personal data about each candidate.
9. A screening in which no candidate passed the filter: no source says what is handed over.
10. A challenge to the shortlist or its reasons (`bss:journey/screening-challenge-review`, stage 1 gap: no capability receives one).
11. *Settled in part 10 December 2026 (third open register, bss3-028):* the Business Support, Technical and Management Teams' own hiring asks for screening as a Product Team does (Q-112): from each team's own selection capability with its own events, on new rows from its Membership & hiring to Candidate screening support. Business Support approves nothing about the request. *Settled in part 11 December 2026 (fourth open register, bss4-014 and mgmt4-043):* the rows are drawn and their cross-domain contracts written; the Business Support and Management request events are named. *Settled 11 December 2026 (fifth open register, tech5-044 A, bss5-026; The Board, R-04):* the Technical Team's request event is `tech:event/member-selection/candidate-screening-requested`, sent by `tech:role/membership-coordinator`.

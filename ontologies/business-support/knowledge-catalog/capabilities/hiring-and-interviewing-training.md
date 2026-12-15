---
id: bss:catalog/capability/hiring-and-interviewing-training
status: accepted
steward: bss:role/people-practice-trainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/hiring-and-interviewing-training]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, mgmt:rag/organizational-operating-model, bss:rag/research-note-selection-and-applicant-records, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 3; 4; 5), ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-047)]
---

# Hiring and interviewing training and materials

Trains teams in how to hire and interview, and publishes the materials they use, so they can run their own hiring.

## Where it sits

People-practice training & materials, in the People Enablement domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/people-practice-trainer`.
- Contributing: `bss:role/candidate-screener` ("Screening guides built on the same hiring practices").
- On the team's side, in `pt:journey/member-hiring` stage 6: `pt:role/membership-coordinator` and `pt:role/consensus-facilitator`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, with **AI-assisted** as a secondary mode; **in-house**. "AI drafts and updates materials and self-serve training; a role approves each release, and live sessions need a person with AI help."

## Starts when

A team asks for hiring or interviewing training or materials, typically ahead of filling a vacancy; or the team picks up the published materials when it interviews (in `pt:journey/member-hiring`, stage 6). The materials are also revised when an employment obligation they rest on changes: People-practice training & materials reads the Management Team's Compliance published obligations register directly and asks Regulatory & compliance advisory only when it needs an explanation; revision does not wait for one (decided 7 December 2026, steward survey People Enablement 3).

## Ends when

The team's members have been trained and hold the current materials. The interviewing and the selection that follow are the team's own.

## Exceptions

- Business Support takes no part in the selection. The team interviews and selects; it decides by consensus.
- The materials follow the Management Team's role and pay frameworks; where they differ, `bss:capability/role-and-pay-framework-alignment` corrects them.
- Screening follows the same practices teams are trained in (context map, section 1, "screening guides").
- Programmes and materials from outside training providers come through an anti-corruption layer (context map, section 3); adapting them is a separate candidate capability.
- Privacy: the people-practice trainer works from Privacy & data protection's published requirements, asks the Privacy officer when unsure, and checks each release against them at approval. Revision may go ahead while no requirement is published (People Enablement 4).
- Publication: People-practice training & materials publishes and versions each release itself, marks a release "under revision" when an obligation it rests on changes, and tells teams and screeners what changed. Service catalog publication lists the service only and changes only if the service changes (People Enablement 5).

## Rules it depends on

- [`../policies/people-practice-materials-follow-management-frameworks.md`](../policies/people-practice-materials-follow-management-frameworks.md) (bss, draft)
- [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md) (bss, draft): the same principle, Business Support equips and the team decides.
- [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (pt)
- [`../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (pt)
- [`../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (mgmt)
- [`../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (mgmt)

## Used by

- `pt:journey/member-hiring`, stage 6, "Interviewing and selection of the candidate by the team"
- `bss:journey/hiring-practice-training`, stages 2, 4 and 5
- `bss:journey/people-practice-materials-upkeep`, stages 4 and 5
- `bss:journey/framework-or-law-change-realignment`, stages 3 and 5
- `bss:journey/screening-challenge-review`, stage 4
- `bss:journey/new-team-hiring-readiness`, stage 2
- `bss:journey/marketing-training-cycle`, stage 2
- `bss:journey/anonymised-pattern-sharing`, stage 3
- `bss:journey/member-hiring`, stage 6
- `mgmt:journey/hiring-procedure-maintenance`, stage 4

## Specification

[`../specifications/hiring-and-interviewing-training.feature`](../specifications/hiring-and-interviewing-training.feature)

## Contract

[`../contracts/hiring-and-interviewing-training.md`](../contracts/hiring-and-interviewing-training.md) (draft)

## Evidence

Outside evidence gathered on 4 December 2026 (how-to step 17), at US federal and Canadian federal level only. Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it.

- [`bss:rag/research-note-selection-and-applicant-records`](../../../business-support/rag/sources/research-notes/selection-and-applicant-records.md): research note on selection of candidates and applicant records, with its sources listed in the Business Support RAG manifest.

Still missing: the US states and Canadian provinces involved, so no state, provincial or local rule is covered.

## Open questions

1. `pt:journey/member-hiring` stage 6 lists `bss:role/people-practice-trainer` among the roles of "Interviewing and selection of the candidate by the team". If that means the trainer takes part in interviews or selection, it conflicts with "the team makes the hiring decision". This entry reads it as: the trainer equips the team before it interviews. To confirm.
2. Is training required before a team may interview, or offered? No source makes it a condition, and a condition would be an approval gate, which the context-map rules exclude. This entry treats it as offered.
3. What the materials must say about lawful interviewing and selection (questions that may or may not be asked, equal-employment rules) needs outside sources not in the RAG, and depends on the US states involved, which are not listed.
4. The corporate hiring procedures the training must reflect are not yet defined (operating model: "To define: ... hiring and transfer procedures").
5. *Decided 7 December 2026 (People Enablement 5):* publishing, versioning, the "under revision" mark and telling teams and screeners what changed sit in People-practice training & materials, not in Service catalog publication. The operation `record-release-under-revision` sets the mark (open register bss-090) and approval carries the notice. *Decided 10 December 2026 (open register bss2-047):* every read of a release marked "under revision" succeeds and returns the release with its mark, with `bss.not-ready.materials-release-under-revision` as a notice, not a refusal.

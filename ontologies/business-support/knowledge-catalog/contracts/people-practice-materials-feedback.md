---
id: bss:catalog/contract/people-practice-materials-feedback
status: accepted
steward: bss:role/people-practice-trainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/people-practice-materials-feedback
graph_nodes: [bss:capability/people-practice-materials-feedback]
sources: [bss:catalog/capability/people-practice-materials-feedback, bss:catalog/specification/people-practice-materials-feedback, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 6 and 7), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-030, bss-031, bss-038), ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-040), ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-042), ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-053)]
---

# People-practice materials feedback: capability contract

Promises that feedback on the people-practice materials from teams and screeners is collected, and that the training gaps it shows are stated for the people-practice trainer. It sits in People-practice training & materials. It revises no material and buys no programme.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Team feedback on the materials | What a team found about the materials it used | Membership & hiring (Product Team); the row "people-practice training", two-way (People Enablement 6) | no | when a team gives feedback |
| Technical Team's aggregated feedback on the materials and training | Feedback on Business Support's people-practice materials and training only, aggregated, with no member names and no assessment, development-plan or coaching content | Mentoring & skill growth (Technical Team), from `tech:capability/learning-effectiveness-review`, on the context-map row from Mentoring & skill growth to People-practice training & materials (open register bss2-042) | no | when the Technical Team gives feedback |
| Screener feedback on the materials and guides | What screeners found about the screening guides | Candidate screening support (`bss:role/candidate-screener`); same domain | no | when a screener gives feedback |
| Scheduled review point | That the review of the materials falls due | `bss:journey/people-practice-materials-upkeep`, trigger | no | for the scheduled review |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Feedback held on the materials | The collected and grouped feedback | `bss:role/people-practice-trainer`; the materials capabilities in the same subdomain | no |
| Stated training gap | What people-practice training is asked for and in-house material does not cover | External training programme sourcing (same subdomain); for stage 1 of `bss:journey/external-training-programme-adoption` | no |

## Preconditions

1. Feedback has been given on the materials, or the scheduled review has fallen due (scenarios "A team's feedback on the materials is collected" and "A screener's feedback on the screening guides is collected").
2. For a stated gap: feedback has been collected that shows something in-house material does not cover (scenario "A training gap is identified from the feedback").

## Guarantees

1. Feedback from teams (among them the Technical Team's aggregated report) and screeners is held for the people-practice trainer and names no member (scenarios "A team's feedback on the materials is collected", "A screener's feedback on the screening guides is collected"; the Technical Team's aggregated report as open register bss2-042 states it, with no scenario of its own).
2. A training gap, as the Business Support glossary defines it (open register bss2-040: a need for people-practice training, shown by feedback from teams or screeners on the materials, that the current in-house people-practice materials do not cover; stated by the people-practice trainer and naming no member), is stated by the people-practice trainer and is available to External training programme sourcing; no gap is measured against a member's assessed need (scenarios "A training gap is identified from the feedback" and "The people-practice trainer decides what the feedback shows").
3. Feedback is available to the alignment of the materials with the published frameworks (scenario "Feedback comes before alignment of the materials with the frameworks").
4. No feedback of the Technical Team's own members is collected here; feedback on a member's own development stays in the Technical Team (scenario "The Technical Team's own members' feedback is not collected here"; open register bss-038, bss2-042).
5. Feedback is reviewed every quarter and at each scheduled review of the materials (scenario "Feedback is reviewed every quarter"; third open register, P-04).
6. Each piece of feedback is kept 2 years, then deleted; grouped summaries are kept as long as the materials version they changed (scenario "Feedback is deleted after 2 years and its summary kept with the materials version"; third open register, P-04).
7. A legal hold pauses the 2-year deletion: a piece of feedback a legal hold covers is skipped and not deleted while the hold applies (scenario "A legal hold pauses the deletion of feedback"; fifth open register, bss5-053).

## Error behaviour

| Code | When | Guarantee |
| --- | --- | --- |
| `bss.declined.records-under-legal-hold` | A legal hold covers a piece of feedback that has reached its 2 years; that piece is skipped and not deleted while the hold applies | 7 (fifth open register, bss5-053) |

`bss.undecided.training-gap-not-defined` is retired from this contract: what a training gap is was decided (open register bss2-040).

## Rules enforced

No rule entry. Guarantee 1 follows the principle that Business Support holds nothing about an individual here. Guarantees 5 and 6 carry The Board's policy answer P-04 (third open register, 10 December 2026; draft, written in the capability entry, no policy entry of its own yet).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/people-practice-materials-feedback` | precedes | `bss:capability/role-and-pay-framework-alignment` | Feedback comes before alignment (People Enablement 6) |
| `bss:capability/people-practice-materials-feedback` | precedes | `bss:capability/external-training-programme-sourcing` | The gap comes before the search (People Enablement 7) |

Both edges already exist in the graph.

## Links

- Capability entry: [`../capabilities/people-practice-materials-feedback.md`](../capabilities/people-practice-materials-feedback.md)
- Specification: [`../specifications/people-practice-materials-feedback.feature`](../specifications/people-practice-materials-feedback.feature)
- Decisions: steward survey People Enablement 6 and 7; open register bss-030, bss-031, bss-038.
- Cross-domain contracts it relies on: [`people-practice-training-materials-to-membership-hiring-training.md`](people-practice-training-materials-to-membership-hiring-training.md) carries the "people-practice training" row for hiring and interviewing only; extending it to feedback is for a later run. For the Technical Team: one cross-domain contract from Mentoring & skill growth (`tech:capability/learning-effectiveness-review`) to People-practice training & materials, carrying only aggregated feedback on Business Support's materials and training (open register bss2-042); it sits in the Technical Team's catalog and is written: `tech:catalog/contract/mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback`.

## Open questions

1. *Decided 10 December 2026 (open register bss2-040):* a training gap is defined in the Business Support glossary (guarantee 2). *Decided 10 December 2026 (third open register, P-04):* feedback is reviewed every quarter and at each scheduled review (guarantee 5).
2. Whether the cross-domain contract for the row "people-practice training" is widened to carry Product Team feedback in. *Decided for the Technical Team (open register bss2-042):* one narrowed contract and one context-map row in both teams' maps.
3. *Decided 10 December 2026 (third open register, P-04):* how long feedback is kept (guarantee 6). *Carried 11 December 2026 (fourth open register, bss4-036):* the tool design's `delete-expired-feedback` deletes each piece when its 2 years have passed and keeps the grouped summary with its materials version. *Decided 11 December 2026 (fifth open register, bss5-053):* a legal hold pauses the deletion (guarantee 7); held pieces are skipped and the operation declines with `bss.declined.records-under-legal-hold`. Still open: Records management & retention's schedule listing the period (bss5-030) is for `bss-data-management-security`.

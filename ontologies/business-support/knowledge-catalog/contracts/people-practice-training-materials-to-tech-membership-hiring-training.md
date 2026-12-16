---
id: bss:catalog/contract/people-practice-training-materials-to-tech-membership-hiring-training
status: accepted
steward: bss:role/people-practice-trainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/people-practice-training-materials
  to: tech:subdomain/membership-hiring
  carries: a request for hiring-practice training from the Technical Team's Membership & hiring; the training and materials back
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md]
graph_nodes: [bss:subdomain/people-practice-training-materials, tech:subdomain/membership-hiring]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md, bss:catalog/capability/hiring-and-interviewing-training, bss:catalog/contract/hiring-and-interviewing-training, bss:catalog/policy/people-practice-materials-follow-management-frameworks, bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training, ontologies/business-support/domain-models/decisions-steward-survey.md (bss3-028), ontologies/management/domain-models/reviews/open-register-4/register-business-support.md (bss4-014), ontologies/management/domain-models/reviews/open-register-4/ROUND-2-OUTCOME.md (C11), ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-044), ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (R-04)]
---

# People-practice training & materials to Membership & hiring (Technical Team), training: cross-domain contract

Promises the Technical Team hiring and interviewing training on request and the current released materials, the same service a Product Team gets, on the Technical Team's own row (third open register, bss3-028). Written in the fourth open register (bss4-014).

## Context-map link realized

- Business Support context map, Technical Team: "People-practice training & materials | A request for hiring-practice training from the Technical Team's Membership & hiring; the training and materials back (open register 3, bss3-028) | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Technical context map, Business Support Team: "Membership & hiring | A request for hiring-practice training, to People-practice training & materials; the training and materials back (open register 3, bss3-028) | Two-way" (`ontologies/technical/domain-models/context-map.md`).

The two maps agree. The separate row that carries feedback on the materials from Mentoring & skill growth (bss2-042) is not this contract.

## Owner

People-practice training & materials (Business Support Team, People Enablement) owns the training and materials. Membership & hiring (Technical Team) is its customer. What the materials say about roles and pay is the Management Team's. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Hiring and interviewing training | Training of the members who asked | no | When the team asks. Event `bss:event/hiring-and-interviewing-training/training-delivered`, emitted by `record-training-delivered` |
| Hiring and interviewing materials, with release version and any "under revision" mark | The current released materials | no | Published; picked up with no request. Event `bss:event/hiring-and-interviewing-training/current-materials`, emitted by `approve-materials-release` |

One `events` entry per contract for each event, as bss4-044 A.

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Request for training | That the team wants training; no candidate data | no | For training; the materials need no request. The Technical Team's own event, from its own selection capability (bss3-028): `tech:event/member-selection/hiring-practice-training-requested` (fifth open register, tech5-044 A; emitted in member-selection.yaml). Sent by `tech:role/membership-coordinator` after the team's consensus to ask (The Board, R-04, 11 December 2026) |

## Permitted interactions

This is a **service the team requests**, with materials published for any team. Training is offered, never a condition of interviewing or of the selection.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Membership & hiring (Technical Team) | Ask for training, or not; use the materials; interview and select by consensus | Hand the selection to Business Support |
| People-practice training & materials | Train the members who ask; release materials aligned with the frameworks | Take part in the selection; state a role or pay rate the framework does not state; make training a condition of hiring |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| People-practice materials | Business Support | |
| Role and pay frameworks | Management | Owned by the Management Team |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| No framework is published for the role | `bss.not-ready.frameworks-not-published` | Takes it to Talent acquisition (Management Team) |
| The team asks Business Support to take part in the selection | `bss.declined.selection-stays-with-team` | Selects by consensus itself |

## Links

- Capability contract: [`hiring-and-interviewing-training.md`](hiring-and-interviewing-training.md). Technical side: `ontologies/technical/tools/operations/member-selection.yaml`, written by `tech-team-management` (tech5-044 A).
- The Product Team's version: [`people-practice-training-materials-to-membership-hiring-training.md`](people-practice-training-materials-to-membership-hiring-training.md).

## Open questions

1. *Settled 11 December 2026 (fifth open register, tech5-044 A, bss5-026):* the Technical Team's request event is `tech:event/member-selection/hiring-practice-training-requested`; `hiring-and-interviewing-training.yaml` consumes it.
2. *Decided 11 December 2026 (The Board, R-04):* `tech:role/membership-coordinator` is accountable for the request and calls it, after the team's consensus to ask; `tech:role/talent-pathway-steward` contributes input on mentor and capability needs.

---
id: bss:catalog/contract/people-practice-training-materials-to-mgmt-membership-hiring-training
status: accepted
steward: bss:role/people-practice-trainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/people-practice-training-materials
  to: mgmt:subdomain/membership-hiring
  carries: a request for hiring-practice training from the Management Team's Membership & hiring; the training and materials back
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/people-practice-training-materials, mgmt:subdomain/membership-hiring]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, bss:catalog/capability/hiring-and-interviewing-training, bss:catalog/contract/hiring-and-interviewing-training, bss:catalog/policy/people-practice-materials-follow-management-frameworks, bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training, mgmt:catalog/contract/common-member-selection, ontologies/business-support/domain-models/decisions-steward-survey.md (bss3-028), ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-043), ontologies/management/domain-models/reviews/open-register-4/register-business-support.md (bss4-014)]
---

# People-practice training & materials to Membership & hiring (Management Team), training: cross-domain contract

Promises the Management Team hiring and interviewing training on request and the current released materials, the same service a Product Team gets, on the Management Team's own row (third open register, bss3-028). Written in the fourth open register (bss4-014).

## Context-map link realized

- Business Support context map, Management Team: "People-practice training & materials | A request for hiring-practice training from the Management Team's Membership & hiring; the training and materials back (open register 3, bss3-028) | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Management context map, Business Support Team: "Membership & hiring | A request for hiring-practice training for the Management Team, to People-practice training & materials; the training and materials back (open register 3, bss3-028) | Two-way" (`ontologies/management/domain-models/context-map.md`).

The two maps agree. The Management Team also publishes the role and pay frameworks the materials follow, on a separate row from Talent acquisition; that is not this contract.

## Owner

People-practice training & materials (Business Support Team, People Enablement) owns the training and materials. Membership & hiring (Management Team) is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Hiring and interviewing training | Training of the members who asked | no | When the team asks. Event `bss:event/hiring-and-interviewing-training/training-delivered`, emitted by `record-training-delivered` |
| Hiring and interviewing materials, with release version and any "under revision" mark | The current released materials | no | Published; picked up with no request. Event `bss:event/hiring-and-interviewing-training/current-materials`, emitted by `approve-materials-release` |

One `events` entry per contract for each event, as bss4-044 A.

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Request for training | That the team wants training; names only the members who ask, no candidate data | no | For training; the materials need no request. The Management Team's own event `mgmt:event/member-selection/training-requested`, from `mgmt:operation/member-selection/request-training` (fourth open register, mgmt4-043) |

## Permitted interactions

This is a **service the team requests**, with materials published for any team. Training is offered, never a condition of interviewing or of the selection.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Membership & hiring (Management Team) | Ask for training, or not; use the materials; interview and select by consensus | Hand the selection to Business Support |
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

- Capability contract: [`hiring-and-interviewing-training.md`](hiring-and-interviewing-training.md). Management side: `ontologies/management/tools/operations/member-selection.yaml` (mgmt4-043), written by `mgmt-team-management`.
- The Product Team's version: [`people-practice-training-materials-to-membership-hiring-training.md`](people-practice-training-materials-to-membership-hiring-training.md).

## Open questions

1. The request event id is the one agreed for mgmt4-043; *Settled:* `mgmt:operation/member-selection/request-training` emits it (mgmt4-043, mgmt5-085).

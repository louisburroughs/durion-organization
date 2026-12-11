---
id: bss:catalog/contract/people-practice-training-materials-to-bss-membership-hiring-training
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/people-practice-training-materials
  to: bss:subdomain/membership-hiring
  carries: a request for training from the team itself; the training and materials back
  maps: [ontologies/business-support/domain-models/context-map.md]
graph_nodes: [bss:subdomain/people-practice-training-materials, bss:subdomain/membership-hiring]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/hiring-and-interviewing-training, bss:catalog/contract/hiring-and-interviewing-training, bss:catalog/policy/people-practice-materials-follow-management-frameworks, bss:catalog/contract/member-selection, bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training, ontologies/business-support/domain-models/decisions-steward-survey.md (bss3-028), ontologies/management/domain-models/reviews/open-register-4/register-business-support.md (bss4-014)]
---

# People-practice training & materials to Membership & hiring (Business Support Team), training: cross-domain contract

Promises the Business Support Team, when it hires for itself, hiring and interviewing training on request and the current released materials, the same service a Product Team gets (`people-practice-training-materials-to-membership-hiring-training`), on the team's own row (third open register, bss3-028). Written in the fourth open register (bss4-014).

## Context-map link realized

- Business Support context map, links between domains: "Membership & hiring | People-practice training & materials | a request for training from the team itself" (`ontologies/business-support/domain-models/context-map.md`).

Both subdomains are in the Business Support Team, so the link appears in one map only. The row names the request; this contract reads the training and materials as what comes back, as on the Technical and Management rows.

## Owner

People-practice training & materials (People Enablement) owns the training and materials. Membership & hiring (Team Management) is its customer. What the materials say about roles and pay is the Management Team's (`bss:catalog/policy/people-practice-materials-follow-management-frameworks`). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Hiring and interviewing training | Training of the members who asked | no | When the team asks. Event `bss:event/hiring-and-interviewing-training/training-delivered`, emitted by `record-training-delivered` |
| Hiring and interviewing materials, with release version and any "under revision" mark | The current released materials | no | Published; picked up with no request. Event `bss:event/hiring-and-interviewing-training/current-materials`, emitted by `approve-materials-release` |

One `events` entry per contract for each event, as bss4-044 A.

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Request for training | That the team wants training; names only the members who ask, no candidate data | no | For training; the materials need no request. The team's own event `bss:event/member-selection/training-requested`, from `bss:operation/member-selection/request-training` (event id named in the fourth open register, bss4-014; a Proposal until agreed with `bss-team-management`, who emits it) |

## Permitted interactions

This is a **service the team requests**, with materials published for any team. Training is offered, never a condition of interviewing or of the selection (bss3-028).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Membership & hiring (Business Support Team) | Ask for training, or not; use the materials; interview and select by consensus | Hand the selection to People-practice training & materials |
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
| The team asks People-practice training & materials to take part in the selection | `bss.declined.selection-stays-with-team` | Selects by consensus itself |

## Links

- Capability contracts: [`hiring-and-interviewing-training.md`](hiring-and-interviewing-training.md); [`member-selection.md`](member-selection.md) (the team's side).
- The Product Team's version: [`people-practice-training-materials-to-membership-hiring-training.md`](people-practice-training-materials-to-membership-hiring-training.md).

## Open questions

1. The event id `bss:event/member-selection/training-requested` mirrors the Product Team's and the Management Team's (mgmt4-043). It is a Proposal until `bss-team-management` adds the `emits` entry to `member-selection.yaml`.
2. The `member-selection` tool design gives the request input "Which members want training" as personal data and the request output as not; this contract follows the output.

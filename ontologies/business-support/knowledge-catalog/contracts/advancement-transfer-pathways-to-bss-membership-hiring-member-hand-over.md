---
id: bss:catalog/contract/advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/advancement-transfer-pathways
  to: bss:subdomain/membership-hiring
  carries: for a member the Business Support Team has selected and who consents to the move, the hand-over of the member's skills and remaining development needs, with the member taking part
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md]
graph_nodes: [tech:subdomain/advancement-transfer-pathways, bss:subdomain/membership-hiring]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md, bss:catalog/capability/member-selection, bss:catalog/contract/member-selection, tech:catalog/contract/member-transfer-handover, tech:catalog/contract/advancement-transfer-pathways-to-membership-hiring-member-hand-over, tech:catalog/contract/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over, ontologies/management/domain-models/reviews/open-register-4/ROUND-2-OUTCOME.md (C50), ontologies/management/domain-models/reviews/open-register-5/register-business-support.md (W row bss5-022)]
---

# Advancement & transfer pathways to Membership & hiring (Business Support), member hand-over: cross-domain contract

Promises the Business Support Team, when it has selected a Technical Team member who consents to the move, a hand-over of what it needs to know about the member's skills and remaining development needs, made with the member taking part. It decides no transfer and approves nothing: selecting the member is the Business Support Team's own hiring decision (K-03, K-04; pt4-037). Written for the fifth open register (W row bss5-022, C50), in the same form and with the same event ids as the Technical Team's contracts for the Product Team (tech4-070) and the Management Team (C51); draft.

## Context-map link realized

- Business Support Team context map, Technical Team table, row "Membership & hiring": "Members available for selection, from Advancement & transfer pathways; views on advancement and transfer criteria back; for a member the team has selected and who consents to the move, the hand-over of the member's skills and remaining development needs, with the member taking part" (C50).
- Technical Team context map: the mirror row from Advancement & transfer pathways.

Whether both maps carry the row two-way is for `context-map-cartographer` (C50: "row widened to two-way").

## Owner

Advancement & transfer pathways (Technical Team, Talent Development) owns the meaning of the hand-over, as in its contracts for the other teams. Membership & hiring (Business Support Team, Team Management) is its customer. The contract is written in the Business Support catalog because the fifth open register gave it to `bss-team-management` (bss5-022). (A subdomain says where the responsibility lives; the roles are named below.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The hand-over to the receiving team | What the Business Support Team needs to know about the member's skills and remaining development needs, leaving out any part the member still objects to, with any short statement the member adds (tech4-071). Event `tech:event/member-transfer-handover/hand-over-made-to-receiving-team`, emitted by `tech:operation/member-transfer-handover/hand-over-skills-and-development-needs` (tech4-069) | yes; held in Advancement & transfer pathways, and by the Business Support Team once handed over | Once the Business Support Team has selected the member, the member consents, and the hand-over is made with the member taking part |
| That the member has declined the move | Only that the member has declined; no reasons (tech4-071). Event `tech:event/member-transfer-handover/member-declined-move` (tech5-043) | yes | When the member declines; the selection then ends |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The Business Support Team's selection | That the team has selected the member by its own consensus, like any other candidate; selecting a member is a hiring decision (K-03, K-04; pt4-037). Recorded by `bss:operation/member-selection/record-team-selection`. An input fact, not a request to approve | yes | Always; without it nothing is handed over |

No inbound event id is named (open question 1).

## Permitted interactions

This is a **service the Business Support Team uses once it has selected a member**. It is never an approval gate on either side.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Membership & hiring (Business Support Team): Business Support membership coordinator (`bss:role/bss-membership-coordinator`) | Receive and read the hand-over; decide, by the team's own consensus, whether to go ahead if a part the member objected to was left out; select someone else after a decline | Be handed anything about a member it has not selected or who has not consented; be told a member's reasons for declining |
| Advancement & transfer pathways (Technical Team): the roles its own contracts name (Mentor, Talent pathway steward, Capability assessor) | Hand over, with the member taking part, what the team needs to know; leave out what the member still objects to | Decide a move, adjust membership, or change role, pay, employment record or access; hand over a TMLU record; hold a decline against the member |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Hand-over (of a member) | Technical Team | Proposed term; not yet in the glossary |
| Selection (of a member) | Business Support Team | The team's own hiring choice by consensus |
| Remaining development needs | Technical Team | Proposed term; what the receiving team needs to know is open (open question 2) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A hand-over is asked for a member the team has not selected | `tech.not-ready.member-not-selected-by-receiving-team` | Selects the member through its own hiring first, or not at all |
| The member declines the move | `tech.withdrawn.member-declined-move` | The selection ends; the team may select someone else |
| A part of the summary the member still objects to is asked for | `tech.not-ready.hand-over-content-not-agreed-by-member` | Takes the rest; decides by its own consensus whether to go ahead without that part |
| The member has not taken part | `tech.not-ready.member-not-taking-part-in-hand-over` | Waits for the hand-over to be arranged with the member |
| More than skills and remaining development needs is asked for | `tech.undecided.hand-over-content-not-defined` | Nothing more is handed over; the open question is raised |

## Links

- Capability contracts on each side: [`member-selection.md`](member-selection.md); Technical side: [`member-transfer-handover`](../../../technical/knowledge-catalog/contracts/member-transfer-handover.md).
- The same hand-over to the Product Team and the Management Team: [`advancement-transfer-pathways-to-membership-hiring-member-hand-over`](../../../technical/knowledge-catalog/contracts/advancement-transfer-pathways-to-membership-hiring-member-hand-over.md), [`advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over`](../../../technical/knowledge-catalog/contracts/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over.md).
- Decisions: C-29 and K-26 (The Board, 10 December 2026); K-03, K-04; fourth open register C50, tech4-069, tech4-071, pt4-037; fifth open register tech5-043, bss5-022.

## Open questions

1. Which Business Support operation consumes the two events: no source names one. Candidates are `bss:operation/member-selection/record-team-selection` (for a decline) and `bss:operation/new-member-onboarding/check-new-member-arrival` (for the hand-over); a Proposal until agreed. Until then the tool check warns that no Business Support operation consumes them.
2. What the receiving team needs to know beyond skills and remaining development needs (`tech.undecided.hand-over-content-not-defined`).
3. `tech-talent-development` adds the `emits` entries for this contract to `member-transfer-handover.yaml`.

---
id: tech:catalog/contract/advancement-transfer-pathways-to-membership-hiring-member-hand-over
status: accepted
steward: tech:role/mentor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/advancement-transfer-pathways
  to: pt:subdomain/membership-hiring
  carries: for a member the team has selected and who consents to the move, the hand-over of the member's skills and remaining development needs, with the member taking part
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/advancement-transfer-pathways, pt:subdomain/membership-hiring]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, tech:catalog/capability/member-transfer-handover, tech:catalog/contract/member-transfer-handover, tech:catalog/specification/member-transfer-handover, tech:catalog/policy/transfer-needs-selection-by-the-receiving-team, pt:catalog/policy/team-selects-members-from-the-technical-team, pt:catalog/contract/technical-team-member-selection, ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-29), ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-069, tech4-070, tech4-071, pt4-037), ontologies/management/domain-models/reviews/open-register-4/ROUND-2.md (tech4-069, tech4-070, tech4-071)]
---

# Advancement & transfer pathways to Membership & hiring, member hand-over: cross-domain contract

Promises a Product Team that has selected a Technical Team member, and whose member consents to the move, a hand-over of what it needs to know about the member's skills and remaining development needs, made with the member taking part. It decides no transfer and approves nothing: the selection is the team's own.

## Context-map link realized

- Technical Team context map, section 4, Product Teams, row "Advancement & transfer pathways", two-way, widened in the fourth open register (tech4-070, 11 December 2026): "members available for selection; views on advancement and transfer criteria back; for a member the team has selected and who consents to the move, the hand-over of the member's skills and remaining development needs, with the member taking part (C-29)" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: the mirror row "Membership & hiring", widened the same way (`pt-management` agrees the mirror row; `ontologies/product-team/domain-models/context-map.md`).

Both maps carry the widened row (tech4-070). The Product Team row reads "Into the Product Team" and omits "views on advancement and transfer criteria back", while the Technical row is two-way; the direction mismatch is open, for `context-map-cartographer` with `pt-management`. Availability before the selection is a separate contract on the same row: [`advancement-transfer-pathways-to-membership-hiring-members-available-for-selection.md`](advancement-transfer-pathways-to-membership-hiring-members-available-for-selection.md).

## Owner

Advancement & transfer pathways (Technical Team, Talent Development) owns the meaning of the hand-over. Membership & hiring (Product Team) is its customer. (A subdomain says where the responsibility lives; the roles are named below.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The hand-over to the receiving team | What the team needs to know about the member's skills and remaining development needs, leaving out any part the member still objects to, with any short statement the member adds (tech4-071). Event `tech:event/member-transfer-handover/hand-over-made-to-receiving-team`, emitted by `tech:operation/member-transfer-handover/hand-over-skills-and-development-needs` (tech4-069) | yes; held in Advancement & transfer pathways, and by the team once handed over | Once the team has selected the member by consensus, the member consents, and the hand-over is made with the member taking part |
| That the member has declined the move | Only that the member has declined; no reasons (tech4-071). Event `tech:event/member-transfer-handover/member-declined-move`, emitted by the same operation when it stops on `tech.withdrawn.member-declined-move` (tech5-043, fifth open register, 11 December 2026) | yes | When the member declines; the selection then ends |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The team's selection | That the team has selected the member by its consensus (`pt:capability/technical-team-member-selection`, output "The team's selection"). Selecting a Technical Team member is a hiring decision: an escalated selection returns to the team with the Management Team's input, and nothing is handed over until the team reaches consensus (K-03, K-04; pt4-037). An input fact, not a request to approve | yes | Always; without it nothing is handed over |

No inbound event id is named: the Product Team side names its own (open question 1).

## Permitted interactions

This is a **service the Product Team uses once it has selected a member**. It is never an approval gate on either side (context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Membership & hiring (Product Team): Membership coordinator (`pt:role/membership-coordinator`) | Receive and read the hand-over; decide, by the team's consensus, whether to go ahead if a part the member objected to was left out (that is its own decision about its selection); select someone else after a decline | Be handed anything about a member it has not selected or who has not consented; be told a member's reasons for declining |
| Advancement & transfer pathways: Mentor (`tech:role/mentor`) makes the hand-over; Talent pathway steward (`tech:role/talent-pathway-steward`) coordinates with the team and tells it of a decline; Capability assessor (`tech:role/capability-assessor`) gives the summary | Hand over, with the member taking part, what the team needs to know; leave out what the member still objects to | Decide a transfer, adjust membership, or change role, pay, employment record or access; hand over a TMLU record; hold a decline against the member |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Transfer hand-over | Technical Team | In the glossary (draft) |
| Selection (of a member) | Product Team | The team's consensus choice; a hiring decision (pt4-037) |
| *Proposed.* Remaining development needs | Technical Team | In the glossary (draft); what the team needs to know is open (open question 2) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A hand-over is asked for a member the team has not selected | `tech.not-ready.member-not-selected-by-receiving-team` | Selects the member by its own consensus first, or not at all |
| The member declines the move | `tech.withdrawn.member-declined-move` | The selection ends; the team may select someone else |
| A part of the summary the member still objects to is asked for | `tech.not-ready.hand-over-content-not-agreed-by-member` | Takes the rest; decides by its own consensus whether to go ahead without that part |
| *Proposed.* The member has not taken part | `tech.not-ready.member-not-taking-part-in-hand-over` | Waits for the hand-over to be arranged with the member |
| *Proposed.* More than skills and remaining development needs is asked for | `tech.undecided.hand-over-content-not-defined` | Nothing more is handed over; the open question is raised |

## Links

- Capability contracts on each side: [`member-transfer-handover.md`](member-transfer-handover.md); Product Team side: `pt:catalog/contract/technical-team-member-selection`.
- Specification: [`../specifications/member-transfer-handover.feature`](../specifications/member-transfer-handover.feature)
- Rules: [`../policies/transfer-needs-selection-by-the-receiving-team.md`](../policies/transfer-needs-selection-by-the-receiving-team.md); [`team-selects-members-from-the-technical-team`](../../../product-team/knowledge-catalog/policies/team-selects-members-from-the-technical-team.md)
- Decisions: C-29 (The Board, 10 December 2026); fourth open register tech4-069 (event id), tech4-070 (this row and contract), tech4-071 (decline and objection), pt4-037 (a selection is a hiring decision); fifth open register tech5-043 (decline event).

## Open questions

1. *Closed in part:* the Product Team side consumes `member-declined-move` on this contract (`technical-team-member-selection.yaml`, operation `record-team-selection`). Still open, for `pt-management` to add: no Product Team operation consumes `hand-over-made-to-receiving-team`, and no event carries the selection. Until then the tool check warns that no operation consumes the event.
2. What the receiving team "needs to know", who in the team may see it and for how long (`member-transfer-handover` contract, open question 4). No law is stated: the research note on sharing members' information inside the company (E-05) is not yet in the RAG, and the states involved are not listed (E-02, parked). US federal law first, then the states; Canada federal and provincial law differs.
3. The same hand-over to the Management Team (C51) has its own contract with the same event ids: [`advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over.md`](advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over.md) (tech5-045). The hand-over to the Business Support Team (C50) has its own contract with the same event ids: [`advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over`](../../../business-support/knowledge-catalog/contracts/advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over.md) (bss5-022).
4. The personal-data flags have not been reviewed by Data Management & Security (tech4-035).

---
id: tech:catalog/contract/advancement-transfer-pathways-to-membership-hiring-members-available-for-selection
status: accepted
steward: tech:role/talent-pathway-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/advancement-transfer-pathways
  to: pt:subdomain/membership-hiring
  carries: members available for selection
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/advancement-transfer-pathways, pt:subdomain/membership-hiring]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, tech:catalog/capability/transfer-candidate-availability, tech:catalog/specification/transfer-candidate-availability, tech:catalog/policy/transfer-needs-selection-by-the-receiving-team, pt:catalog/policy/team-selects-its-own-members]
---

# Advancement & transfer pathways to Membership & hiring, members available for selection: cross-domain contract

Promises a Product Team a view of the Technical Team members who are ready and available for it to select, and leaves the selection to the team.

## Context-map link realized

- Technical Team context map, section 4, Product Teams: "Advancement & transfer pathways | members available for selection; views on advancement and transfer criteria back; for a member the team has selected and who consents to the move, the hand-over of the member's skills and remaining development needs, with the member taking part (C-29; fourth open register, tech4-070) | Two-way" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: "Membership & hiring | members available for selection; for a member the team has selected and who consents to the move, the hand-over of the member's skills and remaining development needs, with the member taking part (C-29; fourth open register, tech4-070) | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

This contract realizes the first part of the row only, members available for selection; the hand-over has its own contract. Both rows carry members available for selection; the Technical row is two-way (views on the criteria back), the Product Team row reads "Into the Product Team" (direction mismatch open, for `context-map-cartographer`).

The Technical context map has the same row out to the Business Support Team. The Business Support context map mirrors it (C50); this contract does not cover that side.

## Owner

Advancement & transfer pathways (Technical Team, Talent Development) owns the meaning of "members available for selection". Membership & hiring (Product Team) is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Members available for selection | Which Technical Team members have been found ready and are available, each with the profile the member and the Talent pathway steward confirmed | yes; held in Advancement & transfer pathways, and by the team once shown | Once a ready member's listing is approved |
| That none is ready | That no available member matches the need the team asked about | no | In answer to the team's need |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The team's need | Which need the team is looking to meet (`tech:journey/candidate-request-from-receiving-team`, stage 1) | no | When the team asks for matching members; not needed to see who is available |
| *Proposed.* That the team has selected a member | That the team's selection has fallen on an available member (`tech:journey/membership-adjustment-after-transfer`, stage 1, "Notice of the selection") | yes | Open: no source says how it is told or what it ends |

## Permitted interactions

This is a **service the Product Team uses as it sees fit**. It is never a routine approval gate (context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Membership & hiring (Product Team) | See who is available; ask which members match a need; select a member, or none | Be required to select a member (Technical journey map: "no team can be required to select a member") |
| Advancement & transfer pathways | Make ready members available; say that none is ready | Select, assign or place a member, or decide a transfer (`tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`); *Proposed:* show what the member has not confirmed |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Member available for selection | Technical Team | In the glossary (draft) |
| Ready member | Technical Team | In the glossary (draft) |
| *Proposed.* Availability profile | Technical Team | In the glossary (draft); what it holds is open |
| *Proposed.* Selection (of a member) | Product Team | The team's consensus choice; how a team selects from the Technical Team is not yet defined |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* No available member matches the team's need | `tech.not-found.no-ready-member-available` | Its own choice: hire within corporate procedures, or ask again later |
| The team asks to have a member assigned or placed | `tech.declined.transfer-decided-by-receiving-team` | Selects the member itself |
| *Proposed.* A member the team is considering is no longer available | `tech.withdrawn.member-no-longer-available` | Chooses among the members still available |

## Links

- Capability contracts on each side: [`transfer-candidate-availability.md`](transfer-candidate-availability.md); Product Team side: [`technical-team-member-selection`](../../../product-team/knowledge-catalog/contracts/technical-team-member-selection.md).
- Specifications: [`../specifications/transfer-candidate-availability.feature`](../specifications/transfer-candidate-availability.feature)
- Rules: [`../policies/transfer-needs-selection-by-the-receiving-team.md`](../policies/transfer-needs-selection-by-the-receiving-team.md); [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md)
- Decisions: Technical domain map, Decisions from review, "Who decides a transfer?"

## Open questions

1. No cross-domain contract for availability to the Business Support Team is written yet.
2. *Closed (C-29; third open register, tech3-014):* a team that does not exist yet has no Membership & hiring to be this contract's customer, so the view for forming or rebuilding a team goes to Product portfolio management on its own row and contract, [`advancement-transfer-pathways-to-product-portfolio-management-members-available-for-forming-or-rebuilding.md`](advancement-transfer-pathways-to-product-portfolio-management-members-available-for-forming-or-rebuilding.md) (draft).
3. How a Product Team selects a member from the Technical Team is not yet defined (Product Team journey map, gap), nor how its selection is told to the Technical Team.
4. What a profile holds, and what a team may keep about a member it does not select. No law is stated; no source in the RAG.

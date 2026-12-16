---
id: tech:catalog/contract/advancement-transfer-pathways-to-product-portfolio-management-members-available-for-forming-or-rebuilding
status: accepted
steward: tech:role/talent-pathway-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/advancement-transfer-pathways
  to: mgmt:subdomain/product-portfolio-management
  carries: members available for selection, only for forming a new Product Team's first members or rebuilding a team that has lost most of its people
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/advancement-transfer-pathways, mgmt:subdomain/product-portfolio-management]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, tech:catalog/capability/transfer-candidate-availability, tech:catalog/contract/transfer-candidate-availability, tech:catalog/specification/transfer-candidate-availability, tech:catalog/policy/transfer-needs-selection-by-the-receiving-team, pt:catalog/policy/team-selects-its-own-members, ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-29), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-014, R-54, P-80)]
---

# Advancement & transfer pathways to Product portfolio management, members available for forming or rebuilding a team: cross-domain contract

Promises Product portfolio management, when it forms a new Product Team's first members or rebuilds a team that has lost most of its people, the same view of ready Technical Team members that a selecting team is given, and leaves the selection to it, with the member's agreement. It never replaces a running team's own selection.

## Context-map link realized

- Technical Team context map, Management Team: "Advancement & transfer pathways | Members available for selection, from Transfer candidate availability, to Product portfolio management, only for forming a new Product Team's first members or rebuilding a team that has lost most of its people: the same counts-and-consent view a selecting team is given, never replacing a running team's own selection (Board answer C-29; Q-126) | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Management Team context map, Technical Team: "Product portfolio management | Members available for selection, from Advancement & transfer pathways (Transfer candidate availability), only for forming ... or rebuilding ... (Board answer C-29; Q-126) | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word it the same.

## Owner

Advancement & transfer pathways (Technical Team, Talent Development) owns the meaning of "members available for selection". Product portfolio management (Management Team) is its customer for this use only. (A subdomain says where the responsibility lives; the roles are named below.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Members available, for forming or rebuilding a team | Which Technical Team members have been found ready and are available, each with the profile the member and the Talent pathway steward confirmed; the same view a selecting team is given (C-29). Event `tech:event/transfer-candidate-availability/members-available-for-forming-or-rebuilding` | yes; held in Advancement & transfer pathways, and by Product portfolio management once shown | When Product portfolio management asks, for forming or rebuilding a team |
| That none is ready | That no available member matches the need | no | In answer to the request |

A member is shown only on a readiness finding that has not lapsed. A finding lapses 12 months after it is made (P-80, draft).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| That first members are being formed, or a team is being rebuilt | That Product portfolio management is forming a new Product Team's first members (`mgmt:journey/new-venture-to-running-team`, stage 5) or rebuilding a team that has lost most of its people (`mgmt:journey/product-team-rebuild`). An input fact, not a request to approve | no | Every time; without it nothing is shown |

No inbound event id is named: the Management side names its own request (open question 1).

## Permitted interactions

This is a **service Product portfolio management uses when it forms or rebuilds a team**. It is never an approval gate on either side (context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product portfolio management: the Chief technology officer (`mgmt:role/chief-technology-officer`) asks and reads, accountable; the Portfolio steward (`mgmt:role/portfolio-steward`) contributes (R-54, The Board, 10 December 2026) | See who is available when forming or rebuilding a team; select a member, with the member's agreement (Human Resources 10), or none | Use the view for a running team, which selects its own members in Membership & hiring (C-29, `pt-management`'s condition); use it for cover or redeployment, which is not decided |
| Advancement & transfer pathways | Make ready members available; say that none is ready | Select, assign or place a member, or decide a transfer (`tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`); *Proposed:* show what the member has not confirmed |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Member available for selection | Technical Team | Same meaning as on the row to a Product Team's Membership & hiring |
| Ready member | Technical Team | A member a readiness review has found ready, on a finding that has not lapsed |
| Forming or rebuilding a team | Management Team (not yet in the glossary) | Forming a new Product Team's first members, or rebuilding a team that has lost most of its people (C-29) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| No available member matches the need | `tech.not-found.no-ready-member-available` | Its own choice: form or rebuild the team from new hires, or ask again later |
| Product portfolio management asks to have a member assigned or placed, or asks for a running team | `tech.declined.transfer-decided-by-receiving-team` | Selects the member itself with the member's agreement, or leaves a running team's selection to that team |
| *Proposed.* The view is asked for cover or redeployment | `tech.undecided.availability-for-cover-or-redeployment-not-defined` | Stops; the open question is raised (tech3-038) |
| *Proposed.* A member being considered is no longer available | `tech.withdrawn.member-no-longer-available` | Chooses among the members still available |

## Links

- Capability contracts on each side: [`transfer-candidate-availability.md`](transfer-candidate-availability.md); Management side: `mgmt:capability/venture-establishment` and `mgmt:capability/product-team-rebuilding` (each `parallel_with` Transfer candidate availability; the second is proposed, tech3-030).
- Specification: [`../specifications/transfer-candidate-availability.feature`](../specifications/transfer-candidate-availability.feature) ("The members available are shown when a new team is formed in Product portfolio management"; "The view to Product portfolio management does not replace a running team's selection").
- Rules: [`../policies/transfer-needs-selection-by-the-receiving-team.md`](../policies/transfer-needs-selection-by-the-receiving-team.md) (point 3); [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md)
- Decisions: C-29 (The Board, 10 December 2026); third open register tech3-014 (this contract), R-54 (roles), P-80 (lapse).

## Open questions

1. The Management side's request and its consuming operation are not written; they are for `mgmt-strategy-governance` (Product portfolio management). Until then the tool check warns that no operation consumes the event.
2. What a profile holds, what Product portfolio management may keep about a member it does not select, and for how long. No law is stated; the research note on sharing members' profiles inside the company (E-05, tech3-082) is not yet in the RAG, and the states involved are not listed (E-01 parked). US federal law first, then the states; Canada federal and provincial law differs.
3. The personal-data flags have not been reviewed by Data Management & Security (tech3-020).

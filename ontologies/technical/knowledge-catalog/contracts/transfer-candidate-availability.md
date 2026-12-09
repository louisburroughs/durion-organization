---
id: tech:catalog/contract/transfer-candidate-availability
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/transfer-candidate-availability
graph_nodes: [tech:capability/transfer-candidate-availability]
sources:
  - tech:catalog/capability/transfer-candidate-availability
  - tech:catalog/specification/transfer-candidate-availability
  - tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
  - pt:catalog/policy/team-selects-its-own-members
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-064)
---

# Transfer candidate availability: capability contract

Promises a Product Team and the Business Support Team that the members shown as available for selection have been found ready and have confirmed what is shown about them, and promises the member and every team that being available decides no transfer.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The readiness finding | That a readiness review has found the member ready to transfer | Readiness review (`tech:capability/readiness-review`), same subdomain; Capability assessor (`tech:role/capability-assessor`) | yes; held in Advancement & transfer pathways | always |
| Readiness evidence for the selecting team | What the readiness review rests on, as far as it is to be shown. Open: what a profile holds (entry, open question 3) | Capability assessor ("Readiness evidence for the selecting team", graph) | yes; held in Advancement & transfer pathways | always |
| The member's confirmation | That the member concerned has confirmed the profile (graph mode reason). Open: whether the member may decline to be put forward (entry, open question 4) | The member concerned; no role in the graph stands for a member | yes; held in Advancement & transfer pathways | always |
| A receiving team's need | That a Product Team or the Business Support Team asks which members are available for a need it has. An input fact, not a request to approve | Membership & hiring (Product Team), Membership coordinator (`pt:role/membership-coordinator`); for Business Support: open, its context map has no row (open question 3) | no | when a team asks |
| That first members are being formed | That a venture is authorized and its first members are being formed (`mgmt:journey/new-venture-to-running-team`, stage 5). Open: no context-map row carries it (open question 1) | Open: Product portfolio management (Management Team), Portfolio steward (`mgmt:role/portfolio-steward`) | no | open |
| That a listing has ended | That the readiness finding has lapsed (Talent Development 3), or that the member was selected, withdrew or left. Open for all but the lapse (entry, open question 5) | Readiness review, same subdomain, for the lapse; otherwise open | yes | open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Members available for selection | Which ready members are available, each with the profile the member and the Talent pathway steward confirmed | Membership & hiring (Product Team), by the context-map row "members available for selection"; the Business Support Team, by the Technical context map's row (open question 3) | yes; held in Advancement & transfer pathways, and by a receiving team once shown |
| That none is ready | That no member available for selection matches the need asked about | The team that asked | no |
| Members available, for the forming of first members | Open: what the roles forming a new Product Team's first members are shown, and whether anything (open question 1) | Open: Product portfolio management (Management Team); no context-map row | yes |
| Ready members still available | Which members remain available and unselected | Advancement and transfer reporting (`tech:capability/advancement-and-transfer-reporting`), same subdomain | yes |

## Preconditions

1. A readiness review has found the member ready to transfer, and the finding has not lapsed (Readiness review, `tech:capability/readiness-review`, guarantee 6; the transfer journeys start at the finding, Talent Development 3; specification, "No member is listed whom no readiness review has found ready" and "A listing ends when its readiness finding lapses").
2. A profile has been prepared from the readiness evidence and the member concerned has confirmed it (graph mode reason; specification, "No profile is listed before the member and the Talent pathway steward have confirmed it").
3. The Talent pathway steward has approved the listing (graph mode and mode reason; same scenario).

## Guarantees

1. Only a member found ready, whose profile the member and the Talent pathway steward have both confirmed, is available for selection ("A ready member is made available for selection"; "No member is listed whom no readiness review has found ready"; "No profile is listed before the member and the Talent pathway steward have confirmed it").
2. A member made available can be seen among the members available for selection by a receiving team: a Product Team's Membership & hiring, and the Business Support Team ("A ready member is made available for selection"; context-map row "members available for selection").
3. Availability decides nothing: the member remains a member of the Technical Team, and nobody is selected, assigned, placed or moved by this capability ("Being available moves nobody"; `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`).
4. A team that asks learns which available members match its need, or that none is ready; a member not found ready is never put forward in place of one ("A team that asks learns that no ready member matches its need").
5. A receiving team is shown nothing about a member that the member has not confirmed ("No profile is listed before the member and the Talent pathway steward have confirmed it"; entry, Personal data).
6. A listing ends when the readiness finding it rests on lapses; the member is listed again only on a new finding ("A listing ends when its readiness finding lapses"; Talent Development 3).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A member is put forward whom no readiness review has found ready to transfer | `tech.not-ready.member-not-found-ready` | The member is not listed (guarantee 1) | Leaves readiness to the readiness review |
| A member is put forward, or stays listed, on a readiness finding that has lapsed | `tech.not-ready.readiness-finding-lapsed` | The member is not listed, or the listing ends (guarantee 6) | Asks for a new readiness review |
| The member concerned has not confirmed the profile | `tech.not-ready.profile-not-confirmed-by-member` | The member is not listed and no team sees the profile (guarantees 1 and 5). Open: what follows when the member will not confirm (entry, open question 4) | Puts the profile to the member |
| The Talent pathway steward has not approved the listing | `tech.not-ready.listing-not-approved` | The member is not listed (guarantee 1) | Puts the listing to the Talent pathway steward |
| The capability is asked to assign, place or move a member, or to decide a transfer | `tech.declined.transfer-decided-by-receiving-team` | Nothing changes (guarantee 3) | The receiving team selects the member itself |
| A team asks and no available member matches its need | `tech.not-found.no-ready-member-available` | The team knows that none is ready (guarantee 4) | Its own choice: hire within corporate procedures, or ask again later |
| A listed member has been selected, has withdrawn or has left the team. Open: the handling (entry, open question 5) | `tech.withdrawn.member-no-longer-available` | The member is no longer shown as available | Chooses among the members still available |
| Members available are asked for by a role that is neither a Product Team nor the Business Support Team: for forming a new Product Team's first members, rebuilding a team, cover or redeployment | `tech.undecided.availability-outside-receiving-teams` | Nothing is shown and nobody is moved | Stops and raises the open question (open question 1) |

## Rules enforced

- `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`: guarantee 3 and the error `tech.declined.transfer-decided-by-receiving-team`.
- `pt:catalog/policy/team-selects-its-own-members`: the receiving Product Team's selection is its own; this contract hands it a list and no choice (guarantee 3).

## Related capabilities

Edges to other capabilities of `mgmt:journey/new-venture-to-running-team` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Transfer candidate availability | parallel_with | Venture establishment (`mgmt:capability/venture-establishment`) | Both are used in stage 5, "Forming of the first members"; the Management graph relates Venture establishment to Advancement & transfer pathways as its "source of members available for transfer". Not `requires`: first members can also come through New-hire intake, and what this capability gives the forming roles is open (open question 1) |

No edge to New-hire intake, Workforce planning or Member selection and hiring (Product Team) is reported: no source shows a member available for transfer passing through any of them.

## Links

- Capability entry: [`../capabilities/transfer-candidate-availability.md`](../capabilities/transfer-candidate-availability.md)
- Specification: [`../specifications/transfer-candidate-availability.feature`](../specifications/transfer-candidate-availability.feature)
- Rules: [`../policies/transfer-needs-selection-by-the-receiving-team.md`](../policies/transfer-needs-selection-by-the-receiving-team.md); [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md)
- Decisions: Technical domain map, Decisions from review, "Who decides a transfer?" and "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people?"
- Cross-domain contracts it relies on: [`advancement-transfer-pathways-to-membership-hiring-members-available-for-selection.md`](advancement-transfer-pathways-to-membership-hiring-members-available-for-selection.md) (draft, written with this contract)

## Open questions

1. Forming the first members of a new Product Team: who selects when the team does not exist yet, what the forming roles are shown, and by which context-map link (entry, open questions 1 and 2). Until decided, the capability stops on `tech.undecided.availability-outside-receiving-teams`. The same holds for a team rebuild, cover and redeployment (entry, open question 7).
2. What a profile holds, who may see it and for how long (entry, open question 3). No law is stated; evidence is needed for the US (federal and the states involved, not listed) and Canada.
3. The Business Support side: the Technical context map has the row, the Business Support context map does not, so no cross-domain contract was written for it (entry, open question 6).
4. Whether a member may decline to be put forward, and what follows (entry, open question 4).
5. When a listing ends and which role ends it (entry, open question 5); `tech.withdrawn.member-no-longer-available` is named with no rule behind it. A lapsed finding ends a listing (guarantee 6; Talent Development 3); its code, `tech.not-ready.readiness-finding-lapsed`, is in the error vocabulary.
6. Whether preconditions 2 and 3 are one confirmation or two, and in which order; the graph says only "the member and a role confirm it".
7. Whether the transfer criteria are published, which Readiness review depends on (Advancement criteria definition), is outside this contract; none are published yet.

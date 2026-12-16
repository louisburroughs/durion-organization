---
id: tech:catalog/contract/transfer-candidate-availability
status: accepted
steward: tech:role/talent-pathway-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 10)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-126, Availability)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-29)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-014, tech3-030, tech3-038, P-80, R-54)
  - tech:catalog/contract/advancement-transfer-pathways-to-product-portfolio-management-members-available-for-forming-or-rebuilding
---

# Transfer candidate availability: capability contract

Promises a Product Team and the Business Support Team that the members shown as available for selection have been found ready and have confirmed what is shown about them, and promises the member and every team that being available decides no transfer.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The readiness finding | That a readiness review has found the member ready to transfer | Readiness review (`tech:capability/readiness-review`), same subdomain; Capability assessor (`tech:role/capability-assessor`) | yes; held in Advancement & transfer pathways | always |
| Readiness evidence for the selecting team | What the readiness review rests on, as far as it is to be shown. *Proposed:* Open: what a profile holds (entry, open question 3) | Capability assessor ("Readiness evidence for the selecting team", graph) | yes; held in Advancement & transfer pathways | always |
| The member's confirmation | That the member concerned has confirmed the profile (graph mode reason). Open: whether the member may decline to be put forward (entry, open question 4) | The member concerned; no role in the graph stands for a member | yes; held in Advancement & transfer pathways | always |
| A receiving team's need | That a Product Team or the Business Support Team asks which members are available for a need it has. An input fact, not a request to approve | Membership & hiring (Product Team), Membership coordinator (`pt:role/membership-coordinator`); for Business Support, Membership & hiring (Business Support membership coordinator, `bss:role/bss-membership-coordinator`), on the row both maps carry (C50) | no | when a team asks |
| That first members are being formed, or a team is being rebuilt | That Product portfolio management is forming a new Product Team's first members (`mgmt:journey/new-venture-to-running-team`, stage 5) or rebuilding a team that has lost most of its people (C-29, 10 December 2026). An input fact, not a request to approve | Product portfolio management (Management Team), on the row from Advancement & transfer pathways to Product portfolio management (C-29; drawn). The Chief technology officer (`mgmt:role/chief-technology-officer`) is accountable for asking and reading, with the Portfolio steward (`mgmt:role/portfolio-steward`) contributing (R-54, The Board, 10 December 2026) | no | when Product portfolio management forms or rebuilds a team |
| That a listing has ended | That the readiness finding has lapsed (Talent Development 3), *Proposed:* or that the member was selected, withdrew or left. Open for all but the lapse (entry, open question 5) | Readiness review, same subdomain, for the lapse; *Proposed:* otherwise open | yes | open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Members available for selection | Which ready members are available, each with the profile the member and the Talent pathway steward confirmed | Membership & hiring (Product Team), by the context-map row "members available for selection"; the Business Support Team, on the row both maps carry (C50) | yes; held in Advancement & transfer pathways, and by a receiving team once shown |
| That none is ready | That no member available for selection matches the need asked about | The team that asked | no |
| Members available, for forming or rebuilding a team | The same counts-and-consent view a selecting team is given: only ready members whose profile the member confirmed, or that none is ready (C-29) | Product portfolio management (Management Team): the Chief technology officer, with the Portfolio steward (R-54), on the row from Advancement & transfer pathways to Product portfolio management (C-29), by the cross-domain contract `advancement-transfer-pathways-to-product-portfolio-management-members-available-for-forming-or-rebuilding` (draft, tech3-014) | yes; held in Advancement & transfer pathways, and by Product portfolio management once shown |
| Ready members still available | Which members remain available and unselected | Advancement and transfer reporting (`tech:capability/advancement-and-transfer-reporting`), same subdomain | yes |

## Preconditions

1. A readiness review has found the member ready to transfer, and the finding has not lapsed (Readiness review, `tech:capability/readiness-review`, guarantee 6; the transfer journeys start at the finding, Talent Development 3; specification, "No member is listed whom no readiness review has found ready" and "A listing ends when its readiness finding lapses").
2. *Proposed.* A profile has been prepared from the readiness evidence and the member concerned has confirmed it (graph mode reason; specification, "No profile is listed before the member and the Talent pathway steward have confirmed it").
3. *Proposed.* The Talent pathway steward has approved the listing (graph mode and mode reason; same scenario).

## Guarantees

1. Only a member found ready, *Proposed:* whose profile the member and the Talent pathway steward have both confirmed, is available for selection ("A ready member is made available for selection"; "No member is listed whom no readiness review has found ready"; "No profile is listed before the member and the Talent pathway steward have confirmed it").
2. A member made available can be seen among the members available for selection by a receiving team: a Product Team's Membership & hiring, and the Business Support Team ("A ready member is made available for selection"; context-map row "members available for selection").
3. Availability decides nothing: the member remains a member of the Technical Team, and nobody is selected, assigned, placed or moved by this capability ("Being available moves nobody"; `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`).
4. A team that asks learns which available members match its need, or that none is ready; a member not found ready is never put forward in place of one ("A team that asks learns that no ready member matches its need").
5. *Proposed.* A receiving team is shown nothing about a member that the member has not confirmed ("No profile is listed before the member and the Talent pathway steward have confirmed it"; entry, Personal data).
6. A listing ends when the readiness finding it rests on lapses; the member is listed again only on a new finding ("A listing ends when its readiness finding lapses"; Talent Development 3). A finding lapses 12 months after it is made, and a listed ready member still unselected after the same period counts as "unselected for long" (P-80, third open register, 10 December 2026; `status: draft`).
7. Product portfolio management is given the same view as a selecting team, and only when it forms a new Product Team's first members or rebuilds a team that has lost most of its people; it then selects, and the member must agree (Human Resources 10). The view never replaces a running Product Team's own selection of members from the Technical Team, which sits in Membership & hiring (C-29, with `pt-management`'s condition; "The members available are shown when a new team is formed in Product portfolio management"; "The view to Product portfolio management does not replace a running team's selection").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A member is put forward whom no readiness review has found ready to transfer | `tech.not-ready.member-not-found-ready` | The member is not listed (guarantee 1) | Leaves readiness to the readiness review |
| A member is put forward, or stays listed, on a readiness finding that has lapsed | `tech.not-ready.readiness-finding-lapsed` | The member is not listed, or the listing ends (guarantee 6) | Asks for a new readiness review |
| *Proposed.* The member concerned has not confirmed the profile | `tech.not-ready.profile-not-confirmed-by-member` | The member is not listed and no team sees the profile (guarantees 1 and 5). Open: what follows when the member will not confirm (entry, open question 4) | Puts the profile to the member |
| *Proposed.* The Talent pathway steward has not approved the listing | `tech.not-ready.listing-not-approved` | The member is not listed (guarantee 1) | Puts the listing to the Talent pathway steward |
| The capability is asked to assign, place or move a member, or to decide a transfer | `tech.declined.transfer-decided-by-receiving-team` | Nothing changes (guarantee 3) | The receiving team selects the member itself |
| A team asks and no available member matches its need | `tech.not-found.no-ready-member-available` | The team knows that none is ready (guarantee 4) | *Proposed:* Its own choice: hire within corporate procedures, or ask again later |
| *Proposed.* A listed member has been selected, has withdrawn or has left the team. Open: the handling (entry, open question 5) | `tech.withdrawn.member-no-longer-available` | The member is no longer shown as available | Chooses among the members still available |
| *Proposed.* The view of members available is asked for cover of a product (`mgmt:journey/product-cover-arrangement`) or for redeployment in a collective separation (`mgmt:journey/collective-separation`), which C-29 does not cover | `tech.undecided.availability-for-cover-or-redeployment-not-defined` | Nothing is shown for that purpose (guarantee 7) | Stops and raises the open question (open question 8) |

`tech.undecided.availability-outside-receiving-teams` is no longer raised here: Product portfolio management's forming and rebuilding are decided (C-29, guarantee 7). Cover and redeployment raise `tech.undecided.availability-for-cover-or-redeployment-not-defined` (third open register, tech3-038). No code is named for a request from Product portfolio management for a team that is already running (open question 1).

## Rules enforced

- `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`: guarantee 3 and the error `tech.declined.transfer-decided-by-receiving-team`.
- `pt:catalog/policy/team-selects-its-own-members`: the receiving Product Team's selection is its own; this contract hands it a list and no choice (guarantee 3), and the view given to Product portfolio management never replaces a running team's selection (guarantee 7).
- Technical and Management domain maps, Decisions from review, "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people? Product portfolio management.", read with C-29 (10 December 2026) and Human Resources 10: guarantee 7.

## Related capabilities

Edges to other capabilities of `mgmt:journey/new-venture-to-running-team` and `mgmt:journey/product-team-rebuild`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Transfer candidate availability | parallel_with | Venture establishment (`mgmt:capability/venture-establishment`) | Both are used in stage 5, "Forming of the first members"; the Management graph relates Venture establishment to Advancement & transfer pathways as its "source of members available for transfer". Not `requires`: first members can also come through New-hire intake. What this capability gives Product portfolio management is now decided (guarantee 7, C-29); the edge type is unchanged |
| Transfer candidate availability | parallel_with | Product Team rebuilding (`mgmt:capability/product-team-rebuilding`) | When Product portfolio management rebuilds a team, it is given the view of members available (guarantee 7, C-29). Not `requires`: a team can also be rebuilt from new hires (third open register, tech3-030). Now in the graph |

No edge to New-hire intake, Workforce planning or Member selection and hiring (Product Team) is reported: no source shows a member available for transfer passing through any of them.

## Links

- Capability entry: [`../capabilities/transfer-candidate-availability.md`](../capabilities/transfer-candidate-availability.md)
- Specification: [`../specifications/transfer-candidate-availability.feature`](../specifications/transfer-candidate-availability.feature)
- Rules: [`../policies/transfer-needs-selection-by-the-receiving-team.md`](../policies/transfer-needs-selection-by-the-receiving-team.md); [`../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md)
- Decisions: Technical domain map, Decisions from review, "Who decides a transfer?" and "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people?"
- Cross-domain contracts it relies on: [`advancement-transfer-pathways-to-membership-hiring-members-available-for-selection.md`](advancement-transfer-pathways-to-membership-hiring-members-available-for-selection.md) (draft, written with this contract); [`advancement-transfer-pathways-to-product-portfolio-management-members-available-for-forming-or-rebuilding.md`](advancement-transfer-pathways-to-product-portfolio-management-members-available-for-forming-or-rebuilding.md) (draft, third open register, tech3-014)

## Open questions

1. *Closed (C-29, 10 December 2026):* when Product portfolio management forms a new Product Team's first members or rebuilds a team that has lost most of its people, it is given the same counts-and-consent view as a selecting team, on a new row from Transfer candidate availability to Product portfolio management, and it selects; the member must agree (Human Resources 10); the view never replaces a running Product Team's own selection (guarantee 7). `tech.undecided.availability-outside-receiving-teams` is no longer raised. *Settled in the third open register (10 December 2026):* the Chief technology officer is accountable for asking for and reading the view, with the Portfolio steward contributing (R-54, The Board's own choice); the row is drawn and the cross-domain contract and event are written as drafts (tech3-014). Still open: no code is named for a request for a team that is already running; the Management side's consuming operation is for `mgmt-strategy-governance`.
2. What a profile holds, who may see it and for how long (entry, open question 3). No law is stated; evidence is needed for the US (federal and the states involved, not listed) and Canada.
3. The Business Support side: both maps carry the row (C50); no cross-domain contract for availability to Business Support is written yet (entry, open question 6).
4. Whether a member may decline to be put forward, and what follows (entry, open question 4).
5. When a listing ends and which role ends it (entry, open question 5); `tech.withdrawn.member-no-longer-available` is named with no rule behind it. A lapsed finding ends a listing (guarantee 6; Talent Development 3); its code, `tech.not-ready.readiness-finding-lapsed`, is in the error vocabulary.
6. Whether preconditions 2 and 3 are one confirmation or two, and in which order; the graph says only "the member and a role confirm it".
7. Whether the transfer criteria are published, which Readiness review depends on (Advancement criteria definition), is outside this contract; none are published yet.
8. Cover and redeployment (entry, open question 7) are not covered by C-29, which names only forming and rebuilding; they had been under the retired `tech.undecided.availability-outside-receiving-teams`. They now raise `tech.undecided.availability-for-cover-or-redeployment-not-defined` (third open register, tech3-038). Whether members are shown for them, and to whom, is not decided.

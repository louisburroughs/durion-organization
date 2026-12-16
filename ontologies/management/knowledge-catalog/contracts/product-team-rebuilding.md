---
id: mgmt:catalog/contract/product-team-rebuilding
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/product-team-rebuilding
graph_nodes: [mgmt:capability/product-team-rebuilding]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 4, Strategy & Governance 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 13)
  - mgmt:catalog/capability/product-team-rebuilding
  - mgmt:catalog/specification/product-team-rebuilding
  - mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio
  - mgmt:catalog/invariant/only-management-ends-employment
  - pt:catalog/policy/team-selects-its-own-members
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
---

# Product Team rebuilding: capability contract

Promises a Product Team that has lost most of its people that members are chosen for it only until it can select and hire for itself again, that the choice is made by people, and that rebuilding employs nobody and ends nobody's employment.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* That a Product Team has lost most of its people | A fact about a team. Open: what "most" means and who reports it | Open (Product portfolio management in the candidate journeys) | no | always |
| What remains of the team | Which responsibilities and product knowledge are still covered, and by how many members; no member is named unless the account cannot be given otherwise | Membership & hiring (Product Team), on the context-map row "The team's account for a rebuild" (The Board, 13 December 2026); held there | yes (it concerns the remaining members) | always |
| The technical skills the product needs | Roles and skills, naming no person | Chief technology officer (contributing role) | no | always |
| Members available for transfer | The counts-and-consent view Transfer candidate availability gives a selecting team, for a team that has lost most of its people; the member must agree (Human Resources 10); it never replaces a running team's own selection (Q-126; C-29, The Board, second confirmation cycle; the Technical Team's policy point 3, tech3-049). The Chief technology officer asks for and reads the view, with the Portfolio steward contributing (The Board, R-54, 10 December 2026). The row Advancement & transfer pathways to Product portfolio management is drawn; its cross-domain contract and event are `tech-talent-development`'s to write (tech3-014) | Advancement & transfer pathways (Technical Team; `tech:capability/transfer-candidate-availability`); held there | yes | when a member is sought by transfer |
| Members' objections to a rebuild | The objections, with reasons | Membership & hiring (Product Team), on the row "Members' objections to a rebuild, with reasons; the answers on record" | *Proposed:* open | when members object |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The member chosen for the team | The identity of the person chosen and the published role, once the joining is recorded; to the team on the context-map row "Each formed member who has joined the team" (The Board, 13 December 2026) | Talent acquisition, when the person is not yet an employee; Membership & hiring (Product Team) | yes; held in Talent acquisition and in the team |
| That the team has resumed its own selection and hiring | The notice that the rebuild has ended: the team can reach consensus and the formed members' TMLUs are agreed (Strategy & Governance 12 and 4) | Membership & hiring (Product Team), on the context-map row "Notice that the formation or rebuild has ended" (The Board, 13 December 2026) | no |
| Whether a team is being rebuilt or selects for itself | A fact about a team | Membership & hiring (Product Team); Product portfolio management | no |
| The answer to an objection, on record | The answer given to members' objections, on the row "Members' objections to a rebuild, with reasons; the answers on record" | Membership & hiring (Product Team) | *Proposed:* open |

## Preconditions

1. A Product Team has lost most of its people (`mgmt:journey/product-team-rebuild`, trigger; specification, first scenario). *Proposed:* Open: what "most" means.
2. The team has not resumed its own selection and hiring (entry, Ends when; specification, "Once the team hires for itself again, no further member is chosen for it").

## Guarantees

1. Members are chosen for the team in Product portfolio management until the team can select and hire for itself again ("A team that has lost most of its people is rebuilt until it hires for itself again").
2. When rebuilding ends, the team has enough members to run its product and has resumed its own selection and hiring (the same scenario). The notice on the context-map row "Notice that the formation or rebuild has ended" shows it (The Board, 13 December 2026); *Proposed:* who judges that the team can reach consensus is Open.
3. Once the team has resumed its own selection and hiring, no further member is chosen for it ("Once the team hires for itself again, no further member is chosen for it").
4. Rebuilding employs nobody and ends nobody's employment: a person chosen who is not yet an employee is taken on in Talent acquisition ("Rebuilding employs nobody and ends nobody's employment").
5. *Proposed.* The choice of a member is made by the holder of a role; no AI agent chooses a member ("The choice of a member is made by a person"; rests on the capability's candidate mode).
6. Product portfolio management selects in the rebuilt team's place, by a named hand-over to Talent acquisition, until the team can reach consensus; that is the test for the return of hiring to the team (Strategy & Governance 12).
7. In a rebuild, the formed members hold the team's side, and the TMLUs are agreed before hiring returns to the team (Strategy & Governance 4).

## Error behaviour

Strategy & Governance 12 settled the test for the return of hiring (the team can reach consensus) and the named hand-over to Talent acquisition, so `mgmt.undecided.team-able-to-hire-again-not-defined` and `mgmt.undecided.chosen-person-handover-not-agreed` are no longer used here.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Rebuilding is asked for and nothing settles whether the team has lost "most of its people" | `mgmt.undecided.team-loss-not-defined` | No member is chosen | Stops and raises the open question (entry, open question 3) |
| A member is to be chosen for a team that selects and hires for itself | `mgmt.not-permitted.team-selects-for-itself` | No member is chosen; the choice stays the team's (guarantee 3) | The team selects and hires the member itself |
| *Proposed.* No suitable person is available for the team | `mgmt.not-found.no-person-available-for-team` | No member is chosen. Open: whether cover, transfer or retirement of the product follows | Open |
| *Proposed.* A person chosen declines | `mgmt.withdrawn.chosen-person-declined` | The person does not join the team. Open: what follows | Open |
| *Proposed.* The remaining members object to a person chosen | `mgmt.undecided.remaining-members-object-to-choice` | Open | Stops and raises the open question (entry, open question 4) |
| Intake cannot take the person on | intake's own code, passed on | See the [new-hire intake contract](new-hire-intake.md) | See that contract |

## Rules enforced

- `mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio`: precondition 1, guarantees 1 to 4 and the `not-permitted` error.
- `pt:catalog/policy/team-selects-its-own-members`: guarantee 3.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 4.

## Related capabilities

`bss:journey/new-team-hiring-readiness` no longer uses this capability and no hand-over to Business Support is written (Business Support People Enablement 13); the edges that remain:

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Product Team rebuilding | triggers | Team rebuild cooperation (`pt:capability/team-rebuild-cooperation`) | The rebuild starts the team's cooperation; retyped from `parallel_with` (Decided by The Board, 13 December 2026 (contract-table review, graph-change)). The team cooperates while it is rebuilt (journey stage 1; `mgmt:journey/product-team-rebuild`, stage 2; `pt:journey/team-rebuild`, stage 1) |
| Product Team rebuilding | precedes | Member selection and hiring (`pt:capability/member-selection-and-hiring`) | The team's own selection and hiring is resumed once rebuilt (graph edge to Membership & hiring; journey stage 5) |
| Transfer candidate availability (`tech:capability/transfer-candidate-availability`) | parallel_with | Product Team rebuilding | A rebuild may draw on the view of members available for transfer, alongside new hires; not `requires`, since a team can also be rebuilt from new hires only (open register 3, tech3-030); listed for the graph |

Outside this journey, and not reported as edges: the graph relates the capability to new-hire intake ("intake of the people selected"), to the Technical Team's transfer candidates and to the Product Team's product knowledge.

## Links

- Capability entry: [`../capabilities/product-team-rebuilding.md`](../capabilities/product-team-rebuilding.md)
- Specification: [`../specifications/product-team-rebuilding.feature`](../specifications/product-team-rebuilding.feature)
- Rules: [`../policies/first-members-and-rebuilding-in-portfolio.md`](../policies/first-members-and-rebuilding-in-portfolio.md), [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review, "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people?"
- Cross-domain contracts it relies on: none yet. The row for the members available for transfer is drawn (Advancement & transfer pathways to Product portfolio management, C-29, Q-126); its contract is `tech-talent-development`'s to write with this domain (tech3-014). No context-map row carries a person chosen or a notice to Business Support.

## Open questions

1. Settled (Strategy & Governance 12): a person chosen reaches Talent acquisition by a named hand-over; no context-map row carries that hand-over inside the Management Team yet. The member reaches the team on the row "Each formed member who has joined the team" (The Board, 13 December 2026).
2. Settled in part (Strategy & Governance 12): the choice passes back to the team when it can reach consensus. Whether a decision to rebuild is taken as such is still open.
3. Settled in part (context-map row): members may object, with reasons, and the answers are on record. Whether they take part in the choice, and what an objection changes, is still open (entry, open question 4). Needs agreement from `pt-management`.
4. Whether the hire approval, the offer and the checks apply to a person chosen here or to a transfer (Management domain map, open question 8, fifth item).
5. Needs agreement from `pt-management` (the team's cooperation and what it resumes), `tech-talent-development` (members available for transfer), and `mgmt-human-resources` (intake of a person chosen).

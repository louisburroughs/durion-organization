---
id: mgmt:catalog/contract/product-team-rebuilding
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/product-team-rebuilding
graph_nodes: [mgmt:capability/product-team-rebuilding]
sources:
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
| That a Product Team has lost most of its people | A fact about a team. Open: what "most" means and who reports it | Open (Product portfolio management in the candidate journeys) | no | always |
| What remains of the team | Which responsibilities and product knowledge are still covered, and by how many members | Product succession & continuity (Product Team); held there | yes (it concerns the remaining members) | always |
| The technical skills the product needs | Roles and skills, naming no person | Chief technology officer (contributing role) | no | always |
| Members available for transfer | That a member of the Technical Team is ready and available. Open: no context-map row carries it to the Management Team | Advancement & transfer pathways (Technical Team); held there | yes | when a member is sought by transfer |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The member chosen for the team | The identity of the person chosen and the published role. Open: no context-map row carries it (open question 1) | Talent acquisition, when the person is not yet an employee; Membership & hiring (Product Team) | yes; held in Talent acquisition and in the team |
| That the team has resumed its own selection and hiring | A fact about a team | Membership & hiring (Product Team) | no |
| Whether a team is being rebuilt or selects for itself | A fact about a team | Membership & hiring (Product Team); Product portfolio management | no |

## Preconditions

1. A Product Team has lost most of its people (`mgmt:journey/product-team-rebuild`, trigger; specification, first scenario). Open: what "most" means.
2. The team has not resumed its own selection and hiring (entry, Ends when; specification, "Once the team hires for itself again, no further member is chosen for it").

## Guarantees

1. Members are chosen for the team in Product portfolio management until the team can select and hire for itself again ("A team that has lost most of its people is rebuilt until it hires for itself again").
2. When rebuilding ends, the team has enough members to run its product and has resumed its own selection and hiring (the same scenario). Open: what shows it.
3. Once the team has resumed its own selection and hiring, no further member is chosen for it ("Once the team hires for itself again, no further member is chosen for it").
4. Rebuilding employs nobody and ends nobody's employment: a person chosen who is not yet an employee is taken on in Talent acquisition ("Rebuilding employs nobody and ends nobody's employment").
5. The choice of a member is made by the holder of a role; no AI agent chooses a member ("The choice of a member is made by a person"; rests on the capability's candidate mode).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Rebuilding is asked for and nothing settles whether the team has lost "most of its people" | `mgmt.undecided.team-loss-not-defined` | No member is chosen | Stops and raises the open question (entry, open question 3) |
| A member is to be chosen for a team that selects and hires for itself | `mgmt.not-permitted.team-selects-for-itself` | No member is chosen; the choice stays the team's (guarantee 3) | The team selects and hires the member itself |
| The return of hiring to the team is to be recorded and nothing settles whether the team can hire for itself again | `mgmt.undecided.team-able-to-hire-again-not-defined` | Open | Stops and raises the open question (entry, open question 2) |
| No suitable person is available for the team | `mgmt.not-found.no-person-available-for-team` | No member is chosen. Open: whether cover, transfer or retirement of the product follows | Open |
| A person chosen declines | `mgmt.withdrawn.chosen-person-declined` | The person does not join the team. Open: what follows | Open |
| The remaining members object to a person chosen | `mgmt.undecided.remaining-members-object-to-choice` | Open | Stops and raises the open question (entry, open question 4) |
| A person chosen is to be handed to Talent acquisition or to the team, and no agreed message carries a named person there | `mgmt.undecided.chosen-person-handover-not-agreed` | No personal data leaves on an unrecorded link | Stops and raises the open question (entry, open question 1) |
| Intake cannot take the person on | intake's own code, passed on | See the [new-hire intake contract](new-hire-intake.md) | See that contract |

## Rules enforced

- `mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio`: precondition 1, guarantees 1 to 4 and the `not-permitted` error.
- `pt:catalog/policy/team-selects-its-own-members`: guarantee 3.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 4.

## Related capabilities

Edges to capabilities of `bss:journey/new-team-hiring-readiness` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Product Team rebuilding | parallel_with | Team rebuild cooperation (`pt:capability/team-rebuild-cooperation`) | The team cooperates while it is rebuilt (journey stage 1; `mgmt:journey/product-team-rebuild`, stage 2; `pt:journey/team-rebuild`, stage 1) |
| Product Team rebuilding | precedes | Hiring and interviewing training (`bss:capability/hiring-and-interviewing-training`) | Journey stages 1 and 2. Order only: no agreed message tells Business Support (gap at stage 1) |
| Product Team rebuilding | precedes | Onboarding and feedback materials (`bss:capability/onboarding-and-feedback-materials`) | Journey stages 1 and 2, as above |
| Product Team rebuilding | precedes | Member selection and hiring (`pt:capability/member-selection-and-hiring`) | The team's own selection and hiring is resumed once rebuilt (graph edge to Membership & hiring; journey stage 5) |

Outside this journey, and not reported as edges: the graph relates the capability to new-hire intake ("intake of the people selected"), to the Technical Team's transfer candidates and to the Product Team's product knowledge.

## Links

- Capability entry: [`../capabilities/product-team-rebuilding.md`](../capabilities/product-team-rebuilding.md)
- Specification: [`../specifications/product-team-rebuilding.feature`](../specifications/product-team-rebuilding.feature)
- Rules: [`../policies/first-members-and-rebuilding-in-portfolio.md`](../policies/first-members-and-rebuilding-in-portfolio.md), [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review, "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people?"
- Cross-domain contracts it relies on: none. No context-map row carries a person chosen, the members available for transfer, or a notice to Business Support.

## Open questions

1. How a person chosen reaches Talent acquisition and the team: the context map says the portfolio never asks Human Resources for named people, and no row carries one (entry, open question 1).
2. When the choice of members passes back to the team, and whether a decision to rebuild is taken as such (entry, open question 2). Precondition 2 and guarantees 2 and 3 cannot be tested until this is settled.
3. Whether the remaining members take part in the choice (entry, open question 4).
4. Whether the hire approval, the offer and the checks apply to a person chosen here or to a transfer (Management domain map, open question 8, fifth item).
5. Needs agreement from `pt-management` (the team's cooperation and what it resumes), `tech-talent-development` (members available for transfer), and `mgmt-human-resources` (intake of a person chosen).

---
id: mgmt:catalog/contract/venture-establishment
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/venture-establishment
graph_nodes: [mgmt:capability/venture-establishment]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 13)
  - mgmt:catalog/capability/venture-establishment
  - mgmt:catalog/specification/venture-establishment
  - mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio
  - mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
  - pt:catalog/policy/team-selects-its-own-members
  - mgmt:catalog/contract/capital-planning-to-product-portfolio-management-funding-envelopes
  - mgmt:catalog/contract/product-portfolio-management-to-talent-acquisition-team-capacity-needs
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
---

# Venture establishment: capability contract

Promises a newly authorized venture that it is stood up as a product with its mandate and funding envelope, that the first members of its Product Team are formed by people, and that the team's selection and hiring is its own from then on; and promises Human Resources that capacity is asked for without naming anyone.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The authorization of the venture | A decision of the Management Team on a proposal | Product portfolio management (New venture authorization) | no | always |
| The proposal the venture is built from | The proposal for a new product or ontology. *Proposed:* Open: whether the proposers are named in it | New product & ontology proposals (Product Team) | *Proposed:* no | always |
| The funding envelope | The funding set for the venture's product and team | Capital planning | no | always |
| The technical skills the first members need | Roles and skills, naming no person | Chief technology officer (contributing role) | no | always |
| Members available for transfer | The counts-and-consent view Transfer candidate availability gives a selecting team; the member must agree (Human Resources 10); it never replaces a running team's own selection (Q-126; C-29, The Board, second confirmation cycle; forming a new team is point 3 of the Technical Team's transfer policy, tech3-049). The Chief technology officer asks for and reads the view, with the Portfolio steward contributing (The Board, R-54, 10 December 2026). The row Advancement & transfer pathways to Product portfolio management is drawn; its cross-domain contract and event are `tech-talent-development`'s to write (tech3-014) | Advancement & transfer pathways (Technical Team; `tech:capability/transfer-candidate-availability`); held there | yes | when a first member is sought by transfer |
| That the team runs itself | A fact about a team: it can reach consensus (Strategy & Governance 12) | The team itself | no | to end |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The established venture | That the venture stands as a product of the portfolio, with its mandate and funding envelope. *Proposed:* Open: what a mandate holds | *Proposed:* Product roadmap & improvement (Product Team; the Product Team context map's "portfolio decisions, funding, capacity"); Product portfolio management | no |
| Team capacity needs | Roles, skills and timing; no named person | Talent acquisition | no |
| The first member chosen | The identity of the person chosen and the published role, once the joining is recorded; to the team on the context-map row "Each formed member who has joined the team" (The Board, 13 December 2026) | Talent acquisition, when the person is not yet an employee; Membership & hiring (Product Team) | yes; held in Talent acquisition and in the team |
| That the first members are formed | The notice that the formation has ended and selection and hiring are the team's own: the team can reach consensus and the formed members' TMLUs are agreed (Strategy & Governance 12 and 4) | Membership & hiring (Product Team), on the context-map row "Notice that the formation or rebuild has ended" (The Board, 13 December 2026) | no |
| That the establishment has ended | A fact about a venture | Product portfolio management; Membership & hiring (Product Team) | no |

## Preconditions

1. The venture is authorized (`mgmt:capability/new-venture-authorization`; specification, "A proposal that has not been authorized is not established").
2. A funding envelope is set for the venture (`mgmt:capability/capital-allocation`; [funding envelopes contract](capital-planning-to-product-portfolio-management-funding-envelopes.md); specification, first scenario).
3. The first members of the venture's Product Team are not yet formed (specification, "The first members are formed, and the team then selects and hires for itself"). *Proposed:* Open: how many members are "first members".

## Guarantees

1. The venture stands as a product of the portfolio with its mandate and its funding envelope ("An authorized venture is stood up as a product with its mandate and funding envelope"). Open: what a mandate holds.
2. The first members of its Product Team are formed in Product portfolio management, and from then on the team's selection and hiring is the team's own ("The first members are formed, and the team then selects and hires for itself").
3. Establishing employs nobody: a first member who is not yet an employee is taken on in Talent acquisition (the same scenario).
4. Team capacity needs passed to Talent acquisition state roles, skills and timing and name no person ("Team capacity needs name roles, skills and timing, never a person").
5. The venture is followed until its team runs itself; then the establishment ends and no member is formed for the team here ("The venture is followed until its team runs itself"). Open: what shows it.
6. Nothing is stood up, and nobody is formed as a first member, for a proposal that has not been authorized ("A proposal that has not been authorized is not established").
7. *Proposed.* A first member is chosen by the holder of a role; an AI agent may prepare the mandate and work with a person, and chooses nobody (entry, How it is done; rests on the capability's candidate mode, not on a scenario).
8. Product portfolio management selects the first members in the forming team's place, by a named hand-over to Talent acquisition, until the team can reach consensus; the proposing team's members join by transfer (Strategy & Governance 12).
9. A venture's funding envelope requires its authorization, and an authorization lapses without an envelope (Strategy & Governance 12).

## Error behaviour

Strategy & Governance 12 settled how members of the proposing team join, how a chosen person is handed over and when the team runs itself (when it can reach consensus), so `mgmt.undecided.proposing-team-member-joining-venture`, `mgmt.undecided.chosen-person-handover-not-agreed` and `mgmt.undecided.team-runs-itself-not-defined` are no longer used here.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Establishment is asked for a proposal that has not been authorized | `mgmt.not-ready.venture-not-authorized` | Nothing is stood up and nobody is formed (guarantee 6) | Waits for the authorization decision |
| No funding envelope is set for the venture | `mgmt.not-found.funding-envelope-not-set` (Capital planning's code) | The venture is not recorded as established. *Proposed:* Open: whether first members may be formed before the envelope | Checks with Capital planning |
| *Proposed.* A mandate is to be drawn up and nothing records what a mandate holds | `mgmt.undecided.venture-mandate-not-defined` | Open | Stops and raises the open question (entry, open question 3) |
| A capacity need names a person | `mgmt.not-permitted.named-person-in-capacity-needs` | Nothing is passed to Talent acquisition (guarantee 4) | Restates the need as roles, skills and timing |
| A member is to be formed for a team whose first members are formed, or which runs itself | `mgmt.not-permitted.team-selects-for-itself` | No member is chosen; the choice is the team's (guarantees 2 and 5) | The team selects and hires the member itself |
| *Proposed.* No suitable person is available as a first member | `mgmt.not-found.no-person-available-for-team` | No first member is chosen. Open: what follows | Open |
| *Proposed.* A person chosen declines | `mgmt.withdrawn.chosen-person-declined` | The person does not join the team. Open: what follows | Open |
| Intake cannot take a first member on | intake's own code, passed on | See the [new-hire intake contract](new-hire-intake.md) | See that contract |

## Rules enforced

- `mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio`: guarantees 2, 3 and 5 and the `team-selects-for-itself` error.
- `pt:catalog/policy/team-selects-its-own-members`: guarantees 2 and 5.
- `mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending`: precondition 2 (the envelope is set in Capital planning, not here).

## Related capabilities

`bss:journey/new-team-hiring-readiness` no longer uses this capability and no hand-over to Business Support is written (Business Support People Enablement 13); the edges that remain:

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Venture establishment | triggers | Team rebuild cooperation (`pt:capability/team-rebuild-cooperation`) | Retyped from `parallel_with` (Decided by The Board, 13 December 2026 (contract-table review, graph-change)). The Product Team capability covers cooperating "when the team's first members are formed" (Product Team graph; journey stage 1) |
| Venture establishment | precedes | Member selection and hiring (`pt:capability/member-selection-and-hiring`) | The team's own selection and hiring is taken over once the first members are formed (graph edge to Membership & hiring; journey stage 5) |

Outside this journey, and not reported as edges: the capability rests on New venture authorization (precondition 1) and Capital allocation (precondition 2), and the graph relates it to new-hire intake and workforce planning in Talent acquisition and to the Technical Team's transfer candidates.

## Links

- Capability entry: [`../capabilities/venture-establishment.md`](../capabilities/venture-establishment.md)
- Specification: [`../specifications/venture-establishment.feature`](../specifications/venture-establishment.feature)
- Rules: [`../policies/first-members-and-rebuilding-in-portfolio.md`](../policies/first-members-and-rebuilding-in-portfolio.md), [`../policies/portfolio-capital-apart-from-corporate-own-spending.md`](../policies/portfolio-capital-apart-from-corporate-own-spending.md)
- Decisions: Management domain map, Decisions from review, "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people?"
- Cross-domain contracts it relies on: [`capital-planning-to-product-portfolio-management-funding-envelopes`](capital-planning-to-product-portfolio-management-funding-envelopes.md); [`product-portfolio-management-to-talent-acquisition-team-capacity-needs`](product-portfolio-management-to-talent-acquisition-team-capacity-needs.md). None exists for the Product Teams rows ("Proposals for new products or ontologies; decisions on new ventures, succession and failure"; "Portfolio decisions, funding, capacity; product results back"), for a person chosen, for the members available for transfer, or for a notice to Business Support.

## Open questions

1. Settled (Strategy & Governance 12): a person chosen reaches Talent acquisition by a named hand-over; no context-map row carries that hand-over inside the Management Team yet. The member reaches the team on the row "Each formed member who has joined the team" (The Board, 13 December 2026).
2. Settled in part (Strategy & Governance 12): the choice passes to the team when it can reach consensus. How many members are "first members" is still open.
3. What a mandate holds (entry, open question 3).
4. Which Product Team subdomain receives the established venture: the Product Team context map places "portfolio decisions, funding, capacity" at Product roadmap & improvement and "venture, succession & failure decisions" at New product & ontology proposals; a new team has neither running yet.
5. Whether the hire approval, the offer and the checks apply to a first member or to a transfer (Management domain map, open question 8, fifth item).
6. Needs agreement from `pt-management` and `pt-product-evolution` (the new team's side), `tech-talent-development` (members available for transfer), `mgmt-human-resources` (capacity needs and intake) and `mgmt-finance-investor-relations` (the funding envelope).

---
id: mgmt:catalog/contract/well-being-programmes
status: accepted
steward: mgmt:role/well-being-and-safety-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/well-being-programmes
graph_nodes: [mgmt:capability/well-being-programmes]
sources:
  - mgmt:catalog/capability/well-being-programmes
  - mgmt:catalog/specification/well-being-programmes
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/contract/people-strategy
  - mgmt:catalog/contract/collective-separation-measures
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 18)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-070)
---

# Well-being programmes: capability contract

Promises the remote workforce that a well-being programme is run with a person leading it, promises the people affected by a collective separation that well-being support is available to them, and promises every employee that an individual's take-up stays inside Human Resources. It states no law. The grouping into "a well-being programme" and "well-being support" is *Proposed* (entry).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* What the programme is to achieve | The design of the programme. Open: what it holds; no source says | Well-being and safety coordinator (Organizational well-being) | no | always, for a programme |
| The agreed people strategy | The strategy as the Management Team agreed it | People strategy (Talent acquisition) | no | when a programme follows a people strategy |
| Engagement and people-risk signals | Signals in aggregate | Engagement measurement, Aggregate people-risk reporting (Organizational well-being) | no | when a programme follows them (`mgmt:journey/well-being-programme-cycle`, stage 1) |
| The people affected by a collective separation | That a measure has recorded people affected, and who they are. Open: which facts pass (entry, open question 5) | Collective separation measures (Employment & separation); held in Employment & separation | yes | for support in a collective separation |
| What a wellness provider offers | A provider's offer, translated at the edge. Outside providers deliver well-being support; Organizational well-being chooses them and Procurement contracts them in advance (steward survey Human Resources 18) | Benefits & wellness providers (external party) | no | always, for support |
| That the chosen provider is contracted | Procurement holds the contract (steward survey Human Resources 18) | Procurement (Shared Operations); context-map row "Choice of benefits, well-being and outplacement providers" (Human Resources 4 and 18) | no | before support is delivered |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The well-being programme, running | That a programme is running for the remote workforce | The workforce. Open: how it is announced; the announcement sits in Brand & corporate communications and no context-map row carries it | no |
| Well-being support, available to the people an event concerns | That support is available to them; who it was made available to is held in Organizational well-being | The people affected: those who leave and those who stay (steward survey Human Resources 4). Open: for how long after employment ends (entry, open question 3) | yes |
| The provider chosen, for sourcing and contracting | Which provider Organizational well-being chose | Procurement (Shared Operations); context-map row "Choice of benefits, well-being and outplacement providers" | no |
| Take-up and effect, in aggregate | Facts in aggregate about how a programme or support is used | Engagement measurement (Organizational well-being); Well-being and safety coordinator | no. Open: the level of aggregation (entry, open question 8) |

## Preconditions

1. For a programme that follows a people strategy: the Management Team has agreed the strategy (`mgmt:capability/people-strategy`; people strategy contract, guarantee 3; "Only an agreed people strategy is carried into a well-being programme").
2. For support in a collective separation: a collective separation measure has recorded the people affected (`mgmt:capability/collective-separation-measures`; "Well-being support is available to the people affected by a collective separation").
3. *Proposed.* For a programme to be running: the Well-being and safety coordinator has designed it ("A well-being programme runs for the remote workforce"; rests on the candidate role and journey).

## Guarantees

1. *Proposed.* A well-being programme that has been designed runs for the remote workforce, and a person leads its delivery; AI helps and does not lead ("A well-being programme runs for the remote workforce"; rests on the capability's candidate mode).
2. Take-up and effect are known in aggregate ("Take-up and effect are known in aggregate"; outcome of `mgmt:journey/well-being-programme-cycle`).
3. No individual's take-up of a programme or of support leaves Human Resources (same scenario; Management domain map, "Personal data stays inside this domain").
4. In a collective separation, well-being support is available from the announcement, to those who leave and to those who stay ("Well-being support is available to the people affected by a collective separation"; steward survey Human Resources 4).
5. Well-being support ends nobody's employment and changes nothing in who is affected; both stay where they sit in Employment & separation (same scenario; `mgmt:catalog/invariant/only-management-ends-employment`).
6. Nothing is carried from a people strategy into a programme until the strategy is agreed ("Only an agreed people strategy is carried into a well-being programme").
7. A provider's own terms are translated at the edge and do not become Management Team terms (Management context map, External parties; no scenario).
8. Well-being support is delivered by outside providers that Organizational well-being chose and Procurement contracted in advance; no provider is first sought when an event happens ("Support is delivered by a provider engaged in advance"; steward survey Human Resources 18).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A programme is to follow a people strategy the Management Team has not agreed | `mgmt.not-ready.people-strategy-not-agreed` | Nothing is carried from the draft into the programme (guarantee 6) | Waits for the Management Team's consensus decision on the strategy |
| Support in a collective separation is asked for and no measure has recorded the people affected | `mgmt.not-ready.people-affected-not-recorded` | Support is made available to nobody on an assumption of who is affected (guarantee 5) | Has the people affected recorded in Collective separation measures |
| *Proposed.* A programme is asked for and none is recorded | `mgmt.not-found.well-being-programme-not-recorded` | Nothing is returned as a programme | Designs a programme, or corrects the request |
| *Proposed.* Support is asked for an employee's family, or for how long after employment ends it lasts, or what it holds | `mgmt.undecided.well-being-support-recipients-and-content` | Support for leavers and those who stay holds (guarantee 4); the rest is open | Stops and raises the open question (entry, open questions 1 to 3) |
| *Proposed.* Facts about a person are to be given to a wellness provider and no rule says what may be given | `mgmt.undecided.personal-data-to-well-being-provider` | No personal data is handed over | Stops and raises the open question (entry, open question 7) |
| An individual's take-up is asked for from outside Human Resources | `mgmt.not-permitted.individual-well-being-take-up-requested` | Nothing about an individual is returned (guarantee 3) | Asks for take-up in aggregate |
| *Proposed.* The group is so small that an aggregate could show one person's take-up | `mgmt.undecided.well-being-aggregation-level` | No aggregate is returned for that group | Stops and raises the open question (entry, open question 8) |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5.
- "Personal data stays inside this domain" (Management domain map; no catalog entry): guarantee 3 and the errors `mgmt.not-permitted.individual-well-being-take-up-requested` and `mgmt.undecided.personal-data-to-well-being-provider`.
- Only an agreed people strategy is carried into well-being programmes (people strategy contract, guarantee 3; no catalog rule): precondition 1 and guarantee 6.
- External parties connect through an anti-corruption layer (Management context map; no catalog rule): guarantee 7.

## Related capabilities

Edges to capabilities of `mgmt:journey/collective-separation` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Well-being programmes | requires | Collective separation measures (`mgmt:capability/collective-separation-measures`) | Support is for the people affected, and only the measure records who they are (precondition 2; journey stages 2 and 7) |
| Well-being programmes | parallel_with | Outplacement support (`mgmt:capability/outplacement-support`) | Both are in stage 7, "Outplacement and well-being support". To be revised: support starts at the announcement, stage 4 (steward survey Human Resources 4) |

Not reported: an edge to Corporate purchasing (the provider is contracted in advance, not in the event, steward survey Human Resources 18).

## Links

- Capability entry: [`../capabilities/well-being-programmes.md`](../capabilities/well-being-programmes.md)
- Specification: [`../specifications/well-being-programmes.feature`](../specifications/well-being-programmes.feature)
- Rules: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: steward survey Human Resources 4 and 18; open register mgmt-070. Management domain map, Human Resources (subdomain table).
- Cross-domain contracts it relies on: none. The hand-over from Employment & separation stays inside Human Resources. The wellness provider is an external party (context-map row "Benefits & wellness providers, Organizational well-being, Benefits and well-being programmes", two-way); no contract for an external-party row exists, and none is written here.

## Open questions

1. Precondition 3 and guarantee 1 rest on a @proposed scenario and the candidate mode.
2. Who may receive support and what it holds (entry, open questions 1 to 3): the Outputs table leaves the recipients open.
3. Settled (guarantee 4; steward survey Human Resources 4): support starts at the announcement.
4. Two hand-overs have no context-map row: the announcement of a programme to Brand & corporate communications; the cost of a programme to whichever budget carries it.
5. Whether a context-map row with an external party gets a contract of its own (the same question as in the benefits programme design contract).
6. The level of aggregation (entry, open question 8): guarantee 2 names no number.

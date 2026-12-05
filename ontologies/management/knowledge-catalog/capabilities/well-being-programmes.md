---
id: mgmt:catalog/capability/well-being-programmes
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/well-being-programmes]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Organizational well-being; "Personal data stays inside this domain")
  - ontologies/management/domain-models/context-map.md (Organizational well-being rows; External parties, Benefits & wellness providers)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/contract/people-strategy
  - mgmt:catalog/capability/collective-separation-measures
  - mgmt:catalog/invariant/only-management-ends-employment
---

# Well-being programmes

Runs well-being programmes for a remote workforce.

No source says what a well-being programme holds, and none states a law. In the journeys, the same capability also gives well-being support in an event (a collective separation, a long absence, an employee's death). *Proposed:* this entry names the two as "a well-being programme" (run for the workforce) and "well-being support" (made available to the people an event concerns); whether support is always part of a programme is open.

## Where it sits

Organizational well-being subdomain, Human Resources domain, Management Team (Management domain map, Organizational well-being row: "Benefits and well-being programmes"). A subdomain says where the responsibility lives; it does not act.

Benefits & wellness providers connect to Organizational well-being for "Benefits and well-being programmes", two-way, through an anti-corruption layer like every external party (Management context map). Engagement signals pass both ways between Organizational well-being and Talent retention, and aggregate people risk, with no individual data, goes to Enterprise risk (Management context map). The graph gives this capability no `relates_to` edge to another subdomain.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Well-being and safety coordinator (`mgmt:role/well-being-and-safety-coordinator`).
- Contributing: none in the graph.
- In `mgmt:journey/collective-separation`, stage 7, the Employment and separation officer (outplacement) and the Corporate buyer (purchasing) are roles of the same stage. In `mgmt:journey/well-being-programme-cycle`, stage 4, the Brand and communications steward is a role at the announcement.

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: programmes for a remote workforce depend on trust and human contact; AI helps with scheduling, content and follow-up.

## Starts when

- In `mgmt:journey/collective-separation`: a collective separation has people affected and the journey reaches "Outplacement and well-being support" (stage 7). Whether support may start earlier, for example when the people affected are told (stage 4), is open.
- In `mgmt:journey/well-being-programme-cycle`: the people strategy, engagement signals or people-risk trends call for a programme.
- In the other journeys: a long absence (`mgmt:journey/long-absence`), an employee's death (`mgmt:journey/death-in-service`), or a decision on retention actions (`mgmt:journey/engagement-and-retention-review`).

## Ends when

- For a programme: the programme is running and its take-up and effect are known in aggregate (outcome of `mgmt:journey/well-being-programme-cycle`).
- For support in a collective separation: well-being support is available to the people affected. Nothing records when that support ends; see Open questions.

## Exceptions

Settled by recorded statements:

- Well-being support ends nobody's employment and decides nothing about who is affected: the decision to terminate employment is reserved to the Management Team and sits in Employment & separation ([Only the Management Team ends employment](../invariants/only-management-ends-employment.md)); who is affected is recorded in [Collective separation measures](collective-separation-measures.md).
- A people strategy that the Management Team has not agreed is not carried into a programme (people strategy contract, guarantee 3).
- An individual's take-up of a programme or of support is personal data and stays inside Human Resources ("Personal data stays inside this domain", Management domain map); what is known about take-up and effect is known in aggregate (journey outcome).

Not settled; each is an open question:

- Support is asked for people whose employment has ended, or for the family of an employee who has died: none of them is an employee.
- An outside provider is to deliver part of a programme or of the support: how it is engaged, and what may be given to it.
- The group is so small that an aggregate would show one person's take-up.

## Rules it depends on

- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft).
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry.
- Benefits and well-being programmes sit in Organizational well-being (Management domain map). Recorded; no catalog rule.
- External parties always connect through an anti-corruption layer (Management context map; `CLAUDE.md`, context-map design rules). Recorded; no catalog rule.
- Only an agreed people strategy is carried into benefits and well-being programmes ([people strategy contract](../contracts/people-strategy.md), guarantee 3; Management glossary, "Agreed people strategy"). Rests on a candidate journey.

No policy or invariant was written for this capability: no domain map, "Decisions from review" row or operating-model passage found states a rule about well-being programmes as such.

## Used by

- `mgmt:journey/collective-separation`, stage 7, "Outplacement and well-being support".
- `mgmt:journey/well-being-programme-cycle`, stages 2 ("Design of the programme") and 4 ("Announcement and delivery").
- `mgmt:journey/long-absence`, stage 5, "Well-being support during the absence".
- `mgmt:journey/death-in-service`, stage 2, "Support for the family and the team".
- `mgmt:journey/engagement-and-retention-review`, stage 5, "Decision on retention actions".

This entry was written for the first journey; the others are listed from the graph and not covered in detail.

## Specification

[`../specifications/well-being-programmes.feature`](../specifications/well-being-programmes.feature)

## Contract

[`../contracts/well-being-programmes.md`](../contracts/well-being-programmes.md) (draft)

## Open questions

1. What a well-being programme is and holds: no source says. No programme is recorded.
2. Whether well-being support in an event is part of a programme, or can be given when no programme is running.
3. Who may receive support in a collective separation: the journey's stage 7 follows the terminations (stage 5) and the final pay (stage 6), so the people affected may no longer be employees when it is reached. Whether support covers people whose employment has ended, for how long, and whether it covers the colleagues who stay, is not recorded. The same question arises for the family in `mgmt:journey/death-in-service`.
4. When support starts in a collective separation: at stage 7 as the candidate journey orders it, or from the communication to the people affected (stage 4).
5. Which facts about the people affected pass from Employment & separation to Organizational well-being. Both sit in Human Resources and may share a model; nothing says which facts are needed.
6. Whether the Corporate purchasing of stage 7 serves the well-being support, the outplacement or both. No context-map row links Organizational well-being and Procurement (the same gap is recorded for benefits programme design), and none names the budget that carries the cost of a programme.
7. What may be given to a benefits or wellness provider about the people it supports. Runs into "Personal data stays inside this domain" and the Management domain map's parked point on its reach.
8. The level of aggregation that keeps a person unidentifiable in a small company is not decided (the same gap as in `mgmt:journey/people-risk-reporting`, stage 1).
9. Whether a programme needs any agreement beyond the accountable role's, for example the Management Team's consensus decision or an approval of its cost.
10. Outside evidence is missing. The RAG holds no source on what the law requires of an employer's well-being or employee-assistance programme, on the confidentiality of a person's use of one, or on continuing such support after employment ends: US federal law, the law of each US state where people work (the states are not listed), and where Canada differs. Nothing here states any of it; the points are listed as evidence needed in the run notes.
11. No state model is written: the states of a programme are not recorded.

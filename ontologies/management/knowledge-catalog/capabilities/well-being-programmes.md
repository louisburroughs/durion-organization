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
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 18)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-070)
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

Candidate. Mode: AI-assisted. Provider: third-party (open register mgmt-070). Reason: "Outside providers deliver well-being support; Organizational well-being chooses them and Procurement holds the contract; AI helps with scheduling, content and follow-up."

## Starts when

- In `mgmt:journey/collective-separation`: well-being event support starts at the announcement (stage 4, communication to the people affected and the company), not at stage 7 (steward survey Human Resources 4). The journey still places it at stage 7.
- In `mgmt:journey/well-being-programme-cycle`: the people strategy, engagement signals or people-risk trends call for a programme.
- In the other journeys: a long absence (`mgmt:journey/long-absence`), an employee's death (`mgmt:journey/death-in-service`), or a decision on retention actions (`mgmt:journey/engagement-and-retention-review`).

## Ends when

- For a programme: the programme is running and its take-up and effect are known in aggregate (outcome of `mgmt:journey/well-being-programme-cycle`).
- For support in a collective separation: well-being support is available to the people who leave and to the colleagues who stay. Nothing records when that support ends; see Open questions.

## Exceptions

Settled by recorded statements:

- Well-being support ends nobody's employment and decides nothing about who is affected: the decision to terminate employment is reserved to the Management Team and sits in Employment & separation ([Only the Management Team ends employment](../invariants/only-management-ends-employment.md)); who is affected is recorded in [Collective separation measures](collective-separation-measures.md).
- A people strategy that the Management Team has not agreed is not carried into a programme (people strategy contract, guarantee 3).
- An individual's take-up of a programme or of support is personal data and stays inside Human Resources ("Personal data stays inside this domain", Management domain map); what is known about take-up and effect is known in aggregate (journey outcome).
- Well-being event support in a separation starts at the announcement and covers those who leave and those who stay (steward survey Human Resources 4).
- Well-being support is delivered by outside providers. Organizational well-being chooses the providers; Procurement sources them, contracts them and holds the contract; providers are engaged in advance, not when an event happens (steward survey Human Resources 18).

Not settled; each is an open question:

- Support is asked for the family of an employee who has died, who are not employees.
- What may be given to an outside provider about the people it supports.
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
3. Partly closed (steward survey Human Resources 4): support covers leavers and those who stay. For how long it lasts after employment ends is not recorded, nor whether it covers the family in `mgmt:journey/death-in-service`.
4. **Closed** (steward survey Human Resources 4): support starts at the announcement. The journey's stage order is listed for the graph in the knock-on notes.
5. Which facts about the people affected pass from Employment & separation to Organizational well-being. Both sit in Human Resources and may share a model; nothing says which facts are needed.
6. Procurement contracts both the well-being and the outplacement providers that Organizational well-being chooses, in advance (steward survey Human Resources 18). No context-map row yet links Organizational well-being and Procurement (listed in the knock-on notes), and none names the budget that carries the cost of a programme.
7. What may be given to a benefits or wellness provider about the people it supports. Runs into "Personal data stays inside this domain" and the Management domain map's parked point on its reach.
8. The level of aggregation that keeps a person unidentifiable in a small company is not decided (the same gap as in `mgmt:journey/people-risk-reporting`, stage 1).
9. Whether a programme needs any agreement beyond the accountable role's, for example the Management Team's consensus decision or an approval of its cost.
10. Outside evidence is missing. The RAG holds no source on what the law requires of an employer's well-being or employee-assistance programme, on the confidentiality of a person's use of one, or on continuing such support after employment ends: US federal law, the law of each US state where people work (the states are not listed), and where Canada differs. Nothing here states any of it; the points are listed as evidence needed in the run notes.
11. No state model is written: the states of a programme are not recorded.

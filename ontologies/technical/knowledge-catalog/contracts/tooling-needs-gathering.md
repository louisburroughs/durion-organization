---
id: tech:catalog/contract/tooling-needs-gathering
status: accepted
steward: tech:role/innovation-disseminator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/tooling-needs-gathering
graph_nodes: [tech:capability/tooling-needs-gathering]
sources:
  - tech:catalog/capability/tooling-needs-gathering
  - tech:catalog/specification/tooling-needs-gathering
  - tech:catalog/contract/research-agenda-setting
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
---

# Tooling needs gathering: capability contract

Promises Research agenda setting a current view of the tooling needs teams have stated, each recorded by a person holding the Innovation disseminator role with the team it came from; and promises every team that stating a need asks nothing of it and commits the Technical Team to no work. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A team's statement of need | What a team that uses the Technical Team's research, tools and methods says it needs from them, in conversation or in answer to a survey | The team. *Proposed:* For a Product Team: Product roadmap & improvement (graph relation) or DevOps (`pt:journey/delivery-pipeline-lifecycle`, stage 4). Open: no context-map row carries it into Packaging & dissemination (entry, open question 1) | no | for a need to be recorded |
| *Proposed.* Usage signals and survey answers | How teams use the Technical Team's tools, and what they answered | Open: which signals and from which tools is not set (entry, open question 3) | Open: may identify members (entry, Personal data) | Open |
| The team's withdrawal of a need | That a team no longer has a need it stated | The team that stated it | no | when given |
| The Innovation disseminator's recording | A person's recording of a stated need | Innovation disseminator (`tech:role/innovation-disseminator`) | no | for a need to be recorded |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* A drafted need, awaiting recording | A possible need drawn with AI from usage signals or survey answers | Innovation disseminator | no |
| A stated tooling need | What a team needs from the Technical Team's research, tools and methods, with the team it came from | Held in Packaging & dissemination; to Research agenda setting, Technology research & experiments, as a candidate topic (`tech:catalog/contract/research-agenda-setting`, input "A stated tooling need"; same domain) | no |
| The current view of stated needs | Every stated tooling need not withdrawn | Technology researcher (`tech:role/technology-researcher`). *Proposed:* Open: to Shared services management for the review of agreed services (entry, open question 2) | no |

## Preconditions

1. For a need to be recorded: a team has stated it ("A need a team states becomes a candidate topic for the research agenda", Given; graph mode reason, "Real needs surface in conversation with the teams").
2. For a need to be recorded: a person holding the Innovation disseminator role has recorded it; *Proposed:* a need drawn by AI is a draft ("A need drawn by AI from usage signals is a draft until the Innovation disseminator records it"; graph mode).
3. For a need to be withdrawn: it has been recorded and the team that stated it says it no longer has it ("A need the team no longer has is taken out of the current view").

## Guarantees

1. A recorded stated tooling need is held with the team it came from and is available to Research agenda setting as a candidate topic ("A need a team states becomes a candidate topic for the research agenda"; Technical glossary, *Stated tooling need* and *Candidate topic*).
2. *Proposed.* No need drawn by AI from usage signals or survey answers is offered as a stated tooling need until the Innovation disseminator has recorded it ("A need drawn by AI ... is a draft"). Rests on the graph's candidate mode.
3. Recording a need commits the Technical Team to no work, is not a service agreement or a recommendation, and asks nothing of the team that stated it; the need reaches the research agenda only through the Technology researcher's choice and the team's consensus ("A stated tooling need commits nothing"; `tech:catalog/contract/research-agenda-setting`, guarantees 1 to 3; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`; context-map design rules).
4. A need the team that stated it no longer has is taken out of the current view and no longer offered as a candidate topic ("A need the team no longer has is taken out of the current view"; graph description, "keeping that view current").

Not promised, because nothing recorded supports it: that needs reach Shared services management (entry, open question 2); an order of priority among needs (Research agenda setting, open question 2); that usage signals are collected at all (entry, open question 3).

## Error behaviour

Every code is new and is reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A need is to be recorded and no team has stated it | `tech.not-ready.tooling-need-not-stated` | Nothing is recorded | Asks the team, then records what it states |
| *Proposed.* A need is to be offered as a stated tooling need and the Innovation disseminator has not recorded it | `tech.not-ready.tooling-need-not-recorded` | It stays a draft and is not a candidate topic (guarantee 2) | Puts the draft to the Innovation disseminator |
| *Proposed.* A need is asked about or withdrawn and none is recorded for the team or subject meant | `tech.not-found.tooling-need-not-found` | Nothing changes | Checks which need is meant |
| Gathering needs is asked to put a need on the research agenda, commit work, make a service agreement, record a recommendation, or approve or change a team's roadmap | `tech.declined.outside-tooling-needs-gathering` | Nothing of it is done (guarantee 3) | Research agenda setting and the team's consensus for the agenda; Shared services management for agreements; the register for recommendations; the team for its roadmap |
| *Proposed.* A need is to come from a Product Team, or go to Shared services management, by a link no context-map row carries | `tech.undecided.tooling-needs-route-not-agreed` | Nothing crosses on an assumed link; needs stated in conversation are still recorded | Stops and raises the open question (entry, open questions 1 and 2) |
| *Proposed.* Usage signals or survey answers are to be collected, or would identify a member | `tech.undecided.usage-signals-scope-not-set` | Nothing is collected from signals | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`: guarantee 3 and `tech.declined.outside-tooling-needs-gathering`.
- "Product Teams are customers. Interfaces to them are services or published constraints with help to meet them, never routine approval gates" (context-map design rules; no catalog entry): guarantee 3.

## Related capabilities

Edges to other capabilities of `tech:journey/research-agenda-cycle` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/tooling-needs-gathering` | precedes | `tech:capability/research-agenda-setting` | Journey order (stage 1, then stage 3); a stated tooling need is one kind of candidate topic. Not `requires`: a candidate topic can also come from scouting or a received innovation (Research agenda setting contract, precondition 1) |
| `tech:capability/tooling-needs-gathering` | parallel_with | `tech:capability/technology-scouting` | Both in stage 1, "Collection of candidate topics"; each gives a different kind of candidate topic |
| `tech:capability/tooling-needs-gathering` | parallel_with | `tech:capability/product-team-innovation-intake` | Both in stage 1, as above |

## Links

- Capability entry: [`../capabilities/tooling-needs-gathering.md`](../capabilities/tooling-needs-gathering.md)
- Specification: [`../specifications/tooling-needs-gathering.feature`](../specifications/tooling-needs-gathering.feature)
- Rules: [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, purpose ("Demonstrate, don't police")
- Cross-domain contracts it relies on: none exists. No row carries stated needs from a Product Team into Packaging & dissemination; the row "service agreements: research, tools, methods" with Shared services management carries agreements, not needs, and has no cross-domain contract.

## Open questions

1. Needs from a Product Team (entry, open question 1): the first input's route is open.
2. Needs to Shared services management (entry, open question 2): the third output's second destination is open.
3. Usage signals (entry, open question 3): the second input is open, and the secondary AI-autonomous mode has no operation until it is set.
4. Needs from Business Support or the Management Team (entry, open question 4).
5. Guarantee 2 rests on the graph's candidate mode; guarantees 1, 3 and 4 rest on decided scenarios of the accepted specification.

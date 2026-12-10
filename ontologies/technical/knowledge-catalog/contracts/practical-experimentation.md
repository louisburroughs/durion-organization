---
id: tech:catalog/contract/practical-experimentation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/practical-experimentation
graph_nodes: [tech:capability/practical-experimentation]
sources:
  - tech:catalog/capability/practical-experimentation
  - tech:catalog/specification/practical-experimentation
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/contract/sandbox-provisioning
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-034)
---

# Practical experimentation: capability contract

Promises the Technical Team that an experiment runs only in a ready tools-development sandbox, that a person decides what it proves and confirms what it found, and that its findings are recorded with the item put forward or set aside; and promises every team that findings are not a recommendation, buy nothing and run nothing in production. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The item to investigate | The technology, tool, method or received innovation the experiment is about; in this journey, a candidate agent framework or automation tool | Technology research & experiments (watch-list entry, received innovation or research agenda choice, same subdomain). Open: whether a framework candidate needs the agenda's choice (entry, open question 4 of Technology scouting) | no | always |
| What the experiment is to prove | A person's statement of the question the experiment answers | Technology researcher (`tech:role/technology-researcher`) | no | always |
| The ready sandbox | That a tools-development sandbox is set up and ready for the experiment | Tools-development sandboxes (context-map link "sandboxes for experiments"; `tech:catalog/contract/sandbox-provisioning`, output "The ready sandbox"); Sandbox steward | no | always |
| The vendor and licence assessment | Whether the candidate's vendor and licence fit, as approved | Component sourcing (`tech:capability/vendor-and-licence-assessment`, stage 2). Open: whether the trial waits for it, and no context-map row (entry, open questions 1 and 5) | no | Open |
| The trial of an agent framework | What the Agent tooling engineer tried with the framework as an experiment | Agent tooling engineer (`tech:role/agent-tooling-engineer`), contributing role in the graph. Open: division with Agent framework evaluation (entry, open question 4) | no | when the item is an agent framework or automation tool |
| Data to work on | Data the trial needs | Open: which data may enter a sandbox (entry, open question 2) | Open | Open |
| The researcher's agreement to host a learning member | That the Technology researcher running the experiment agrees to host a member whose plan includes joining it | Technology researcher (`tech:role/technology-researcher`); steward survey decision, Talent Development 8 | no | when a learning member is to join the experiment |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The experiment findings | What was tried and what was learned, confirmed by a person | Technology researcher; held in Technology research & experiments | no |
| Promising results | Findings that hold up, put forward for generalization and validation | Generalization & validation (context-map link "promising results", same domain) | no |
| The reason for setting the item aside | Why an item is not taken further | Technology researcher; held in Technology research & experiments | no |
| The findings for the build-or-buy judgement | What the trial showed, for stage 4 | Open: Build-or-buy evaluation, Component sourcing; no context-map row (entry, open question 5) | no |

## Preconditions

1. An item to investigate is named (specification, first scenario, first Given; `tech:journey/agent-framework-recommendation`, stages 1 and 3).
2. A person holding the Technology researcher role has stated what the experiment is to prove ("A person decides what an experiment proves and confirms what it found"; graph mode reason).
3. A tools-development sandbox is ready for the experiment (first scenario; Sandbox provisioning, guarantee of a ready sandbox; context-map link "sandboxes for experiments").
4. For findings to be recorded: the experiment has run and the Technology researcher has confirmed what it found (second and third scenarios).
5. For findings to be read or passed on: they are recorded (guarantee 3).

## Guarantees

1. An experiment runs in a tools-development sandbox and nothing of it runs in production ("An experiment runs in a tools-development sandbox and nothing of it runs in production"; sandbox policy, point 1).
2. An experiment has recorded findings only when a person holding the Technology researcher role has stated what it is to prove and confirmed what it found; work an AI agent did is not findings by itself ("A person decides what an experiment proves and confirms what it found"). Rests on the graph's candidate mode.
3. The experiment findings say what was tried and what was learned, and the item is either put forward with its promising results for generalization and validation, or set aside with the reason ("Findings are recorded and the item is put forward or set aside").
4. Findings are not a recommendation: nothing is recorded as recommended, nothing is bought, and no team is asked to adopt anything ("Findings are not a recommendation"; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`).
5. A learning member joins an experiment only when the Technology researcher running it has agreed to host the member ("A learning member joins an experiment only when its researcher agrees to host"; steward survey decision, Talent Development 8).

Not promised, because nothing recorded supports it: that a trial waits for vendor and licence assessment or licence clearance (entry, open question 1); any reply to an origin team (entry, open question 6); that findings reach Build-or-buy evaluation (entry, open question 5); how long findings are kept (entry, open question 3).

## Error behaviour

`tech.undecided.sandbox-data-rules-not-stated` is existing (Technical `errors.md`); every other code is new and is reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An experiment is to start and no tools-development sandbox is ready for it | `tech.not-ready.experiment-sandbox-not-ready` | Nothing of the experiment runs (guarantee 1) | Asks Sandbox provisioning for a sandbox, then tries again |
| An experiment is to start and no person has stated what it is to prove | `tech.not-ready.experiment-purpose-not-stated` | Nothing of the experiment runs | The Technology researcher states it |
| Findings are to be recorded, read as findings or passed on, and the Technology researcher has not confirmed them | `tech.not-ready.experiment-findings-not-confirmed` | The experiment has no recorded findings (guarantee 2) | The Technology researcher confirms or reworks them |
| An experiment or its findings are asked for and none is recorded | `tech.not-found.experiment-not-found` | Nothing changes | Checks which experiment is meant |
| The experiment is asked to run in production or to reach a production system, to record a recommendation, to buy or license something, or to offer the item to another team as tried | `tech.declined.outside-practical-experimentation` | Nothing runs in production, is recommended, bought or offered (guarantees 1 and 4) | Goes to the recommendation and adoption register for a recommendation; to Component sourcing for buying; to Generalization & validation for reuse |
| A learning member is to join an experiment and its researcher has not agreed to host | `tech.not-ready.researcher-has-not-agreed-to-host` (existing; reused, open register 2, FINAL-SET tech2-034) | The member does not join (guarantee 5) | Asks the Technology researcher to agree, or the member and mentor plan another experiment |
| The trial needs data, and the rules for which data may enter a sandbox are not stated | `tech.undecided.sandbox-data-rules-not-stated` (existing) | No such data is used | Stops and raises the open question (entry, open question 2) |
| The trial needs a trial-only licence or evaluation agreement, or is to start before the vendor and licence assessment, and no rule says who may accept it or whether the trial waits | `tech.undecided.trial-licence-terms-not-defined` | Nothing is accepted on Durion's behalf | Stops and raises the open question (entry, open question 1) |
| Findings are to go to Build-or-buy evaluation or to Automation & agent tooling, or it is needed whether this capability or Agent framework evaluation records a framework trial | `tech.undecided.experiment-findings-handover-not-agreed` | The findings stand where they are recorded; nothing crosses on an assumed link | Stops and raises the open question (entry, open questions 4 and 5) |

## Rules enforced

- `tech:catalog/policy/tools-development-sandboxes-are-non-production` (point 1): precondition 3, guarantee 1 and the declined error.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`: guarantee 4.
- "Generalize at the boundary" (Technical context map, design principle 3; no catalog entry): guarantee 3 and the declined error.

## Related capabilities

Edges to other capabilities of `tech:journey/agent-framework-recommendation` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/vendor-and-licence-assessment` | precedes | `tech:capability/practical-experimentation` | Order of the journey (stage 2, then stage 3) and of `tech:journey/technology-scouting-to-experiment` (stage 3 "Licence and vendor check for the trial", then stage 5). Not `requires`: whether a trial waits for the assessment is a recorded gap (entry, open question 1) |
| `tech:capability/practical-experimentation` | parallel_with | `tech:capability/agent-framework-evaluation` | Both in stage 3 of the journey and in stage 5 of `tech:journey/technology-scouting-to-experiment`; the graph has the Agent tooling engineer contribute framework trials here |
| `tech:capability/practical-experimentation` | precedes | `tech:capability/build-or-buy-evaluation` | Order of the journey (stage 3, then stage 4). Not `requires`: no context-map row carries the findings to Component sourcing (entry, open question 5) |

## Links

- Capability entry: [`../capabilities/practical-experimentation.md`](../capabilities/practical-experimentation.md)
- Specification: [`../specifications/practical-experimentation.feature`](../specifications/practical-experimentation.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md); [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (experiment records)
- Decisions: Technical domain map, scope decision "Production operations"; Decisions from review "Lab environments"
- Cross-domain contracts it relies on: none. The sandbox comes from the same domain ([`sandbox-provisioning`](sandbox-provisioning.md)).

## Open questions

1. Trial licences and whether a trial waits for the licence and vendor check (entry, open question 1): the fourth input is open.
2. Data in the sandbox (entry, open question 2): the sixth input is open.
3. The division with Agent framework evaluation, and the route of findings to Component sourcing (entry, open questions 4 and 5): the fifth input and the fourth output are open.
4. Guarantee 2 rests on the graph's candidate mode; the outcomes in guarantee 3 on candidate journeys, not on a recorded decision.
5. No law is stated; evidence is needed on what evaluation and open-source licences permit in a trial, for the US (federal and the states involved, not listed) and Canada.

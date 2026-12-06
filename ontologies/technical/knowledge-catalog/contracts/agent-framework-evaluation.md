---
id: tech:catalog/contract/agent-framework-evaluation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/agent-framework-evaluation
graph_nodes: [tech:capability/agent-framework-evaluation]
sources:
  - tech:catalog/capability/agent-framework-evaluation
  - tech:catalog/specification/agent-framework-evaluation
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
---

# Agent framework evaluation: capability contract

Promises whoever relies on a framework evaluation (the build-or-buy judgement, the register, and the teams that may later adopt) that it records a person's judgement of a candidate's fit for teams, made on trials run only in the Technical Team's tools-development sandboxes; and promises every team that an evaluation recommends, buys, selects and requires nothing. Written for `tech:journey/agent-framework-recommendation`, stage 3. The grouping of inputs and outputs, and the names "framework evaluation" and "trial results", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The candidate | Which agent framework or automation tool is to be evaluated, and who brought it forward (scouting, a vendor or a Product Team) | Open: stage 1 sits in Technology research & experiments; no context-map row carries a candidate into Automation & agent tooling (entry, open question 5) | no | always |
| A tools-development sandbox for the trial | That a sandbox is ready for the trial | Tools-development sandboxes (Sandbox steward, journey stage 3). Open: no row carries it to Automation & agent tooling | no | to trial |
| The trial results | What the trials and comparisons showed, prepared with AI | Automation & agent tooling | no | always |
| The practical experiments behind an evaluation | What experiments on the candidate showed | Technology research & experiments (graph edge). Open: no context-map row; whether always needed (entry, open questions 5 and 7) | no | Open |
| The view of fit with the domain agent methods | How the candidate fits the methods domain agents follow | Agent methods engineer (`tech:role/agent-methods-engineer`; graph, contributing role) | no | Open: whether for every candidate (entry, open question 1) |
| The Agent tooling engineer's judgement | Whether the candidate fits teams, and why | Agent tooling engineer (`tech:role/agent-tooling-engineer`) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The framework evaluation | The judged fit of the candidate for teams, favourable or not, with the reasons and the trial results it rests on | Automation & agent tooling; Agent tooling engineer. Open: to Component sourcing (build or buy) for stage 4, no context-map row (entry, open question 5) | no |
| That no evaluation stands | That the candidate has not been judged, or the request was not one this capability takes | Whoever asked | no |
| The reasons for not recommending | Why a candidate judged unfit is not recommended | Open: where they are published (entry, open question 4) | no |

## Preconditions

1. A candidate agent framework or automation tool has been brought forward for evaluation (specification, first scenario, Given; journey trigger).
2. To trial: a tools-development sandbox is available for the trial (specification, first scenario, Given; journey stage 3).
3. For an evaluation to stand: the Agent tooling engineer has judged the candidate's fit for teams (specification, "A comparison prepared with AI is not an evaluation until a person has judged it"; graph mode reason).

## Guarantees

1. Trials run only in the Technical Team's tools-development sandboxes and never in production ("A candidate is trialled in a tools-development sandbox and judged by the Agent tooling engineer"; sandbox policy, statement 1).
2. A framework evaluation stands only once the Agent tooling engineer has judged the candidate; trials and comparisons prepared with AI are not an evaluation ("A comparison prepared with AI is not an evaluation until a person has judged it").
3. A judgement, favourable or not, is recorded with its reasons ("A candidate judged unfit is recorded with the reasons"; first scenario).
4. An evaluation obliges no team and is not itself a recommendation: a recommendation exists only once entered in the recommendation and adoption register ("A favourable evaluation binds no team and is not itself a recommendation"; one-register policy, statement 1; "Demonstrate, don't police").
5. Evaluating buys nothing, selects no vendor and holds no contract, and makes no licence, legal or security judgement ("Evaluating buys nothing and makes no licence or security judgement"; shared-vendor policy; scope decision "Security, identity & compliance").

## Error behaviour

All codes but `tech.undecided.sandbox-data-rules-not-stated` are new with this contract and are proposed in the notes. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A trial or an evaluation is asked for and no candidate is stated | `tech.not-ready.no-candidate-framework-stated` | Nothing is trialled or judged | States the candidate |
| A trial is to start and no tools-development sandbox is available for it | `tech.not-ready.trial-sandbox-not-available` | Nothing is trialled anywhere else (guarantee 1) | Asks the Sandbox steward for a sandbox and tries again |
| A trial is asked for in production, in a product's environment or in a Product Team's own sandbox | `tech.declined.trial-outside-tools-development-sandbox` | No trial runs there (guarantee 1) | Asks for a tools-development sandbox |
| An evaluation is to be recorded as standing, or relied on, and the Agent tooling engineer has not judged the candidate | `tech.not-ready.framework-evaluation-not-judged` | No evaluation stands; trial results are not returned as one (guarantee 2) | Puts the trial results to the Agent tooling engineer |
| An evaluation is asked about and none is recorded for the candidate | `tech.not-found.framework-evaluation-not-found` | Nothing is returned as an evaluation | Asks for an evaluation |
| The capability is asked to recommend, register, require adoption, buy, select a vendor, hold a contract, or judge a licence or a vendor's security | `tech.declined.outside-agent-framework-evaluation` | None of it is done here (guarantees 4 and 5) | Recommendation and adoption register for a recommendation; Vendor and licence assessment, Open-source licence advice (Business Support) or Vendor security requirements (Business Support) for the stage 2 checks; Procurement (Management Team) for a shared vendor contract |
| A candidate is to be judged and no criteria for fit are recorded | `tech.undecided.framework-evaluation-criteria-not-defined` | No candidate is ranked by an invented criterion | Stops and raises the open question (entry, open question 1) |
| A trial is to start and the stage 2 checks are not all done, and no rule says whether it may | `tech.undecided.trial-before-stage-two-checks` | Nothing is trialled on an assumption | Stops and raises the open question (entry, open question 2) |
| Data is to be used in a trial, and the rules for which data may enter a sandbox are not stated | `tech.undecided.sandbox-data-rules-not-stated` | No such data is used | Stops and raises the open question (entry, open question 3) |
| The reasons for not recommending a candidate are to be published, and no rule says where or by which capability | `tech.undecided.unrecommended-candidate-reasons-publication` | The reasons stay with the evaluation (guarantee 3); nothing is published on an assumption | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- [`tech:catalog/policy/tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md): guarantee 1.
- [`tech:catalog/policy/one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md), statement 1: guarantee 4.
- [`tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement`](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md): guarantee 5, for a vendor every product depends on.
- Technical domain map, purpose, "Demonstrate, don't police", and scope decision "Security, identity & compliance": guarantees 4 and 5. Recorded; no catalog entry.
- Guarantee 2 and precondition 3 rest on the graph's candidate mode and its reason; no rule in a catalog states them.

## Related capabilities

Edges to other capabilities of `tech:journey/agent-framework-recommendation` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Vendor and licence assessment (`tech:capability/vendor-and-licence-assessment`) | precedes | Agent framework evaluation | Stage 2 before stage 3. Not `requires`: whether a trial waits for the assessment is not recorded (entry, open question 2) |
| Agent framework evaluation | parallel_with | Practical experimentation (`tech:capability/practical-experimentation`) | Both in stage 3; the graph calls the experiments "the practical experiments behind an evaluation", but no contract shows the evaluation's precondition resting on an experiment's output (entry, open question 7) |
| Agent framework evaluation | precedes | Build-or-buy evaluation (`tech:capability/build-or-buy-evaluation`) | Stage 3 before stage 4, with the Agent tooling engineer named in both. Not `requires`: that contract takes no framework evaluation as an input, and no context-map row carries one to Component sourcing (entry, open question 5) |

No edge to stages 5 and 6 is reported: no source shows a framework evaluation reaching them except through the build-or-buy judgement.

## Links

- Capability entry: [`../capabilities/agent-framework-evaluation.md`](../capabilities/agent-framework-evaluation.md)
- Specification: [`../specifications/agent-framework-evaluation.feature`](../specifications/agent-framework-evaluation.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [`../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md`](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); Decisions from review, "Lab environments" and "How many registers does the Technical Team keep of what it has recommended and who adopted it?"
- Cross-domain contracts it relies on: none. No context-map row carries a candidate in or an evaluation out across a domain boundary.

## Open questions

1. What a candidate is evaluated against, and whether the Agent methods engineer's view is needed for every candidate (entry, open question 1).
2. Whether a trial waits for the stage 2 checks; precondition 2 and the first edge rest only on the journey's order (entry, open question 2).
3. Which data may be used in a trial (entry, open question 3).
4. Where the reasons for not recommending are published; the third output has no destination (entry, open question 4).
5. The candidate's arrival and the evaluation's departure cross domain boundaries with no context-map row (entry, open question 5).
6. Whether demonstrating to teams is done here or in Adoption support; no guarantee covers a demonstration (entry, open question 6).
7. How the evaluation and Practical experimentation divide the stage (entry, open question 7).

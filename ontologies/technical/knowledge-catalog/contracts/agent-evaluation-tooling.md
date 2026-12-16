---
id: tech:catalog/contract/agent-evaluation-tooling
status: accepted
steward: tech:role/agent-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/agent-evaluation-tooling
graph_nodes: [tech:capability/agent-evaluation-tooling]
sources:
  - tech:catalog/capability/agent-evaluation-tooling
  - tech:catalog/specification/agent-evaluation-tooling
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/contract/model-integration
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 5)
---

# Agent evaluation tooling: capability contract

Promises a Product Team that the evaluation tooling it is offered was built and tested only in the Technical Team's tools-development sandboxes, evaluates only against the criteria the team supplies from its catalog and approved standards, and was approved by the Agent tooling engineer before any team could rely on it; and promises every team that the Technical Team runs it on no product, judges no team's agent and binds no team. Written for `pt:journey/ai-model-change`, stage 3. The grouping of inputs and outputs, and the names "evaluation criteria", "built evaluation tooling" and "approved evaluation tooling", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The call for evaluation | That approved AI agent requirements, or a Product Team's request, call for a way to evaluate an agent's actions; in this journey, a team choosing a replacement model | Open: no context-map row carries a Product Team's request into Automation & agent tooling (entry, open question 1) | no | always |
| The evaluation criteria | What counts as a correct action, drawn from the team's own catalog and from approved standards (approved AI agent requirements among them); never drafted or proposed requirements | The Product Team, when it runs the tooling (decisions-steward-survey, AI & Agent Engineering 5) | no | to run |
| *Proposed.* The ontology consistency checks | The checks the evaluation builds on | Ontology quality & validation tooling (graph relation). Open: no context-map row (entry, open question 3) | no | always |
| A ready sandbox | That a tools-development sandbox is set up for building and testing | Tools-development sandboxes (Sandbox provisioning), on the row "a ready sandbox" (Technical context map, section 1) | no | to build and test |
| Test data | Data used to test the tooling | Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; no customer or personal data (P-78, third open register, 10 December 2026; AI & Agent Engineering 12) | no | to test |
| The approval or the decline | The Agent tooling engineer's decision on the built tooling | Agent tooling engineer (`tech:role/agent-tooling-engineer`) | no | always, before any team relies on the tooling |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Built evaluation tooling, awaiting approval | The tooling as built with AI and tested in a sandbox; available to no team | Agent tooling engineer | no |
| The approved evaluation tooling | Tooling a Product Team can run on its own agent, before release and in use | Product engineering and SRE (Product Team), on the tooling's own context-map row (Product Team decisions-steward-survey, Product Development 5); Automation & agent tooling keeps the record | no |
| That no tooling stands | That the build was declined or is not approved | Whoever asked | no |

## Preconditions

1. Evaluation has been called for: by approved AI agent requirements, or by a Product Team's request (`tech:journey/agent-evaluation-tooling-release`, trigger; `pt:journey/ai-model-change`, stage 3).
2. To run: the Product Team supplies the criteria from its own catalog and approved standards; the tooling evaluates against nothing else (specification, "The tooling evaluates only against stated criteria" and "The Product Team supplies the criteria from its catalog and approved standards"; decisions-steward-survey, AI & Agent Engineering 5).
3. To build: a tools-development sandbox is ready (sandbox policy, statement 1; specification, first scenario, Given).
4. To approve or decline: built tooling exists (first and second scenarios, Given).

## Guarantees

1. No team can rely on evaluation tooling until the Agent tooling engineer has approved it; declined tooling does not stand, and tooling approved earlier is unchanged ("Evaluation tooling is not relied on until the Agent tooling engineer approves it"; "Tooling the Agent tooling engineer declines does not stand"; graph mode reason).
2. The tooling is built and tested only in the Technical Team's tools-development sandboxes; the Technical Team runs it on no product, in no team's pipeline and on no agent in production (sandbox policy, statement 1; Technical domain map, scope decision "Production operations"; "The Product Team runs approved tooling and judges its own agent").
3. The Product Team judges its own agent with the tooling's result; the tooling approves no release, chooses no model, halts no agent and decides nothing about the team's agent (same scenario; Technical domain map, Decisions from review, "Who owns AI governance for product AI agents?").
4. The tooling evaluates only against stated criteria and adds no criterion of correctness of its own ("The tooling evaluates only against stated criteria").
5. Approved tooling obliges no Product Team to adopt it; it becomes a recommendation only once entered in the register ("Approved tooling binds no team"; one-register policy; "Demonstrate, don't police").
6. Drafted or proposed AI agent requirements are never used as criteria ("The Product Team supplies the criteria from its catalog and approved standards"; decisions-steward-survey, AI & Agent Engineering 5).
7. This capability approves the build and the release; a failed validation or packaging withdraws the approval, and the tooling is not available as released ("A failed validation or packaging withdraws the approval"; decisions-steward-survey, AI & Agent Engineering 8).
8. Every released version is entered in the one register, with the teams that adopt it ("A released version is entered in the one register"; decisions-steward-survey, AI & Agent Engineering 1).
9. Approved tooling reaches the Product Team's Product engineering and SRE on its own context-map row; for a model change the team uses fitting tooling when it is offered, and otherwise its own tests with the gap recorded, so nothing here holds the team up ("Approved tooling reaches Product engineering and SRE"; Product Development 5).

## Error behaviour

`tech.declined.data-not-allowed-in-sandbox` replaces `tech.undecided.sandbox-data-rules-not-stated` here (P-78, third open register; proposed). `tech.not-ready.tooling-sandbox-not-ready` is proposed in the same batch by `tech:catalog/contract/agent-tooling-from-methods`; this contract also raises it. The other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Tooling is to be built and nothing calls for evaluation | `tech.not-ready.no-evaluation-call-stated` | Nothing is built | States the requirement or the team's request |
| The tooling is run and the team has supplied no criteria from its catalog or approved standards | `tech.not-ready.evaluation-criteria-not-stated` | Nothing is evaluated on an invented criterion (guarantee 4) | The team supplies its criteria |
| Drafted or proposed, not approved, AI agent requirements are offered as criteria | `tech.declined.draft-requirements-not-evaluation-criteria` | They are not used as criteria (guarantee 6) | The team supplies criteria from its catalog and approved standards |
| A validation or packaging of approved tooling fails | `tech.withdrawn.agent-tooling-approval-withdrawn` | The approval is withdrawn and the tooling is not available as released (guarantee 7) | Corrects the tooling and puts it for approval again |
| Tooling is to be built or tested and no tools-development sandbox is ready | `tech.not-ready.tooling-sandbox-not-ready` | Nothing is built or tested anywhere else (guarantee 2) | Asks the Sandbox steward for a sandbox and tries again |
| Data other than synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts is to be used to test the tooling (P-78) | `tech.declined.data-not-allowed-in-sandbox` (proposed, third open register) | The data does not go into the sandbox and nothing is tested with it | Uses synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person or Durion's own non-personal artifacts |
| Tooling is asked for, or is to be relied on, and the Agent tooling engineer has not approved it | `tech.not-ready.agent-evaluation-tooling-not-approved` | It is available to no team (guarantee 1) | Puts the built tooling to the Agent tooling engineer |
| The Agent tooling engineer declines the built tooling | `tech.declined.agent-evaluation-tooling-not-accepted` | The build does not stand; tooling approved earlier is unchanged (guarantee 1) | Changes the build and proposes it again |
| *Proposed.* Built or approved tooling is asked about, approved or declined and none exists | `tech.not-found.agent-evaluation-tooling-not-found` | Nothing is changed or returned; built tooling is not returned as approved | Checks what is meant, or has tooling built |
| The capability is asked to run the evaluation on a product or in a team's pipeline, judge a team's agent, approve a release, choose or connect a model, halt an agent, or require a team to adopt the tooling | `tech.declined.outside-agent-evaluation-tooling` | None of it is done here (guarantees 2, 3 and 5) | The Product Team runs and judges; Model integration connects a model; the team chooses its model and oversees its agent |
| *Proposed.* A team's request is to come in, and no context-map row carries it | `tech.undecided.agent-evaluation-tooling-route-to-teams` | Nothing crosses on an assumed link; approved tooling still goes out on its own row (guarantee 9) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A replacement model is to be evaluated and it is needed whether existing tooling serves it or must be revised and approved again | `tech.undecided.evaluation-tooling-for-replacement-model` | Existing tooling is not declared fit for the new model on an assumption | Stops and raises the open question (entry, open question 2) |

## Rules enforced

- [`tech:catalog/policy/tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md), statement 1: precondition 3 and guarantee 2.
- [`tech:catalog/policy/one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md) and Technical domain map, "Demonstrate, don't police": guarantee 5.
- Technical domain map, Decisions from review, "Who owns AI governance for product AI agents?" ("Each Product Team owns and oversees its own agent"): guarantee 3. No catalog entry.
- Guarantees 1 and 4 rest on the accepted specification (second, third and fifth scenarios).

## Related capabilities

Edges to other capabilities of `pt:journey/ai-model-change` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Agent evaluation tooling | parallel_with | Model integration (`tech:capability/model-integration`) | Both in stage 3; no source shows either using the other's output |
| Agent evaluation tooling | parallel_with | Architecture and framework selection (`pt:capability/architecture-and-framework-selection`) | Both in stage 3; the team chooses its replacement model, the tooling lets it evaluate its agent; no source shows one requiring the other |
| Agent evaluation tooling | precedes | Automated testing (`pt:capability/automated-testing`) | Stage 3 before stage 4, testing against contracts and catalog rules. Not `requires`: no row carries the tooling to the team (entry, open question 1) |

Not reported: an edge with Model provider watch (stage 1), whose notice starts the journey but reaches the tooling only through the team; and with Production AI agent oversight (stages 2 and 5), which the graph relates to the tooling's use "while the agent is in use" but no source shows handing anything.

## Links

- Capability entry: [`../capabilities/agent-evaluation-tooling.md`](../capabilities/agent-evaluation-tooling.md)
- Specification: [`../specifications/agent-evaluation-tooling.feature`](../specifications/agent-evaluation-tooling.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); Decisions from review, "Who owns AI governance for product AI agents?"
- Cross-domain contracts it relies on: none exists. The tooling's own row to Product engineering and SRE is decided (Product Development 5) and is in the Technical context map (section 4), not yet in the Product Team's; no cross-domain contract is written.

## Open questions

1. Decided: the tooling reaches Product engineering and SRE on its own context-map row (Product Development 5); the row is in the Technical context map but not yet in the Product Team's. Open: how a team's request reaches this subdomain (entry, open question 1); the first input is open.
2. Whether tooling must be revised or re-approved for a replacement model (entry, open question 2).
3. Decided: proposed AI agent requirements are not criteria; the Product Team supplies them (decisions-steward-survey, AI & Agent Engineering 5).
4. Decided by the same row: the Product Team supplies the criteria, so the Agent methods engineer approves none here (entry, Exceptions).
5. The ontology consistency checks have no context-map row into this subdomain (entry, open question 3).
6. Decided (P-78, third open register, tech3-061): test data is synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts only; no customer or personal data.

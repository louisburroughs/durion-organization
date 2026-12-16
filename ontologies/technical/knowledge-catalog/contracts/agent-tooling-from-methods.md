---
id: tech:catalog/contract/agent-tooling-from-methods
status: accepted
steward: tech:role/agent-methods-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/agent-tooling-from-methods
graph_nodes: [tech:capability/agent-tooling-from-methods]
sources:
  - tech:catalog/capability/agent-tooling-from-methods
  - tech:catalog/specification/agent-tooling-from-methods
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/contract/model-integration
  - tech:catalog/contract/agent-framework-evaluation
  - tech:catalog/contract/sandbox-provisioning
  - tech:catalog/contract/tooling-needs-gathering
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 15)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-07, tech4-085)
---

# Agent tooling from methods: capability contract

Promises whoever relies on agent tooling built from a method (validation beyond the originating team in stage 4, packaging and registration in stage 5, and the teams that may later adopt it) that it implements a published domain agent method, was built and tested only in the Technical Team's tools-development sandboxes, leaves meaning to human stewards, and goes on only once the Agent methods engineer has found it still matches the method; and promises every team that it is run by no one in the Technical Team and binds no team. Written for `tech:journey/domain-agent-tooling-release`, stages 1 and 3. The grouping of inputs and outputs, and the names "method selected for tooling", "built method tooling" and "approved method tooling", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The published domain agent method | A method by which domain agents research, find ambiguities and propose rules, as published to Product Teams | Domain agent methods (context-map row "agent tooling"; same domain) | no | always |
| *Proposed.* Teams' asks for tooling | That teams using the method ask for tooling to run it | Tooling needs gathering, Packaging & dissemination (stage 1). Open: no context-map row carries a stated need into Automation & agent tooling (entry, open question 5) | no | for a method to be selected |
| The selection of the method | Which published method is to be implemented, once it is used beyond its origin (AI & Agent Engineering 11) | Agent methods engineer (`tech:role/agent-methods-engineer`), with the Innovation disseminator (stage 1). Use beyond its origin means use by at least one Product Team other than the origin team (P-77, third open register, 10 December 2026). Deciding role (R-07, The Board, fourth open register, 11 December 2026, tech4-085): the Agent methods engineer is accountable and approves the selection; the Agent tooling engineer (`tech:role/agent-tooling-engineer`) prepares it and shows the use beyond the origin | no | always |
| The chosen framework and model integration | The agent framework and, where the tooling uses a model, the approved model integration it is built on | Agent tooling engineer (`tech:role/agent-tooling-engineer`; graph, contributing role), from Agent framework evaluation and Model integration (stage 2; same subdomain) | no | always; the model integration only where a model is used |
| A ready sandbox | That a tools-development sandbox is set up for building and testing | Tools-development sandboxes (Sandbox provisioning; Sandbox steward), on the row "a ready sandbox" (Technical context map, section 1) | no | to build and test |
| Test data | Data used to test the tooling: only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; no customer or personal data (P-78, third open register, 10 December 2026; AI & Agent Engineering 12) | Tools-development sandboxes | no | to test |
| The approval or the decline | The Agent methods engineer's finding that the built tooling still matches, or departs from, its method | Agent methods engineer | no | always, before the tooling goes on |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The method selected for tooling | Which published method will be implemented | Automation & agent tooling; Agent tooling engineer for stage 2 | no |
| Built method tooling, awaiting approval | The tooling as built with AI and tested in a sandbox; it goes nowhere yet | Agent methods engineer | no |
| The approved method tooling | Tooling found to still match its method, for validation, packaging and registration | Generalization & validation (stage 4), on the row "approved tooling for validation beyond its origin; failure back" (Technical context map, section 1). Open: to Packaging & dissemination (stage 5) | no |
| That no tooling stands | That the build was declined or is not approved | Whoever asked | no |
| The withdrawal of the approval | That a failed validation or packaging has withdrawn the approval and the tooling returns for change (AI & Agent Engineering 8 and 11) | Automation & agent tooling; Agent tooling engineer | no |
| The released version for the register | The released version of the tooling, for the one register with its adopters (AI & Agent Engineering 1) | Reusable frameworks & components (Recommendation and adoption register), on the row "released versions for the one register" (Technical context map, section 1) | no |

## Preconditions

1. The method to be implemented has been published to Product Teams (journey trigger; specification, first scenario, Given).
2. To build: the method has been selected for tooling, which it can be only once it is used beyond its origin (stage 1; first scenario, Given; "A method is selected for tooling only once it is used beyond its origin"; AI & Agent Engineering 11): that is, once at least one Product Team other than the origin team uses it (P-77, third open register).
3. To build: a tools-development sandbox is ready (Sandbox provisioning; first scenario, Given).
4. To build tooling that uses a model from an AI model provider: an approved model integration exists (`tech:catalog/contract/model-integration`, guarantees 1 and 3; context map, section 3).
5. To approve or decline: built tooling exists (second and third scenarios, Given).

## Guarantees

1. The tooling implements the selected published method and no other; nothing is built to an unpublished or assumed method ("Tooling is built only from a published domain agent method, in a tools-development sandbox").
2. The tooling is built and tested only in the Technical Team's tools-development sandboxes; the Technical Team runs it nowhere in production and for no team (same scenario; sandbox policy, statement 1; journey description).
3. Built tooling goes on to validation, packaging or any team only once the Agent methods engineer has found it still matches the method; declined tooling does not stand, and tooling approved earlier for the method is unchanged ("Built tooling does not go on until ..."; "Tooling the Agent methods engineer declines does not stand"; graph mode reason).
4. What the tooling produces stays a proposal for the team's human stewards; the tooling decides no meaning and puts no rule into any catalog ("The tooling leaves meaning to human stewards"; Technical domain map, Domain agent methods; guidelines, rule 5).
5. Approved tooling is available for validation beyond the originating team and obliges no team to adopt it; it becomes a recommendation only once entered in the register ("Approved tooling goes on to validation and binds no team"; one-register policy; "Demonstrate, don't police").
6. Where the tooling uses a model, it reaches the provider only through the model integration's anti-corruption layer (context map, section 3; no scenario of its own).
7. Approved tooling goes on only along the full innovation path: validation in use beyond its origin team (at least one product), in which Cross-context validation checks that the tooling still leaves meaning to human stewards in other teams' contexts (decisions-steward-survey, Experimentation & Innovation 15), reuse readiness, licence check, component intake, adoption documentation and Component adoption support ("Approved tooling follows the full innovation path"; AI & Agent Engineering 11).
8. A failed validation or packaging withdraws the approval, and the tooling returns for change and goes on to no team ("A failed validation or packaging withdraws the approval ..."; AI & Agent Engineering 8 and 11).
9. Every released version is entered in the one register, with the teams that adopt it ("A released version is entered in the one register"; AI & Agent Engineering 1).
10. Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts are used to test the tooling in a sandbox; no customer or personal data ("Only allowed data (synthetic data, the team's own test accounts, public data that relates to no person, Durion's non-personal artifacts) are used to test the tooling"; P-78, third open register; AI & Agent Engineering 12).

## Error behaviour

`tech.not-ready.model-integration-not-approved` and `tech.declined.model-access-without-anti-corruption-layer` exist; `tech.declined.data-not-allowed-in-sandbox` replaces `tech.undecided.sandbox-data-rules-not-stated` here (P-78, third open register; proposed); the other codes are new with this contract and are proposed in the notes. `tech.not-ready.method-not-used-beyond-origin` and `tech.withdrawn.agent-tooling-approval-withdrawn` follow from the steward survey (AI & Agent Engineering 8 and 11) and are listed for the error vocabulary in the survey knock-on notes. `tech.undecided.method-tooling-selection-not-defined` is no longer raised: R-07 names the deciding role (fourth open register, tech4-085; retirement proposed). No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Tooling is to be built from a method that has not been published | `tech.not-ready.domain-agent-method-not-published` | Nothing is built (guarantee 1) | Has the method released through Domain agent methods first |
| Tooling is to be built and no method has been selected for it | `tech.not-ready.method-for-tooling-not-selected` | Nothing is built | Has the Agent methods engineer select the method |
| A method is to be selected and it is used only by the team it came from | `tech.not-ready.method-not-used-beyond-origin` | The method is not selected (precondition 2) | Waits until the method is used beyond its origin |
| Tooling is to be built or tested and no tools-development sandbox is ready | `tech.not-ready.tooling-sandbox-not-ready` | Nothing is built or tested anywhere else (guarantee 2) | Asks the Sandbox steward for a sandbox and tries again |
| Data other than synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts is to be used to test the tooling (P-78) | `tech.declined.data-not-allowed-in-sandbox` (proposed, third open register; replaces `tech.undecided.sandbox-data-rules-not-stated` here) | The data does not go into the sandbox and nothing is tested with it (guarantee 10) | Uses synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person or Durion's own non-personal artifacts |
| The tooling's validation beyond the origin team or its packaging has failed | `tech.withdrawn.agent-tooling-approval-withdrawn` | The approval is withdrawn; the tooling goes on to no team (guarantee 8) | Changes the tooling and proposes it again |
| Tooling that uses a model is to be built and the model integration has not been approved | `tech.not-ready.model-integration-not-approved` | Nothing that calls the model is built (guarantee 6) | Waits for Model integration |
| The tooling is to reach a provider's model without the anti-corruption layer | `tech.declined.model-access-without-anti-corruption-layer` | No direct coupling is built (guarantee 6) | Uses the model integration |
| Built tooling is to go on, or be relied on, and the Agent methods engineer has not approved it | `tech.not-ready.method-tooling-not-approved` | It goes nowhere (guarantee 3) | Puts the built tooling to the Agent methods engineer |
| The Agent methods engineer finds the built tooling departs from its method | `tech.declined.method-tooling-not-accepted` | The build does not stand; tooling approved earlier is unchanged (guarantee 3) | Changes the build and proposes it again |
| *Proposed.* Built or approved tooling is asked about, approved or declined and none exists for the method | `tech.not-found.method-tooling-not-found` | Nothing is changed or returned | Checks which method is meant, or has tooling built |
| The capability is asked to run the tooling for a team or in production, decide meaning or put a rule into a catalog, change the method, or require a team to adopt the tooling | `tech.declined.outside-agent-tooling-from-methods` | None of it is done here (guarantees 2, 4 and 5) | The team runs the tooling and its stewards decide meaning; Domain agent methods for the method; Standards for anything binding |
| *Proposed.* Approved tooling is to go to Generalization & validation or Packaging & dissemination, and no agreed link carries it | `tech.undecided.method-tooling-handover-not-agreed` | Nothing crosses on an assumed link; the approved tooling stays recorded here | Stops and raises the open question (entry, open question 5) |
| *Proposed.* The method behind approved tooling is revised | `tech.undecided.method-revision-after-tooling` | The approved tooling is not changed or withdrawn on an assumption | Stops and raises the open question (entry, open question 1) |

## Rules enforced

- [`tech:catalog/policy/tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md), statement 1: precondition 3 and guarantee 2.
- [`tech:catalog/policy/one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md) and Technical domain map, "Demonstrate, don't police": guarantee 5.
- Product ontology guidelines, rule 5 (Established), and the Technical domain map's description of Domain agent methods: guarantee 4. No catalog entry.
- Repository context-map rule "External parties always connect through an anti-corruption layer" and Technical context map, section 3: precondition 4 and guarantee 6. No catalog entry.
- Guarantee 3 rests on the accepted specification, second and third scenarios.

## Related capabilities

Edges to other capabilities of `tech:journey/domain-agent-tooling-release` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Agent tooling from methods | parallel_with | Tooling needs gathering (`tech:capability/tooling-needs-gathering`) | Both in stage 1; teams' asks bear on the selection, but no context-map row carries a stated need into Automation & agent tooling (entry, open question 5) |
| Agent framework evaluation (`tech:capability/agent-framework-evaluation`) | precedes | Agent tooling from methods | Stage 2 before the build in stage 3. Not `requires`: an evaluation is not itself a choice or a recommendation (its contract, guarantee 4) |
| Model integration (`tech:capability/model-integration`) | precedes | Agent tooling from methods | Stage 2 before stage 3. Not `requires` for every build: precondition 4 holds only for tooling that uses a model |
| Agent tooling from methods | requires | Sandbox provisioning (`tech:capability/sandbox-provisioning`) | Precondition 3: a ready sandbox holds only because Sandbox provisioning set it up (stage 3) |
| Agent tooling from methods | parallel_with | Non-production isolation (`tech:capability/non-production-isolation`) | Both in stage 3; isolation keeps the sandbox apart from production while the tooling is built (guarantee 2) |
| Agent tooling from methods | precedes | Cross-context validation (`tech:capability/cross-context-validation`) | Stage 3 before stage 4. The row "approved tooling for validation beyond its origin; failure back" (Technical context map, section 1) now carries the tooling there. Open: whether the edge becomes `requires` is for the graph |

No edge to the capabilities of stages 5 and 6 is reported: the tooling reaches them through validation.

## Links

- Capability entry: [`../capabilities/agent-tooling-from-methods.md`](../capabilities/agent-tooling-from-methods.md)
- Specification: [`../specifications/agent-tooling-from-methods.feature`](../specifications/agent-tooling-from-methods.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [guidelines, rule 5](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); Decisions from review, "Lab environments" and "How many registers does the Technical Team keep of what it has recommended and who adopted it?"
- Cross-domain contracts it relies on: none. The "agent tooling" row lies inside one domain; no cross-domain contract is written for the row to Generalization & validation, and no row carries the tooling to Packaging & dissemination.

## Open questions

1. Decided: a method is selected once it is used beyond its origin (AI & Agent Engineering 11), that is by at least one Product Team other than the origin team (P-77, third open register, tech3-060). Decided (R-07, The Board, fourth open register, 11 December 2026, tech4-085): the Agent methods engineer is accountable and approves the selection; the Agent tooling engineer contributes, preparing the selection and showing the use beyond the origin.
2. What happens to approved tooling when its method is revised (entry, open question 1).
3. Decided (P-78, third open register, tech3-061): only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; no customer or personal data.
4. Decided: this capability approves the build and the release, and a failed validation or packaging withdraws the approval (AI & Agent Engineering 8). Whether the Agent tooling engineer also approves is not recorded (entry, open question 4).
5. The hand-over to Packaging & dissemination has no context-map row.
6. Guarantee 6 has no scenario of its own.

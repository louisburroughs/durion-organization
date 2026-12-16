---
id: tech:catalog/contract/model-provider-watch
status: accepted
steward: tech:role/model-provider-watcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/model-provider-watch
graph_nodes: [tech:capability/model-provider-watch]
sources:
  - tech:catalog/capability/model-provider-watch
  - tech:catalog/specification/model-provider-watch
  - tech:catalog/policy/model-providers-watched-in-automation-agent-tooling
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance other 18)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 19)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-08, tech4-086)
---

# Model provider watch: capability contract

Promises a Product Team known to depend on an AI model that it is told when the provider changes the model or ends its support; and promises every team that a notice changes nothing in a product, decides nothing for the team and takes over no team's own risk report. It states no law. The grouping of inputs and outputs, and the names "provider announcement" and "model change notice", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The provider announcement | That an AI model provider changes a model, deprecates it or ends its support, and what the provider says about it | External party: AI model providers (Technical context map, section 3, "models, APIs"). *Proposed:* Open: through whom it is received (entry, open question 7) | no | always |
| The teams known to depend on the model | Which teams use the affected model, read from each product's shipped-component record, where each Product Team records the AI models it depends on with the components it ships; model dependencies are not kept in the register (decisions-steward-survey, Architecture & Standards 9; Product Team, Finance other 18) | Shipped component inventory (Product engineering, Product Team). *Proposed:* Open: no context-map row carries the record to the watch (entry, open question 1) | no | to tell a team |
| *Proposed.* The limits of unattended notice | Which providers and models are watched and when a person is asked first | Open: not recorded (entry, open question 3) | no | Open |
| *Proposed.* The review afterwards | That the Model provider watcher has looked at what was detected and what was told | Model provider watcher (`tech:role/model-provider-watcher`) | no | after the effect; it holds nothing up |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The model change notice | Which model is affected and what the provider announced | Product engineering (Product Team), by the context-map row "Notice when an AI model provider changes a model or ends support"; Product engineering passes it to Purchasing & outside services and SRE inside the team (Product Team, Finance other 18). Received by task (R-08, The Board, fourth open register, 11 December 2026, tech4-086): a model change or end of support that affects a product's model integration by the Product engineer (`pt:role/product-engineer`); a provider exit that touches the team's vendor account by the Team purchasing coordinator (`pt:role/team-purchasing-coordinator`), with the Site reliability engineer (`pt:role/site-reliability-engineer`) contributing. The sender stays the Model provider watcher | no |
| *Proposed.* The record of announcements and notices | What was detected and which teams were told | Model provider watcher, for the review afterwards | no |
| *Proposed.* That no team is known to depend on the model | That nobody was told, and why | Model provider watcher | no |
| *Proposed.* Migration guidance | Open: whether it is part of the notice (entry, open question 4) | Open | no |

## Preconditions

1. An AI model provider has announced a change to a model, its deprecation or its end of support (specification, first scenario, Given; `tech:journey/model-change-notice`, trigger).
2. To tell a team: the team is known to depend on the affected model, from its product's shipped-component record (same scenario, Given; "The teams to tell are read from the products' shipped-component records"; Architecture & Standards 9; Finance other 18).

## Guarantees

1. Every team known to depend on the affected model is given a model change notice saying which model is affected and what the provider announced ("A team known to depend on a model is told when the provider announces that the model is ending").
2. *Proposed.* Notice is given without waiting for a person's approval, and what was detected and told is kept so that the Model provider watcher can review it afterwards ("Notice is given without waiting for a person, and the Model provider watcher reviews afterwards"; rests on the candidate mode).
3. A notice changes nothing in any product and decides nothing for a team: whether to adapt the product, replace the model or exit the provider is the Product Team's ("A notice changes nothing in a product and decides nothing for the team").
4. The watch reports no Product Team's agent risk and replaces no team's own report to Enterprise risk ("A notice does not replace the Product Team's own report of its agents' risk").
5. A notice says only what the provider announced; nothing is told on a dependency that is assumed and not known (specification, first scenario; no scenario of its own).
6. The teams to tell are read from the products' shipped-component records, not from the one register of recommendations and adoptions ("The teams to tell are read from the products' shipped-component records"; Architecture & Standards 9; Finance other 18).
7. The notice goes to Product engineering; passing it to Purchasing & outside services and SRE is the Product Team's own, inside the team ("The notice goes to Product engineering, which passes it on inside the team"; Finance other 18). The receiving role is set by task: the Product engineer for a model change or end of support affecting the product's model integration; the Team purchasing coordinator, with the Site reliability engineer contributing, for a provider exit touching the team's vendor account (R-08, fourth open register, tech4-086; "The notice reaches the receiving role by task"). Both hold (L4-26, The Board, 11 December 2026): the notice is addressed to Product engineering; the team's purchasing coordinator acts on the vendor account.

## Error behaviour

All codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` and `provider-unavailable` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A notice is to be given, or is asked about, and no provider announcement has been detected for the model | `tech.not-found.no-provider-announcement` | No notice is given | Checks which model and provider are meant |
| A provider announcement is detected and no product's shipped-component record names the model | *Proposed:* `tech.not-found.no-team-known-to-depend-on-model` | Nobody is told; no dependency is assumed; *Proposed:* the announcement stays in the record for review (guarantees 5 and 6) | Nothing; the Model provider watcher sees it at the review |
| *Proposed.* Notice is to be given unattended and it is needed whether the case is within the set limits | `tech.undecided.model-watch-limits-not-set` | Open | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The notice is to go to a subdomain no context-map row links for it (Shared services management, Enterprise risk, the Technical Team's Experimentation & Innovation subdomains) | `tech.undecided.model-notice-handover-not-agreed` | The notice still reaches Product engineering by the recorded row; nothing crosses on an unrecorded link; Purchasing & outside services and SRE get it from Product engineering inside the team (guarantee 7) | Stops and raises the open question (entry, open question 6) |
| *Proposed.* It must be said how soon a team is told, or whether migration guidance goes with the notice | `tech.undecided.model-notice-timing-and-guidance` | The notice is not held back for it | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The review afterwards finds an announcement that was missed or a notice that was false, and no rule says what follows | `tech.undecided.model-notice-found-wrong-at-review` | Open | Stops and raises the open question (entry, open question 5) |
| The watch is asked to change a product, choose a replacement model for a team, report a team's agent risk, run or track a mandatory change, or watch a vendor that is not an AI model provider | `tech.declined.outside-model-provider-watch` | None of it is done here (guarantees 3 and 4) | The Product Team for its product and its risk report; Shared services management (Management Team) for a mandatory change; the team's own vendor monitoring for other vendors |
| *Proposed.* The provider's announcements cannot be read | `tech.provider-unavailable.model-provider-announcements-not-readable` | Nothing is told on a guess; Open: what follows (entry, open question 7) | Tries again; the Model provider watcher is told at the review |

## Rules enforced

- `tech:catalog/policy/model-providers-watched-in-automation-agent-tooling`: statement 1 shows as guarantee 1; statement 2 as guarantee 4.
- Technical domain map, scope decision "Production operations" and the context-map design rules (Product Teams are customers; never a routine approval gate): guarantee 3. Recorded; no catalog entry.
- Guarantee 2 rests on the graph's candidate mode and its reason; no rule in a catalog states it.

## Related capabilities

Edges to other capabilities of `pt:journey/team-vendor-exit` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Model provider watch | precedes | Team vendor exit planning (`pt:capability/team-vendor-exit-planning`) | Stage 1 before stage 2; the journey is handed "from Technical: model provider watch" and that contract takes the notice as an input "when the vendor is a model provider". Not `requires`: the plan also starts on a vendor failure or a decision not to renew. Not `triggers`: whether a model ending opens a vendor exit is the team's to decide (entry, open question 9) |
| Model provider watch | parallel_with | Reliability monitoring (`pt:capability/reliability-monitoring`) | Both in stage 1, as two sources of the notice of a vendor's failure or ending; no source shows either using the other's output |
| Model provider watch | parallel_with | Key dependency tracking (`pt:capability/key-dependency-tracking`) | Both in stage 1; no source shows the watch reading or writing the team's dependency record (entry, open question 1) |

No edge to the capabilities of stages 3 to 6 is reported: no source shows the notice reaching them except through the team's exit plan.

## Links

- Capability entry: [`../capabilities/model-provider-watch.md`](../capabilities/model-provider-watch.md)
- Specification: [`../specifications/model-provider-watch.feature`](../specifications/model-provider-watch.feature)
- Rules: [`../policies/model-providers-watched-in-automation-agent-tooling.md`](../policies/model-providers-watched-in-automation-agent-tooling.md)
- Decisions: Technical domain map, Decisions from review, "Who watches the risk from AI agents and from the AI model providers they depend on?" and "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?"
- Cross-domain contracts it relies on: [`automation-agent-tooling-to-product-engineering-model-change-notice.md`](automation-agent-tooling-to-product-engineering-model-change-notice.md) (draft, written with this contract)

## Open questions

1. Decided: each Product Team records the AI models it depends on with the components it ships, and the watch reads those records; the register does not keep them (Architecture & Standards 9; Finance other 18). Open: the context-map row that carries the records to the watch (entry, open question 1).
2. Decided: the notice goes to Product engineering, which passes it to Purchasing & outside services and SRE inside the team (Finance other 18; entry, open question 2). Decided (R-08, fourth open register, tech4-086): the receiving role by task, as in guarantee 7.
3. The limits of unattended notice; the third input is open (entry, open question 3).
4. How soon a team is told and whether migration guidance is part of the notice; the fourth output is open (entry, open question 4).
5. What the review afterwards covers and what follows a missed or false alert (entry, open question 5).
6. Receivers in the Management Team and in Experimentation & Innovation have no context-map row (entry, open question 6).
7. Through whom a provider's announcements are received, and what happens when they cannot be read (entry, open question 7). The provider contract is decided: the Management Team's Procurement holds a shared contract and each team has its own account under it (AI & Agent Engineering 7; Coaching & Advice 19).
8. Guarantee 5 has no scenario of its own.

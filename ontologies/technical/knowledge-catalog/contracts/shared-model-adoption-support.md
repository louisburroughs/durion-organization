---
id: tech:catalog/contract/shared-model-adoption-support
status: accepted
steward: tech:role/semantic-registry-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/shared-model-adoption-support
graph_nodes: [tech:capability/shared-model-adoption-support]
sources:
  - tech:catalog/capability/shared-model-adoption-support
  - tech:catalog/specification/shared-model-adoption-support
  - tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
---

# Shared model adoption support: capability contract

Promises a Product Team looking for a model for part of its domain that it learns which registered models may fit, each with the team that governs it, and that it gets help adopting one it has decided to adopt; and promises that the help asks and gives no approval, changes neither the model nor the team's ontology, and records no adoption. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's search | That a team looks for an existing model for a named part of its domain | Domain modeling & context mapping, a Product Team (context-map row "shared model registry; originating team governs"). An input fact, not a request to approve | no | always |
| The registry entries | Each registered model with its governing team and scope of meaning (outcome of `tech:journey/shared-model-registration`); *Proposed:* its version | Shared semantic model registry (Semantic model registration) | no | always |
| The compatibility judgement | Whether the model's domain and meanings are compatible with the team's product | Model reuse compatibility assessment, same subdomain | no | for help with adoption |
| The team's decision to adopt | That the team has decided to adopt the model | Domain modeling & context mapping, the Product Team (Shared model registration: "a role holder approves what the team ... adopts as shared") | no | for help with adoption |
| The team's request to change a model | That a team adopting a registered model asks for the model to be changed | Domain modeling & context mapping, the Product Team | no | when the team asks (fourth scenario) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The candidate models | Which registered models may fit the part of the domain, each with its governing team; or that none is registered for it | Domain modeling & context mapping, the Product Team | no |
| *Proposed.* The adoption help given | That a team was helped to adopt a registered model, and with what; recorded with the model and the team | The Product Team; recorded in Shared semantic model registry | no |
| A referral to the governing team | That a change to a model was asked for and is for the team that governs it | The Product Team | no |

## Preconditions

1. The model is entered in the registry with its governing team (Semantic model registration; `tech:journey/shared-model-registration`, outcome; specification, first scenario).
2. A team has asked: it looks for an existing model for part of its domain (`tech:journey/shared-model-reuse`, trigger; `pt:journey/existing-product-ontology-build`, stage 9). Open: the team is not a Product Team (entry, open question 4).
3. For help with adoption: the model's compatibility with the team's product has been judged in Model reuse compatibility assessment ("judging whether a registered model's domain and meanings are compatible with another product before it is reused", graph description of that capability; third scenario).
4. For help with adoption: the team has decided to adopt the model (third scenario; `tech:journey/shared-model-reuse`, stage 3).
5. For help to be read: it is recorded (guarantees 1 and 3).

## Guarantees

1. *Proposed.* A team that searches learns which registered models, if any, may fit the part of its domain, each with the team that governs it, and the search is recorded for the Semantic registry curator's review ("A team looking for a model learns which registered models may fit"; graph mode AI-autonomous).
2. Help asks the team for no approval and gives it none, and the team remains free not to adopt ("Help asks no approval and the team decides whether to adopt"; context-map design rules).
3. *Proposed:* Help with adoption is recorded with the model and the team; the team adopts the model into its own ontology and adoption support changes nothing in it ("Help with adoption follows the compatibility judgement and leaves the work to the team"; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`, points 1 and 2).
4. Adoption support never changes a registered model; a change is referred to the governing team ("The registry does not change a model it does not govern"; `tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them`, point 1).
5. Adoption support records nothing as an adoption and enters nothing in the recommendation and adoption register ("Help is not the record of an adoption"; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 2).
6. *Proposed.* What the agent records unattended is reviewed afterwards by the Semantic registry curator (graph mode AI-autonomous; candidate).

Not promised, because nothing recorded supports it: a person stepping in for a difficult adoption (entry, open question 1); offering a faulty, superseded or withdrawn model (entry, open question 3); help for a team that is not a Product Team (entry, open question 4); help in replacing a product's own overlapping model (entry, open question 5).

## Error behaviour

`tech.not-found.adoption-help-not-found`, `tech.not-ready.team-has-not-chosen-to-adopt` and `tech.undecided.adoption-support-for-a-team-without-a-row` are existing (Technical `errors.md`, raised by Adoption support) and are reused with the same meaning; every other code is new and is reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Help is asked for a model the registry does not hold | `tech.not-found.registered-model-not-found` | No help is recorded | Checks which model is meant, or searches the registry |
| Help with adoption is asked before the model's compatibility with the team's product has been judged | `tech.not-ready.model-compatibility-not-judged` | No adoption help is recorded; the search result stands | Has the compatibility judged in Model reuse compatibility assessment, then asks again |
| Help with adoption is asked before the team has decided to adopt | `tech.not-ready.team-has-not-chosen-to-adopt` (existing) | No adoption help is recorded | The team decides, then asks again |
| Adoption support is asked to approve, require or stop a team's adoption, change a registered model, change a team's ontology, or record an adoption | `tech.declined.outside-shared-model-adoption-support` | Nothing is approved, required, stopped, changed or recorded (guarantees 2 to 5) | The team decides and adopts; the governing team changes its model; Model adoption record records adoptions |
| *Proposed.* Help or a search is asked for and none is recorded | `tech.not-found.adoption-help-not-found` (existing) | Nothing changes | Checks which model and team are meant |
| *Proposed.* A case is to be handed to a person as a difficult adoption, and no rule says what is difficult | `tech.undecided.difficult-model-adoption-not-defined` | Nothing is handed over on an assumed rule; the agent's record stands for review | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A model is to be offered whose governing team has found it faulty, superseded or withdrawn it, and no registry status says what follows | `tech.undecided.registered-model-status-not-defined` | The model is not offered as fit on an assumption | Stops and raises the open question (entry, open question 3) |
| *Proposed.* Help is asked by a team that is not a Product Team, for which no context-map row carries it | `tech.undecided.adoption-support-for-a-team-without-a-row` (existing) | Nothing crosses on an assumed link | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The Semantic registry curator finds a search result or help wrong at the review afterwards, and what follows is not recorded | `tech.undecided.shared-model-help-found-wrong-at-review` | The finding is recorded with the help; nothing else changes | Stops and raises the open question |

## Rules enforced

- `tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them`: guarantee 4 and the declined error.
- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies` (points 1 and 2): guarantee 3 and the declined error.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions` (point 2): guarantee 5.
- "Product Teams are customers ... never routine approval gates" (context-map design rules; no catalog entry): guarantee 2.

## Related capabilities

Edges to other capabilities of `pt:journey/existing-product-ontology-build` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/shared-model-adoption-support` | requires | `tech:capability/model-reuse-compatibility-assessment` | Precondition 3 holds only because the assessment has judged the model's compatibility ("before it is reused") |

The search half comes before the assessment (`tech:journey/shared-model-reuse`, stage 1 then stage 2); that order is not reported as a second edge between the same pair (open question 3).

## Links

- Capability entry: [`../capabilities/shared-model-adoption-support.md`](../capabilities/shared-model-adoption-support.md)
- Specification: [`../specifications/shared-model-adoption-support.feature`](../specifications/shared-model-adoption-support.feature)
- Rules: [`shared-semantic-models-are-governed-by-the-team-that-built-them`](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md); [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md); [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, Decisions from review "Who governs shared semantic models?" and "How many registers ...?"
- Cross-domain contracts it relies on: [`shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry`](shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md) (draft).

## Open questions

1. When a person steps in, and the registry's limits (entry, open questions 1 and 2).
2. Offering faulty, superseded or withdrawn models; versioning (entry, open question 3).
3. The capability has two halves: a search that comes before the compatibility assessment and help with adoption that comes after it. Whether they should be one capability or two, and which edge the graph should carry, is not decided.
4. Teams other than Product Teams (entry, open question 4): precondition 2 is open for them.
5. Guarantees 1, 3 (its first clause) and 6 rest on the candidate mode and on `@proposed` scenarios.

---
id: tech:catalog/contract/shared-model-fault-notification
status: accepted
steward: tech:role/semantic-registry-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/shared-model-fault-notification
graph_nodes: [tech:capability/shared-model-fault-notification]
sources:
  - tech:catalog/capability/shared-model-fault-notification
  - tech:catalog/specification/shared-model-fault-notification
  - tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-043.9)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-063)
---

# Shared model notification: capability contract

Promises a team that governs a registered model, once it has found the model faulty or withdrawn it, that every team recorded as having adopted the model is warned; and promises each adopting team that the warning asks no approval, changes nothing in its ontology and leaves its response to it. Since the fourth open register (tech4-063, 11 December 2026) it also carries the governing team's notice of a proposed version to the same adopters before the version is published (pt3-043.9). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The raised fault, withdrawal or new version | That the governing team has found a registered model faulty, has withdrawn it, or has released a new version of it (Product Ontology 16), naming the model | The governing team: Domain modeling & context mapping of the Product Team that built the model (Domain modeler, Catalog steward; `tech:journey/shared-model-fault-or-withdrawal`, stage 1). An input fact, not a request to approve | no | always |
| The governing team's notice of a proposed version | That the governing team proposes a new version of a registered model, before publishing it, naming the model and what the version changes | The governing team: Domain modeling & context mapping of the Product Team that built the model (`pt:capability/shared-model-registration`, the guarantee of pt3-043.9). An input fact, not a request to approve | no | for a proposed version |
| The registry entry | The registered model with its governing team | Shared semantic model registry (Semantic model registration) | no | always |
| The recorded adopters | Every team recorded as having adopted the model, with the version adopted | Shared semantic model registry (Model adoption record; `tech:journey/shared-model-fault-or-withdrawal`, stage 2) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The shared model fault warning | That a model the team adopted has been found faulty or withdrawn by its governing team, naming the model and the governing team | Domain modeling & context mapping of each adopting Product Team (Domain modeler; `pt:journey/shared-asset-change-response`, stage 1) | no |
| The notice of a proposed version | That the governing team of a model the team adopted proposes a new version, naming the model and the governing team; comments the team sends back are advice | Domain modeling & context mapping of each adopting Product Team (Domain modeler) | no |
| The record of warnings sent | Which adopting teams were sent a notice of a proposed version about which model; *Proposed:* which were warned of a fault or withdrawal, and whether no team was recorded as adopting it | Shared semantic model registry; readable by the governing team and the Semantic registry curator | no |

## Preconditions

1. The model is entered in the registry with its governing team (Semantic model registration; specification, first scenario).
2. The fault or withdrawal is raised by the model's governing team (`tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them`, point 1; `tech:journey/shared-model-fault-or-withdrawal`, trigger and stage 1; scenario "Only the governing team's raising is passed on").
3. The teams recorded as having adopted the model can be read from Model adoption record (graph mode reason, "a rule-driven fan-out from the adoption record"; `tech:journey/shared-model-fault-or-withdrawal`, stage 2).
4. For a warning to be read: it has been sent and recorded (guarantee 1).

## Guarantees

1. Every team recorded as having adopted the model receives the warning, naming the model, its governing team and whether it is faulty or withdrawn, *Proposed:* and the warnings sent are recorded with the model ("Every recorded adopting team is warned of a faulty or withdrawn model"; graph description; outcome of `tech:journey/shared-model-fault-or-withdrawal`).
2. Nothing raised by a team that does not govern the model, or by the registry itself, is sent as a warning; the raising team is pointed to the governing team ("Only the governing team's raising is passed on"; policy point 1).
3. The warning asks no approval and gives none, changes nothing in an adopting team's product ontology, and leaves the team's response to the team ("The warning asks no approval and changes nothing in an adopting team's ontology"; context-map design rules; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`, points 1 and 2).
4. The capability never changes the model or its governance, and does not change the model's registry entry ("The warning changes neither the model nor its governing"; policy point 1; the registry entry is updated at a later stage, `tech:journey/shared-model-fault-or-withdrawal`, stage 5).
5. *Proposed.* Where no team is recorded as having adopted the model, no warning is sent and that is recorded for the governing team to see ("A model no team is recorded as having adopted"). *Proposed:* the record of it.
6. Every new version of an adopted model is notified to the recorded adopting teams, as faults and withdrawals are ("Every recorded adopting team is told of a new version"; decided 7 December 2026, Product Ontology 16).
7. The warning states no duty or deadline to act: the adopting team decides when to act and records the risk ("The adopting team decides when to act"; decided 7 December 2026, Product Ontology 16).
8. Before a governing team publishes a new version of a registered model, its notice of the proposed version is sent to every team recorded as having adopted the model, and what was sent is recorded. Comments that come back are advice; nothing waits for them and nothing is approved ("Adopters are told of a proposed version before it is published"; third open register, pt3-043.9; fourth open register, tech4-063, 11 December 2026).

Not promised, because nothing recorded supports it: a warning about a superseded model (entry, open question 2); a warning to a team that uses the model without a recorded adoption (entry, open question 6); a description of the fault or correction guidance in the warning (entry, open question 8).

## Error behaviour

`tech.not-found.registered-model-not-found` and `tech.undecided.registered-model-status-not-defined` are existing (Technical `errors.md`) and are reused with the same meaning; every other code is new and is reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The raising names a model the registry does not hold | `tech.not-found.registered-model-not-found` (existing) | No warning is sent | Names a registered model |
| A fault or a proposed version is raised, or a warning or notice asked for, by a team that does not govern the model | `tech.not-permitted.model-fault-raised-by-non-governing-team` (meaning widened, fourth open register, tech4-063) | No warning or notice is sent (guarantee 2) | Takes the fault to the model's governing team |
| The teams recorded as having adopted the model cannot be read from Model adoption record | `tech.not-ready.model-adopters-not-readable` | No warning is sent; the raising stands | Tries again once the adoption record can be read |
| *Proposed.* The governing team raises that the model is superseded, or the warning must state a registry status, and no registry status says what follows | `tech.undecided.registered-model-status-not-defined` (existing) | No warning is sent on an assumed status | Stops and raises the open question (entry, open question 2) |
| The capability is asked to judge the fault, change or withdraw the model, change its registry entry, approve or require a team's response, make publication of a proposed version wait on adopters' comments, or change a team's ontology | `tech.declined.outside-shared-model-fault-notification` | Nothing is judged, changed, approved or required (guarantees 3 and 4) | The governing team changes its model; Semantic model registration updates the entry; each adopting team decides its own response |
| *Proposed.* A recorded adopting team cannot be reached (its product handed over, retired or sold, or the team rebuilt) and no rule says who receives the warning | `tech.undecided.shared-model-warning-recipient-not-defined` | The warnings to the other adopting teams stand; this one is recorded as not sent | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A warning or the record of warnings is asked for and none is recorded | `tech.not-found.shared-model-warning-not-found` | Nothing changes | Checks which model and team are meant |

## Rules enforced

- `tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them` (point 1): precondition 2, guarantees 2 and 4, the not-permitted and declined errors.
- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies` (points 1 and 2): guarantee 3 and the declined error.
- "Product Teams are customers ... never routine approval gates" (context-map design rules; no catalog entry): guarantee 3.

## Related capabilities

Edges to other capabilities of `pt:journey/shared-asset-change-response` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/shared-model-fault-notification` | triggers | `pt:capability/shared-asset-dependency-tracking` | The warning is "a notice about a shared asset" that starts the adopting team's response (`pt:catalog/contract/shared-asset-dependency-tracking`, input "to start a response"; journey trigger, stage 1 then stage 2) |

Outside this journey and not reported as an edge here: precondition 3 holds only because Model adoption record has recorded the adopters (`tech:journey/shared-model-fault-or-withdrawal`, stage 2 then 3); a `requires` edge to `tech:capability/model-adoption-record` is listed in the run notes as parked.

## Links

- Capability entry: [`../capabilities/shared-model-fault-notification.md`](../capabilities/shared-model-fault-notification.md)
- Specification: [`../specifications/shared-model-fault-notification.feature`](../specifications/shared-model-fault-notification.feature)
- Rules: [`shared-semantic-models-are-governed-by-the-team-that-built-them`](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md); [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, Decisions from review "Who governs shared semantic models?"
- Cross-domain contracts it relies on: [`shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry`](shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md) (draft); it does not yet list the raising or the warning (entry, open question 5).

## Open questions

1. Settled 7 December 2026 (Product Ontology 16): the team decides when to act and records the risk (guarantee 7).
2. The names of registry statuses, and whether a superseded model is warned about (entry, open question 2); faulty and withdrawn models stay findable with a warning.
3. Settled 7 December 2026 (Product Ontology 16): new versions are notified (guarantee 6). The graph description still names only faults and withdrawals (entry, open question 3).
4. Who receives a warning for an adopting team that can no longer be reached (entry, open question 4).
5. The cross-domain contract does not list the raising or the warning (entry, open question 5). It lists the notice of a proposed version since the fourth open register (tech4-063).
6. The recording in guarantee 1 and guarantee 5 rest on `@proposed` scenarios.
7. Settled 11 December 2026 (fifth open register, tech5-060 B, draft): the label is "Shared model notification"; the id stays. Description: "Passes a notice from the team that governs a registered model to every team recorded as having adopted it: when the model is found faulty or is withdrawn, and before a new version is published." The graph's label and description are for the steward to change.

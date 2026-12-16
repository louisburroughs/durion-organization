---
id: tech:catalog/contract/model-adoption-record
status: accepted
steward: tech:role/semantic-registry-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/model-adoption-record
graph_nodes: [tech:capability/model-adoption-record]
sources:
  - tech:catalog/capability/model-adoption-record
  - tech:catalog/specification/model-adoption-record
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - pt:catalog/contract/shared-model-registration
  - tech:catalog/contract/shared-model-fault-notification
  - tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 6)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-022)
---

# Model adoption record: capability contract

Promises the registry's own capabilities, and the teams that adopt registered models, that every adoption a team has approved is recorded with the team and the version, apart from the recommendation and adoption register; and promises that recording governs nothing, neither the model nor the adopting team's ontology. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| An adopted model | That a registered model, in a version, is part of an adopting team's product model, approved by its Domain modeler | Domain modeling & context mapping of the adopting Product Team (Shared model registration, output "An adopted model", `pt:catalog/contract/shared-model-registration`). An input fact, not a request to approve | no | to record |
| The registry entry | The registered model with its governing team (and its version, once a versioning convention exists) | Shared semantic model registry (Semantic model registration) | no | always |
| A request for the recorded adopters | Which registered model is asked about | Shared semantic model registry (Shared model notification; Semantic registry curator) | no | to read |
| A shared decision not to adopt | That a team decided not to adopt a registered model, with its reason, put forward by the team's own choice | Domain modeling & context mapping of the Product Team (Knowledge Engineering 6), sent by its Shared model registration (`pt:operation/shared-model-registration/record-adoption-decline`) and recorded by the operation `record-shared-non-adoption` (open-register-2 tech2-022) | no | only when the team chooses to share it |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The adoption record entry | That a named team has adopted a registered model, in a version | Shared semantic model registry; readable by the Semantic registry curator | no |
| *Proposed.* A recorded decision not to adopt | That a named team decided not to adopt a registered model, with its reason, as the team shared it | Shared semantic model registry; readable by the Semantic registry curator and the model's governing team | no |
| The recorded adopters of a model | Every team recorded as having adopted the model, each with its version, or that none is recorded | Shared semantic model registry (Shared model notification, `tech:catalog/contract/shared-model-fault-notification`, input "The recorded adopters"; Semantic registry curator) | no |

## Preconditions

1. The model is entered in the registry (Semantic model registration; scenario "The recorded adopters of a model can be read", Given).
2. To record an adoption: the adopting team's Domain modeler has approved it in Shared model registration (`pt:catalog/contract/shared-model-registration`, guarantees 1 and 5; scenario "An adoption the team has not approved is not recorded").
3. To record an adoption: what is adopted is a registered model, not a recommended component, framework or packaged innovation (`tech:catalog/policy/one-register-of-recommendations-and-adoptions`, points 1 and 2; scenario "Shared model adoptions and recommended item adoptions are kept in separate records").
4. To read the recorded adopters: the model is named (scenario "The recorded adopters of a model can be read").

## Guarantees

1. An approved adoption is recorded with the adopting team and the version the registry entry names; *Proposed:* the record names teams, never a person (scenario "An approved adoption is recorded with the adopting team and the version"; outcome of `tech:journey/shared-model-reuse`).
2. Nothing is recorded for an adoption the team has not approved (scenario "An adoption the team has not approved is not recorded").
3. Adoptions of registered models are recorded only here, never in the recommendation and adoption register, and adoptions of recommended items are never recorded here (scenario "Shared model adoptions and recommended item adoptions are kept in separate records"; policy points 1 and 2).
4. Recording never changes the model or who governs it, and never changes, approves, requires or stops anything in the adopting team's ontology (scenario "Recording an adoption governs nothing"; `tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them`, point 1; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`, points 1 and 2; context-map design rules).
5. The recorded adopters of a model can be read, each with its version, and a model with none is shown as having no recorded adopter (scenario "The recorded adopters of a model can be read"; `tech:catalog/contract/shared-model-fault-notification`, precondition 3).
6. A decision not to adopt is recorded, with its reason, only when the team chooses to share it; nothing is asked of a team that does not, and a recorded decision is not counted as an adopter ("A decision not to adopt is recorded only when the team shares it"; Knowledge Engineering 6).

Not promised, because nothing recorded supports it: a version named by any convention other than the registry entry's (entry, open question 3); removal or change of an adopter when a team stops using a model or its product changes hands (entry, open question 4); a retention period (entry, open question 5); reading by anyone outside the registry (entry, open question 6).

## Error behaviour

`tech.not-found.registered-model-not-found`, `tech.undecided.registered-model-versioning-not-defined` and `tech.declined.shared-semantic-models-are-registered-separately` are existing (Technical `errors.md`) and are reused with the same meaning; every other code is new and is reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The adoption names a model the registry does not hold | `tech.not-found.registered-model-not-found` (existing) | Nothing is recorded | Names a registered model |
| An adoption is put forward that the adopting team's Domain modeler has not approved | `tech.not-ready.model-adoption-not-approved` | Nothing is recorded (guarantee 2) | The team approves it in Shared model registration, then passes it on |
| An adoption of a recommended component, framework or packaged innovation is put forward for this record | `tech.declined.recommended-item-adoption-sits-in-one-register` | Nothing is recorded here (guarantee 3) | Has it recorded in the recommendation and adoption register |
| An adoption of a registered model is put forward for the recommendation and adoption register | `tech.declined.shared-semantic-models-are-registered-separately` (existing) | It is not entered there (guarantee 3) | Has it recorded here |
| *Proposed.* A version must be recorded, the registry entry names none, and no versioning convention exists | `tech.undecided.registered-model-versioning-not-defined` (existing) | Nothing is recorded on an assumed version | Stops and raises the open question (entry, open question 3) |
| The record is asked to approve, require or stop an adoption, judge compatibility, change a model or its governing team, or change a team's ontology | `tech.declined.outside-model-adoption-record` | Nothing is approved, judged or changed (guarantee 4) | The adopting team decides in Shared model registration; the governing team changes its model; compatibility is judged in Model reuse compatibility assessment |
| A team's decision not to adopt is to be recorded and the team has not chosen to share it | `tech.declined.outside-model-adoption-record` | Nothing is recorded and nothing is asked of the team (guarantee 6) | The team shares it, with its reason, if it chooses |
| *Proposed.* A team is to be removed from, or have its adoption ended in, the record (it stopped using the model, or its product was handed over, retired or sold) | `tech.undecided.model-adoption-end-not-defined` | The record stands unchanged | Stops and raises the open question (entry, open question 4) |
| *Proposed.* An adoption is asked for that is not recorded | `tech.not-found.model-adoption-not-found` | Nothing changes | Checks which model and team are meant |

## Rules enforced

- `tech:catalog/policy/one-register-of-recommendations-and-adoptions` (points 1 and 2): precondition 3, guarantee 3 and both declined errors on the two registers.
- `tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them` (point 1): guarantee 4 and `tech.declined.outside-model-adoption-record`.
- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies` (points 1 and 2): guarantee 4 and the same declined error.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: the record is kept and disposed of under the schedule; no period is set, so no disposal is promised (entry, open question 5).
- "Product Teams are customers ... never routine approval gates" (context-map design rules; no catalog entry): guarantee 4; the adoption is an input fact, not a request to approve.

## Related capabilities

Edges to other capabilities of `tech:journey/shared-model-reuse` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/model-adoption-record` | requires | `pt:capability/shared-model-registration` | An adoption is recorded only because the team approved it there (precondition 2; `pt:catalog/contract/shared-model-registration`, output "An adopted model" to this record; stage 3 before stage 5) |
| `pt:capability/shared-asset-dependency-tracking` | precedes | `tech:capability/model-adoption-record` | The journey records the dependency in the product (stage 4) before the adoption in the registry (stage 5); no precondition here rests on it |

Outside this journey and not reported as an edge here: `tech:capability/shared-model-fault-notification` requires this capability (its precondition 3; `tech:journey/shared-model-fault-or-withdrawal`, stage 2 then 3), already listed as parked in an earlier run.

## Links

- Capability entry: [`../capabilities/model-adoption-record.md`](../capabilities/model-adoption-record.md)
- Specification: [`../specifications/model-adoption-record.feature`](../specifications/model-adoption-record.feature)
- Rules: [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md); [`shared-semantic-models-are-governed-by-the-team-that-built-them`](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md); [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Technical domain map, Decisions from review "Who governs shared semantic models?" and "How many registers does the Technical Team keep of what it has recommended and who adopted it?"
- Cross-domain contracts it relies on: [`shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry`](shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md) (draft); it does not yet list the adoption that reaches this record (open question 2).

## Open questions

1. Settled 7 December 2026 (Knowledge Engineering 6): a decision not to adopt is recorded only when the team chooses to share it, with its reason (guarantee 6). It arrives from the Product Team's `record-adoption-decline` and is recorded by `tech:operation/model-adoption-record/record-shared-non-adoption` (open-register-2 FINAL-SET tech2-022).
2. How an adoption reaches this record: the cross-domain contract's "Required" table lists the team's decision to adopt only for adoption help; adding "An adopted model" there needs agreement from `pt-product-ontology` (entry, open question 2).
3. The versioning convention (entry, open question 3).
4. How a team leaves the record or changes its version outside `tech:journey/shared-model-version-update` (entry, open question 4).
5. Retention period for the record (entry, open question 5).
6. Readers outside the registry (entry, open question 6).
7. Whether a role records each adoption or the record follows the adoption by rule (entry, open question 7). Guarantees 2 to 6 and most of guarantee 1 rest on the accepted entry, specification, policies and journey; that the record names teams, never a person, rests on a *Proposed* boundary.

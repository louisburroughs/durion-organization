---
id: tech:catalog/contract/semantic-model-registration
status: accepted
steward: tech:role/semantic-registry-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/semantic-model-registration
graph_nodes: [tech:capability/semantic-model-registration]
sources:
  - tech:catalog/capability/semantic-model-registration
  - tech:catalog/specification/semantic-model-registration
  - tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry
  - pt:catalog/contract/shared-model-registration
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 17)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-076)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-33)
  - tech:catalog/contract/shared-semantic-model-registry-to-catalog-stewardship-change-control-prefix-entry
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-059)
---

# Semantic model registration: capability contract

Promises the team that built a model, and every team that may reuse it, that a model offered for the shared semantic model registry is recorded with the team that built it as its governing team and with its scope of meaning, *Proposed:* by rule and without a person's approval, and that registration moves no governance, changes no ontology, makes no data catalog entry and enters nothing in the recommendation and adoption register. Written for `bss:journey/business-data-asset-onboarding`, stage 4. It sits in **Shared semantic model registry** (Technical Team, Knowledge Engineering). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A model offered for registration | A model the offering team built, with the team named as its governing team and its scope of meaning | Domain modeling & context mapping, Product Team (`pt:capability/shared-model-registration`, output "A model offered for registration"; row "shared model registry; originating team governs") | no | always |
| The Domain modeler's approval of the offer | That the offering team approved the offer | Domain modeler (`pt:role/domain-modeler`), as recorded by Shared model registration (`pt:catalog/contract/shared-model-registration`, guarantee 5) | no | always |
| *Proposed.* The model's version | Which version of the model is offered | Domain modeling & context mapping. Open: the versioning convention is not approved (open question 4); the line between a minor version and a patch is P-33 | no | open |
| *Proposed.* The registration criteria | What makes a model registrable | Open: not defined (gap, `tech:journey/shared-model-registration`, stage 3; open question 2) | no | open |
| The modeling method | The method shared models are built and registered with | Ontology engineering methods (context-map row "modeling method", same domain) | no | always |
| A new prefix entry | The prefix a Product Team has chosen for its ontology and checked itself against the registry, with the team that records it | Catalog stewardship & change control, Product Team (`pt:capability/ontology-bundle-setup`, output "The new prefix entry"; row "The product's proposed prefix, checked against the registry by the team, and the new prefix entry the team records there; the registry approves nothing"; cross-domain contract `tech:catalog/contract/shared-semantic-model-registry-to-catalog-stewardship-change-control-prefix-entry`) | no | for a prefix entry |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The registry entry | A registered model with its governing team and scope of meaning (and version, once a convention exists) | Shared semantic model registry (held there); readable by Product Teams through the cross-domain contract "shared model registry; originating team governs"; read by Registry and data catalog alignment (same subdomain) | no |
| A referral to the building team | That a model put forward by a team that did not build it was not registered under that team, and which team to ask | The team that put it forward | no |
| The prefix entry | The prefix, listed with the team that recorded it, so later prefix checks find it | Shared semantic model registry (held there); read by Product Teams for their own prefix check (operation `read-registry-entry`) | no |

## Preconditions

1. The model was offered by the team that built it, naming itself as the governing team (scenario "A model offered by the team that built it is registered with that team as its governing team"; `tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them`, point 1; `pt:catalog/contract/shared-model-registration`, precondition 1 and guarantee 3).
2. The offering team's Domain modeler approved the offer (same scenario, Given; `pt:catalog/contract/shared-model-registration`, guarantee 5).
3. *Proposed.* The model is registrable. Open: no registration criteria exist (open question 2).
4. In this journey: the business data asset was declared at stage 1 with a model offered through Shared model registration (`bss:journey/business-data-asset-onboarding`, stage 1). Whether anything is registered for an asset with no model offered is open (open question 1).

## Guarantees

1. A registry entry records the model with the team that built it as its governing team, and its scope of meaning, and is available to other teams through the row "shared model registry; originating team governs" (scenario "A model offered by the team that built it is registered with that team as its governing team"; cross-domain contract, Exposed, "The registry entries").
2. *Proposed.* The entry is recorded by rule, without waiting for a person's approval (graph mode, deterministic, candidate). Where a person checks an unclear entry, the rule is not recorded (open question 3).
3. Registration moves no governance to the Technical Team and changes nothing in the governing team's ontology; changing, correcting or withdrawing the model stays the governing team's (scenario "Registration moves no governance and changes nothing in the team's ontology").
4. No registry entry names a team as governor of a model it did not build (scenario "A model is not registered with a team that did not build it as its governor").
5. Nothing is entered in the recommendation and adoption register (scenario "A shared model is a separate record from the recommendation and adoption register").
6. Registration makes or changes no entry in Business Support's data catalog (scenario "Registration is not the data asset's catalog entry"). Keeping the two in step is Registry and data catalog alignment.
7. The registry owns models and lists a business data asset only by reference to the data catalog, which owns it; registration records no data asset of its own (scenario "Registration is not the data asset's catalog entry"; decided 7 December 2026, Data Management & Security 17).
8. A faulty or withdrawn model's entry stays in the registry, findable, with a warning; it is never removed (scenario "A faulty or withdrawn model stays findable with a warning"; decided 7 December 2026, Product Ontology 16).
9. A prefix entry is recorded by rule, as the team gives it, with the team that recorded it, so later prefix checks find it. The registry approves, declines or checks nothing about the prefix; whether it is already listed is the team's own check, and the Product Team keeps the prefix's meaning (scenario "A prefix entry is listed and nothing about it is approved"; fifth open register, tech5-059 A, 11 December 2026, draft; pt3-045; pt4-064).

## Error behaviour

Codes marked (new) are reported in the run's notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A model is put forward by a team that did not build it | `tech.not-permitted.model-offered-by-non-building-team` (new) | No entry names that team as governor (guarantee 4) | The team that built the model may offer it |
| A model is offered without its governing team named, or without the Domain modeler's approval recorded | `tech.not-ready.model-offer-incomplete` (new) | Nothing is registered (preconditions 1 and 2) | The offering team completes the offer in Shared model registration |
| *Proposed.* Whether a model is registrable must be said and no criteria exist | `tech.undecided.model-registration-criteria-not-defined` (new) | Nothing is assumed registrable or not | Stop and raise the open question (open question 2) |
| *Proposed.* A version must be recorded and no convention exists | `tech.undecided.registered-model-versioning-not-defined` (new) | No version is recorded on an assumption | Stop and raise the open question (open question 4) |
| *Proposed.* An entry's status (faulty, superseded, withdrawn) is to be recorded | `tech.undecided.registered-model-status-not-defined` (existing) | No status is recorded on an assumption | Stop and raise the open question (open question 4) |
| *Proposed.* A business data asset reaches stage 4 with no model offered, or a team that is not a Product Team puts a model forward | `tech.undecided.registration-without-a-model-offer` (new) | Nothing is registered on an assumption | Stop and raise the open question (open questions 1 and 5) |
| *Proposed.* An entry's description is unclear and no rule says when a person checks it | `tech.undecided.unclear-registry-entry-check-not-defined` (new) | The entry is not handed to a person on an assumed rule | Stop and raise the open question (open question 3) |
| Registration is asked to change, correct or withdraw a model, change a team's ontology, enter the model in the recommendation and adoption register, or make a data catalog entry; or to approve, decline or check a prefix | `tech.declined.outside-semantic-model-registration` (new; widened by tech5-059) | Nothing of that is done (guarantees 3, 5, 6, 9) | Asks the governing team, Reusable frameworks & components or Data catalog maintenance (Business Support), as the case may be |
| *Proposed.* A registry entry asked for does not exist | `tech.not-found.registered-model-not-found` (existing) | Nothing is changed | Checks which model is meant |

## Rules enforced

- `tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them`: precondition 1, guarantees 1, 3 and 4; `tech.not-permitted.model-offered-by-non-building-team`.
- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantee 3.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 2: guarantee 5.
- Context-map design rule "Between domains, only agreed messages cross": guarantee 6. Recorded; no catalog entry.

## Related capabilities

Report only; proposed, not in a graph. Edges to capabilities of `bss:journey/business-data-asset-onboarding` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/semantic-model-registration` | requires | `pt:capability/shared-model-registration` | Preconditions 1 and 2 hold only because Shared model registration produced the approved offer naming its governing team (stage 1, before stage 4; `pt:catalog/contract/shared-model-registration`, output "A model offered for registration") |
| `pt:capability/innovation-sharing` | triggers | `tech:capability/semantic-model-registration` | In `pt:journey/product-retirement` at its harvest stage, read as an offer and not an obligation: registration starts only if the team that built the model offers it (decided 9 December 2026, `FINAL-SET.md` pt-076; no new stage) |

The edge `tech:capability/registry-and-data-catalog-alignment` requires this capability is reported in the [Registry and data catalog alignment contract](registry-and-data-catalog-alignment.md). No edge with Data catalog maintenance is reported: registration neither needs nor changes a catalog entry (guarantee 6).

## Links

- Capability entry: [`../capabilities/semantic-model-registration.md`](../capabilities/semantic-model-registration.md)
- Specification: [`../specifications/semantic-model-registration.feature`](../specifications/semantic-model-registration.feature)
- Rules: [`shared-semantic-models-are-governed-by-the-team-that-built-them`](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md), [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md), [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, Decisions from review, "Who governs shared semantic models?" and "How many registers ...?"
- Cross-domain contracts it relies on: [`shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md`](shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md) (the registry entries it exposes; the model offered it requires); [`shared-semantic-model-registry-to-catalog-stewardship-change-control-prefix-entry.md`](shared-semantic-model-registry-to-catalog-stewardship-change-control-prefix-entry.md) (the prefix entry it receives and lists; tech5-059).

## Open questions

1. **What stage 4 registers.** The asset itself is listed only by reference (guarantee 7); whether the knowledge it carries is registered when no model was offered at stage 1 is open (entry, open question 1).
2. **Registration criteria** are not defined (gap, `tech:journey/shared-model-registration`, stage 3).
3. **When a person checks an unclear entry** (secondary mode) is not recorded.
4. **Versioning convention and entry statuses** are not defined (gaps, `tech:journey/shared-model-version-update`, stage 2; `tech:journey/shared-model-fault-or-withdrawal`, stage 5); only that faulty and withdrawn models stay findable with a warning is decided (guarantee 8). Set on 11 December 2026 (The Board, P-33, fourth open register, tech4-082; policy content, draft): a minor version adds meaning that existing adopters can ignore (a new concept, relationship or optional property); a patch changes no meaning at all (wording, a typo, an example, a source, formatting). The three-part convention itself and the statuses stay *Proposed* until Standards approves them (pt3-043.10 and .11; the tech4-027 submission), so `tech.undecided.registered-model-versioning-not-defined` stays until then.
5. **Offers from teams that are not Product Teams**, or a model the Technical Team spots, have no context-map row carrying them.
6. The Product Team side mirrors this through `pt:catalog/contract/shared-model-registration`; that the offer reaches this capability only through the row "shared model registry; originating team governs" needs agreement from `pt-product-ontology`.

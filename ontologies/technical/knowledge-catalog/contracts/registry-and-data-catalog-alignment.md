---
id: tech:catalog/contract/registry-and-data-catalog-alignment
status: accepted
steward: tech:role/semantic-registry-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/registry-and-data-catalog-alignment
graph_nodes: [tech:capability/registry-and-data-catalog-alignment]
sources:
  - tech:catalog/capability/registry-and-data-catalog-alignment
  - tech:catalog/specification/registry-and-data-catalog-alignment
  - tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them
  - bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams
  - tech:catalog/contract/semantic-model-registration
  - bss:catalog/contract/data-catalog-maintenance
  - ontologies/technical/domain-models/context-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 17)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-056)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-052)
---

# Registry and data catalog alignment: capability contract

Promises the Semantic registry curator and Business Support's Data steward that the registry entry for a business data asset's model and the asset's data catalog entry are compared, that differences are listed rather than settled by assumption, that the registry is aligned only with the curator's approval before any effect, and that alignment never makes or changes a data catalog entry and never changes a registered model's meaning. Written for `bss:journey/business-data-asset-onboarding`, stage 4. It sits in **Shared semantic model registry** (Technical Team, Knowledge Engineering). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The registry entry | A registered model with its governing team and scope of meaning | Shared semantic model registry (Semantic model registration, same subdomain) | no | always |
| The data catalog entry | What the business data asset means and where it lives | Data governance & stewardship, Business Support (Data catalog maintenance; row "data catalog, stewardship") | no (a marking of personal data names a kind of data, not a person) | always |
| The fields the comparison uses | The fields both sides expose and share: identifier, label, meaning, owner, status. The registry exposes identifier, label, meaning, owning side, data asset reference and status; the data catalog exposes asset id, label, meaning, location, owning subdomain, classification, personal-data marking and status. No storage format is set by the contracts (decided 10 December 2026, open-register-2 tech2-052) | Shared semantic model registry; Data governance & stewardship, Business Support (row "data catalog, stewardship") | no | always |
| The curator's approval or decline | Whether a proposed alignment of the registry goes ahead | Semantic registry curator | no | for each proposed alignment |
| That a data asset was retired | That an asset the data catalog recorded has been retired | Data governance & stewardship, Business Support (row "data catalog, stewardship"; `bss:journey/business-data-asset-onboarding`, stage 7) | no | when an asset is retired; it triggers a comparison (Knowledge Engineering 5) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The comparison | Where the registry entry and the data catalog entry agree, and every difference | Semantic registry curator; Data steward (Business Support; row "data catalog, stewardship", cross-domain contract `data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship`, event `tech:event/registry-and-data-catalog-alignment/alignment-difference-listed`) | no |
| A proposed alignment | A change to the registry entry that would bring it in step with the data catalog; it changes nothing until approved | Semantic registry curator | no |
| The aligned registry entry | The registry entry after an approved alignment, with the approval recorded | Shared semantic model registry | no |
| A listed difference | A difference not settled here: on the catalog side, or needing the model changed | Semantic registry curator; Data steward; and, always, the model's governing team, which is told in Domain modeling & context mapping on the two-way row "shared model registry" (Knowledge Engineering 5; `FINAL-SET.md` tech-056) | no |

## Preconditions

1. The model is in the registry (Semantic model registration, `tech:catalog/contract/semantic-model-registration`, guarantee 1; scenario "The registry entry and the data catalog entry for an asset are compared and differences are listed", Given).
2. The asset has a data catalog entry (Data catalog maintenance, `bss:catalog/contract/data-catalog-maintenance`, guarantee 1; same scenario, Given).
3. Both sides expose those fields (identifier, label, meaning, owner, status; input "The fields the comparison uses"; open-register-2 tech2-052).
4. For a proposed alignment to take effect: the Semantic registry curator has approved it (scenario "A proposed alignment of the registry changes nothing until the Semantic registry curator approves it"; graph mode, candidate).

## Guarantees

1. The registry entry and the data catalog entry are compared; agreement is recorded and every difference is listed for the Semantic registry curator and the Data steward (scenario "The registry entry and the data catalog entry for an asset are compared and differences are listed"; outcome of `tech:journey/registry-data-catalog-alignment`).
2. A proposed alignment changes nothing until the curator approves it; once approved, the registry entry is aligned and the approval is recorded with it (scenario "A proposed alignment of the registry changes nothing until the Semantic registry curator approves it").
3. *Proposed.* A declined alignment does not stand, and its difference stays listed (scenario "A declined alignment does not stand").
4. Alignment makes and changes no data catalog entry; a difference on the catalog side is listed for the Data steward (scenario "Alignment makes and changes no data catalog entry"; context-map design rules).
5. Alignment never changes a registered model's meaning; a difference that would need it is listed with the governing team named (scenario "Alignment never changes the meaning of a registered model"; `tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them`, point 1).
6. Neither the registry nor the data catalog changes the other automatically: a comparison lists the difference and the model's governing team is told ("A difference changes neither side automatically and the governing team is told"; Knowledge Engineering 5).
7. A data asset's retirement in the data catalog triggers a comparison for the models registered for it ("A data asset's retirement triggers a comparison"; Knowledge Engineering 5).
8. Each fact has one owning record: the data catalog owns business data assets, the registry owns models and lists data assets only by reference. On a difference the owner's side changes: a data asset reference in the registry follows the data catalog, and a difference about a business data asset is listed for the catalog side, whose changes the Data steward approves ("The owning record's side changes"; decided 7 December 2026, Data Management & Security 17).

## Error behaviour

Codes marked (new) are reported in the run's notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The model is not in the registry | `tech.not-found.registered-model-not-found` (existing) | Nothing is compared (precondition 1) | Registers the model first, or raises open question 4 when none was offered |
| The asset has no data catalog entry | `bss.not-found.data-asset-not-in-catalog` (existing, Business Support) | Nothing is compared (precondition 2) | Waits for Data catalog maintenance to record the entry |
| *Proposed.* One side does not expose a field the comparison uses (precondition 3) | `tech.not-ready.alignment-fields-not-exposed` (new, open-register-2 tech2-052) | Nothing is compared on the missing field and nothing is reported as agreeing on it | Asks the side that lacks the field to expose it |
| A proposed alignment is relied on before the curator has approved it | `tech.not-ready.registry-alignment-not-approved` (new) | The registry entry is unchanged (guarantee 2) | Puts it to the Semantic registry curator |
| *Proposed.* The curator declines a proposed alignment | `tech.declined.registry-alignment-not-accepted` (new) | The registry entry is unchanged; the difference stays listed (guarantee 3) | Changes the proposal, or leaves the difference listed |
| *Proposed.* An approval or decline names a proposed alignment that does not exist | `tech.not-found.registry-alignment-proposal-not-found` (new) | Nothing is changed | Checks which proposal is meant |
| Alignment is asked to make or change a data catalog entry, change a registered model's meaning, change either side automatically to settle a difference, or set an asset's owner, steward or classification | `tech.declined.outside-registry-and-data-catalog-alignment` (new) | Nothing of that is done (guarantees 4 to 6) | Takes it to Data catalog maintenance, the model's governing team, Business data ownership assignment or Data classification (Business Support), as the case may be |

## Rules enforced

- `tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them`: guarantee 5 and its error.
- `bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams`: neither side takes over a product ontology (entry, Exceptions); no separate guarantee, since alignment changes no catalog entry (guarantee 4).
- Context-map design rule "Between domains, only agreed messages cross": guarantee 4. Recorded; no catalog entry.
- The graph's mode (AI-led and human-approved, candidate) and mode reason: precondition 4 and guarantee 2.

## Related capabilities

Report only; proposed, not in a graph. Edges to capabilities of `bss:journey/business-data-asset-onboarding` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/registry-and-data-catalog-alignment` | requires | `tech:capability/semantic-model-registration` | Precondition 1 holds only because registration produced the registry entry (both stage 4; in `tech:journey/shared-model-registration` registration, stage 3, comes before alignment, stage 4) |
| `tech:capability/registry-and-data-catalog-alignment` | requires | `bss:capability/data-catalog-maintenance` | Precondition 2 holds only because Data catalog maintenance recorded the asset's entry (both stage 4; `tech:journey/registry-data-catalog-alignment`, stage 1) |
| `bss:capability/data-classification` | precedes | `tech:capability/registry-and-data-catalog-alignment` | Stage 3 before stage 4; the home journey checks classification (stage 2) before resolving differences (stage 3). No precondition here rests on it |
| `bss:capability/business-data-ownership-assignment` | precedes | `tech:capability/registry-and-data-catalog-alignment` | Stage 2 before stage 4; as above for ownership |

## Links

- Capability entry: [`../capabilities/registry-and-data-catalog-alignment.md`](../capabilities/registry-and-data-catalog-alignment.md)
- Specification: [`../specifications/registry-and-data-catalog-alignment.feature`](../specifications/registry-and-data-catalog-alignment.feature)
- Rules: [`shared-semantic-models-are-governed-by-the-team-that-built-them`](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md), [`data-catalog-leaves-product-ontologies-with-their-teams`](../../../business-support/knowledge-catalog/policies/data-catalog-leaves-product-ontologies-with-their-teams.md)
- Decisions: Technical domain map, Decisions from review, "Who governs shared semantic models?"
- Cross-domain contracts it relies on: [`data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship.md`](data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship.md) (draft; the two-way row "data catalog, stewardship"; `FINAL-SET.md` tech-056).

## Open questions

1. Settled 7 December 2026 (Knowledge Engineering 5): neither side changes automatically; the difference is listed, the governing team told, and a retirement triggers the comparison (guarantees 6 and 7). Decided 9 December 2026 (`FINAL-SET.md` tech-056): the governing team's notice and the retirement notice land in Domain modeling & context mapping on the Product Team side over the existing two-way "shared model registry" row, as an output of this capability; the row "data catalog, stewardship" now has its cross-domain contract (open question 5).
2. **Knowledge formats.** Decided 10 December 2026 (open-register-2 `FINAL-SET.md` tech2-052): the contracts set no storage format; the comparison uses the fields both sides share (precondition 3). `bss.undecided.data-catalog-format` and `tech.undecided.registry-knowledge-format-not-defined` are no longer cited here.
3. **The Data steward's approval.** Decided 7 December 2026 (Data Management & Security 17) and settled by `bss-078` (open-register-2 `FINAL-SET.md` tech2-052): the Data steward's approval covers a catalog change that settles a disagreement between two records, or changes an asset's owner, classification or meaning (guarantee 8); routine entries are recorded without prior approval and sampled afterwards (`bss:catalog/contract/data-catalog-maintenance`, guarantee 1).
4. **Assets with no registered model:** whether anything is aligned at stage 4 (Semantic model registration, open question 1).
5. **The cross-domain contract** for the row "data catalog, stewardship" is written (draft, 9 December 2026, `FINAL-SET.md` tech-056). Remaining: the row's wording names Business Support's side (data catalog, stewardship); which record owns which fact is decided (guarantee 8), what each side exposes on the row is decided (open-register-2 tech2-052), and the Technical Team writes and keeps the contract (`FINAL-SET.md` tech-056); how licence and decision records are held (needs agreement from `bss-legal`, `tech-architecture-standards` and this domain; Data Management & Security 17) are not recorded.
6. Other journeys use this capability (`tech:journey/registry-data-catalog-alignment`, `tech:journey/shared-model-registration`); their review points and stages are outside this contract.

---
id: tech:catalog/contract/story-to-capability-decomposition-method
status: accepted
steward: tech:role/specification-practice-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/story-to-capability-decomposition-method
graph_nodes: [tech:capability/story-to-capability-decomposition-method]
sources:
  - tech:catalog/capability/story-to-capability-decomposition-method
  - tech:catalog/specification/story-to-capability-decomposition-method
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/08-how-to-build.md
---

# Story-to-capability decomposition method: capability contract

Promises the Product Teams a method and templates for turning user stories into capabilities, offered only once the Specification practice coach has approved them and consistent with the guidelines' meaning of a capability; and promises that the method decomposes no team's stories for it, approves none of its capabilities and binds no team. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The template need | That a template for stories into capabilities needs to be added or changed, and why | Specification practice coach, from Ontology practice assessment or Tooling needs gathering (`tech:journey/specification-method-release`, stage 1) | no | always, for a revision |
| *Proposed.* Worked examples | Capabilities already organized from stories in ontologies, from which the method is drafted (graph mode reason) | Open: which ontologies may be drawn on is not recorded (open question 3) | no | for a revision |
| The domain decomposition practice | How a domain model's subdomains are drawn, which capabilities must follow ("Specifications follow from the domain model") | Ontology engineering methods (Technical context map, section 1, row "specification practice"); Ontology methodologist, contributing role | no | always, for a revision |
| The product-ontology guidelines | The guidelines' meaning of a capability (guide 2, phase 3; guide 8, step 15; rule 20, Proposed) | Management Team, Standards (approval of the guidelines) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A proposed revision | A drafted method and template, awaiting approval | Specification practice coach | no |
| The approved method and templates | The method for turning user stories into capabilities, with its templates | The Product Teams (context-map row "specification & contract templates"), kept in Specification & contract methods | no |
| *Proposed.* A declined revision | That a draft was declined, with the reason; the method approved before stands | Specification practice coach; kept in Specification & contract methods | no |

## Preconditions

1. A need to add or change the template has been found (`tech:journey/specification-method-release`, trigger and stage 1; first scenario).
2. For approval or decline: a revision has been drafted and put forward (first and second scenarios).
3. For the method to be offered or read as the method: the Specification practice coach has approved it (first scenario; graph mode reason).

## Guarantees

1. A drafted revision is offered to the Product Teams only once the Specification practice coach has approved it, and it then replaces the method approved before ("A drafted revision becomes the method only once the Specification practice coach approves it").
2. *Proposed.* A declined revision is not offered, and the method approved before stands ("A declined revision leaves the method as it was").
3. *Proposed.* The method groups user stories into capabilities that are things the business can do, not screens or endpoints, each belonging to one subdomain of the team's domain model ("The method follows the guidelines' meaning of a capability"; guide 8, step 15; rule 20, which is *Proposed* and stays so).
4. The method decomposes no team's stories for it, approves none of its capabilities and requires nothing of it; the team's stewards decide meaning ("The method is offered, not imposed, and the team decides its own capabilities"; guidelines rule 5, Established; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`, points 1 to 3).

Not promised, because nothing recorded supports it: how stories that describe screens or endpoints, or disagree with the code, are treated (entry, open question 1); notice to teams of a revision (entry, open question 5); that Reverse engineer existing product follows the method (entry, open question 3).

## Error behaviour

Every code is new and is reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A revision is to be approved or declined and none has been drafted | `tech.not-found.decomposition-method-revision-not-found` | Nothing changes | Checks which revision is meant, or has one drafted |
| A drafted revision is to be offered, or read as the method, before the Specification practice coach has approved it | `tech.not-ready.decomposition-method-revision-not-approved` | Nothing is offered; the method approved before stands | Puts the draft to the Specification practice coach |
| *Proposed.* The Specification practice coach declines a drafted revision | `tech.declined.decomposition-method-revision-not-accepted` | Nothing is offered; the method approved before stands (guarantee 2) | Redrafts from the need and the worked examples, or leaves it |
| *Proposed.* The method and templates are asked for and none has been approved | `tech.not-found.decomposition-method-not-found` | Nothing is given in their place | Waits for, or asks for, the method; the team may organize its capabilities from the guidelines |
| The method is asked to decompose a team's stories for it, approve or reject a team's capabilities, change a team's catalog, or be made binding on a team | `tech.declined.outside-story-to-capability-decomposition-method` | Nothing is decomposed, approved, changed or required (guarantee 4) | The team applies the method in Capability and specification writing; anything binding goes through Technical standards to Standards |
| *Proposed.* A revision is to settle how an existing product's stories that describe screens or endpoints, or disagree with its code and decision records, are treated, and no rule says how | `tech.undecided.existing-story-handling-not-defined` | Nothing is offered on an assumed rule; the method approved before stands | Stops and raises the open question (entry, open question 1) |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies` (points 1 to 3): guarantee 4 and the declined error.
- Guidelines rule 5 (Established), "human stewards decide meaning": guarantee 4.
- Guidelines rule 20 (Proposed): guarantee 3, as a proposal only.
- "Product Teams are customers ... never routine approval gates" (context-map design rules; no catalog entry): guarantee 4.

## Related capabilities

Edges to other capabilities of `pt:journey/existing-product-ontology-build` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/capability-and-specification-writing` | parallel_with | `tech:capability/story-to-capability-decomposition-method` | Both at stage 12 of this journey with no order given (`pt:catalog/contract/capability-and-specification-writing`, Related capabilities). Not `requires`: the link is an open host service and a team may organize its capabilities without the templates. Replaces an earlier `precedes` row drawn from `tech:journey/specification-method-release`, outside this journey |
| `tech:capability/story-to-capability-decomposition-method` | parallel_with | `tech:capability/gherkin-acceptance-criteria-method` | Drafted together in `tech:journey/specification-method-release`, stage 2, and used together in stage 12 of this journey |

## Links

- Capability entry: [`../capabilities/story-to-capability-decomposition-method.md`](../capabilities/story-to-capability-decomposition-method.md)
- Specification: [`../specifications/story-to-capability-decomposition-method.feature`](../specifications/story-to-capability-decomposition-method.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, purpose ("Demonstrate, don't police") and Knowledge Engineering ("Each Product Team remains accountable for its own ontology").
- Cross-domain contracts it relies on: [`specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates`](specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates.md) (draft).

## Open questions

1. How an existing product's stories that describe screens or endpoints, or disagree with its code and decision records, are treated (entry, open question 1).
2. Whether the method goes forward as a guideline for Standards' approval (entry, open question 2).
3. Which ontologies may serve as worked examples, and whether a product's ontology may be used as an example for another (guidelines rule 15, Established, says the curated catalog is proprietary by default and generic knowledge is reused only where authorized).
4. Where the row ends in the Product Team (entry, open question 4).
5. Guarantees 2 and 3 rest on `@proposed` scenarios; guarantee 3 also on guidelines rule 20, which is *Proposed*.

---
id: tech:catalog/contract/gherkin-acceptance-criteria-method
status: accepted
steward: tech:role/specification-practice-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/gherkin-acceptance-criteria-method
graph_nodes: [tech:capability/gherkin-acceptance-criteria-method]
sources:
  - tech:catalog/capability/gherkin-acceptance-criteria-method
  - tech:catalog/specification/gherkin-acceptance-criteria-method
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/02-lifecycle.md
  - guidelines/product-ontology/08-how-to-build.md
---

# Gherkin acceptance criteria method: capability contract

Promises every Product Team a practice and templates for writing acceptance criteria in Gherkin, drafted with AI and approved by a person holding the Specification practice coach role before they are offered with the specification and contract templates; and promises that the practice writes, approves or rejects no team's acceptance criteria and binds no team on its own authority. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The template need | What a specification template lacks or must change | Specification practice coach (`tech:role/specification-practice-coach`); `tech:journey/specification-method-release`, stage 1 | no | for a revision |
| The product-ontology guidelines on specifications | Guide 2, step 3 and guide 8, step 15, which the practice must stay consistent with | Published in the organization ontology (approved in Standards, proposed by the Technical Team; guidelines README). Open: no context-map row names the route | no | always |
| The domain model's practice | That specifications follow from the domain model | Ontology engineering methods, same domain (row "specification practice") | no | always |
| *Proposed.* The coach's approval or decline | Whether a drafted practice or template is offered | Specification practice coach | no | for a draft to stand |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The Gherkin acceptance criteria practice and templates | How to write a capability's acceptance criteria as Gherkin scenarios that state business outcomes | Catalog stewardship & change control, Product Team (cross-domain contract, row "specification & contract templates") | no |
| *Proposed.* A drafted revision | A practice or template drafted by AI, awaiting the coach's approval | Specification practice coach; held in Specification & contract methods | no |

## Preconditions

1. *Proposed.* For a practice or template to be offered: the Specification practice coach has approved it ("A drafted practice is not offered until the coach approves it"; graph mode reason).
2. *Proposed.* For an approval or a decline: a drafted revision exists ("A declined draft does not stand", Given).
3. For the practice to be read: an approved practice exists (guarantee 1).

## Guarantees

1. An approved practice and its templates are available to every Product Team without a request, and ask that each scenario state a business outcome, not a click path ("An approved practice is available to every Product Team with the specification and contract templates"; guide 8, step 15).
2. *Proposed.* A drafted revision is not offered until the coach approves it; the practice approved before still stands ("A drafted practice is not offered until the coach approves it").
3. *Proposed.* A declined draft is offered to no team, and the practice approved before is unchanged ("A declined draft does not stand").
4. The Technical Team writes, approves or rejects no team's acceptance criteria, and requires nothing of a team on the practice's own authority ("The practice writes and approves no team's acceptance criteria"; policy, points 1 to 3).
5. The practice holds no personal data (entry, Personal data).

Not promised, because nothing recorded supports it: that teams are told when the practice changes (entry, open question 1); where a team's `.feature` files sit (open question 3).

## Error behaviour

All codes are new and reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A drafted practice is to be offered or read as the practice and the coach has not approved it | `tech.not-ready.specification-method-not-approved` | Nothing is offered; the approved practice stands (guarantee 2) | Puts the draft to the Specification practice coach |
| *Proposed.* The coach declines a drafted practice | `tech.declined.specification-method-not-accepted` | The draft does not stand (guarantee 3) | Changes the draft and proposes it again |
| *Proposed.* A draft is to be approved or declined and none exists | `tech.not-found.specification-method-draft-not-found` | Nothing changes | Has the practice drafted first |
| *Proposed.* The practice is asked for and none has been approved | `tech.not-found.specification-method-not-found` | No draft is given in its place | Works from the product-ontology guidelines |
| The practice is asked to write, approve or reject a team's acceptance criteria, or to be required of a team | `tech.declined.outside-specification-contract-methods` | Nothing of it is done (guarantee 4) | The team writes and approves its own; Standards for anything binding |
| *Proposed.* Teams are to be told that the practice changed | `tech.undecided.specification-method-change-notice-not-defined` | The approved practice can be read; no notice is sent on an assumption | Stops and raises the open question (entry, open question 1) |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantee 4.
- Context-map design rules ("never routine approval gates"; no catalog entry): guarantee 4.

## Related capabilities

Edges to other capabilities of `pt:journey/existing-product-ontology-build` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/gherkin-acceptance-criteria-method` | parallel_with | `pt:capability/capability-and-specification-writing` | Both at stage 12, "Organization of capabilities and writing of specifications", with no order given. Not `requires`: the team needs no request and the practice binds no team (guarantee 4) |
| `tech:capability/gherkin-acceptance-criteria-method` | parallel_with | `tech:capability/story-to-capability-decomposition-method` | Both at stage 12, with no order given |
| `tech:capability/gherkin-acceptance-criteria-method` | precedes | `tech:capability/capability-and-cross-domain-contract-method` | Stage 12, then stage 18; a contract's guarantees cite the specification's scenarios (guide 5, "Link each contract to ... its Gherkin scenarios") |

The edge from `tech:capability/domain-modeling-and-context-mapping-method` (precedes this capability) is reported in that capability's contract.

## Links

- Capability entry: [`../capabilities/gherkin-acceptance-criteria-method.md`](../capabilities/gherkin-acceptance-criteria-method.md)
- Specification: [`../specifications/gherkin-acceptance-criteria-method.feature`](../specifications/gherkin-acceptance-criteria-method.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, Knowledge Engineering (Specification & contract methods).
- Cross-domain contracts it relies on: [`specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates`](specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates.md) (draft, written in this run).

## Open questions

1. How teams learn that the practice changed (entry, open question 1).
2. The receiving subdomain (entry, open question 2).
3. Where the `.feature` files sit (entry, open question 3).
4. Guarantees 2 and 3 rest on the candidate mode and @proposed scenarios; guarantees 1 and 4 rest on the accepted entry, specification and policy.

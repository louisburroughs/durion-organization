---
id: tech:catalog/contract/capability-and-cross-domain-contract-method
status: accepted
steward: tech:role/specification-practice-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/capability-and-cross-domain-contract-method
graph_nodes: [tech:capability/capability-and-cross-domain-contract-method]
sources:
  - tech:catalog/capability/capability-and-cross-domain-contract-method
  - tech:catalog/specification/capability-and-cross-domain-contract-method
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates
  - tech:catalog/contract/specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts
  - pt:catalog/contract/contract-definition
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - ontologies/_templates/contract.md
  - ontologies/_templates/errors.md
---

# Capability and cross-domain contract method: capability contract

Promises every Product Team, and API documentation & contract tooling, a method and templates for capability contracts and contracts between domains, drafted with AI and approved by a person holding the Specification practice coach role before they are offered; and promises that the method asks for cross-domain contracts only where the context maps carry a link, and writes, approves or rejects no team's contracts. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The template need | What a contract template or the error scheme lacks or must change | Specification practice coach (`tech:role/specification-practice-coach`); `tech:journey/specification-method-release`, stage 1 | no | for a revision |
| The product-ontology guidelines on contracts | Guide 5, "Backend contracts", which the method must stay consistent with | Published in the organization ontology (approved in Standards, proposed by the Technical Team; guidelines README). Open: no context-map row names the route | no | always |
| The context-mapping rules behind contracts between domains | How links between domains are drawn and which kinds of interface they allow | Ontology methodologist (`tech:role/ontology-methodologist`), contributing role in the graph; Ontology engineering methods, same domain | no | for the cross-domain part |
| *Proposed.* What contract tooling needs to read | What API documentation & contract tooling must find in a contract to document and check it | API contract steward (`tech:role/api-contract-steward`); `tech:journey/specification-method-release`, stage 4. Open: the row runs one way, into the tooling (entry, open question 4) | no | when aligning with contract tooling |
| *Proposed.* The coach's approval or decline | Whether a drafted method or template is offered | Specification practice coach | no | for a draft to stand |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The contract method and templates | How capability contracts and cross-domain contracts are written, with the error scheme | Catalog stewardship & change control, Product Team (row "specification & contract templates"); API documentation & contract tooling, Technical Team (row "capability & cross-domain contracts") | no |
| *Proposed.* A drafted revision | A method or template drafted by AI, awaiting the coach's approval | Specification practice coach; held in Specification & contract methods | no |

## Preconditions

1. *Proposed.* For a method or template to be offered: the Specification practice coach has approved it ("A drafted method is not offered until the coach approves it"; graph mode reason).
2. *Proposed.* For an approval or a decline: a drafted revision exists.
3. For the method to be read: an approved method exists (guarantee 1).

## Guarantees

1. An approved method and its templates are available to every Product Team without a request, and to API documentation & contract tooling, which works from the same method ("An approved method is available to every Product Team and to contract tooling"; both context-map rows).
2. The method follows guide 5: capability contracts state inputs and outputs, preconditions, guarantees and error behaviour; cross-domain contracts state what is exposed and required, the owner, permitted interactions and shared meaning; each links to its capability, scenarios, rules and decision records (entry, Exceptions; guide 5, *Established*).
3. The method asks for a cross-domain contract only for a link the context maps carry, and *Proposed:* asks that any other hand-over be reported as an open question ("A cross-domain contract is written only for a link the context maps carry").
4. *Proposed.* A drafted revision is not offered until the coach approves it; the method approved before still stands, and a declined draft does not stand ("A drafted method is not offered until the coach approves it").
5. The Technical Team writes, approves or rejects none of a team's contracts, and requires nothing of a team on the template's own authority ("The method writes and approves no team's contracts"; policy, points 1 to 3; template headers).
6. The method holds no personal data, and asks that contracts name personal data only by the kind of fact (entry, Personal data; contract template).

Not promised, because nothing recorded supports it: that a team must follow the template before Standards approves it (Product Development 3; open register 2, confirmation 16); that teams or contract tooling are told when the method changes (open question 3).

## Error behaviour

Codes are new and reported in the run notes. Whether the template binds a team raises no code: it binds only once Standards approves it (Product Team Product Development 3; open register 2, confirmation 16).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A drafted method is to be offered or read as the method and the coach has not approved it | `tech.not-ready.specification-method-not-approved` | Nothing is offered; the approved method stands (guarantee 4) | Puts the draft to the Specification practice coach |
| *Proposed.* The coach declines a drafted method | `tech.declined.specification-method-not-accepted` | The draft does not stand (guarantee 4) | Changes the draft and proposes it again |
| *Proposed.* A draft is to be approved or declined and none exists | `tech.not-found.specification-method-draft-not-found` | Nothing changes | Has the method drafted first |
| *Proposed.* The method is asked for and none has been approved | `tech.not-found.specification-method-not-found` | No draft is given in its place | Works from the product-ontology guidelines |
| The method is asked to write, approve or reject a team's contract, or to be required of a team | `tech.declined.outside-specification-contract-methods` | Nothing of it is done (guarantee 5) | The team writes and approves its own contracts; Standards for anything binding |
| *Proposed.* Teams or contract tooling are to be told that the method changed | `tech.undecided.specification-method-change-notice-not-defined` | The approved method can be read; no notice is sent on an assumption | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantee 5.
- Context-map design rules ("never routine approval gates"; "Between domains, only agreed messages cross"; no catalog entry): guarantees 3 and 5.

## Related capabilities

Edges to other capabilities of `pt:journey/existing-product-ontology-build` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/capability-and-cross-domain-contract-method` | parallel_with | `pt:capability/contract-definition` | Both at stage 18, "Writing of contracts from the business side", with no order given. Not `requires`: the template binds only once Standards approves it (Product Development 3; open register 2, confirmation 16) |
| `tech:capability/capability-and-cross-domain-contract-method` | precedes | `tech:capability/openapi-specification-generation` | Technical context map, row "capability & cross-domain contracts": "Contracts become documented APIs"; stage 18, then stage 19 |

The edge from `tech:capability/gherkin-acceptance-criteria-method` (precedes this capability) is reported in that capability's contract.

## Links

- Capability entry: [`../capabilities/capability-and-cross-domain-contract-method.md`](../capabilities/capability-and-cross-domain-contract-method.md)
- Specification: [`../specifications/capability-and-cross-domain-contract-method.feature`](../specifications/capability-and-cross-domain-contract-method.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, Knowledge Engineering (Specification & contract methods); guide 8, step 19 (the template and error scheme proposed by the Technical Team).
- Cross-domain contracts it relies on: [`specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates`](specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates.md) and [`specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts`](specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts.md) (draft, written in this run).

## Open questions

1. *Settled:* the template binds a team only once Standards approves it (Product Development 3; open register 2, confirmation 16).
2. The receiving Product Team subdomain (entry, open question 2).
3. How teams and contract tooling learn that the method changed (entry, open question 3).
4. What crosses to contract tooling beyond the method (entry, open question 4): the fourth input is open.
5. Guarantee 4 and part of guarantee 3 rest on the candidate mode and @proposed scenarios; guarantees 1, 2 and 5 rest on the accepted entry, specification and policy; the templates stay *Proposed* until Standards approves them.

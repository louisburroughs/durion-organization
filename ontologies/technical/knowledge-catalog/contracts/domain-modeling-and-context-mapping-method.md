---
id: tech:catalog/contract/domain-modeling-and-context-mapping-method
status: accepted
steward: tech:role/ontology-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/domain-modeling-and-context-mapping-method
graph_nodes: [tech:capability/domain-modeling-and-context-mapping-method]
sources:
  - tech:catalog/capability/domain-modeling-and-context-mapping-method
  - tech:catalog/specification/domain-modeling-and-context-mapping-method
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching
  - pt:catalog/contract/strategic-domain-modeling
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/02-lifecycle.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 1, 11 and 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-126, confirmed in BOARD-ANSWERS.md)
---

# Domain modeling and context mapping method: capability contract

Promises every Product Team, and the Technical Team's Domain agent methods, a domain-first method for strategic domain modeling, decomposition into subdomains and context mapping, set by a person holding the Ontology methodologist role and available on an open host service; and promises that the method models no product's domain, approves no team's map and binds no team on its own authority. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The product-ontology guidelines' lifecycle | Steps 1 and 2 of the building lifecycle and the context-mapping guidance the method must stay consistent with | Published in the organization ontology (proposed by the Technical Team, approved in the Management Team's Standards subdomain; guidelines README). Open: no context-map row names the route | no | always |
| The method gap and the practices tried | What the current method lacks and what candidate practices showed | Ontology methodologist (`tech:role/ontology-methodologist`); `tech:journey/ontology-method-development`, stages 1 and 2 | no | for a revision |
| The agent side of the method | What the method must say for domain agents that follow the lifecycle | Agent methods engineer (`tech:role/agent-methods-engineer`), contributing role in the graph | no | when domain agents follow the method |
| The methodologist's setting | That a person holding the Ontology methodologist role has set the method | Ontology methodologist | no | for the method to stand |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The domain modeling and context mapping method | How to model a product's domains (core, supporting, generic), decompose them into subdomains and map the contexts between them | Domain modeling & context mapping, Product Team (cross-domain contract, row "ontology methods, coaching"); Domain agent methods, Technical Team (row "knowledge-engineering method") | no |
| Method revised | That the method has been revised and set, with what changed | Domain agent methods, Technical Team: an agreed message on the existing row "knowledge-engineering method", with no new capability (Knowledge Engineering 11) | no |
| *Proposed.* A drafted revision, with a comparison of options | A method drafted or revised with AI help, not yet set, and how it differs from the method in use | Ontology methodologist; held in Ontology engineering methods | no |
| A proposal to revise the guidelines | The part of the method that should bind every product ontology, put forward as a rule | *Proposed:* Open: `tech:journey/ontology-method-development` hands it to "Revision of the product-ontology guidelines"; no context-map row names the route to Standards | no |

## Preconditions

1. For a method to stand or be offered: a person holding the Ontology methodologist role has set it ("A method drafted with AI help is not the method until the methodologist sets it"; graph mode reason).
2. For the method to be read or taken up: a method has been set (guarantee 1).
3. For a revision to reach domain agents: the methodologist has set it; it then crosses as the "method revised" message on the row "knowledge-engineering method" (Knowledge Engineering 11).

## Guarantees

1. A method the Ontology methodologist has set is available to every Product Team without a request, and covers strategic domain modeling, decomposition into subdomains and context mapping ("A method set by the Ontology methodologist is available to every Product Team"; guide 2, steps 1 and 2).
2. *Proposed.* A method drafted or revised with AI help is not offered until the methodologist has set it; the method set before still stands ("A method drafted with AI help is not the method until the methodologist sets it").
3. The Technical Team approves or changes nothing in a team's domain map or context map; the team stays accountable for its own ontology ("The method decides nothing in a team's model"; policy, points 1 and 2).
4. The method requires nothing of a team on its own authority; a requirement on every team comes only from a standard approved in Standards ("The method binds no team on its own authority"; policy, point 3; Technical context map, design principle 2).
5. A part of the method that should bind every product ontology is put forward as a proposal to revise the guidelines, never offered as a rule ("A method that should become a rule goes on as a proposal").
6. The method holds no personal data (entry, Personal data).
7. A revision the methodologist has set reaches Domain agent methods as a "method revised" message on the row "knowledge-engineering method"; no other hand-off step or capability is used ("A revised method reaches Domain agent methods as a message"; Knowledge Engineering 11).
8. The method covers drawing the context map as well as the domain map, and journeys that build or move an ontology use it for both ("The method is used to draw the context map"; Knowledge Engineering 12).
9. A version the methodologist sets, including one that withdraws the method, is made known to Product Teams by the method event on the existing row "ontology methods, coaching" (`tech:event/domain-modeling-and-context-mapping-method/ontology-method-set`); that notice binds no team, and no other notice is sent ("Teams learn of a revised or withdrawn method from the method event"; second confirmation cycle, 10 December 2026, Q-126; Knowledge Engineering 1; entry, open question 1).

Not promised, because nothing recorded supports it: that a team acts on a revised or withdrawn method by any date (the team decides; guarantee 4).

## Error behaviour

All codes are new and reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A drafted revision is to be offered or read as the method and the methodologist has not set it | `tech.not-ready.ontology-method-not-set` | Nothing is offered; the method set before stands (guarantee 2) | Puts the draft to the Ontology methodologist |
| *Proposed.* The method is asked for and none has been set | `tech.not-found.ontology-method-not-found` | No draft is given in its place | Waits for, or asks for, the method; the team's own modeling is unaffected |
| The method is asked to model a team's domain, approve or change a team's domain map or context map, or be required of a team | `tech.declined.outside-domain-modeling-method` | Nothing of it is done (guarantees 3 and 4) | The team models and agrees its own maps; a requirement comes only from Standards |
| *Proposed.* A revision that the methodologist has not set is to be sent to Domain agent methods as "method revised" | `tech.not-ready.ontology-method-not-set` | No message is sent; the method set before stands (guarantees 2 and 7) | Puts the draft to the Ontology methodologist |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantees 3 and 4.
- Context-map design rules ("never routine approval gates"; no catalog entry): guarantee 3.

## Related capabilities

Edges to other capabilities of `pt:journey/existing-product-ontology-build` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/domain-modeling-and-context-mapping-method` | parallel_with | `pt:capability/strategic-domain-modeling` | Both at stage 7, "Drawing of the domain map", with no order given. Not `requires`: the Product Team's contract leaves the methods open as a condition (`pt:catalog/contract/strategic-domain-modeling`, input "Ontology methods and coaching") |
| `tech:capability/domain-modeling-and-context-mapping-method` | parallel_with | `pt:capability/model-decision-record` | Both at stage 7, with no order given |
| `pt:capability/bounded-context-mapping` | parallel_with | `tech:capability/domain-modeling-and-context-mapping-method` | Both at stage 8, "Drawing of the context map": the method and the capability run together (Technical Team `decisions-steward-survey.md`, Knowledge Engineering 12; written in the graph's direction) |
| `tech:capability/domain-modeling-and-context-mapping-method` | precedes | `tech:capability/gherkin-acceptance-criteria-method` | Technical context map, row "specification practice": "Specifications follow from the domain model"; stage 7, then stage 12 |

## Links

- Capability entry: [`../capabilities/domain-modeling-and-context-mapping-method.md`](../capabilities/domain-modeling-and-context-mapping-method.md)
- Specification: [`../specifications/domain-modeling-and-context-mapping-method.feature`](../specifications/domain-modeling-and-context-mapping-method.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, Knowledge Engineering (Ontology engineering methods); Decisions from review, "Is there a method for building an ontology from a product that already exists" (that work is *Reverse engineer existing product*, not this capability).
- Cross-domain contracts it relies on: [`ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching`](ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching.md) (draft). None is written for the row "knowledge-engineering method" to Domain agent methods; it would carry the agreed "method revised" message (Knowledge Engineering 11).

## Open questions

1. How Product Teams learn that the method was revised or retired: settled 10 December 2026 (open-register-2 `confirm-apply/ROUND-3-OUTCOME.md` Q-126, confirmed by The Board): from the method event on the existing row, binding no team (guarantee 9). `tech.undecided.ontology-method-change-notice-not-defined` is no longer cited and retires with no replacement (entry, open question 1).
2. Settled 7 December 2026 (Knowledge Engineering 11): "method revised" on the row "knowledge-engineering method" (precondition 3; guarantee 7).
3. Settled 7 December 2026 (Knowledge Engineering 12): stage 8 uses the method (guarantee 8).
4. Guarantee 2 rests on the candidate mode and a @proposed scenario; guarantees 1 and 3 to 5 rest on the accepted entry, specification and policy. Whether any part of the method binds a team is read from the policy, not from guide 2's tag (entry, open question 4).

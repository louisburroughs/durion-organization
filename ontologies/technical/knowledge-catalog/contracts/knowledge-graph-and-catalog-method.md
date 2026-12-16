---
id: tech:catalog/contract/knowledge-graph-and-catalog-method
status: accepted
steward: tech:role/ontology-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/knowledge-graph-and-catalog-method
graph_nodes: [tech:capability/knowledge-graph-and-catalog-method]
sources:
  - tech:catalog/capability/knowledge-graph-and-catalog-method
  - tech:catalog/specification/knowledge-graph-and-catalog-method
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/capability/ontology-consistency-checking
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - guidelines/product-ontology/README.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 10)
---

# Knowledge graph and catalog method: capability contract

Promises Product Teams an approved method for moving agreed meaning from a domain model into the knowledge graph and the authoritative catalog, offered for them to adopt by choice; and promises that the method itself moves, approves or requires nothing in a team's ontology. "Method revision" is a *Proposed* name.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A method gap or a case for revision | What the current method does not cover, and where that was found | Ontology methodologist (`tech:role/ontology-methodologist`); from practice assessment, a team's stated need or innovation intake (`tech:journey/ontology-method-development`, stage 1) | no | for a revision |
| A drafted method revision | The proposed change to the method, with what it changes and why | An AI agent, drafting for the Ontology methodologist | no | for a revision |
| The Ontology methodologist's approval or decline | Whether the revision stands | Ontology methodologist | no | for a revision |
| *Proposed.* The quality criteria | What the method requires a sound graph and catalog to satisfy | Ontology methodologist, with the Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`). Open: none written (entry, open question 2) | no | Open |
| *Proposed.* The product graph's node and edge types | Which types agreed meaning becomes in a product graph | Open: not agreed (entry, open question 1) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved method | How agreed meaning moves from a domain model into the graph and the catalog, with its version | Product Teams: Domain modeling & context mapping (cross-domain contract for "ontology methods, coaching"); Domain modeler (`pt:role/domain-modeler`) and Catalog steward (`pt:role/catalog-steward`) | no |
| *Proposed.* The quality criteria in the approved method | What the checks are to test | Ontology quality & validation tooling, same domain (row "quality criteria"). Open (open question 2) | no |
| A revision for the guidelines | An approved revision that should become a rule | Product-ontology guideline drafting, same subdomain (`tech:journey/ontology-method-development`, "Leads to") | no |

## Preconditions

1. For a revision to stand: the Ontology methodologist has approved it (scenario "An approved method version is offered to Product Teams"; graph mode reason).
2. For a revision to be drafted: a method gap or case for revision is named (`tech:journey/ontology-method-development`, trigger and stage 1).
3. *Proposed.* For the method to say what types agreed meaning becomes in a product graph: the node and edge types are agreed. Open (entry, open question 1).
4. *Proposed.* For the quality criteria to be handed to the tooling: they are written and approved as part of a method version. Open (entry, open question 2).

## Guarantees

1. Only an approved method version is offered to Product Teams; *Proposed:* a drafted revision is never shown as the method (scenarios "An approved method version ..." and "A drafted revision is not offered until it is approved").
2. The method moves no meaning itself: only meaning a team's steward has approved moves into that team's catalog and graph, and the Technical Team approves, writes or changes nothing in a team's ontology (scenario "The method moves no meaning into a team's catalog"; guidelines rules 2 and 5; guide 3; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`, points 1 and 2).
3. Following the method is required of no team; a revision binds teams only once Standards has approved it as a guideline (scenarios "An approved method version ...", last Then, and "A revision that should become a rule goes to the guidelines"; Technical domain map, purpose and Decisions from review).
4. *Proposed.* Every approved version says what it changes and is kept as a version, so a team knows which it follows (entry, "Ends when", *Proposed*; guidelines rule 11, Proposed).
5. The Ontology methodologist writes the ambiguity criteria, in Ambiguity criteria writing (`tech:capability/ambiguity-criteria-writing`; `FINAL-SET.md` tech-040), before a domain agent method version is trialled; no criterion is handed to Domain agent methods on an assumption (scenario "The ambiguity criteria are written before a domain agent method is trialled"; decided 7 December 2026, AI & Agent Engineering 10).

Not promised, because nothing recorded supports it: any time to approve a revision; that a team is told of a new version (no capability covers notice); the quality criteria or the product graph types.

## Error behaviour

Codes marked (existing) are in the Technical Team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The method is asked for and no version has been approved | `tech.not-ready.graph-and-catalog-method-not-approved` | Nothing is offered as the method (guarantee 1) | Waits for, or asks the Ontology methodologist for, an approved version |
| *Proposed.* A revision to approve, decline or read is not found | `tech.not-found.graph-and-catalog-method-revision-not-found` | Nothing changes | Names the revision |
| *Proposed.* The Ontology methodologist declines a revision | `tech.declined.graph-and-catalog-method-revision-not-accepted` | The revision does not stand; the last approved version stays the method | Redrafts or drops the revision |
| The method is asked to move, approve or change meaning in a team's catalog or graph, or to require a team to follow it | `tech.declined.outside-knowledge-graph-and-catalog-method` | Nothing in the team's ontology is changed, approved or required (guarantees 2 and 3) | The team decides in its own catalog stewardship; a rule for every team goes through the guidelines |
| *Proposed.* The method is to say which types meaning becomes in a product graph | `tech.undecided.product-graph-schema-not-agreed` (existing) | No type is stated on an assumption | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The quality criteria are asked for and none are written | `tech.undecided.consistency-criteria-not-defined` (existing) | No criterion is handed to the tooling on an assumption | Stops and raises the open question (entry, open question 2) |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies` (points 1 to 3): guarantees 2 and 3, and `tech.declined.outside-knowledge-graph-and-catalog-method`.
- Guidelines rules 2 and 5 and guide 3 (Established; no catalog entry): guarantees 1 and 2.
- Technical domain map, "Only standards approved by the Management Team's Standards subdomain are binding" (no catalog entry): guarantee 3.

## Related capabilities

Edges to other capabilities of `pt:journey/existing-product-ontology-build` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/knowledge-graph-and-catalog-method` | parallel_with | `tech:capability/ontology-method-coaching` | Both used at stage 3, "Coaching in the ontology methods", with no order given |
| `tech:capability/knowledge-graph-and-catalog-method` | precedes | `pt:capability/knowledge-graph-authoring` | Journey order (stage 3, then stage 17). Not `requires`: no Product Team precondition is recorded as resting on the method |

## Links

- Capability entry: [`../capabilities/knowledge-graph-and-catalog-method.md`](../capabilities/knowledge-graph-and-catalog-method.md)
- Specification: [`../specifications/knowledge-graph-and-catalog-method.feature`](../specifications/knowledge-graph-and-catalog-method.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, Knowledge Engineering; Decisions from review "Who approves technical standards?"
- Cross-domain contracts it relies on: [`ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching`](ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching.md) (draft, written in this run).

## Open questions

1. Product graph node and edge types (entry, open question 1): precondition 3.
2. Quality criteria (entry, open question 2): precondition 4.
3. Which Product Team subdomain receives the method: the context maps name Domain modeling & context mapping; the graph names Catalog stewardship & change control (entry, open question 3).
4. How a team learns of a new approved version: no capability or row covers notice.
5. Guarantee 4 rests on a *Proposed* boundary and a Proposed guideline rule.
6. *Settled:* the ambiguity criteria are written in Ambiguity criteria writing (`tech:capability/ambiguity-criteria-writing`; `FINAL-SET.md` tech-040); what they cover is that capability's open question 1.

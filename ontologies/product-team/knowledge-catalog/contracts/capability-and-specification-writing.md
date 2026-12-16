---
id: pt:catalog/contract/capability-and-specification-writing
status: accepted
steward: pt:role/contract-and-tool-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/capability-and-specification-writing
graph_nodes: [pt:capability/capability-and-specification-writing]
sources:
  - pt:catalog/capability/capability-and-specification-writing
  - pt:catalog/specification/capability-and-specification-writing
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/08-how-to-build.md
---

# Capability and specification writing: capability contract

Promises the team, and Catalog stewardship & change control, that the product's stories are organized into capabilities placed in the domain model, that each capability has a traceability record, that each specification's acceptance criteria are approved by a person before it goes forward, and that a specification is neither approved meaning nor a rule until the catalog approves it. It sits in **Contracts & MCP tool catalog** (Product Team, Product Ontology). Written for `pt:journey/existing-product-ontology-build`, stage 12. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The product's user stories | The existing stories, and for an existing product the inventory's record of their authority and currency | Product engineer (graph contributing role), from Product engineering on the two-way row Catalog stewardship & change control and Product engineering ("stories back as evidence"; third open register, pt3-043.12, 10 December 2026), reaching this subdomain inside the Product Ontology domain | no | always |
| *Proposed.* Candidate capabilities | Capabilities proposed per subdomain where stories are thin (guide 8, step 15, *Proposed*) | Domain modeling & context mapping | no | when stories are thin |
| The placement | The subdomain each capability belongs to | Domain modeler (graph contributing role) | no | always |
| Actors, roles and journeys | The actors, roles and journeys the traceability record links | Actor, role and journey modeling (journey stage 11) | no | always |
| The approval or decline of acceptance criteria | That the Contract and tool curator approves a specification's acceptance criteria, or declines them | Contract and tool curator | no | always, before a specification goes forward |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The capability's traceability record | Actors, goal, preconditions, exceptions, and links to the specification, contract, journeys, owning domain and rules | Contracts & MCP tool catalog; Catalog stewardship & change control for approval as meaning | no |
| The specification | Acceptance criteria in Gherkin, each scenario a business outcome, with the rules each depends on named | Catalog stewardship & change control (Catalog steward, "preparation of specifications for approval") | no |
| Rules and terms found | The rules scenarios depend on and the new terms they use | Rule classification and state modeling; *Proposed:* Glossary drafting (terms) | no |
| Specifications for tests | The approved specification (Gherkin), from which stories are built and tests written | Product engineering, on the two-way row Catalog stewardship & change control and Product engineering (pt3-043.12), once approved as meaning | no |

## Preconditions

1. The product's user stories, *Proposed:* or candidate capabilities, are available (scenario "Stories are organized into capabilities placed in the domain model").
2. Before a traceability record is written: the Domain modeler has placed the capability in a subdomain (scenarios "Stories are organized into capabilities placed in the domain model" and "Each capability has a traceability record"; graph contributing role).
3. Before a specification goes forward: the Contract and tool curator has approved its acceptance criteria (scenarios "A specification stands only once its acceptance criteria are approved" and "A specification whose acceptance criteria are not approved does not go forward"; graph mode reason).

## Guarantees

1. Each capability is something the business can do, not a screen or an endpoint, and is placed in a subdomain (scenario "Stories are organized into capabilities placed in the domain model").
2. Each capability has one traceability record naming its actors, goal, preconditions and exceptions and linking its specification, contract, journeys, owning domain and rules (scenario "Each capability has a traceability record").
3. Each scenario names a business outcome, and a specification goes forward only once its acceptance criteria are approved (scenarios "A specification stands only once its acceptance criteria are approved" and "A specification whose acceptance criteria are not approved does not go forward").
4. A specification is not part of the approved catalog until Catalog stewardship & change control approves it as meaning (scenario "A specification stands only once its acceptance criteria are approved"; `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`).
5. Writing makes no rule: each rule a scenario depends on is named and passed to rule classification (scenario "Writing a specification makes no rule"; guidelines rule 6, *Established*).
6. *Proposed.* Nothing stands before the Contract and tool curator approves it (graph mode; candidate).

## Error behaviour

Every code is defined in the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A capability's record or specification is looked for and none exists | `pt.not-found.capability-record-not-found` | Nothing is changed | Check which capability is meant, or have it written |
| A traceability record is to be written and the capability is not placed in a subdomain | `pt.not-ready.capability-not-placed-in-subdomain` | No record is written (precondition 2) | Take it to the Domain modeler |
| A specification is to go forward and its acceptance criteria are not approved | `pt.not-ready.acceptance-criteria-not-approved` | It stays a draft (guarantee 3) | Take it to the Contract and tool curator |
| The Contract and tool curator declines a specification's acceptance criteria | `pt.declined.acceptance-criteria-not-accepted` | It stays a draft and does not go forward | Change the scenarios and propose them again |
| A specification is to be used as approved meaning and the catalog has not approved it | `pt.not-ready.specification-meaning-not-approved` | It is not treated as approved (guarantee 4) | Take it to Catalog stewardship & change control |
| Writing a specification is asked to make or approve a rule | `pt.not-permitted.specification-writing-makes-no-rule` | No rule is made (guarantee 5) | Pass the rule to rule classification |

## Rules enforced

- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: guarantee 4 and the error `pt.not-ready.specification-meaning-not-approved`.
- `pt:catalog/policy/catalog-updated-before-behavior-changes`: it governs this capability in the graph and the specification; which term it enforces is open.

## Related capabilities

Edges within `pt:journey/existing-product-ontology-build` only, as in the Product Team graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/actor-role-and-journey-modeling` | precedes | `pt:capability/capability-and-specification-writing` | Stage 11 before stage 12; the missing capabilities the journeys find are passed on (`pt:catalog/contract/actor-role-and-journey-modeling`, guarantee 4). Order only, as in the graph: no precondition of this contract rests on the journeys (preconditions 1 to 3); earlier shown as `requires` |
| `pt:capability/capability-and-specification-writing` | parallel_with | `tech:capability/story-to-capability-decomposition-method` | Both at stage 12 with no order given |
| `pt:capability/capability-and-specification-writing` | parallel_with | `tech:capability/gherkin-acceptance-criteria-method` | Both at stage 12 with no order given |
| `pt:capability/capability-and-specification-writing` | parallel_with | `tech:capability/reverse-engineer-existing-product` | Both at stage 12 with no order given |
| `pt:capability/capability-and-specification-writing` | precedes | `pt:capability/rule-classification-and-state-modeling` | Stage 12 before stage 13; guide 8, step 15, item 4: rules a scenario depends on go to step 16 |

## Links

- Capability entry: [`../capabilities/capability-and-specification-writing.md`](../capabilities/capability-and-specification-writing.md)
- Specification: [`../specifications/capability-and-specification-writing.feature`](../specifications/capability-and-specification-writing.feature)
- Rules: [`../policies/evidence-becomes-knowledge-only-through-the-catalog.md`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md); [`../policies/catalog-updated-before-behavior-changes.md`](../policies/catalog-updated-before-behavior-changes.md)
- Decisions: third open register, pt3-043.12; fourth open register, pt4-035; R-44. Pt3-043.12 (10 December 2026): a two-way row Catalog stewardship & change control and Product engineering carries approved capability specifications (Gherkin) for building stories, and stories back as evidence of behaviour (Product Ontology 17 treats stories as evidence); the row is drawn and `pt.undecided.stories-and-specifications-link` retires. Its cross-domain contract is written as a draft (pt4-035); no event is named for the row.
- Cross-domain contracts it relies on: [`catalog-stewardship-change-control-to-product-engineering-specifications-for-stories.md`](catalog-stewardship-change-control-to-product-engineering-specifications-for-stories.md) (draft, fourth open register, pt4-035) for the specifications and the stories back. [`contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog.md`](contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog.md) carries approved contracts and the MCP catalog, not specifications or stories.

## Open questions

1. The Technical Team's "specification & contract templates" row lands in a different subdomain (entry, open question 2).
2. Who approves meaning (entry, open question 3).
3. Whether the curator's approval and the Catalog steward's preparation are one check or two (entry, open question 4).
4. What a specification records for an existing story whose behaviour is undecided (entry, open question 5).

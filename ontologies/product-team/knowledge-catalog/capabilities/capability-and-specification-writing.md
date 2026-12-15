---
id: pt:catalog/capability/capability-and-specification-writing
status: accepted
steward: pt:role/contract-and-tool-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/capability-and-specification-writing]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/context-map.md
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - guidelines/product-ontology/08-how-to-build.md
  - guidelines/product-ontology/README.md
  - mgmt:rag/organizational-operating-model
---

# Capability and specification writing

The team can organize the product's user stories into capabilities, write each capability's traceability record, and write its specification with acceptance criteria in Gherkin (graph description, meaning unchanged).

## Where it sits

Contracts & MCP tool catalog subdomain, Product Ontology domain, Product Team (Product Team domain map). (A subdomain says where the responsibility lives; it does not act.) The graph relates it to the Technical Team's Specification & contract methods ("Source of the story-to-capability and Gherkin methods and templates"), to Catalog stewardship & change control ("Approval of capabilities and specifications as meaning") and to Product engineering ("Source of existing stories; tests built from the acceptance criteria").

## Roles

- Accountable: Contract and tool curator (`pt:role/contract-and-tool-curator`).
- Contributing: Domain modeler (`pt:role/domain-modeler`), "placement of each capability in its subdomain"; Product engineer (`pt:role/product-engineer`), "source stories and the tests that run the acceptance criteria"; Catalog steward (`pt:role/catalog-steward`), "preparation of specifications for approval".
- In `pt:journey/existing-product-ontology-build`, stage 12, the Specification practice coach (Technical Team) is also named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: "AI groups stories and writes traceability records and Gherkin specifications well; a role holder approves each specification's acceptance criteria."

## Starts when

- `pt:journey/existing-product-ontology-build`, stage 12 ("Organization of capabilities and writing of specifications"), after actors, roles and journeys are described (stage 11).
- `pt:journey/initial-ontology-establishment`, stage 11 (same stage name), for a new product.

## Ends when

Each of the product's capabilities has a traceability record and a specification whose acceptance criteria the Contract and tool curator has approved, ready for Catalog stewardship & change control to approve as meaning. The operating model, step 3 ("Structured specifications"): "Organize user stories into capabilities with actors, goals, preconditions, exceptions and Gherkin acceptance criteria." How-to guide 8, step 15, gives the traceability record's content: "actors, goal, preconditions, exceptions, and links to its specification, contract, journeys, owning domain and rules".

## Exceptions

Settled by a catalog rule, the graph or the guidelines:

- A specification with approved acceptance criteria is still not approved meaning: it becomes so only when Catalog stewardship & change control approves it (graph relation "Approval of capabilities and specifications as meaning"; Product Team glossary, "Approved catalog"; guidelines rule 5, *Established*).
- The writing makes no rule. A rule a scenario depends on is named and goes to rule classification; a new term goes to the glossary (guide 8, step 15, item 4; guidelines rule 6, *Established*).
- A capability is something the business can do, not a screen or an endpoint, and a scenario names the business outcome, not the click path (guide 8, step 15, items 1 and 3; a method, not a ratified rule).

Not settled (open questions):

- How the product's existing stories reach this subdomain, and how specifications reach Product engineering for its tests: no context-map row carried either. *Decided* 10 December 2026 (third open register, pt3-043.12): a two-way row Catalog stewardship & change control and Product engineering carries both.
- Who approves meaning: the Catalog steward alone or the team by consensus (gap in `pt:journey/meaning-approval`, stage 4).

## Rules it depends on

- [Evidence becomes approved knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft): a story or an old document is not approved meaning because a specification was written from it.
- [The catalog is updated before the product's behaviour changes](../policies/catalog-updated-before-behavior-changes.md) (Product Team, draft): tests built from acceptance criteria follow the catalog.
- Guidelines rules 4, 5 and 6 (*Established*).

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/existing-product-ontology-build` | 12, Organization of capabilities and writing of specifications (with Story-to-capability decomposition method, Gherkin acceptance criteria method and Reverse engineer existing product, Technical Team) |
| `pt:journey/initial-ontology-establishment` | 11, same stage; read for its general behaviour only |

## Specification

[`../specifications/capability-and-specification-writing.feature`](../specifications/capability-and-specification-writing.feature)

## Contract

[`../contracts/capability-and-specification-writing.md`](../contracts/capability-and-specification-writing.md) (draft)

## Open questions

1. No context-map row carries the product's existing stories from Product engineering to Contracts & MCP tool catalog, or specifications from Contracts & MCP tool catalog to Product engineering for its tests; the row "contracts, MCP catalog" carries approved contracts and the MCP catalog only (`pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog`). *Decided* (third open register, pt3-043.12, 10 December 2026): a new two-way row "Catalog stewardship & change control | Product engineering | Approved capability specifications (Gherkin) for building stories; stories back as evidence of behaviour". `pt.undecided.stories-and-specifications-link` retires once the row is drawn.
2. The Technical Team's row "specification & contract templates" lands in Catalog stewardship & change control, while the graph relates this capability, in Contracts & MCP tool catalog, to Specification & contract methods for its methods and templates.
3. Who approves meaning (gap in `pt:journey/meaning-approval`, stage 4). This capability prepares; its own approval is of the acceptance criteria only.
4. Whether the curator's approval of acceptance criteria and the Catalog steward's preparation for approval are one check or two; the graph names both and no source orders them.
5. What a specification does where an existing story describes behaviour that no one has decided is right: the operating model says to resolve inconsistent rules in the catalog first, but no rule says what the specification records meanwhile.
6. Where Gherkin files sit: guide 8, step 15, places them under `specifications/<slug>/` with a specification concept; this repository writes one `.feature` per capability. The convention for products is not decided.

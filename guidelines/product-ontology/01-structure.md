# 1. Structure

## The four components (Established)

A product ontology is broader than a formal semantic ontology. The semantic model defines meaning; reference evidence, specifications, tools and implementation support its use.

| Component | Contents | Role |
| --- | --- | --- |
| **RAG** (retrieval-augmented generation) | Industry processes, user guides, manuals, certification materials, best practices, standards and regulations; attributed practitioner research | Retrieves **evidence**. It does not by itself establish approved product policy. |
| **Knowledge graph** | Typed relationships among concepts, entities, actors, capabilities, rules, states, specifications and sources | Supports semantic navigation, dependency analysis, change-impact analysis and reasoning |
| **Knowledge catalog** | Authoritative business-domain knowledge in Markdown / Open Knowledge Format (OKF), with structured metadata: definitions, invariants, policies, state models, relationships, decisions, Gherkin specifications | The **accepted product interpretation**. Linked architectural and coding standards govern implementation separately. |
| **Tools (MCP)** | Model Context Protocol capabilities derived from OpenAPI documentation and permission mappings | Gives authorized agents current descriptions of executable operations |

*Proposed:* **A product that generates its code adds a data layer, a UI layer and a binding.** The data layer (entities, aggregates, value types and events, with attributes as rows) and the UI layer (personas, user goals, UI journeys, views and UI actions) are catalog and graph records. The UI layer links to the business journeys and capabilities and never redefines them; tool designs point to the data layer and hold no field names. Contracts come first: the API description, permissions and MCP tools are generated from the published ontology. Only a binding, an ADR or a build-or-buy record names a technology. [Guide 8](08-how-to-build.md) (steps 13, 16a, 18 and 22) shows where each goes. *Source: The Board, 17 December 2026 (Technical domain map, Decisions from review, "How do the backend and frontend ontology specifications enter the ontology?", points 4, 6 and 7).*

*Proposed:* **One name, one concept.** When a word covers several things (a "place" that is sometimes an address and sometimes a shelf), give each kind its own name, definition and record in the glossary and the graph. Never reuse a name for a second concept, and never merge records that mean different things. *Source: EP-DOM-02, Technical catalog policy [engineering-principles-domain-modelling](../../ontologies/technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), approved as a standard by The Board on 15 December 2026.*

*Proposed:* **Values that change over time are dated and sourced.** Store a price, a cost or a standard time as dated entries, each with the date it takes effect, its source and the source's revision, and keep the entries it replaces. Use one stated rule for where a date window starts and ends, and record only the scope the source actually gives. *Source: EP-DOM-07, same policy.*

## One foundation, multiple uses (Established)

The same ontology serves every part of the Product Team:

- **Development** interprets business rules and generates or validates changes.
- **DevOps** uses it for deployment, monitoring, troubleshooting and maintenance.
- **Sales and marketing** develop accurate positioning and materials.
- **Support** interprets customer questions and guides resolution.

Write the ontology for all four audiences, not only for developers.

## Repository layout (Proposed)

A product ontology should use the same layers as the team ontologies in this repository, so people and agents find things in the same place:

```
<product>-ontology/
  README.md                 product scope, team, steward(s), prefix
  domain-models/
    domain-map.md           core, supporting and generic domains; subdomains
    context-map.md          bounded contexts, relationships, contracts
    capability-map.md       candidate capabilities per subdomain (generated from the graph, guide 9)
    role-map.md             roles per domain (generated from the graph, guide 9)
    diagrams/               Graphviz sources and rendered SVGs
  rag/
    manifest.yaml           every source, with provenance and licence
    sources/                documents and attributed research findings
  knowledge-graph/          graph.yaml in the shared lightweight format
  knowledge-catalog/
    glossary.md             the ubiquitous language
    policies/  invariants/  state-models/
    specifications/         Gherkin .feature files, by capability
    decisions/              DDRs (business decisions)
  contracts/                capability and cross-domain contracts
  tools/                    OpenAPI.yaml, permissions.yaml, generated MCP catalog
  agents/                   one domain agent per domain (generated), topic registry, research sources (guide 7)
adr/                        architecture decisions, linked from the catalog
```

The knowledge graph should use the format in [`ontologies/_schemas/`](../../ontologies/_schemas/README.md), extended with the node types a product needs (for example `State`, `Specification`, `Contract`). Propose new types to the Technical Team so that formats stay shared across products.

## Identifiers (Proposed)

- Give each product a short prefix (for example `sg` for SilverGraph, the example product of [guide 8](08-how-to-build.md)) and use `<prefix>:<kind>/<slug>` ids, as in this repository.
- Ids are **stable**. Rename labels, never ids, so links from specifications, contracts, tests and tool metadata don't break.
- Roles use the kind `role` (`<prefix>:role/<slug>`) and are `Actor` nodes in the graph ([guide 9](09-capabilities-and-roles.md)).
- Every catalog entry, graph node, specification and contract carries an id, so any one of them can be traced to the others.
- *Proposed:* the RDF export turns each id into an IRI (a web-style address) by one published rule: base IRI plus id. The base IRI may stay a placeholder while only the build reads the export. **Before anything outside the build reads it** (a product's runtime, another team, a customer), fix the base IRI and publish it. From then on an IRI is never reused or changed; a retired concept keeps its IRI with `status: retired`. *Source: The Board's decision of 14 December 2026 on the runtime orchestration proposal (Technical domain map, Decisions from review), carrying this repository's decision of 11 December 2026 to products; this repository's own base IRI stays a placeholder.*
- *Proposed (The Board, 17 December 2026):* a concept that is still served but being replaced has the house status `deprecated`; one that is no longer served is `retired` ([guide 8](08-how-to-build.md#status-how-the-house-words-map-to-okf)). Both keep their ids and IRIs.
- *Proposed:* an identifier never contains personal data (no names, emails or account ids).
- *Proposed:* **outside codes are aliases, not identifiers.** The domain that owns a record assigns its id. A partner's code or a human-friendly reference is stored as a named alias, translated to the owner's id at the boundary, and never used as a key. *Source: EP-DOM-04, Technical catalog policy [engineering-principles-domain-modelling](../../ontologies/technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), approved as a standard by The Board on 15 December 2026.*

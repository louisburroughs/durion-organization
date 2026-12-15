# 2. Building lifecycle

A domain-first, iterative knowledge-engineering lifecycle. *(Established)*

**The steps describe a discovery sequence, not a waterfall.** The glossary, graph, specifications, research and rules evolve together as the product matures.

| Step | What to do | Output |
| --- | --- | --- |
| **1. Strategic domain modeling** | Define the business scope. Distinguish **core** differentiators from **supporting** and **generic** domains. In SilverGraph, the example product of [guide 8](08-how-to-build.md), the core domains are those that support Durion's mission as a software development shop and SaaS provider: Product Development, Product Ontology, Product Evolution, Go-to-Market, Customer Experience, the Technical Team's engineering domains and Data Management & Security. Human Resources, Finance & Investor Relations, Legal and Procurement are generic, candidates for shared or replaceable implementations (Management domain map, Decisions from review, 14 December 2026). Strategic importance does not set how rigorously knowledge is captured. | `domain-models/domain-map.md` |
| **2. Domain decomposition and context mapping** | Define subdomains, bounded contexts, ownership and permitted dependencies, using DDD relationships: shared kernel, partnership, customer–supplier, conformist, open host service, published language and anti-corruption layer. APIs and events implement these relationships; they do not define their semantics. | `domain-models/context-map.md` |
| **3. Structured specifications** | Organize user stories into capabilities with actors, goals, preconditions, exceptions and Gherkin acceptance criteria. Define capability-level backend contracts and cross-domain contracts. Build the ubiquitous-language glossary continuously. | `knowledge-catalog/specifications/`, `contracts/`, `glossary.md` |
| **4. Knowledge acquisition** | Use gaps in the specifications to find industry manuals, certification guides, standards, regulations and operational examples. Index them in RAG with provenance. Use AI interviews and observation to draw out practitioners' tacit knowledge ([guide 4](04-practitioner-research.md)). Keep evidence separate from approved decisions. | `rag/` |
| **5. Knowledge graph** | Capture how capabilities **require, enable, precede or trigger** one another, including parallel and loosely coupled activities. Extend the graph to actors, concepts, rules, states and sources, so agents can navigate dependencies and assess change impact. | `knowledge-graph/` |
| **6. Agent-assisted domain engineering** | Give domain agents scoped knowledge, RAG and specifications. Let them research alternatives, find ambiguities and propose application rules and permitted configuration choices. Only domain agents may invent, only for the question asked, and they label it as a proposal ([guide 7](07-domain-agents.md)). Human stewards resolve meaning and validate substantive decisions. | Proposals for steward review |
| **7. Authoritative catalog** | Record accepted definitions, invariants, policies, relationships and decisions in structured Markdown / OKF. Link to sources, specifications and tests. Keep architectural decisions in ADRs. | `knowledge-catalog/` |
| **8. Implementation and refinement** | Use approved knowledge and backend contracts to guide coding and validation. Keep API annotations and permission mappings current to regenerate the MCP tool catalog. Resolve inconsistent business rules in the catalog first, then revise affected specifications, contracts, code and tests. Feed discoveries back into the ontology. | Code, tests, `tools/` |

## Context-mapping guidance (Proposed)

The team ontologies in this repository are worked examples of step 2. See the [Management](../../ontologies/management/domain-models/context-map.md), [Business Support](../../ontologies/business-support/domain-models/context-map.md), [Technical](../../ontologies/technical/domain-models/context-map.md) and [Product Team](../../ontologies/product-team/domain-models/context-map.md) context maps. The Product Team map is the generic model every product starts from: its seven domains, and its interfaces to the Management, Business Support and Technical Teams. The same rules of thumb apply to products:

- Subdomains inside one domain may share a model (shared kernel, partnership). Between domains, only agreed messages cross.
- Put an anti-corruption layer at every external boundary, and wherever one model must not leak into another.
- Prefer a published language or open host service when many consumers need the same thing.
- Use conformist only for constraints that genuinely can't be negotiated, such as regulations or approved standards.
- Keep each context-map table and its diagram in step, change both together, and keep the counts in the text correct. A link between two teams or products appears in **both** maps.
- Edit the Graphviz source, regenerate the image, and look at a rendering before accepting it: overlapping labels and tangled layouts are common.
- When a decision is recorded, add the links it implies in the same change ([guide 3](03-knowledge-authority.md#decisions-while-modelling-proposed)).

*Proposed:* **One owner per fact, placed by meaning.** Give every business fact, relationship and measure one owning domain, which alone creates and changes it; other domains hold only a reference or a read-only copy. Place it with the domain whose rules change it and whose questions it answers, not the one whose screen or story first mentions it. *Source: EP-DOM-01, Technical catalog policy [engineering-principles-domain-modelling](../../ontologies/technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), approved as a standard by The Board on 15 December 2026.*

*Proposed:* **A partner's words stay at the edge.** Translate a partner's terms and codes into the product's own in one place, the anti-corruption layer. Outside codes map onto the product's identifiers, never the reverse ([guide 1](01-structure.md#identifiers-proposed)). *Source: EP-DOM-04, same policy.*

## Reuse across products (Established)

Reuse knowledge across products where the underlying domain and its meaning are compatible. The team that built a shared semantic model governs it, and the Technical Team keeps a registry of shared models.

---
id: tech:domain-model/review/tool-implementation-spec-round-1-tech-architecture-standards
status: draft
owner: Technical Team (Architecture & Standards)
version: 0.1.0
---

# Round 1: Architecture & Standards on the backend and frontend ontology specifications

Everything below is a **Proposal** unless it quotes a file or a cited source. Every new guideline line is tagged *Proposed*. The two specifications are evidence only (`tech:rag/backend-business-ontology-specification`, `tech:rag/frontend-ontology-specification`).

## My answer as a whole

**Position.** The Go and Angular bindings should enter the guidelines as a **reference architecture**: a published, versioned pattern that SilverGraph and Positivity's rewrite adopt by their own ADRs, not a standard that binds every product. The design-system part of the frontend specification (tokens, archetypes, component contracts, accessibility) becomes a **design-system layer** that sits under the UI layer and is already mostly governed by the approved EP-UX principles. The graph store is chosen per product by ADR with a build-or-buy record. For the reference, the Technical Team recommends Oxigraph, with Neo4j only where a recorded need justifies it.

**Interest it protects.** Product Teams choose their own architecture within approved standards (`.claude/agents/pt-product-development.md`, "Product engineering"; the Technical Team "demonstrates rather than polices", `CLAUDE.md`). Approved standards stay technology-neutral, so they outlive any one stack (the EP sets were "kept as general lessons without naming any technology", `engineering-principles-architecture.md`, "Where it comes from").

**Hard constraints.**
1. Only standards that Management's Standards subdomain approves bind teams (Technical domain map, Technical standards subdomain). A binding stays a reference until Standards approves it.
2. The engineering principles are approved standards (The Board, 15 December 2026). EP-ARC-03, -05, -06, -15 and -17, EP-OPS-06 and EP-UX-01 to -15 bind the bindings; where the specifications fall short of them, the principle wins.
3. Business Support's security, privacy and retention policies bind as they are (general clause of every EP set).
4. This repository's graph tool is Oxigraph (The Board, 12 December 2026). The graph store for product runtimes is recorded in an ADR (The Board, 17 December 2026, point 9; guide 5 item 12).
5. `durion` is evidence only, and examples are SilverGraph's (The Board, 13 and 14 December 2026; 17 December 2026, point 10).
6. Every licence and every dependency gets a build-or-buy record (guide 8 step 22 item 7). Legal reviews the licence. Nothing is sourced on the specification's say-so.

**What would change my mind.**
- If Standards wants one stack for every product, I would propose the bindings as a standard, with an exception route. Evidence that would justify this: the generators cannot be kept portable, or SilverGraph and Positivity show that a second stack doubles the Technical Team's tooling cost.
- If the Positivity pilot records a retrieval need that Oxigraph cannot meet (for example vector search or graph algorithms), I would recommend a second store for retrieval only.

## 1. Gaps

| # | Verdict | Correction or addition |
| --- | --- | --- |
| G9 | **Confirm, correct the "current state"** | It is not true that nothing exists. EP-UX-01 to -15 already set the outcomes for accessibility (WCAG 2.2 AA, EP-UX-01, -02, -04), contrast through checked token pairs (EP-UX-03), localisation (EP-UX-05, -06), page and command states (EP-UX-07, -09), out-of-order answers (EP-UX-08), navigation and routes (EP-UX-10), device storage (EP-UX-12), settings and devices (EP-UX-13), offline work (EP-UX-14) and notifications (EP-UX-15). What is missing is a **way to record these in a product ontology**: no record types, no owner, no checks. I split G9 into two. **G9a**, the UI layer (persona, user goal, UI journey, view, route, action, interaction state), is for Knowledge Engineering's method and each product's design. **G9b**, the design-system layer (design token, archetype, component contract, accessibility requirement), is in my domain. |
| G12 | **Confirm, narrow** | For this repository the question is settled: Oxigraph (The Board, 12 December 2026). The open question is only **the runtime graph store of a product** (SilverGraph's and the rewritten Positivity's). Guide 5 item 12 and guide 8 step 22 item 7 already require an ADR and a build-or-buy record for it. The specifications' Neo4j is `durion`'s existing set-up ("existing local graph/RAG environment", frontend spec 3.1), so it is evidence and not a requirement. |
| G13 | **Confirm** | Every example (work order detail, complete action, Go binding, Gherkin scenarios) is restated with SilverGraph content. See Proposal P5. |
| G14 | **Confirm, with a limit** | Technology names may appear in the guides (The Board, 17 December 2026, point 3). They should appear only in **bindings, reference architectures, ADRs and build-or-buy records**, never in a rule's statement or in an engineering principle, so that the rules stay true for any stack. |
| G16 (tech-architecture-standards) | **New** | **The bindings have no home.** There is no reference-architecture record type, no versioned binding model, and no entry in the register of what the Technical Team has recommended (Reusable frameworks & components). The specifications require "a separately versioned binding model" (frontend spec 10) and an ADR for pinned versions and dialects (backend spec 12). Neither is provided. |
| G17 (tech-architecture-standards) | **New** | **No build-or-buy record or licence review for the binding's libraries.** The specifications name about twenty: Chi, oapi-codegen, pgx, sqlc, Goose, River, OpenTelemetry, Testcontainers-Go, OPA, Nx, Angular Material/CDK, AG Grid, NgRx, Storybook, Vitest, Playwright and others. Licences differ. AG Grid Enterprise is commercial, River is MPL-2.0 and Neo4j Community is GPLv3 (see From research). Only AG Grid is flagged "subject to licensing" in the specification. |
| G18 (tech-architecture-standards) | **New** | **Mapping the specification's view states to the approved patterns.** The specification's states (loading, ready, submitting, validation-error, conflict, forbidden, not-found, unavailable, session-expired) do not map one-to-one to EP-UX-07's two patterns (page state; command outcome). EP-UX-09 also requires "not loaded yet", "failed", "answered empty" and "withheld from you" to be told apart, and the example's state list has no "empty" and no "withheld". Each archetype's acceptance suite must include the EP-UX-09 outcomes. |
| G19 (tech-architecture-standards) | **New** | **Calls between domains in the modular monolith.** The backend binding gives each domain a public `api/` interface, and the frontend lets features import "explicitly authorized cross-domain public interfaces". The specification does not say whether domains call each other synchronously. EP-ARC-05 allows waiting calls only to shared services, or on a narrow path recorded as an exception. The binding must default to messages through the outbox between domains. See Conflict C2. |
| G20 (tech-architecture-standards) | **New** | **Store-level tenant isolation is missing from the binding.** The backend specification evaluates tenant and location membership "in Go" (section 11). EP-ARC-15 requires the data store itself to refuse another customer's records and to show nothing when no customer is set. The binding table has no row for this (data owners: G8 and `bss-data-management-security`). |
| G21 (tech-architecture-standards) | **New** | **ADR practice for a product built from its ontology.** The specifications defer many choices to ADRs: versions, OpenAPI dialect, server-side rendering, browser session strategy, OPA, graph store, Signal Forms. Our ADR practice links an ADR to the business decision it implements (EP-ARC-17), but it does not yet link an ADR to the **ontology revision and binding version** it governs. It also does not say that Positivity's new ADRs live in the new Positivity repository while `durion`'s ADRs stay evidence. |
| G22 (tech-architecture-standards) | **New** | **A retrieval index is assumed but not specified.** The specifications give Neo4j a "RAG/retrieval" role, but no vector or text index, no embedding provider and no data-handling rule for it is named. If a product needs one, it is a runtime component with its own build-or-buy record, and Business Support's hosted-AI-provider policy applies. |

G15 (fit with sourcing) belongs to `tech-ai-agent-engineering`. From the sourcing side: the bindings apply only where a capability's realization is *build*. For *buy* and *provider hand-over*, the contracts are the acceptance test for the bought product (guide 8 step 22, "Reference: this repository"), and no Go or Angular code is generated.

## 2. Guideline wording (all *Proposed*)

**Guide 5, new section after "Language independence": "Reference bindings (Proposed)"**

> A **binding** maps a product's approved ontology and contracts to one technology stack: package and project layout, libraries, generated code and the places where hand-written code goes. A binding never changes meaning. The Technical Team publishes two reference bindings, versioned in the register of recommended components: a backend binding (Go, PostgreSQL, contract-first HTTP, a modular monolith) and a frontend binding (Angular, strict TypeScript, Nx). A Product Team adopts one, adapts it or uses its own, and records the choice in an ADR. *(Proposed)*
>
> 1. **The binding follows the approved standards.** Between domains, it uses messages, not calls (EP-ARC-05), recorded with the change (EP-ARC-06). Customers are kept apart in the data store itself (EP-ARC-15). Screens meet EP-UX-01 to -15. *(Proposed)*
> 2. **Every library in a binding has a build-or-buy record** ([guide 8](08-how-to-build.md) step 22 item 7), with the version pinned and the licence reviewed by Legal. Adding one needs an ADR. *(Proposed)*
> 3. **Generated code is never edited by hand.** Hand-written behaviour sits in named extension places, and the generator never overwrites them. *(Proposed)*
> 4. **A binding applies only where a capability is built.** For a bought product or a provider hand-over, the contracts are its acceptance test. *(Proposed)*
>
> *Source: The Board, 17 December 2026 (Technical domain map, "How do the backend and frontend ontology specifications enter the ontology?", points 1, 3 and 9); evidence: `tech:rag/backend-business-ontology-specification` section 12, `tech:rag/frontend-ontology-specification` section 10; engineering principles EP-ARC-03, -05, -06, -15, -17.*

**Guide 5 item 12, add a sentence:**

> The graph store has no default in these guidelines. The Technical Team's reference recommendation, with its comparison, is kept in the register of recommended components. *(Proposed)*

**Guide 8 step 22, item 7, extend the list:**

> "...the decision-model provider, the RDF store, the graph store, any retrieval index, any reasoner, **and each library of the product's binding**." *(Proposed)*

**Guide 8 step 22, new item 8:**

> *Proposed:* **choose a binding and record it in an ADR** ([guide 5](05-contracts-and-tools.md)). The ADR names the binding's version, the ontology revision it was generated from, and the business decision it implements (EP-ARC-17).

**Guide 8 step 13 (actors, roles and journeys), add:**

> *Proposed:* a product with screens adds a **UI layer** linked to the business layer. A **persona** refers to one or more roles and never grants a permission. A **user goal** refers to a capability. A **UI journey** refers to the business journey whose stages it serves, and never redefines it. A capability with no UI journey is marked headless. *Source: The Board, 17 December 2026, point 7; evidence: frontend spec 5.* (The record types are Knowledge Engineering's; this states the links only.)

**Guide 8 step 15 or 19, new item (design-system layer):**

> *Proposed:* a product with screens keeps its own design system as records: **design tokens** (a semantic purpose, a value per theme, checked foreground and background pairs: EP-UX-03); **archetypes** (repeatable screen patterns with required slots and an acceptance suite that covers EP-UX-07 and EP-UX-09's outcomes); and **component contracts** (inputs, outputs, keyboard behaviour, accessible name, focus policy and states: EP-UX-02). The product may adopt the Technical Team's shared design system and archetype catalog, or keep its own. *Source: EP-UX-02, -03, -07, -09, -13; evidence: frontend spec 8.*

**Guide 9, "Journeys", add one line:**

> *Proposed:* a business journey says how work flows. A UI journey says how a person moves through screens to do one stage of it. Keep them separate, and link each UI journey to its business journey ([guide 8](08-how-to-build.md) step 13).

**README rules list, new rule 27:**

> 27. **A product's stack is a binding, not a rule.** Technology choices live in a versioned binding and its ADRs, generated from the approved ontology and contracts. A binding never changes meaning, generated code is never hand-edited, and each library has a build-or-buy record. Approved standards and rules stay technology-neutral. *(Proposed)*

*Source for rule 27:* The Board, 17 December 2026, points 1, 3 and 9; the EP sets' own technology neutrality.

**Template and schema README, design-system types.** I name these for Knowledge Engineering, who owns the schema work; I make no edits.
- Node types: `DesignToken`, `Archetype`, `ComponentContract`, `AccessibilityRequirement`, `Binding`.
- Edges: `uses_token` (a component contract or archetype to a design token), `follows_archetype` (a view to an archetype), `binds` (a binding to the capability, operation or view it realizes).

Alternatively these could be expressed with the existing `relates_to` and a `props.kind`. Knowledge Engineering chooses.

## 3. Conflicts

| # | Where | Conflict | Options | Recommended |
| --- | --- | --- | --- | --- |
| C1 | EP-OPS-06 (approved standard) against The Board's contract-first decision (point 4) | EP-OPS-06 says an API description "is generated from the code, never written by hand". The Board chose OpenAPI generated from the ontology, everywhere. Guide 8 step 22 item 1 says the same as EP-OPS-06. | (A) Technical Standards proposes version 2 of the delivery set to Standards. The new wording is "generated from the approved contract source, the ontology by default, never written by hand"; the rest of EP-OPS-06 is kept. It goes in the same pull request as guide 5 rule 8. (B) Each product records an exception (EP-ARC-04) until Standards acts. (C) Leave EP-OPS-06 and read "code" loosely. | **A**. Needs agreement from `tech-delivery-practices-tooling` (owner of the subject) and approval by `mgmt-shared-operations` (Standards). |
| C2 | Backend spec 12 ("well-defined service interfaces", a domain `api/`) and frontend spec 10 (cross-domain public interfaces) against EP-ARC-05 | The specification leaves synchronous calls between domains open. EP-ARC-05 forbids waiting calls between domain parts, except to shared services or under a recorded exception. | (A) The reference binding defaults to outbox messages between domains. A domain's `api/` holds only the request and fact contracts, plus shared-service calls. A waiting call needs an exception record. (B) Allow in-process calls inside a monolith, treating them as one deployment. | **A**. B would breach an approved standard. |
| C3 | Backend spec 11 (tenant check in Go) against EP-ARC-15 | Application-level checking alone is what EP-ARC-15 says "fails the first time one query forgets it". | (A) The binding adds store-level isolation that fails closed. PostgreSQL's row-level security is the candidate, to be tested in the pilot. Go checks stay as a second layer. (B) Go checks only. | **A**. Needs agreement from `bss-data-management-security` (G8 owner). |
| C4 | Frontend spec 9 ("never persist sensitive data in browser storage without an approved policy") against EP-UX-12 | EP-UX-12 is stricter. Device data is filed under both customer and person, checked on read and limited in size. It never holds a revealed value or the most sensitive class, and is unreachable after sign-out. | (A) The guide cites EP-UX-12 and Business Support's policies, not the specification's sentence. (B) Keep the specification's wording. | **A** |
| C5 | Frontend spec 3.1 and backend spec 2 (Neo4j for retrieval) against The Board, 12 December 2026 (Oxigraph) | This is a conflict for this repository only. For products, The Board left the choice to an ADR. | See question Q2. | No default; Oxigraph as the reference recommendation. |
| C6 | Frontend spec 8 (a design-system ontology with token owners) against EP-UX-03 | EP-UX-03 asks each product for checked token pairs from **its own** design system. Shared tokens as a standard is parked (EP-UX-03, "Not settled", item 2). The specification does not say whether tokens are shared or per product. | (A) Tokens are per product, and a product may take them from the Technical Team's shared source. (B) Propose shared tokens as a standard now. | **A**. B waits for the parked question. |

## 4. Questions for The Board

1. **Q1. How binding are the Go and Angular bindings?** (Changes rule 27 and guide 5.)
   - (A) A reference architecture. SilverGraph and Positivity's rewrite adopt it by their own ADRs, and other products may choose. **Recommended.**
   - (B) Proposed to Standards as a technical standard for every product that builds its tools, with an exception route.
   - (C) Written for Positivity's rewrite only, and kept out of the guides.
2. **Q2. Do the guides name a default graph store?** (Changes guide 5 item 12.)
   - (A) No default. Each product decides by ADR with a build-or-buy record. The Technical Team's reference recommendation is Oxigraph, with Neo4j added only for a recorded retrieval need and after Legal reviews GPLv3. **Recommended.**
   - (B) Oxigraph as the default in the guides.
   - (C) Neo4j for retrieval plus an RDF store, as the specifications describe.
3. **Q3. Who keeps archetypes and component contracts?** (Changes who owns the design-system layer.)
   - (A) Each product keeps its own design-system records in its own ontology. The Technical Team's Design systems & UX practices subdomain keeps a shared catalog for products to adopt, listed in the register. **Recommended.**
   - (B) Only the Technical Team's shared catalog, which products must use. This would need a standard.
   - (C) Each product only, with no shared catalog.
4. **Q4. Do we change EP-OPS-06 to match contract-first?** (Changes an approved standard.)
   - (A) Propose version 2 to Standards with the guide 5 rule 8 change (C1-A). **Recommended.**
   - (B) Handle it by an exception per product until Standards acts.

## From research

- AG Grid: `ag-grid-community` is under the MIT licence and `ag-grid-enterprise` under a commercial licence (vendor repository; no jurisdiction): https://github.com/ag-grid/ag-grid
- Neo4j Community Edition is licensed under GPLv3 (vendor repository; no jurisdiction): https://github.com/neo4j/neo4j
- River (PostgreSQL-backed jobs) is under MPL-2.0 (vendor repository): https://github.com/riverqueue/river
- Oxigraph's licence (Apache-2.0 or MIT) is already recorded in the Technical domain map (12 December 2026). No `bss-legal` review has been done.

What a licence means for Durion in law (US first, then Canada) is a question for `bss-legal`; I give no legal reading. **Candidate for the allow-list:** `www.w3.org`, for WCAG 2.2 and SHACL, cited by both specifications and by EP-UX-01. I did not use it.

## Proposals

- **P1. Graph-store comparison for the reference ADR.** Builds on the Technical domain map rows of 11 to 12 December 2026 and guide 8 step 22 item 7. Adopting it needs Component sourcing to finish the record and Legal to review the licences. Criteria for the record:
  - licence;
  - query language (SPARQL or Cypher);
  - whether it loads the published RDF export without a second mapping;
  - read-only serving and atomic swap of a revision (EP-AI-10; guide 5 "Publish the ontology as a revision");
  - whether it can run in CI;
  - retrieval features (vector or text search, to be tested, not assumed);
  - operating cost;
  - how to leave it.

  Oxigraph meets the first four on what this repository already does with it. Neo4j would need a mapping (neosemantics or similar) and a GPLv3 review, so the Technical Team recommends it only for a recorded need.
- **P2. Register entries.** For each binding version and for each library, add an entry in the register of recommended components with its adopters. This builds on the Reusable frameworks & components scope; adopting it needs the register's format.
- **P3. Archetype starter set.** Take the eight archetypes in frontend spec 8 as candidates for the shared catalog. Each gets an acceptance suite covering EP-UX-02, -07, -08, -09 and -10. They are adopted only after the Positivity and SilverGraph pilots.
- **P4. Binding ADR template.** Add three fields to the ADR template: binding version, ontology revision and linked business decision. This builds on EP-ARC-17; it needs the ADR-practice owner (this domain) to publish it.
- **P5. SilverGraph examples** for the guides. All three build on the real `sg:capability/offer-of-employment` (guide 8 step 18).
  - Replace "work order detail" with a view `sg:view/offer-of-employment-review` using archetype `transactional-workspace`.
  - Replace "complete" with an action `sg:action/send-offer-of-employment`, carrying the expected version (EP-DOM-15) and an idempotency key (EP-ARC-11).
  - Replace the Go binding example with `sg:binding/go/offer-of-employment-send`.

  No business rule is restated: the examples refer to the catalog entries.

## Related agents consulted

- `pt-product-development`: designs its own product and chooses its own architectures and frameworks within approved standards. This is consistent with Q1-A; Q1-B would limit it.
- `mgmt-shared-operations`: approves standards, so C1 and Q1-B depend on it.
- `tech-delivery-practices-tooling`: owns OpenAPI generation (EP-OPS-06), so C1 needs its agreement.
- `bss-data-management-security`: C3 and C4 need its agreement.

## Cross-team conflicts

- **C1 (EP-OPS-06 against contract-first).** Changes a specification's outcome: the API-documentation capabilities that EP-OPS-06 governs. Raise it with the steward now.
- **C3 (where tenant isolation sits).** Changes no journey stage or owner. Park it in the Technical domain map's open questions until G8 is answered.

## Knock-on effects

Files these proposals would touch:
- guides 5, 8, 9 and the README rules list;
- the engineering-principles delivery set (`ontologies/technical/knowledge-catalog/policies/engineering-principles-delivery.md`, version 2);
- the schema README and `scripts/models.py` (Knowledge Engineering);
- the register of recommended components;
- the new Positivity repository's ADRs, when it exists.

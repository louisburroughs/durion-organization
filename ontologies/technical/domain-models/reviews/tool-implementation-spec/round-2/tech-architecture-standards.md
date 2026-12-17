---
id: tech:domain-model/review/tool-implementation-spec-round-2-tech-architecture-standards
status: draft
owner: Technical Team (Architecture & Standards)
version: 0.1.0
---

# Round 2: Architecture & Standards consents

I consent to the team's position on **EP-OPS-06 and EP-SEC-06**: propose amendments to Standards in the same pull request as guide 5 rule 8. I have one objection, about where Go and Angular names sit in the tool design, and it is easy to remove. I make one change to my own round 1: the design-system types. Everything below is a **Proposal**.

## 1. Objections and consents

### One objection

**AAE, template `binding` block: the `go:` and `angular_action` sub-fields.**
- **The reason.** A tool design is written once per capability and outlives any stack. If Go interface names sit inside it, then moving off Go means editing 695 tool designs.
- **The source that makes it a hard constraint.** The Board, 17 December 2026, point 6: the data layer is separate from the tool designs. The binding is versioned on its own (`tech:rag/frontend-ontology-specification` section 10, evidence). The engineering-principle sets are technology-neutral (`engineering-principles-architecture.md`, "Where it comes from").
- **What removes it.** The tool design's `binding` block keeps only the facts that hold for any stack:
  - `transport` (method and path);
  - `operation_id`;
  - an `extension_seam` name;
  - the UI action id (`<prefix>:ui-action/<slug>`, Knowledge Engineering's form).

  Go and Angular names (public interface, package, component) move to the **binding record**, which points to the operation id. With that change I consent to the rest of AAE's template, including `class`, `reveal`, `consistency`, `idempotency`, `query` and `outcomes`.

### Consents, by member

**Knowledge Engineering (KEN)**
- **P1, P2, P4 to P11:** consent. P5 says the rule language is chosen by ADR. I accept that as mine: an ADR under ADR practice, with a build-or-buy record under Component sourcing.
- **KEN-G22 (timers, compensation, retries):** consent to parking it. The reference binding will show *how* a deadline runs, for example in a job runner. *What* the deadline is stays in the operation records.
- **P3, the UI types** (`Persona`, `UserGoal`, `View`, `UIAction`): consent. **The design-system types: I revise my round 1** to meet KEN's "not everything is a node" rule:
  - **`Archetype` and `Binding` are nodes.** They are needed for impact queries: "which views change if this archetype changes", and "which capabilities does binding v2 realize".
  - **The edges:**
    - `follows_archetype`: from a View to an Archetype;
    - `binds`: from a Binding to an Operation or a View;
    - `supersedes`: between Binding versions.
  - **Design tokens and component contracts are rows** in a product's design-system catalog record, not nodes. This matches KEN on routes and attributes.
  - **`AccessibilityRequirement` is dropped as a type.** Views are `governed_by` the existing EP-UX `Rule` nodes.
  - I accept KEN's choice between new edge types and `relates_to` with a `props.kind`.
- **My P5 example ids change:** `sg:ui-action/send-offer-of-employment` and `sg:binding/go/1.0.0`.

**AI & Agent Engineering (AAE)**
- **AAE-G15 and C4 (choose the binding by `realization`):** consent. This is the same as my binding item 4, so keep AAE's step 22 wording.
- **G16 to G20 and the MCP section of guide 5:** consent.
- **AAE-G21 (extension seams):** consent. See duplicates.
- **C2 (`conflict` as an eighth error class):** consent.
- **Q1, Q2:** see ownership and questions below.

**Delivery Practices & Tooling (DPT)**
- **C5 (the OpenAPI dialect):** consent. Each product's ADR chooses, and the Technical Team offers a reference profile, kept in the register of recommended components. This is the same as my Q1-A.
- **OpenTelemetry in the reference binding:** consent. It needs a build-or-buy record like every other library.
- **The gates table:** consent. BE-G5 and FE-G5 take their rules from EP-ARC-05 (my C2: messages between domains by default). The reference binding supplies the boundary rules (Nx tags, Go import rules) for teams to adopt.
- **C2 and C3 (gate blocking and gate exceptions):** consent.

**Experimentation & Innovation (EXI)**
- **K4 (the Go platform foundation):** consent to A. It is a reusable component in Reusable frameworks & components. The Technical Team maintains it; Product Teams embed and run it, and the Technical Team runs nothing in production.
- **P-EI-1 (SilverGraph first, on synthetic data):** consent. It is the evidence my Q1 needs before anything becomes a standard.
- **P-EI-3 (portability patterns into Reference architectures):** consent. It uses an existing context-map link.
- **EXI's guide 6 technology-name check:** consent.

**Data Management & Security (DMS)**
- **C1 (tenant from identity only):** consent. It joins my C3 (isolation in the data store itself, EP-ARC-15).
- **C3 (a session ADR cannot weaken EP-SEC-03 or EP-SEC-07):** consent. That is how ADR practice works: an ADR records how a product meets a standard, never an exemption from it.
- **C2, C4, C5:** consent.
- **G17 (browser storage):** consent to DMS's interim *Proposed* line, provided the guide also cites EP-UX-12, which is stricter on device data.

## 2. Duplicates and overlaps

| Merged gap | Members | Wording I consent to |
| --- | --- | --- |
| Technology names stay out of the business, data and UI records | AST G14 limit, EXI-G21 | EXI's guide 6 check, plus my rule 27 sentence ("approved standards and rules stay technology-neutral") |
| Generated code and authored code kept apart | AST guide 5 binding item 3, AAE-G21, DPT-G17 | AAE's guide 5 paragraph for the rule and DPT's guide 6 rows for the check; drop my item 3 |
| A binding only where a capability is built | AST binding item 4, AAE-G15 and C4, EXI on G15 | AAE's guide 8 step 22 item |
| Tenant isolation | AST-G20 and C3, DMS G8 and C1 | One gap: the tenant comes from identity (EP-SEC-04), and the data store refuses other tenants' records (EP-ARC-15). DMS's guide 5 wording, plus one line from my C3-A |
| Libraries and licences | AST-G17, DPT-G22 | Keep both, linked: AST-G17 is the build-or-buy record for each library (chosen once); DPT-G22 is the licence list for each build, checked against those records |
| The binding's version and dialect recorded in an ADR | AST-G16 and G21, DPT C5 | My guide 8 step 22 "choose a binding" item, which names the dialect and generator versions DPT asks for |
| Browser storage | AST C4, DMS G17 | Cite EP-UX-12 and DMS's interim line together |
| Screen states are not business states | AST-G18, KEN P2 | KEN's step 16 item 4 sentence, plus my archetype acceptance suite (EP-UX-07, EP-UX-09) |
| The same guide 8 step 22 "item 8" | AST, DPT (8, 9), EXI (8 to 10) | Number them in the merge. There is no conflict of content. |

## 3. Questions for The Board

**Drop:**
- **My Q2 (does the guide name a default graph store).** Point 9 already says the agents propose and an ADR records the choice. The team's proposal is: no default in the guides, and Oxigraph as the Technical reference recommendation. The ADR goes in the pull request for The Board to confirm.
- **DPT Q3 (the OpenAPI dialect).** It is merged into Q-B below.

**Keep, merged:**

| # | Question | Merges | Recommended |
| --- | --- | --- | --- |
| Q-A | Amend EP-OPS-06 and EP-SEC-06 to "generated from the approved contract source" in the same pull request? | AST Q4, AAE Q3, DPT Q1, KEN K1 | Yes, the same pull request |
| Q-B | Are the Go and Angular bindings (with the dialect) a reference architecture or a standard? | AST Q1, EXI Q1, DPT Q3 | A reference that products adopt by ADR |
| Q-C | Who owns the new method pieces? (See the table below.) | AAE Q1, AST Q3 | The split in section 4 |
| Q-D | What does *deprecated* map to in OKF? | KEN Q1 | House `deprecated` maps to OKF deprecated; `retired` gets a flag |
| Q-E | How far do formal rules go? | KEN Q2 | Rules a program enforces; the language chosen by ADR |
| Q-F | Are attributes graph nodes? | KEN Q3 | No: they are rows in the data records |
| Q-G | Is the tool design still one file per capability? | AAE Q2 | Yes |
| Q-H | Do gates block from the start in a new repository? | DPT Q2 | Split: the generation and contract checks block from the start |
| Q-I | Where does the rewrite journey sit? | EXI Q2 | A new Product Team journey (needs agreement from `pt-product-ontology`) |
| Q-J | Who asks for Positivity's reverse engineering to start? | EXI Q3 | Positivity's team, once it is formed; SilverGraph only until then |
| Q-K | Is SilverGraph single-tenant? | DMS Q1 | Single-tenant, with a fixed tenant id |

## 4. Ownership

I consent to the split below. It follows the round 1 proposals and the subdomain scopes in the Technical domain map. Every product's *content* (its own data records, rules, views and so on) stays with its Product Team.

| Piece | Owner of the method or tool | Notes |
| --- | --- | --- |
| The data layer (record kinds, shared types) | Knowledge Engineering (methods; shared semantic model registry) | SilverGraph's team governs the shared types it publishes (KEN P11) |
| Formal rules | Knowledge Engineering (the method) | The rule language: an ADR and a build-or-buy record from Architecture & Standards |
| State machines | Knowledge Engineering | |
| The UI layer (record types, checks) | Knowledge Engineering | How to design views and UI journeys from user goals: Design systems & UX practices (Architecture & Standards) |
| The design-system layer (archetypes, tokens, component contracts, the shared catalog) | Architecture & Standards (Design systems & UX practices) | Each product keeps its own records, and may adopt the shared catalog (my round 1 Q3-A; EP-UX-03 "Not settled" item 2 stays parked) |
| The ontology compiler | The intermediate model and its validation: Knowledge Engineering. Generators to OpenAPI, permissions, the bindings and MCP: AI & Agent Engineering (widened MCP tool generation). | **Needs agreement from `tech-ai-agent-engineering`:** binding templates follow the binding specification, so a change to one is agreed with Architecture & Standards |
| Reference bindings, the Go platform foundation, Angular shared components | Architecture & Standards (Reference architectures & patterns; Reusable frameworks & components) | Listed in the register, with who adopted each version |
| Gates as CI checks | Delivery Practices & Tooling | Each Product Team runs them; they are never another team's approval |
| The rewrite journey | The Product Team, with the transfer method from Experimentation & Innovation and the reverse-engineering method from Knowledge Engineering | Changes a journey's stages: needs agreement from `pt-product-ontology` and `pt-product-development` |

Widening a subdomain's scope (AAE Q1-A) changes the Technical domain map. It stays inside the Technical Team, so no responsibility moves between teams. The Board confirms it under Q-C.

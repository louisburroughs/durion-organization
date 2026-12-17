---
id: tech:domain-model/review/tool-implementation-spec-round-2-tech-knowledge-engineering
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.1.0
---

# Round 2: Knowledge Engineering's consent

I consent to almost everything in round 1. I have two objections, both about what goes into a product's graph. Both are inside my domain (schema types). I propose one spelling for the ids where three members wrote three different ones. I propose 9 questions for The Board and drop the rest. Everything below is a **Proposal**. Every guideline item stays *Proposed*.

I also consent to the team's position on **EP-OPS-06 and EP-SEC-06**: propose amending them to Standards in the same pull request as guide 5 rule 8 (see B1).

## 1. Objections and consents

### Objections

| # | Proposal | Objection and source | What would remove it |
| --- | --- | --- | --- |
| O1 | AST: a `Binding` node type and a `binds` edge in the product ontology; example id `sg:binding/go/offer-of-employment-send` | A binding names Go, Angular and libraries. If it is a graph node, the ontology graph names technology. That is against AST's own proposed rule 27 ("rules stay technology-neutral") and EXI's proposed check that business, data and UI records name no technology (EXI-G21). It also breaks the purpose of my subdomain's portability check. Rule 25 keeps one authored source per fact. | Keep each binding as an entry in the register of recommended components (AST P2), and the link from a generated file to a semantic id in the traceability manifest (DPT-G18). I can also live with binding links in a **separate generated named graph**, released with the revision and outside the business, data and UI layers. |
| O2 | DMS: a `classified_as` edge from an attribute to a class | In my round 1 Q3-A, attributes are rows in a data record, not nodes. An edge needs a node at both ends. The class is a field on the attribute row and on the record (`x-durion-class`), using EP-SEC-11's four classes and approved by the Data steward. | I withdraw this if The Board makes attributes graph nodes (B5, option B). The *content* of DMS-G16 has my full consent: it stays the same, only its form changes. |

### Consents, with an alignment of spelling

AAE asked me to settle field and id spellings. These are alignments, not objections.

- **Aggregate id.** AAE writes `<prefix>:aggregate/<slug>`. I propose `<prefix>:entity/<slug>` with `props.kind: aggregate`. The `Entity` type already exists, and one id form covers both kinds.
- **UI action id.** AAE writes `<prefix>:ui/action/<slug>`, AST writes `sg:action/<slug>` and I wrote `<prefix>:ui-action/<slug>`. I propose `<prefix>:ui-action/<slug>`: one `<kind>` segment, as CLAUDE.md's id rule has it, and clearly from the UI layer. Views stay `<prefix>:view/<slug>` (AST's examples already use this).
- **AAE template blocks** (`class`, `consistency`, `idempotency`, `query`, `outcomes`, `binding`, `reveal`): I consent. `consistency.reads` and `consistency.writes` become the `reads` and `writes` edges (round 1, P3).
- **DMS template fields** (`class`, `audit`, `scope`, `acts_for` or `exception`, `reveal`): I consent.
- **DMS types:**
  - `AuditRequirement` as a node, with `audited_by` from an operation to it: I consent.
  - `ThreatModel`: I propose an existing `Document` node with `props.kind: threat-model` instead of a new type. It is a document, and no query needs it as its own type.
  - `retained_under`: I consent if the retention-schedule entry is a graph node in Business Support's graph. If it is not, the entry's id is a field on the record. That needs agreement from `bss-data-management-security`.
- **AST design-system types** (AST left the choice to me):
  - `Archetype` and `ComponentContract` are nodes, with `follows_archetype` from a view to an archetype. Impact queries need them.
  - A `DesignToken` is a row in a token record, so `uses_token` is not an edge. Tokens are numerous and appear only inside their own record.
  - An `AccessibilityRequirement` is a `Rule`. EP-UX-01 to EP-UX-15 are already `Rule` nodes, so views use `governed_by`.
  - This needs agreement from `tech-architecture-standards`.
- **AST split of G9 into G9a and G9b**: I consent. G9a, the UI layer's record types, is mine. G9b, the design-system layer, is AST's.
- **AST rule 27** ("a product's stack is a binding, not a rule"): I consent. My own idea of a rule 27 for "data and UI layers, contracts first" is not needed: The Board's points 4, 6 and 7 can go into guide 1's list of layers. If Standards wants a rule for them, I propose rule 28.
- **DPT, record kinds it waits for from me:**
  - The **non-functional requirement** becomes catalog kind `quality-requirement`, in `specifications/`. An operation points to it, and a threshold no steward has set is written `not set`.
  - The **traceability manifest** is part of the revision manifest (my round 1, P9 item 6). It has one row per generated file: path, semantic id, revision, mapping version, generator version and content hash. It is YAML read through a strict Pydantic model.
- **DPT, other points:**
  - Contract compatibility, with *deprecated* and a retirement date: I consent, but it depends on B3.
  - C2 (generation checks block from the start, the rest warn first): I consent. BE-G1, FE-G1, BE-G2 and FE-G2 are the shapes and model checks from my validation tooling. They start as warnings, except model load, which is already blocking in this repository's pattern.
- **EXI, record kinds it waits for from me:**
  - **Disposition** (EXI-G17) has two parts. Each recovered record carries `x-durion-disposition: kept | changed` and a `decision`. A behaviour that is *dropped* has no record of its own, so it goes in a disposition register in the new repository's reverse-engineering reviews, with its source ids and its decision.
  - **Pilot record** (EXI-G19, P-EI-2) is a review record in `domain-models/reviews/pilots/`, not a catalog entry. It is evidence of an experiment, not accepted meaning.
- **EXI, other points:**
  - EXI-G21 (the ontology names no technology outside a binding): I consent. The check belongs to my validation tooling.
  - EXI's step 3 wording on rebuilding: I consent. It fits the accepted reverse-engineering entry (`tech:capability/reverse-engineer-existing-product`), which is my method.
  - EXI K1 option A, rewording stage 19: I consent on my side. Stage 19 needs agreement from `pt-product-ontology`.

## 2. Duplicates and overlaps

| Merged item | Same as | Wording I consent to |
| --- | --- | --- |
| Reveal flag | AAE-G18 = DMS template `reveal` | AAE's field and guide 5 item 3, citing EP-SEC-13 |
| Data classification | KEN K6 = DMS-G16 = DMS C4 | DMS's wording: four classes, criticality left out until Security policy & risk defines it. The form is a field, not an edge (O2). |
| System and unattended callers | AAE-G19 = DMS `acts_for` or `exception` (H3) | One item, AAE-G19, carrying DMS's fields. The policy content is DMS's. |
| Ready to generate | KEN-G17 (blocking open questions) + KEN-G18 (not applicable) + AAE step 22 readiness item + AAE "`undecided` blocks generation" + DPT BE-G1 | One item: AAE's step 22 readiness text, plus my `blocks` field and my "absent is not 'not applicable'" sentence |
| Generated and written code | AAE-G21 (seams, who writes) + AST binding item 3 + DPT-G17 and "Protect generated paths" | AAE's wording for the method; DPT's for the check. Two items that point to each other. |
| Revision and traceability manifest | KEN-G21 + DPT-G18 | One manifest: my item 6 names its contents, and the rows are as in §1 |
| Events | KEN G6 / P8 + DPT-G21 | The record is mine (P8). The output format is DPT's. |
| Breaking change and *deprecated* | G10 + DPT-G16 | DPT's compatibility subsection, once B3 is answered |
| Tenant and place scope | G8 + AST-G20 + AST C3 + DMS C1 + DMS Q1 | DMS's guide 5 wording (tenant from identity, place as a checked selector), plus AST C3-A (isolation in the store itself) |
| Retrieval index | AST-G22 within G12 | AST's wording, under the graph-store ADR |
| Pilot data and environment | EXI-G20 + EXI K2 + DMS H10 | EXI's step 22 item 9 |
| EP-OPS-06 amendment text | AST C1, AAE C1, DPT C1, KEN K1 | DPT's (a), because DPT owns the subject: "generated from the product's authored contract source (its ontology; the code only while a product is still code-first), never written by hand". **EP-SEC-06 must be in the same amendment**, which needs agreement from `bss-data-management-security`. |
| Guide 8 step 22 item 1 | AAE and DPT | DPT's shorter text |
| Guide 8 step 22 new items | AST item 8, DPT items 8 and 9, EXI items 8 to 10, AAE items | All consented. They are numbered once, when the changes are applied. |

## 3. Questions for The Board

### Keep (9)

| # | Question | Merges | Why it stays |
| --- | --- | --- | --- |
| B1 | Propose version 2 of EP-OPS-06 and EP-SEC-06 to Standards ("generated from the authored contract source") in the same pull request as guide 5 rule 8? | AAE Q3, AST Q4, DPT Q1, KEN K1 | It changes an approved standard. The team's recommendation is A, yes. |
| B2 | Are the Go and Angular bindings a reference architecture or a standard? Is the OpenAPI dialect then each product's ADR choice, with a Technical reference profile? | AST Q1, EXI Q1, DPT Q3 | It changes rule 27 and decides who owns the stack choice. Recommended: A, a reference architecture, with the dialect chosen per product. |
| B3 | Add the house status *deprecated*, and how it maps to OKF, since guide 8 already maps *retired* to OKF *deprecated* | KEN Q1 (and DPT's compatibility subsection) | Point 8 says *deprecated* is "to be proposed". It does not settle the OKF collision. Recommended: A. |
| B4 | How far do formal rules go? | KEN Q2 | It changes the shape of the rule layer. Recommended: A. |
| B5 | Are attributes graph nodes? | KEN Q3 (and O2) | Point 6 says "graph and catalog records" without saying which is which. Recommended: A, attributes are rows. |
| B6 | Where does the ontology compiler sit? | AAE Q1 | It decides who owns something inside the Technical Team, and it changes the domain map. I consent to AAE's option A: the IR and its validation stay with Knowledge Engineering, and the generators go to MCP tool generation, widened. |
| B7 | Is SilverGraph single-tenant? | DMS Q1 | It changes the scope layer's shape for the reference product. I consent to C. |
| B8 | Where does the rewrite journey sit, and is stage 19 reworded? | EXI Q2, EXI K1 | It changes a Product Team journey. Recommended: B and A. Needs agreement from `pt-product-ontology`. |
| B9 | Who asks for Positivity's reverse engineering to start, while its team and IP owner are not settled? | EXI Q3 | It decides who owns the request. Point 5 says the repository is created when reverse engineering starts, but not who asks. Recommended: A. |

### Drop (4)

| Question | Why |
| --- | --- |
| AST Q2, a default graph store in the guides | Already answered by The Board's point 9: the agents propose and an ADR records the choice. The guides name no default, and AST's reference recommendation goes in the register. |
| AAE Q2, one tool-design file per capability | The team can settle it (I consent to A, with the IR holding one record per operation). The Board confirms it with the pull request (point 11). |
| DPT Q2, gates in a new repository | The team can settle it (DPT C2-a, consented above), confirmed with the pull request (point 11). |
| AST Q3, who keeps archetypes and design-system records | No ownership moves. EP-UX-03 (approved) already has each product use its own design system. A shared catalog already sits in Design systems & UX practices. This drop needs agreement from `tech-architecture-standards`. |

## 4. Ownership of the new method pieces

| Piece | Method and record types | Content | My view |
| --- | --- | --- | --- |
| Data layer | Knowledge Engineering (Ontology engineering methods; schema types). Shared types are in the Shared semantic model registry and governed by the team that built them. | Each Product Team. Classes approved by the Data steward (Business Support). | Consent |
| Formal rules | Knowledge Engineering (Specification & contract methods; "checking that a rule is right" in validation). The rule language is chosen by ADR (Architecture & Standards). | Each Product Team | Consent |
| State machines | Knowledge Engineering (Specification & contract methods) | Each Product Team | Consent |
| UI layer (G9a) | Knowledge Engineering's record types and method | Each Product Team | Consent. AST's design-system edges link to it. |
| Design-system layer (G9b) | Architecture & Standards (Design systems & UX practices) | Each product, which may adopt the shared catalog | Consent |
| Ontology compiler | IR and its validation: Knowledge Engineering. Generators: AI & Agent Engineering (B6). Runtime components: Reusable frameworks & components. | — | Consent, subject to B6 |
| Gates | Delivery Practices & Tooling as CI checks. Completeness and graph checks (BE-G1 and BE-G2, FE-G1 and FE-G2) come from Knowledge Engineering's validation tooling. | Run by each Product Team in its own pipeline, never by the Technical Team (EXI K3-A) | Consent |
| Rewrite journey | Reverse engineering: Knowledge Engineering. Technology transfer and pilots: Experimentation & Innovation. | The journey and the switch: the Product Team (B8) | Consent |

## Cross-team conflicts

- **O1 and the `Binding` node.** This is not between teams: it is between two Technical members. It changes none of a journey's stages, a capability's owner or a specification's outcome. If it is still unsettled after this round, park it in the Technical domain map's open questions.
- **EP-SEC-06 in the amendment** (B1). This needs agreement from `bss-data-management-security`. It changes a specification's outcome: what the permissions check tests.
- **`retained_under`.** Whether Business Support's retention-schedule entries are graph nodes is Business Support's to say. If not, park it in the Technical domain map's open questions. It changes none of the three.

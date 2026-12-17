---
id: tech:domain-model/review/tool-implementation-spec-round-2-tech-experimentation-innovation
status: draft
owner: Technical Team (Experimentation & Innovation)
version: 0.1.0
---

# Round 2: Experimentation & Innovation, consent on the round 1 answers

I have no objections. I consent to every proposal that touches my domain. Three of those consents come with a friendly amendment, which I can drop if the owner prefers. Everything here is a **Proposal**, and every guideline item stays *Proposed*.

I read all six round 1 files and the Technical domain map row of 17 December 2026 ("How do the backend and frontend ontology specifications enter the ontology?", points 1 to 11).

## The EP-OPS-06 and EP-SEC-06 position

**Consent.** I support proposing an amendment of EP-OPS-06 and EP-SEC-06 to Standards in the same pull request as guide 5 rule 8. The amended wording would say "generated from the authored contract source, never written by hand", and the drift check stays.

For the rewrite, this has one effect in my domain. Positivity's old code-first OpenAPI becomes **evidence**, not the contract (see DPT-G20 below).

## 1. Objections

None. I consent as follows.

| Proposal | Verdict | Note |
| --- | --- | --- |
| KEN P1 to P11 (data layer, state models, graph types, envelope, formal rules, scenario ids, open questions, events, pipeline, strict compiler, shared types) | Consent | KEN P11 (SilverGraph writes the first shared types) fits my P-EI-1 (SilverGraph first, then Positivity). KEN-G16 (stable scenario ids) helps my pilot record, which can cite the scenarios a pilot tests. |
| AAE template blocks, MCP generation, the "generated and written code apart" rule, guide 8 step 22 items | Consent | AAE's template rule "technology names only in a `binding` block" is the tool-design half of EXI-G21. AAE's choice of binding by `realization` matches my rule that a pilot slice must be a *build* capability. |
| AST reference bindings, rule 27, design-system layer, archetypes, ADR fields, SilverGraph examples | Consent, with **amendment A1** | Rule 27 ("approved standards and rules stay technology-neutral") is what EXI-G21's check tests. AST P3 (archetypes adopted only after the pilots) follows the innovation lifecycle. |
| DPT rule 8, guide 5 sections, compatibility, gates, checks, step 22 items 8 and 9 | Consent, with **amendment A2** | DPT's "Gates" text (the team's own checks, not another team's approval) settles my K3. |
| DMS guide wording, template fields, conflicts C1 to C5, H10 and H11 | Consent, with **amendment A3** | H10 and P-69 already back my K2 A: pilots run with real rules in the Product Team's own sandbox, and the Technical sandbox uses synthetic data only. |

**Friendly amendments.** These are not objections, and I consent without them.

- **A1 (AST, "Reference bindings").** Add "A binding version is marked *trial* until it has been generated and measured on SilverGraph and on one Product Team's pilot. It is marked *validated* after that. The register entry shows which mark it carries." This builds on the domain's lifecycle (experiment, generalize, validate, package) and on my *Cross-context validation* and *Innovation packaging* capabilities. It also gives AST's "what would change my mind" (a retrieval need from the pilot) a record to come from.
- **A2 (DPT-G20, "Transition for a code-first product").** The parity check between the reverse-engineered contract and the legacy description reports each difference as a finding. That finding gets a **disposition** (kept, changed or dropped, with its decision; EXI-G17). It is never an automatic failure, because the old code is evidence, not authority (backend specification section 17; frontend specification section 15).
- **A3 (DMS, reverse-engineering wording).** Merge it into my guide 8 step 3 paragraph from round 1 by adding one sentence: "Send nothing to a hosted AI provider without an approved data-handling entry" (H11).

## 2. Duplicates and overlaps

| Merged gap | Same as | Wording I consent to |
| --- | --- | --- |
| Old contracts during a rewrite | **EXI-G17** (behaviour disposition) and **DPT-G20** (code-first transition, parity check) | Keep one gap: "Each behaviour and contract recovered from the old product gets a disposition record. A parity difference is a question for the steward, never an automatic failure." Record kind: KEN. Decision: the Product Team. |
| Technology names outside bindings | **EXI-G21**, **AST-G14** (limit) and AAE's template rule | Keep one: "Technology names appear only in bindings, reference architectures, ADRs and build-or-buy records. A check reports any name in the business, data or UI layers." This doesn't contradict The Board's point (3): the names may still appear in the guides. |
| Gates as approvals | **EXI-K3**, **DPT C2 and its "Gates" text**, **DMS C2** | Use DPT's "Gates" text with DMS C2 A (security and privacy gate exceptions go by Business Support's one route). My K3 is then settled. |
| The pilot | **EXI-G19** and **AST "what would change my mind"** | One pilot record (P-EI-2). It holds the measures and any retrieval need the pilot finds. |
| Stage 19 of the existing-product journey | **EXI-K1** and **DPT-G11** knock-ons | Merge into Board question 10 below. |
| Shared types | **KEN-G20** and **KEN P11** | KEN's wording. |

## 3. Questions for The Board

Round 1 raised about 20 questions. I propose 11.

**Drop:**
- **AST Q2 (default graph store).** Point (9) answers it: "the agents propose and an ADR records the choice". The team's proposal goes into the guides without a Board question: no default in the guides, Oxigraph as the Technical reference recommendation, and Neo4j only for a recorded need. My sandboxes can run the comparison from AST P1 as an experiment.

**Merge:**
- KEN K1, AST Q4, AAE Q3 and DPT Q1 become **Q1** below.
- AST Q1, EXI Q1 and DPT Q3 become **Q2**.
- EXI Q2 and EXI K1 become **Q10**.
- EXI Q3 and DMS's hosted-provider and IP point become **Q11**.
- DPT Q2 absorbs EXI K3 as its premise and becomes **Q8**.

**Keep, in this order:**
1. **EP-OPS-06 and EP-SEC-06:** propose version 2 to Standards in the same pull request as rule 8 (recommended A).
2. **Status of the Go and Angular bindings:** a reference architecture that products adopt by their own ADR, with the OpenAPI dialect pinned per product against a Technical reference profile (recommended A). If The Board instead makes the bindings required by a fixed date, my *Cross-team migration method* applies, and it is offered only after a trial.
3. **The OKF mapping for *deprecated*** (KEN Q1, recommended A).
4. **How far formal rules go** (KEN Q2, recommended A).
5. **Attributes are rows in data records, not graph nodes** (KEN Q3, recommended A).
6. **The tool design stays one file per capability** (AAE Q2, recommended A).
7. **Where the ontology compiler and its generators sit** (AAE Q1).
8. **Gates in a new repository:** the gates are the Product Team's own checks. Generation and contract checks block from the start, and the rest start as warnings (DPT Q2, recommended A).
9. **SilverGraph's tenancy:** single tenant, with a fixed tenant id (DMS Q1, recommended C).
10. **The rewrite journey:** a new Product Team journey that follows *Building the ontology of an existing product*. Stage 19 of that journey is reworded so the old documentation is evidence (recommended B). Needs agreement from `pt-product-ontology` and `pt-product-development`.
11. **Who asks for Positivity's reverse engineering to start,** while its team and the Positivity IP owner are undecided. Running it with a hosted AI model also waits on the IP terms (DMS). Recommended A: the future team asks; until then, trials run on SilverGraph only.

**Merge AST Q3 (design system) into Q2?** I would keep it apart, because it is about ownership, not binding status. If The Board's form has room, it is a 12th item.

## 4. Ownership

| Piece | Round 1 proposal | My verdict |
| --- | --- | --- |
| Data layer, formal rules, state machines | Method: Knowledge Engineering. Content: each product's team. Shared types: in the registry, governed by the team that built them. | Consent |
| UI layer | Record types: KEN. Links to business journeys: AST's step 13 text. Content: the product. | Consent |
| Design-system layer | AST's Design systems & UX practices keeps a shared catalog that products may adopt. Each product keeps its own records (AST Q3 A). | Consent. Archetypes enter the shared catalog only after the pilots (A1). |
| Ontology compiler | IR and its validation: KEN. Generators: widened MCP tool generation, AAE (AAE Q1 A). Runtime components: Reusable frameworks & components. | Consent to A. I can also live with B. Whichever is chosen, a generator is trialled in my tools-development sandboxes, on synthetic data, before it is offered. |
| Gates | Tooling: Delivery Practices & Tooling. Running them: the Product Team's own pipeline. Security and privacy exceptions: Business Support's one route. | Consent |
| Rewrite journey | Journey and the switch: the Product Team. Transfer method, pilot record and cut-over method: my *Technology portability & migration methods*. Reverse-engineering method: KEN (`tech:capability/reverse-engineer-existing-product`). | My own proposal. It needs agreement from `pt-product-ontology` and `pt-product-development`, and The Board places the journey (Q10). |

## Open questions and knock-on effects

- **Who sets pilot targets** is a role question. It stays parked for the Management domain map's open questions.
- **The licence field of the new Positivity repository** stays blocked until the Positivity IP owner is decided.
- If A1 is adopted, the register of recommended components needs a maturity field. That is AST's format to settle.

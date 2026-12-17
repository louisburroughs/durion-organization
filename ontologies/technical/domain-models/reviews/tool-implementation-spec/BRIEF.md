---
id: tech:domain-model/review/tool-implementation-spec-brief
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.1.0
---

# Brief: round 1 on the backend and frontend ontology specifications

The Board gave two specifications (17 December 2026) for how tools are built from an ontology: a Go and PostgreSQL backend and an Angular frontend, generated from the ontology. They are evidence in the Technical RAG:

- [Backend and business ontology specification](../../../rag/sources/architecture-proposals/backend-business-ontology-specification.md) (`tech:rag/backend-business-ontology-specification`)
- [Frontend ontology specification](../../../rag/sources/architecture-proposals/frontend-ontology-specification.md) (`tech:rag/frontend-ontology-specification`)

The Board's answers to the method questions are in the Technical domain map, Decisions from review, "How do the backend and frontend ontology specifications enter the ontology?" (17 December 2026). Read that row first. In short: SilverGraph is the reference; the specifications drive a **rewrite of Positivity**, which starts by reverse engineering Positivity into an ontology carried down to tool generation, in a new Positivity repository; contracts are written first, everywhere; technology names may appear; data and UI are new, separate layers; our status words stay; the graph store is chosen by ADR; examples are SilverGraph's.

## Ground rules

- **The specifications are evidence, not policy.** Guideline wording rests on the operating model, a recorded decision or an approved standard. Everything you write is a *Proposal*; each new guideline item is tagged *Proposed*, never *Established*.
- **Approved standards bind you.** The engineering principles (`ontologies/technical/knowledge-catalog/policies/engineering-principles-*.md`, accepted 15 December 2026) and Business Support's security, privacy and retention policies. Where a specification disagrees with one, report it as a conflict; don't resolve it.
- **This repository's own tooling decisions stand** (Technical domain map, 11 to 14 December 2026). The question is what the guidelines, the template and the schemas say **for product ontologies** (SilverGraph and Positivity's rewrite first).
- **`durion` is evidence only.** Never copy its design or use it as the example. Examples are SilverGraph's (prefix `sg`; guide 8).
- **No invented figures.** Thresholds, budgets and targets are set by a steward; say what must be set, never the number.
- **Stay in your own domain.** Answer the parts in it; say "outside my domain" for the rest. Invent only to answer, and label it Proposal.
- **Plain writing** (`write-plainly` skill). Point first, short sentences.

## The gap list to check

The main session compared the specifications with the current tool design (guide 5, guide 8 step 22, `ontologies/_templates/tool-operations.yaml`, `ontologies/_schemas/README.md`). Confirm, correct or add to it.

| # | Gap | Current state |
| --- | --- | --- |
| G1 | Data model: entities, value objects, aggregates, attributes, types, units, money and time | No entities in the graph; the tool template forbids field names and data types |
| G2 | State machines | None (a known gap) |
| G3 | Formal rules: a typed rule language, decision tables, true, false, boundary and unknown examples | 106 rules, prose only |
| G4 | Operation detail: transport, read and write sets, transaction, concurrency, idempotency | Only the optimistic-version principle (EP-DOM-15) |
| G5 | Error outcomes: HTTP mapping, retry and recovery, safe message | Codes and meanings only |
| G6 | Events: version, ordering, duplicate delivery, outbox | Only by reference to a cross-domain contract |
| G7 | Audit requirements and measurable non-functional requirements | None; figures are a steward's to set |
| G8 | Tenant, location and resource scope | Not defined for SilverGraph |
| G9 | The whole frontend ontology: personas, user goals, views, routes, archetypes, design tokens, accessibility, localisation | None; design tokens (EP-UX-03) open; our journeys are business journeys |
| G10 | Status words | Ours stay; *deprecated* to be proposed |
| G11 | Contract direction | Guide 5 rule 8 (*Established*) says OpenAPI is generated from the implementation; The Board chose contract-first everywhere |
| G12 | Graph store | The specifications keep Neo4j; the graph tool here is Oxigraph |
| G13 | Examples | The specifications use Positivity's work orders |
| G14 | Technology names | Allowed now (The Board) |
| G15 | Fit with sourcing | The specifications assume everything is built; the tool designs propose 397 buy, 33 provider hand-over and 54 manual |

## Parts, by agent

- **tech-knowledge-engineering** (ontology methods, shared semantic model registry, specification and contract methods, validation tooling): G1 to G3, G6, G10; the record envelope (spec section 4 and frontend 3.3) against our front matter; new node and edge types for `ontologies/_schemas/README.md` and `scripts/models.py` (name them; don't edit); SHACL and publication pipeline against guide 5 "Publish the ontology as a revision" and guide 6; the compiler's Pydantic IR.
- **tech-ai-agent-engineering** (domain agent methods, MCP tool generation, automation): G4, G5, G15; what the tool-design template (`ontologies/_templates/tool-operations.yaml`) becomes: what it keeps, what moves to the data layer, what is new (operation class, transport, idempotency, binding); generated versus agent-authored code (spec section 12) and the agent roles and gates (spec 15, frontend 12); MCP tools generated from the same contracts.
- **tech-architecture-standards** (reference architectures, technical standards, frameworks, component sourcing, design systems and UX): G9, G12, G13, G14; the Go and Angular bindings as a reference architecture; the graph-store comparison (Neo4j or Oxigraph) for an ADR, with a build-or-buy record; design tokens, archetypes, component contracts and WCAG 2.2 AA against the engineering principles (EP-UX-*).
- **tech-delivery-practices-tooling** (CI/CD, reliability and observability, API documentation and contract tooling): G11 (the new wording of guide 5 rule 8 and the sections "Document at the point of implementation", "Generate the human and machine interfaces", "Language independence"), the gates BE-G1 to BE-G9 and FE-G1 to FE-G8 as CI checks, reproducible generation, OpenAPI dialect pinning, G7's non-functional and observability parts.
- **tech-experimentation-innovation** (research and experiments, portability and migration methods, sandboxes): the method for reverse engineering Positivity into an ontology (spec section 17 and frontend 15: the old code is evidence, not authority), how the pilot slices are chosen and measured, and what the new Positivity repository needs from these guidelines.
- **bss-data-management-security** (cross-team input, Business Support's policies bind): G8, the audit and security parts of G7, the threat model (spec 14), sensitive data in logs, URLs and browser storage, identity provider and tenant isolation. Say which of your policies apply as they are and what is missing.

## Questions

1. **Gaps.** For each gap in your part: confirm, correct or drop it, and add any the list misses (number new ones G16 onward, with your agent name).
2. **Guideline wording.** For each guide, step, template field or schema type your part touches: the exact text you would add or change, short, tagged *Proposed*, with the source it rests on. Guides likely touched: 5, 8 (steps 10, 15, 16, 18, 19, 20, 22), 9, 1, 3, 6, the README rules list (a new rule 27 if one is needed), the template and the schema README.
3. **Conflicts.** Each point where a specification disagrees with an approved standard, a recorded decision or another guide, and your recommended answer with lettered options.
4. **Questions for The Board.** Only where the answer would change a guide's rule, a layer's shape or who owns something. Lettered options and a recommendation.

For your answer as a whole, set out: your **position**; the **interest** it protects; your **hard constraints**, each with its source; and **what would change your mind**.

## Output

Write your full answer to `ontologies/technical/domain-models/reviews/tool-implementation-spec/round-1/<your-agent-name>.md` with front matter (`id: tech:domain-model/review/tool-implementation-spec-round-1-<your-agent-name>`, `status: draft`, `owner: <your domain>`, `version: 0.1.0`). Edit no other file. Reply with at most 250 words: your position, your hard constraints, the gaps you added, and your questions for The Board in one line each.

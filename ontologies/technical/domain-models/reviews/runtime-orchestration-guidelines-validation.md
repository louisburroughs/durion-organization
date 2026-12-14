---
id: tech:domain-model/review/runtime-orchestration-guidelines-validation
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.1.0
---

# Validating the runtime orchestration proposal before it changes the product-ontology guidelines

The Board wants the guidelines in [`guidelines/product-ontology/`](../../../../guidelines/product-ontology/README.md) to carry what the [runtime orchestration proposal](../../rag/sources/architecture-proposals/ontology-driven-ai-orchestration-v2.md) adds, starting with guide 5 (contracts and tools) and guide 8 (how to build). The comparison already made is in the [addendum](semantic-tooling-addendum-runtime-orchestration.md). This note lists the steps that must be finished before any guideline text changes. **It changes no guideline and records no decision.**

## Status (14 December 2026)

Steps 1 to 4 and 7 are done; steps 5 and 6 were covered inside step 3.

- **Step 1:** the research note [`tech:rag/research-note-runtime-orchestration-primary-sources`](../../rag/sources/research-notes/runtime-orchestration-primary-sources.md).
- **Steps 3, 5 and 6:** the Technical agents' consensus, in [`runtime-orchestration/`](runtime-orchestration/OUTCOME.md) (the brief, the ledger, two rounds, the outcome). Each member sorted the proposal's open decisions in its round-1 file.
- **Step 4:** the consistency review, [`runtime-orchestration/STEP-4.md`](runtime-orchestration/STEP-4.md).
- **Steps 2 and 7:** The Board confirmed the outcome on 14 December 2026, chose rule 26's wording and the review's fixes (Technical domain map, Decisions from review), and decided the scripts' exit codes for Governance (Management domain map). The guideline wording still needs Standards.

## Why validation comes first

Three rules of this repository set the bar:

- **The proposal is evidence, not policy.** It sits in the Technical RAG, and the guidelines take their wording only from the operating model or a recorded decision, citing it (guidelines README, "Status"; CLAUDE.md, "Product ontology guidelines").
- **Guidelines are proposed by the Technical Team and approved by Standards** (Management Team). Each rule is marked *Established* or *Proposed*, and nothing becomes *Established* without a recorded decision.
- **The proposal itself says it is untested.** It asks for discovery, a baseline and acceptance tests before production (its §10, §11.1 and §14), and it says Jev's interface, score meaning, data handling and deployment must be checked first (its §11, item 5).

## What the proposal would touch

| Proposal part | Guideline it touches | Kind of change |
| --- | --- | --- |
| Separation of responsibilities: ontology defines, model proposes, application decides (§2, §6) | Guide 5; guide 3, "Evidence is not policy"; rules 2, 5, 9 | A new principle for runtime use, consistent with rules 5 and 9 |
| Pydantic at the boundary (§3.3) | Guide 5, contracts; guide 6, checks | A new check: payloads and model-chosen ids checked against the permitted set |
| SHACL and SPARQL (§3.4, §3.5) | Guide 6, checks; guide 8, steps 10, 18 and 20; rule 25 | Mostly already there (rule 25); adds runtime use and "a validator failure is not a report" |
| SWRL inference (§3.6) | Guide 3, "Derived edges"; guide 8, step 18 | Conflicts with The Board's decision of 11 December 2026 for this repository; a product may decide differently |
| Graph store and publication pipeline, revision fencing (§3.2, §3.2.1) | Guide 1, layout and identifiers; guide 8, steps 18 and 22 | New: a runtime projection generated from the graph; stable IRIs once shared |
| Semantic decision model (Jev) and decision catalog (§4, §5) | Guide 5; guide 8, step 22; guide 9, degree of automation (step 14) | New: bounded decisions, with abstention and fallback |
| Capability, operation and tool links (§4.2) | Guide 5; guide 8, step 18 (`Operation`, `Permission` already proposed) | Mostly already proposed for products; conflicts only with this repository's choice to keep tool facts private |
| Workflow selection and LLM bypass (§4.3) | Guide 8, step 22; guide 9 | New |
| Execution safeguards (§6.1) | Guide 5, "Keep the MCP catalog in sync"; rule 9 | Reinforces rule 9 |
| Feedback loop to the ontology (§8) | Guide 8, step 21; guide 3, change control; rule 5 | New: a decision's outcome can propose changes, never make them |
| Evaluation metrics, shadow mode, rollout by risk (§9, §10) | Guide 6, measures; guide 8, step 22 | New |
| Telemetry retention and data minimisation (§6, §12) | Guide 4 (research data rules), guide 6, record keeping | New: needs Business Support's security and privacy policies |
| ADR-0068 in `durion`, Positivity's ontology repository (Jev question tagging, accepted 30 September 2026) | None directly: evidence only (see below) | Not copied and not cited as a reference: it is checked as evidence in step 1 |

## Validation steps

Each step names who does it, what it produces, and when it is done. They run in this order because each one feeds the next.

### 1. Check the evidence

- **Who:** `research-librarian`, using only the allow-listed sites.
- **What:** confirm what the proposal's primary sources say (W3C SHACL, SPARQL 1.1 and SWRL, Pydantic strict mode, pySHACL, RDFLib, Jena), and what is publicly known about Jev: its interface, the meaning of its scores, its data handling, deployment and licence. Read ADR-0068 in `durion` as evidence of one real use: what it found, not what it chose.
- **Output:** a short research note in the Technical RAG, with each claim marked confirmed, not found, or contradicted.
- **Done when:** every source the guidelines would cite is confirmed, and every Jev point the proposal leaves open is either answered or listed as open.

### 2. Settle the conflicts with recorded decisions

The addendum lists six. Each needs one answer: does the guidance for products differ from what this repository decided for itself?

| Conflict | This repository decided | Question for products |
| --- | --- | --- |
| SWRL | Left out (The Board, 11 December 2026) | Optional for a product that needs an inference SPARQL or SHACL cannot express? |
| Graph store as main retrieval layer | Local only, never a gate, need not be Neo4j (11 and 12 December 2026) | May a product's runtime use a graph store fed from the RDF export? |
| Source of truth | `graph.yaml` only; RDF generated | Keep the same rule for products (likely yes) |
| Tool facts in the graph | Kept private to the checks (12 December 2026) | Guide 8 step 18 already proposes `Operation` and `Permission` nodes for products: confirm |
| Stable IRIs | Placeholder until shared | Required once a product's runtime reads the export? |
| n10s SHACL | Advised against | Same advice for products? |

- **Who:** The Board, after step 3's proposals.
- **Done when:** each row has a recorded answer in the Technical domain map's Decisions from review.

### 3. Get the Technical Team's proposal

- **Who:** the Technical agents in one consensus round (`team-consensus`): `tech-knowledge-engineering` (semantics, shapes, queries, inference, the decision catalog as catalog content), `tech-ai-agent-engineering` (the decision service, tool selection, LLM bypass, MCP), `tech-architecture-standards` (component sourcing: decision-model provider, RDF store, graph store, licences) and `tech-delivery-practices-tooling` (CI, shadow mode, telemetry, rollback).
- **What:** the proposed guideline wording, guide by guide, each item marked *Proposed*, with the reference it rests on. Also an answer to the addendum's two script points (a crash looks like a failing report; the shapes run without inference, and nothing says so).
- **Cross-team:** `bss-data-management-security`, because telemetry retention, data minimisation and the provider's data handling fall under Business Support's security and privacy policies, which Product Teams must accept as they are. Its answer is input, not a vote.
- **Done when:** the Technical agents agree one wording, and Data Management & Security has no objection, or its objection goes to The Board.

### 4. Check the wording against the Established rules

- **Who:** `ontology-consistency-reviewer`.
- **What:** no proposed line may weaken an *Established* rule. The ones at risk: 2 (catalog authoritative, RAG evidence), 3 (catalog before behaviour), 5 (stewards decide meaning: the feedback loop may only propose), 7 (APIs implement, do not define), 8 and 9 (OpenAPI, permissions, authorization at execution), 15 (intellectual capital: what a hosted provider may see).
- **Done when:** the reviewer reports no conflict, or each one is fixed.

### 5. Show it working before it is recommended

The guidelines rest each rule on a reference. The runtime parts have none in this repository, where nothing runs.

- **`durion` is evidence, not a reference.** ADR-0068 shows a decision model behind one interface, heuristics as fallback, local hosting, data minimisation, and rollout from off to shadow to enforce, with thresholds calibrated from shadow data. Its findings (its Changelog's bake-off and promotion records) may be weighed in step 1. The guidelines must not copy its design or point to it as the worked example: Positivity is to be improved by this ontology process, so citing it as the model would make the guidelines and the product rest on each other (The Board, 13 December 2026). The same day The Board moved the guidelines' durion appendix to the Technical RAG as evidence, turned guide 8's "Reference: durion" notes into general lessons, and replaced the Positivity examples with an invented product (Technical domain map, Decisions from review).
- **Open:** whether anything else needs a reference before the text goes in, for example the publication pipeline, the decision catalog or the feedback loop. The proposal's own phase 0 asks for a labelled evaluation corpus and a baseline. That belongs in a product, and the Product Team decides (The Board, 11 December 2026, on the plan's scope).
- **Build-time parts this repository can show:** fixing the two script points from the addendum, and writing down, beside the shapes, that they run before inference.
- **Done when:** every new *Proposed* item cites a reference or says plainly that none exists yet.

### 6. Decide what stays a product's own choice

The proposal's §12 lists 15 open architecture decisions (for example the reasoner, the graph store, the score meaning, performance budgets, telemetry retention). Most depend on the product's own system.

- **What:** sort each into one of three: the guidelines give the rule; the guidelines say "decide this per product" and name what to weigh; or the question is left out.
- **Who:** the Technical agents in step 3, confirmed by The Board.

### 7. Approve and record

- **Who:** The Board, then Standards (Management Team), which approves the guidelines.
- **What:** one decision row with the wording agreed, recorded in the Technical domain map; then the guideline edits in one pull request: guides 5 and 8 first, then guides 1, 3, 6 and 9, the rules list (a new rule if needed, with its source in "Status").
- **Knock-on effects:** CLAUDE.md's guideline paragraph, the addendum (its "Suggested next steps") and the semantic-tooling plan, if a script changes.

## What this validation does not do

- It does not change this repository's own tooling decisions. Those stand unless The Board reopens them.
- It does not build a runtime here. The organisation ontology holds no instance data and runs nothing.
- It does not copy `durion`. That repository is evidence only; Positivity will be improved by applying the guidelines to it, not the other way round.
- It does not choose a product for the guidelines. Each Product Team decides whether its product ontology uses this structure.

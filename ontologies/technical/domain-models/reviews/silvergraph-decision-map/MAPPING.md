---
id: tech:review/silvergraph-decision-map
status: draft
owner: tech:domain/ai-agent-engineering
version: 0.1
sources:
  - tech:rag/ontology-driven-ai-orchestration-v2
  - tech:rag/research-note-runtime-orchestration-primary-sources
---

# Mapping the decision model onto SilverGraph (Proposals)

**Everything below is a Proposal** from the Technical Team's AI & Agent Engineering domain (Domain agent methods, MCP tool generation, Automation & agent tooling). Nothing here is decided. It becomes a decision only when it is recorded in a "Decisions from review" table.

## Why this file exists

The Board decided on 14 December 2026 that Positivity's test results prove the decision-model technology, so no sandbox test is needed, and asked for its use to be mapped "according to the proposal". The aim, recorded in [guide 5](../../../../../guidelines/product-ontology/05-contracts-and-tools.md#runtime-decisions-over-the-ontology-proposed), is to **cut the cost of LLM calls and make responses more predictable**.

A **decision model** is a model that makes one bounded choice (pick one of these candidates, or say none fits) instead of writing free text. An **LLM** (large language model) writes free text and is the costly, less predictable step. The pattern is: the ontology finds the allowed candidates, the decision model chooses among them only when judgement is needed, and the LLM runs only where reasoning or writing is really needed.

This file maps that pattern onto **SilverGraph** (prefix `sg`), the Durion Product Team's product: this organization ontology and the tools built from it to run Durion. It follows the proposal `tech:rag/ontology-driven-ai-orchestration-v2` (sections 4, 5, 6, 7.1 and 10) and guide 5's runtime items 1 to 12.

**Where the decision model runs is not assumed.** It could run inside SilverGraph's own environment, on Durion's machines, or as a hosted service. A hosted service, such as TypeSafe's cloud Jev, is **not** assumed.

### SilverGraph today (the counts this mapping uses)

| Node set | Count |
| --- | --- |
| Teams / domains / subdomains | 4 / 29 / 114 |
| Capabilities (including 6 slots) | 711 |
| ... by mode | AI-led and human-approved 276, AI-assisted 224, deterministic 97, AI-autonomous 67, human-only 41 |
| Roles (`Actor`) | 140 |
| Journeys | 545 |
| Rules / documents / glossary concepts | 106 / 1,644 / 1,807 |
| Tool designs (operations files) | 695 |
| Operations | 3,010 (2,149 command, 848 query, 13 event); 2,139 marked open |
| Competency query templates | `dependency`, `reverse-dependency`, `impact`, `placement` in [`ontologies/_schemas/competency-queries/`](../../../../_schemas/competency-queries/) |
| Graph export and store | `scripts/export_rdf.py` (RDF export), `scripts/graph_store.py` (Oxigraph store) |

A **slot** is an abstract capability of a shared journey shape; a team's capability fills it (`is_a`). A runtime never selects a slot itself, only the capability that fills it. An **open** operation is one whose contract still has an open point.

### Evidence of the pattern

Positivity, a separate product with its own ontology, already uses the pattern. Its records are evidence only, not an example to copy: ADR-0068 (pre-LLM question tagging with a decision model) puts one typed tagging seam in front of the LLM, keeps its earlier keyword heuristics as the permanent fallback, runs each tag in shadow before enforcing it, and gives each tag its own threshold. ADR-0069 (scope graph for pre-LLM narrowing) narrows retrieval and tool choice with a generated graph, while permission checks stay first and unchanged. Both are in the `durion` repository under `docs/adr/`.

## 1. Risk classes, tied to capability mode

A capability's **mode** (its proposed degree of automation, [guide 8](../../../../../guidelines/product-ontology/08-how-to-build.md) step 14) sets the ceiling. A high score never lifts a choice above its mode (guide 5, item 5). Proposed risk classes:

| Class | What falls in it | What the decision model may do |
| --- | --- | --- |
| **R0 exact** | Deterministic capabilities (97); any choice a query or rule settles exactly | Nothing. No model is called. |
| **R1 read** | Choices that only lead to reading: routing, retrieval, the 848 query operations | Choose; enforce after shadow. |
| **R2 assisted** | AI-autonomous (67) and AI-assisted (224) capabilities, for command operations | Choose, within the mode: AI-autonomous may act; AI-assisted only prepares for a person. |
| **R3 approved** | AI-led and human-approved (276) | Propose only. A person approves every time. |
| **R4 human** | Human-only (41) | Never resolved by machine. Route to the role that owns it. |

Every class keeps the same safeguards (proposal §6.1): model output grants no permission, proves no identity and replaces no approval; authorization is checked when data is read and again when a tool runs.

## 2. The ten decision opportunities in SilverGraph

The ten rows follow the proposal's section 4 order. "New template" means a query that does not exist yet and would be written alongside the four existing ones.

| # | Decision opportunity | Where it applies in SilverGraph | Candidate source (query in words; template) | Decision type | Risk class | Fallback | How it cuts LLM cost or adds predictability |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Intent and domain resolution | 29 domains, 114 subdomains (and the 4 teams) | "Which domains and subdomains have a label, glossary term or capability matching the request's terms?" New template `domain-by-terms`; the `placement` template answers "where does X sit" once a term is known | Multi-choice (several domains allowed), with "none fits" | R1 | Ask the user which area; else the LLM interprets | The LLM stops re-reading the whole map each time; a request lands in the same subdomain every time |
| 2 | Capability and tool selection | 711 capabilities (slots resolved to their fillers), then 3,010 operations | "Capabilities `part_of` the resolved subdomains, minus slots, minus any above the caller's class; then their operations of the right kind, minus open ones." `placement` for the first step; new template `operations-for-capability` over the published revision's generated operation facts | Choice of one capability, then a deterministic pick of the operation | By the capability's mode (R0 to R4) | Unsupported-capability answer, or escalate to a person; never invent a tool | The model picks from a short, legal list; the LLM no longer reads the whole tool catalog in its prompt |
| 3 | Workflow selection and LLM bypass | 545 journeys as known workflows; 848 query operations as direct reads | "Journeys that `use` the chosen capability, with their stages in order." The `dependency` template for what a stage needs first; new template `journeys-using-capability` | Choice, plus policy (bypass only when all arguments are known and valid) | R0 / R1 for bypass; R2 to R4 never bypass a person | Run the LLM for planning, or ask for the missing argument | The biggest saving: a known question goes straight to a query and a fixed answer format, with no LLM call |
| 4 | Knowledge graph navigation | Typed capability edges (`requires`, `precedes`, `triggers`, `parallel_with`), `relates_to`, `is_a` | `dependency`, `reverse-dependency` and `impact` templates, with depth and node budgets | Ranking of branches, only when several paths fit | R1 | Deterministic expansion to the template's full answer, within budget | Fewer, bounded hops; the same question walks the same path |
| 5 | Context filtering and reranking | 1,644 documents (specifications, contracts) and 106 rules | "Documents and rules linked to the chosen capability by `documented_by` and `governed_by`." New template `context-for-capability` | Ranking | R1 | Keep the template's full list; never drop a `governed_by` rule | Smaller prompts: only the passages that matter reach the LLM |
| 6 | Context sufficiency | Same documents and rules, per capability | Required evidence is fixed by query: the capability's contract and every rule that governs it. The model judges only what the query cannot | Yes / no judgement, after the programmatic check | R1 (R3 when it gates an action) | Fetch more within budget, qualify the answer, or abstain | Stops the LLM answering on thin evidence; fewer retries |
| 7 | Entity disambiguation | 1,807 glossary concepts, 140 roles, the team lexicons (`tools/lexicon.yaml`) | "Concepts and roles whose label or term matches, with their domains." New template `term-candidates` | Ranking, then a check of the chosen id | R1; for an action, an exact id or a person's answer is required | Ask the user to choose | Known clashes resolve the same way each time, for example "the board" (board of directors) against "The Board" (the user) |
| 8 | Plan evaluation | A plan's steps against journey stages and typed edges | `dependency` and `impact` templates; the SHACL shapes and contract checks do the hard validation | Yes / no or choice, advisory only | Advisory in every class; never makes a plan executable | Hard validation decides; else ask a person | Catches a bad plan before the costly steps run |
| 9 | Response grounding | Answers that cite catalog ids | "Do the cited ids exist and support the claim?" Ids and counts checked by query; the model judges only meaning | Yes / no per claim | R1 | Qualify or abstain; never fill a gap with a guess | Predictable answers: each claim traces to a catalog id |
| 10 | Ontology and catalog improvement | Decision logs: "unknown", "ambiguous" and overridden results | Grouped by capability and term; no model choice | Analytics, then human review | R4: every change goes through the domain agents and a steward | No change | Each fix moves a judgement into the ontology, so the next request needs no model or LLM |

## 3. First candidate Decision Definitions

A **Decision Definition** is a catalog entry for a choice the runtime makes again and again (guide 8, step 16; kind `decision-definition`). The four below use the proposal's section 5 shape. Every threshold is left for a steward to approve: no figure is proposed as decided. Model and shape names (`DecisionRequestV1` and so on) are placeholders to be written.

```yaml
decision:
  id: sg:decision-definition/resolve-domain-and-subdomain
  version: "0.1"
  status: draft
  type: multi-choice
  purpose: Place a request in one or more SilverGraph domains and subdomains, or say none fits.
  risk_class: R1
  context:
    required: [requestTerms, publishedRevision]
    optional: [callerTeam]
  candidates:
    source: ontology
    queryId: domain-by-terms            # new template, to be written
    backend: RDF_SPARQL                 # over the published revision; store not assumed
    requireCompatibleSemanticRevision: true
    entityType: [Domain, Subdomain]
    allowUnknown: true
  validation:
    inputModel: DecisionRequestV1
    outputModel: DecisionResultV1
    graphShapeSet: routing-v1           # to be written
  policy:
    acceptance: steward to approve      # configurable-policy rule
    ambiguity: steward to approve
    onUncalibratedScore: ESCALATE
  fallback:
    strategy: ASK_USER_THEN_LLM
  evaluation_set: competency questions that name a domain or subdomain (to be selected)
  audit: {recordDecisionVersion: true, recordModelVersion: true, recordOntologyVersion: true, recordCandidateIdentifiers: true, recordRawUserContent: false}
```

```yaml
decision:
  id: sg:decision-definition/resolve-capability
  version: "0.1"
  status: draft
  type: choice
  purpose: Choose the capability that meets the request, among those the resolved subdomains hold.
  risk_class: by capability mode      # R4 candidates are routed, never chosen
  context:
    required: [requestTerms, resolvedSubdomains, callerRole, publishedRevision]
  candidates:
    source: ontology
    queryId: placement                  # existing template, filtered
    backend: RDF_SPARQL
    requireCompatibleSemanticRevision: true
    entityType: Capability
    filters: [notASlot, modeAllowsMachineChoice, authorizationEligibility]
    allowUnknown: true
  validation:
    inputModel: DecisionRequestV1
    outputModel: DecisionResultV1
    graphShapeSet: capability-selection-v1   # to be written
  policy:
    acceptance: steward to approve, per risk class
    ambiguity: steward to approve
    onUncalibratedScore: ESCALATE
  fallback:
    strategy: UNSUPPORTED_OR_ESCALATE_TO_OWNING_ROLE
  evaluation_set: competency questions whose expected answer is a capability (to be selected)
  audit: {recordDecisionVersion: true, recordModelVersion: true, recordOntologyVersion: true, recordCandidateIdentifiers: true, recordRawUserContent: false}
```

```yaml
decision:
  id: sg:decision-definition/select-known-journey
  version: "0.1"
  status: draft
  type: choice
  purpose: Decide whether a request matches a known journey or direct query, so the LLM can be skipped.
  risk_class: R1                        # bypass allowed only for R0 and R1 routes
  context:
    required: [resolvedCapability, extractedArguments, publishedRevision]
  candidates:
    source: ontology
    queryId: journeys-using-capability  # new template, to be written
    backend: RDF_SPARQL
    requireCompatibleSemanticRevision: true
    entityType: Journey
    filters: [allArgumentsValid, noOpenOperation, policyPermits]
    allowUnknown: true
  validation:
    inputModel: DecisionRequestV1
    outputModel: DecisionResultV1
    graphShapeSet: workflow-bypass-v1   # to be written
  policy:
    acceptance: steward to approve
    onUncalibratedScore: ESCALATE
  fallback:
    strategy: LLM_PLANNING
  evaluation_set: competency questions answered by an existing template (to be selected)
  audit: {recordDecisionVersion: true, recordModelVersion: true, recordOntologyVersion: true, recordCandidateIdentifiers: true, recordRawUserContent: false}
```

```yaml
decision:
  id: sg:decision-definition/disambiguate-term
  version: "0.1"
  status: draft
  type: ranking
  purpose: Choose which glossary concept or role a word in the request means.
  risk_class: R1                        # an action needs an exact id or the user's answer
  context:
    required: [term, resolvedSubdomains, publishedRevision]
  candidates:
    source: ontology
    queryId: term-candidates            # new template, to be written
    backend: RDF_SPARQL
    requireCompatibleSemanticRevision: true
    entityType: [Concept, Actor]
    allowUnknown: true
  validation:
    inputModel: DecisionRequestV1
    outputModel: DecisionResultV1
    graphShapeSet: term-resolution-v1   # to be written
  policy:
    acceptance: steward to approve
    ambiguity: steward to approve
    onUncalibratedScore: ESCALATE
  fallback:
    strategy: ASK_USER
  evaluation_set: glossary terms with more than one meaning (to be listed)
  audit: {recordDecisionVersion: true, recordModelVersion: true, recordOntologyVersion: true, recordCandidateIdentifiers: true, recordRawUserContent: false}
```

All four return one of the four results guide 5 item 10 names: **resolved**, **ambiguous**, **unknown** or **error**, through one decision interface (proposal §7.1). The interface never invents a score the provider does not give.

## 4. Roadmap: phases 0 to 6 for SilverGraph

The phases run in order. Each starts only when its entry condition holds. Shadow mode means the decision runs beside the current route and changes nothing.

| Phase | SilverGraph work | Entry condition |
| --- | --- | --- |
| **0. Discovery and baseline** | Record how requests are routed today (the agent sessions, the `route-to-domain-agent` skill, `scripts/journey.py`). Measure LLM calls and cost per routed request. Build the evaluation set from the competency questions with expected answers. | The Board's decision of 14 December 2026 (met). |
| **0A. Semantic foundations** | Use what exists: the RDF export, the SHACL shapes, the Oxigraph store. Add what is missing: a numbered, published revision with one pointer (guide 5), the `decision-definition` kind, the typed request and result models, the four new query templates. No graph database is assumed beyond what is chosen at step 22. | Phase 0 baseline recorded. |
| **1. Semantic routing** | Run definitions 1 (domain and subdomain) and 2 (capability) in shadow. Compare with today's routing. | A published revision passes every check; the definitions are in the catalog as drafts. |
| **2. Capability and tools** | Release generated operation and permission facts in the revision. Add the deterministic filters (mode, slot, open operation, authorization). Enforce routing for R1 only. | Phase 1 shadow results reviewed; a steward has approved the R1 thresholds. |
| **3. Known workflows and LLM bypass** | Run `select-known-journey` in shadow, then enforce for R0 and R1 routes. Measure real bypass and cost. | Phase 2 eligibility and authorization tests pass. |
| **4. Intelligent retrieval** | Add context ranking (row 5), sufficiency (row 6) and bounded navigation (row 4). | A required-evidence list per capability is fixed by query (contract plus `governed_by` rules). |
| **5. Evaluation and grounding** | Add plan evaluation (advisory) and grounding (rows 8, 9); `disambiguate-term` moves to enforce for R1. | Phase 4 shows no loss of required evidence. |
| **6. Continuous improvement** | Feed "unknown" and "ambiguous" results to the domain agents as proposed changes. Nothing is applied automatically. | Decision logs exist under Business Support's AI agent log retention policy. |

**Shadow first, by risk class:** R0 needs no shadow (no model). R1 goes from shadow to enforce first. R2 follows, within its mode. R3 stays "propose, a person approves" even after shadow. R4 never moves to machine choice. Each decision moves on its own (guide 5 item 9). A rollback path to today's routing stays open throughout (proposal §10).

## 5. What this mapping does not decide

- **Where the decision model runs** (SilverGraph's own environment, Durion's machines or hosted). Each is open; none is assumed.
- **Which provider or model.** Jev is the pattern's evidence, not a choice.
- **Build or buy.** Each runtime component (decision-model provider, RDF store, graph store, any reasoner) needs its own build-or-buy record at step 22 (guide 8): licence, data received, where it runs, cost, how to leave, and contract points.
- **Thresholds.** A steward approves each one; shadow results are evidence for that choice, never the choice.
- **Data handling.** Catalog content goes to a hosted provider only where Business Support's policies allow it: [runtime access to a published ontology](../../../../business-support/knowledge-catalog/policies/runtime-access-to-a-published-ontology.md), [data sent to a hosted AI provider](../../../../business-support/knowledge-catalog/policies/data-sent-to-a-hosted-ai-provider.md), [AI agent log retention](../../../../business-support/knowledge-catalog/policies/ai-agent-log-retention.md). Those policies bind as they are; this file does not interpret them.
- **Graph changes.** No `graph.yaml` changes; no decision-definition entries are written in a catalog yet.

Parts of this touch other agents' sides and need their agreement: the query templates and shapes (`tech-knowledge-engineering`), SilverGraph's own catalog and stewardship (`pt-product-ontology`), data sent to a provider (`bss-data-management-security`), and the step 22 records (`tech-architecture-standards`, Component sourcing).

## 6. Open questions for The Board

**Q1. What does SilverGraph's runtime serve first?**
- (a) The agent sessions in this repository (routing a question to the right domain agent and capability).
- (b) A future operations tool that Durion's teams use.
- (c) Both at once.
- *Recommendation: (a).* It exists today, so phase 0 can measure a real baseline.

**Q2. How does a runtime see the 3,010 operations?**
- (a) As new graph nodes in `graph.yaml`.
- (b) As generated operation facts released in the published revision, with availability and permission checked live (guide 5 items 1 and 11).
- (c) Not yet; select capabilities only.
- *Recommendation: (b).* It keeps the graph files unchanged and follows guide 5.

**Q3. May the 2,139 open operations be chosen by machine?**
- (a) Never, until their contract's open point is closed.
- (b) Only open query operations, for reading.
- (c) Like any other operation.
- *Recommendation: (a).* An open contract means the outcome is not yet defined, so a predictable answer is impossible.

**Q4. Who is steward for SilverGraph's decision definitions and their thresholds?**
- (a) The Durion Product Team, which owns SilverGraph, with the Technical Team advising.
- (b) The Technical Team's AI & Agent Engineering domain.
- (c) The Management Team's Standards subdomain.
- *Recommendation: (a).* The Technical Team owns practices, not execution. Needs agreement from `pt-product-ontology`.

## The Board's answers (14 December 2026)

These answers settle the open questions above. Where they differ from the Proposals, they prevail.

1. **First user: a future operations tool** that people use to run Durion, not the agents' sessions. The shadow-mode phase runs inside that tool.
2. **Operations: not yet.** Operations stay out of the graph and the published revision. The first decisions work on domains, capabilities, journeys and terms; operation and tool selection waits until it is needed.
3. **Open operations: like any other.** Being marked open does not bar an operation. The risk class and the steward's thresholds still apply.
4. **Steward: the Durion Product Team** approves each decision definition and its thresholds. AI & Agent Engineering keeps the method.

Recorded in the Technical and Product Team domain maps' Decisions from review.

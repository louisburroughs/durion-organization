---
id: tech:domain-model/review/runtime-orchestration-round-1-tech-ai-agent-engineering
status: draft
owner: Technical Team (AI & Agent Engineering)
version: 0.1.0
---

# Round 1: AI & Agent Engineering on the runtime orchestration proposal

Everything below is a **Proposal**. The orchestration document ([`tech:rag/ontology-driven-ai-orchestration-v2`](../../../../rag/sources/architecture-proposals/ontology-driven-ai-orchestration-v2.md), "the document") is evidence, not policy. Every guideline item is tagged *Proposed*. Nothing here names or copies the Positivity repository; ADR-0068 there was weighed only as a sign that a per-decision off, shadow and enforce rollout works in practice.

## Position, interest, constraints

**Position.** The guidelines should add one short *Proposed* section to guide 5, "Choosing tools at run time", and small additions to guide 8 steps 14, 20 and 22. Most of it should say "decide per product, and weigh these things". It should state only a few rules. Each of those extends a rule guide 5 already holds as *Established*: authorization is enforced when a tool runs, and filtering the tool list is not access control.

**Interest protected.** Product agents choose tools safely, whichever model provider is used. The MCP generators stay portable (my subdomain). A capability's degree of automation (guide 9, guide 8 step 14) is not quietly raised by a confidence score.

**Hard constraints.**

| Constraint | Source that makes it one |
| --- | --- |
| Authorization is checked when a tool runs. A filtered tool list does not replace it. | Guide 5, "Keep the MCP catalog in sync" (*Established*) |
| `OpenAPI.yaml` and `permissions.yaml` are the inputs for the MCP tool catalog. | Guide 5, "Generate the human and machine interfaces" (*Established*) |
| Procurement holds the AI model provider contract. Each team has its own account under it. The Technical Team selects the provider. | Technical domain map, Decisions from review, AI & Agent Engineering 7 (7 December 2026) |
| Only Business Support's security and privacy policies decide what may be sent to a hosted provider. | CLAUDE.md, context-map design rules; Business Support's data and security policy (owned by `bss-data-management-security`) |
| Mode values and the primary-mode rule. | Management domain map, Decisions from review (cited in guide 8 step 14) |
| This repository's own tool-design facts stay private, and no operation becomes a node in any of *its* graphs. | Technical domain map, Decisions from review, 12 December 2026 (group F conditions). This binds this repository only, not products. |

**What would change my mind.**
- If a product has no OpenAPI to generate from, I would accept authored operation nodes for conflict (d).
- If a provider is shown to return calibrated probabilities, I would accept a default threshold shape in the guide. I would still not accept default figures.
- If Business Support's policy forbids hosted decision providers outright, the provider item becomes a rule instead of "decide per product".

## 1. Guideline wording

### Guide 5: new section "Choosing tools at run time (Proposed)"

Add it after "Keep the MCP catalog in sync". Proposed text:

> **Choosing tools at run time (Proposed).** A product may let a model choose which capability or tool answers a request. If it does, these rules apply.
>
> 1. **Choose a capability, then a tool.** Map a request to a capability id from the ontology first. Then resolve that capability to an operation. Never map a request straight to a tool name.
> 2. **Find candidates and choose among them as two separate steps.** Exact lookups, queries and rules produce the eligible candidates. A model only ranks those candidates. A model's answer must be one of the candidate ids, or "none fits". Test each step on its own.
> 3. **Skip the model when nothing needs judgement.** Answer without a model when all of these hold: the capability is resolved exactly, every argument is validated, an approved workflow exists, and policy permits the action. If only the reply's wording needs a model, use it for that alone.
> 4. **A model's choice grants nothing.** It never grants a permission, proves who someone is, replaces an approval or overrides a business rule. Check authorization when data is retrieved and again when a tool runs. Treat tool output and retrieved text as data, never as instructions.
> 5. **The capability's mode limits what runs automatically** (guide 9). A high score never raises a capability above its mode.
> 6. **Write each decision down.** Each kind of decision has a versioned definition. It states what is decided, where candidates come from, the acceptance policy, the fallback, the budgets and what is recorded. Keep thresholds and prompts in the definition, not scattered through code.
> 7. **Thresholds are calibrated, never copied.** Set acceptance thresholds for each decision from the product's own labelled requests. Set them again after a change to the ontology, the candidate queries or the provider. If a provider gives no meaningful scores, use another evaluated policy. Never invent a confidence figure.
> 8. **Every failure has a path.** An unknown, ambiguous, invalid or timed-out result goes to an explicit fallback: the LLM, more retrieval, asking the user, or declining to act. Retries, time, tokens and graph traversal all have limits.
> 9. **Run in shadow before enforcing.** A new decision first runs alongside the existing route. It changes nothing and exposes no extra data. Move it to enforcement one decision and one risk class at a time, on measured accuracy, and keep a way back.
> 10. **Stay independent of the provider.** Call the decision provider through one interface that the product owns. Record the provider and model version on every decision. Changing provider must not change meaning or weaken a safeguard.
>
> *Source: evidence from the document (sections 4.2, 4.3, 5, 6, 6.1, 7.1, 9.2, 10); items 4 and 5 extend this guide's Established authorization rule and the mode decision. Not yet decided.*

Add to "Document at the point of implementation" (*Proposed*):

> *Proposed:* each operation also carries the id of the capability it realizes, whether it reads or writes and what it changes, and the approval its capability's mode requires. Put these in namespaced extension keys (`x-<producer>-<name>`). Volatile facts such as tool health, latency and availability stay in runtime registries, never in the ontology or OpenAPI. *Source: the document, section 4.2; OKF namespacing, guide 8 step 20.*

Needs agreement from `tech-delivery-practices-tooling`, which owns API documentation tooling.

### Guide 8

- **Step 14, new item 6 (*Proposed*):** "The mode also limits what a product's runtime may do without a person. Deterministic: the tool may be chosen and run with no model. AI-autonomous: a model may choose and run it within set limits, and the result is reviewed afterwards. AI-led and human-approved: a model may propose, and the approval always comes before anything changes. AI-assisted: a model suggests and a person chooses. Human-only: no model chooses the tool ([guide 5](05-contracts-and-tools.md))." *Source: the mode decision; the document, section 6.1.*
- **Step 20, item 4 (*Proposed* addition):** "If a product chooses tools at run time, also check two things. Every tool in the MCP catalog maps to a capability. Every write operation carries the approval its mode requires. Keep a test that a tool hidden from the list still fails authorization when it is called." *Source: guide 5 Established authorization rule.*
- **Step 22, new item 6 (*Proposed*):** "If agents choose tools at run time, add the decision definitions and a labelled set of test requests. The set includes unsupported, ambiguous, cross-domain and adversarial requests, and requests for restricted operations. Run each decision in shadow before enforcing it (guide 5)." *Source: the document, sections 5, 9.2 and 10.*

Where decision definitions live (catalog entry, or an asset under `tools/`) is a layout question. Needs agreement from `tech-knowledge-engineering`.

## 2. The six conflicts, for products

| | Options | My recommendation |
| --- | --- | --- |
| (a) SWRL | a) never; b) optional only when a needed inference cannot be written in SPARQL or SHACL, recorded as a decision; c) recommended | **b**. Mainly Knowledge Engineering's question; I defer to them on the detail. |
| (b) Runtime graph store fed from the RDF export | a) allowed: read-only, pinned to a published revision, never the source; b) forbidden; c) required | **a**. Tool selection needs to read the graph. Each decision records which revision it read. |
| (c) One authored format, RDF generated | a) yes; b) the product chooses | **a**. Outside my domain in detail. |
| (d) Operation and permission nodes in a product's graph | a) authored in `graph.yaml`, as step 18 proposes now; b) generated from `OpenAPI.yaml` and `permissions.yaml` into a separate named graph of the export, linked to capability ids; c) not in the graph, and the runtime reads the tool catalog only | **b**. The implementation is the source of truth for operations (guide 5). Authoring them by hand duplicates it and drifts. Step 18's table should change to say this. Needs agreement from `tech-knowledge-engineering`. |
| (e) Stable IRIs once a runtime reads the export | a) required; b) the product chooses | **a**. Decision audit records candidate ids. Ids that change break the audit trail. |
| (f) n10s SHACL | a) advised against; b) neutral | **a**. Outside my domain; I can live with it. |

## 3. Open decisions in the document's section 12

| Decision | In my domain? | What the guidelines should do |
| --- | --- | --- |
| Catalog extension mechanism | Yes (decision definitions) | **Decide per product.** Weigh one owner per definition, versioning, and whether the agents' index should show it. Needs `tech-knowledge-engineering`. |
| Tool registry ownership | Yes | **Rule:** stable meaning sits in the ontology and OpenAPI; runtime availability sits in an operational registry. |
| Provider deployment | Yes | **Decide per product.** Weigh Business Support's data policy, the Procurement contract, data residency, cost and portability. Rule: no sensitive context goes to a hosted provider without an approved data-handling policy. |
| Decision score semantics | Yes | **Rule:** never invent scores. Calibration is per product (guide 5, item 7). |
| Workflow representation | Partly | **Decide per product.** Weigh any engine the product already has and testability. |
| Acceptance policies | Yes | **Rule:** per decision, calibrated, and limited by mode. The figures are per product. |
| Performance budgets | Yes | **Rule:** every decision has budgets. The figures are per product. |
| Telemetry retention | Partly | **Decide per product.** Weigh audit needs and data minimisation. Default: do not record raw user content. Retention periods belong to Business Support and Management. |
| Graph representation, Neo4j, RDF and SPARQL engine, SHACL profile, SWRL, Pydantic, publication consistency | No | Outside my domain (`tech-knowledge-engineering`, `tech-delivery-practices-tooling`). One note on publication consistency: a decision must record the ontology revision it read. |

## 4. The script points

Outside my domain.

## Cross-team conflicts

None found. The provider and telemetry items touch `bss-data-management-security`: needs agreement from `bss-data-management-security`. They would change no journey stage, capability owner or specification outcome. If they are not settled, park them in the Technical domain map's open questions.

## Open questions

- **Privacy law for sending data to providers and for telemetry.** US: this depends on the states where the product's users are, and those states are not known. Canada: PIPEDA's consent and transfer rules may differ. These need research before any rule is written. Going into the EU (the AI Act, GDPR) would add duties. None of this was researched here.
- **The Jev provider.** Its interface, score meaning and data handling are not verified (the document, section 11, item 5). The guidelines must stay provider-neutral and must not name it.

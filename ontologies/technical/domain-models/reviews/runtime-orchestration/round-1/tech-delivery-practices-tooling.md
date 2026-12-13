---
id: tech:domain-model/review/runtime-orchestration-round-1-tech-delivery-practices-tooling
status: draft
owner: Technical Team (Delivery Practices & Tooling)
version: 0.1.0
---

# Round 1: Delivery Practices & Tooling

Everything below is a **Proposal**. Each guideline item is tagged *Proposed*. The orchestration proposal (`tech:rag/ontology-driven-ai-orchestration-v2`, "the proposal") is evidence, not policy.

## Position

For a product, the publication of the ontology is a **pipeline the Product Team runs**: validate, derive, validate again, then switch the live revision. The guidelines should say what that pipeline must guarantee (a failed run keeps the last good revision; every outcome is reported distinctly; generated artifacts are never edited). They should not prescribe a store, a reasoner or a decision provider. Those are per-product choices.

**Interest protected:** Product Teams can trust a green pipeline and roll back a bad revision, without the Technical Team running or gating anything.

**Hard constraints:**

1. Generated artifacts are never hand-edited; `OpenAPI.yaml` and `permissions.yaml` feed the MCP catalog, refreshed in the pipeline; authorization is enforced at execution time. Source: guide 5, *Established* sections; guide 8 step 22 item 1.
2. The authored graph is the only source; RDF is generated, never authored. Source: The Board, Technical domain map Decisions from review, 11 December 2026 (already *Proposed* in guide 8 step 18).
3. The Technical Team provides tooling; Product Teams run their own pipelines and production. Source: CLAUDE.md operating model; guide 5 "Language independence".
4. Telemetry and traces that hold personal data follow Business Support's security and privacy policies as they are. Source: CLAUDE.md context-map design rules.

**What would change my mind:** a Product Team showing that an atomic switch between representations is impossible in its stack (then "explicit fallback to the authoritative view" alone would do); or Data Management & Security setting telemetry rules that make per-product retention choices unnecessary.

## 1. Guideline wording

### Guide 5, new section after "Language independence"

> ## Publish the ontology as a revision (Proposed)
>
> When a product's runtime reads its ontology (the graph, its RDF export, a graph store or the tool catalog), publish it as a numbered revision through the delivery pipeline:
>
> 1. Generate every runtime artifact from the authored sources. Never edit one by hand.
> 2. Validate the staged revision. If the product derives facts, derive them in a separate graph and validate that view too.
> 3. Make the revision live only when every artifact it needs is ready, by switching one pointer to it. Queries name the revision they use.
> 4. A failed publication keeps the previous good revision live. Rolling back is switching the pointer back.
> 5. After a source deletion, a rule change or a mapping change, rebuild derived facts and projections; never serve a stale one for a decision that needs fresh evidence.
>
> *Source: proposal §3.2.1 (evidence); guide 5 "Keep the MCP catalog in sync" (Established).*

Add to "Proposed CI controls":

> - report a validator that crashed or timed out as a failure of its own, never as a run with findings and never as a pass;
> - when the runtime reads the RDF export, check that no identifier (IRI) in use was removed or changed without a new major version of the export.

### Guide 6 "Checks to run", new rows

| Check | When |
| --- | --- |
| Every check reports one of three outcomes: passed, findings, or could not run (crash, parse error, timeout). Only "passed" counts as a clean run *(Proposed)* | Every check |
| Publication: the staged revision validates, derived facts validate, and the previous revision stays live on failure *(Proposed)* | Every publication |
| Runtime measures: the product's chosen evaluation metrics against its baseline and its performance budgets *(Proposed)* | Before a release, and on a schedule |

### Guide 8

- **Step 10, new item 5:** "*Proposed:* give every check three exit results (0 passed, 1 findings, 2 could not run) and a time limit. A shape's promotion from warning to error counts only runs that ended in 0 or 1. *Source: the addendum's script point 1; Governance's five-clean-runs rule, 11 December 2026.*"
- **Step 14, new sentence:** "*Proposed:* for an AI-autonomous or AI-led capability, name the measure that shows it is working (for example, how often the right tool is chosen, how often it abstains) before it gets a tool in step 22. *Source: proposal §9.2 (evidence).*"
- **Step 18, item 2, add:** "Generate operation and permission nodes from `OpenAPI.yaml` and `permissions.yaml`; never author them."
- **Step 20, item 4, add:** "and, when a runtime reads the ontology, the publication checks in [guide 5](05-contracts-and-tools.md)."
- **Step 21, new item 8:** "*Proposed:* feed runtime signals back as hypotheses, not facts. A repeated violation, low confidence or a frequent fallback opens a question in the domain's open questions; it never changes the catalog by itself. *Source: proposal §8 (evidence).*"
- **Step 22, new item 6:** "*Proposed:* before a runtime uses the ontology to choose tools, set a performance budget (calls, latency, context size, retries), a set of evaluation metrics with a baseline, and a rollback path to the previous revision and to the previous way of working. *Source: proposal §9.2, §10 (evidence).*"

## 2. The six conflicts, for products

| | Options | Recommend | Why |
| --- | --- | --- | --- |
| (a) SWRL optional | (a1) optional with a revisit test; (a2) never | Outside my domain (Knowledge Engineering). Pipeline condition either way: inference runs as a publication stage, validated after, not per request by default | Proposal §7.2 |
| (b) runtime graph store from the RDF export | (b1) yes, as a rebuilt projection under revision fencing; (b2) yes, written directly; (b3) no | **b1** | One source, one way in; rollback stays a pointer switch |
| (c) one authored format, RDF generated | (c1) yes; (c2) product may author RDF | **c1** | Hard constraint 2; one generator to test |
| (d) operation and permission nodes in a product's graph | (d1) yes, generated from `OpenAPI.yaml` and `permissions.yaml`; (d2) yes, authored; (d3) no | **d1** | A product has an implementation, so the generated spec is the source; this repository's private-facts rule stays as it is, since nothing here is implemented |
| (e) stable IRIs once a runtime reads the export | (e1) required, changes versioned and checked; (e2) recommended | **e1** | The export becomes a contract; a changed IRI is a breaking change |
| (f) n10s SHACL advised against | (f1) one reference validator, others only as extra checks, never a gate; (f2) no advice | **f1** | Two reports to reconcile break the "one green means green" interest |

## 3. Open decisions in proposal §12

| Decision | Guidelines should | What to weigh |
| --- | --- | --- |
| Publication consistency | **Give a rule** (guide 5 section above) | Revision pointer, rebuild after deletion, failed run keeps last good |
| Performance budgets | **Decide per product**, but require that one is set (step 22 item 6) | Decision calls, traversal depth, latency, retries, context size |
| Telemetry retention | **Decide per product within Business Support policy**; needs agreement from `bss-data-management-security` | Audit needs, data minimization, access, retention period |
| SHACL validation profile | **Rule for outcomes only** (three outcomes, time limit); the rest is Knowledge Engineering's | Severity, entailment assumption |
| Tool registry ownership | **Rule**: static metadata generated from `OpenAPI.yaml` and `permissions.yaml`; availability and authorization checked live (guide 5, Established) | Overlaps with `tech-ai-agent-engineering` (MCP tool generation) |
| Pydantic integration | **Decide per product**: contracts versioned, generated JSON Schema checked for compatibility like OpenAPI | Existing non-Python contracts stay the source |
| Ontology representation, Neo4j, RDF/SPARQL implementation, SWRL, catalog extension, provider deployment, score semantics, workflow representation, acceptance policies | Outside my domain | Knowledge Engineering, Architecture & Standards, AI & Agent Engineering |

## 4. The two script points

**Point 1, crash looks like findings.** Mine for the exit convention and CI; the shapes runner itself sits with Knowledge Engineering's quality tooling.

- *Guidelines:* the three-outcome rule above (guide 6, guide 8 step 10).
- *This repository (Proposal; needs a Board decision before any edit):*
  - `scripts/validate_shapes.py`: catch uncaught errors in `main` and exit 2; add a `--timeout` (seconds) that exits 3. Keep 1 for findings.
  - Apply the same convention to the other validators (`validate_graphs.py`, `validate_catalog.py`, `validate_tools.py`) so every check reads alike.
  - `.github/workflows/checks.yml`: keep `continue-on-error: true` on the report steps, but write the outcome (passed, findings, could not run) to the job summary, so the five-clean-runs count reads it rather than a red or green mark. Add a `timeout-minutes` to those jobs.

**Point 2, no inference, not said.** Knowledge Engineering owns the shapes. From the pipeline side: `validate_shapes.py` should print "inference: none (asserted graph only)" in its report header, and a pipeline stage that reads `<BASE>/inferred` must be a separate, named stage. The note next to the shapes (in `ontologies/_schemas/shapes/`) is Knowledge Engineering's to write.

## Related agents consulted

Files not re-read in this round to save tokens; positions above rest on guide 5 (Established) and the addendum. Checks still owed: `tech-knowledge-engineering` (shapes, SWRL, IRIs), `tech-ai-agent-engineering` (tool registry), `bss-data-management-security` (telemetry retention).

## Open questions

- Who decides the exit-code convention for this repository's scripts: Knowledge Engineering (quality tooling) or Delivery Practices (CI)? Proposed: jointly, recorded in the Technical domain map.
- Whether Governance's five-clean-runs rule should be reworded to "five runs ending in 0".

---
id: tech:domain-model/review/runtime-orchestration-round-1-tech-architecture-standards
status: draft
owner: Technical Team (Architecture & Standards)
version: 0.1.0
---

# Round 1: Architecture & Standards on the runtime orchestration proposal

Everything below is a **Proposal**. Each guideline item is tagged *Proposed*. The orchestration document (`tech:rag/ontology-driven-ai-orchestration-v2`) is evidence, not policy. Only the Management Team's Standards subdomain makes a guideline binding (Technical domain map, "Technical standards").

## Position

Put the document into the guidelines as a **reference architecture a Product Team may adopt**, not as a rule. The guidelines should say three things:

1. **What the product ontology must give any runtime.** One authored source. Generated, read-only views. Stable identifiers once something outside the build reads them.
2. **What a runtime that reads the ontology must keep.** Finding candidates is kept apart from choosing among them. Choices go through a decision interface that works with any provider. Model output is an untrusted proposal. Authorization is checked when a tool runs.
3. **Which choices each product makes for itself, and records.** The decision-model provider, the RDF store, the graph store, the reasoner, deployment and licences. Each choice gets an ADR and a build-or-buy record.

No product, provider or library is named as the default. This repository's choices appear only in "Reference: this repository" boxes.

## Interest protected

- **Products can swap providers.** A product must be able to change its decision model, store or reasoner without changing what its ontology means (document §11.1, "provider substitution").
- **Product Teams stay autonomous.** A Product Team chooses whether to use the semantic tooling at all (Product Team domain map, 11 December 2026). The guidelines should help it choose, not choose for it.
- **Sourcing stays honest.** Nothing in the repository describes Jev's interface, scores, data handling or deployment (addendum, "What neither repository settles"). Guideline text must not assume any of them.

## Hard constraints

| Constraint | Source |
| --- | --- |
| Guidelines are proposed by the Technical Team and approved by Standards. Nothing here binds until Standards approves it. | Technical domain map (Technical standards); CLAUDE.md, "Product ontology guidelines" |
| This repository's own tooling stays as decided: no SWRL; Oxigraph, which may run in CI and is never the source; `graph.yaml` the only authored source; tool-design facts private; base IRI a placeholder. | Technical domain map, Decisions from review, 11 to 13 December 2026 |
| Using the semantic tooling is optional for a product ontology. | Product Team domain map / Technical domain map, 11 December 2026 |
| Positivity's repository is evidence only. It is not named, copied or used as an example; examples use *Plotkeeper* (`plk`). | The Board, 13 December 2026 (BRIEF) |
| Authorization is enforced when a tool runs. Filtering the tool list is not enough. | Guide 5, "Keep the MCP catalog in sync" (Established) |
| Data a provider receives must meet Business Support's security and privacy policies. | CLAUDE.md, context-map design rules |
| A licence's fit in law is `bss-legal`'s call, not mine. | Technical domain map, 12 December 2026 (Oxigraph row: "not reviewed by `bss-legal`") |

## What would change my mind

- **On SWRL:** a product shows that an inference it needs cannot be written in SPARQL or as a SHACL rule. I would then support making SWRL optional for that product, with an ADR. That is my recommendation already, so only evidence of the opposite (no product ever needs it) would move me to (a).
- **On operation nodes:** `tech-ai-agent-engineering` shows that a runtime registry generated from OpenAPI and `permissions.yaml` cannot answer the runtime's questions without nodes in the graph.
- **On the whole approach:** Standards wants a binding standard for runtimes now. I would advise against it until at least one product has run the pattern.

## 1. Guideline wording (my domain only)

### Guide 5: a new section after "Keep the MCP catalog in sync"

> ## Runtime decisions over the ontology (Proposed)
>
> A product's runtime may use its ontology to choose an intent, a capability, a workflow or a tool before, or instead of, calling an LLM. If it does:
>
> - **Find candidates first, then choose.** Exact rules, queries and filters find the candidates the ontology allows. A decision model or an LLM chooses only among them. Test the two steps separately.
> - **Use one decision interface that works with any provider.** Every result is one of *resolved*, *ambiguous*, *unknown* or *error*. A result names its provider and model version. Never assume a score is a calibrated probability, and never invent a score the provider does not give.
> - **Treat model output as a proposal.** Check every chosen id against the permitted candidates. Validate every argument against the contract. Enforce authorization when the tool runs.
> - **Read generated views, never the source.** A runtime store or index is built from the published export of the ontology. It is read-only and can be rebuilt from that export.
> - **Record each runtime choice as an ADR**, linked to the business decision it implements: provider, store, reasoner, deployment and fallback.
>
> *Source:* evidence `tech:rag/ontology-driven-ai-orchestration-v2` (§2, §6, §7.1, §11.1); guide 5, "Keep the MCP catalog in sync" (Established); Technical domain map, 11 to 13 December 2026.

Under "Language independence (Proposed)", add one line:

> The same applies to a runtime: the guidelines name what a component must do, not which product does it.

### Guide 8, step 10 (add the checks early)

Add: *Proposed:* "If the product will have a runtime that reads the ontology, decide now which checks the runtime's published views must pass before it may read them." *Source:* document §3.7, as evidence. Exit codes and timeouts are Delivery Practices' to word.

### Guide 8, step 14 (degree of automation)

Add: *Proposed:* "A deterministic capability never calls a decision model or an LLM to choose. An AI-led or AI-assisted choice records which outcomes need a person to confirm them (its acceptance policy)." *Source:* document §4.3 and §6; guide 9's modes.

### Guide 8, step 18 (knowledge graph)

- Item 2: change "an API operation, a permission" to read: "*Proposed:* operation and permission nodes are **generated** from `OpenAPI.yaml` and `permissions.yaml` once the product implements them, never authored by hand." *Source:* guide 5 (Established: OpenAPI and permissions are generated from the implementation). Needs agreement from `tech-ai-agent-engineering` and `tech-delivery-practices-tooling`.
- After the RDF paragraph, add: "*Proposed:* **once anything outside the build reads the export** (a runtime, a store, another team), its IRIs are stable and versioned. Rename a label, never an IRI." *Source:* Decision 4, 11 December 2026, extended from this repository to products.

### Guide 8, step 21 (keep it current)

Add to item 3: "*Proposed:* an ADR that replaces another is marked `superseded_by`. A runtime choice is never changed without a new ADR." *Source:* ADR practice (Technical domain map); `adr.github.io` as a candidate reference, not yet consulted in this round.

### Guide 8, step 22 (build the tools)

Add item 6: *Proposed:* "**Make a build-or-buy record for each runtime component**: the decision-model provider, the RDF store, the graph store and any reasoner. Each record covers the licence (reviewed by Legal), the data the component receives (checked against Business Support's security and privacy policy), where it runs, its cost, how to leave it, and the contract points a bought product must honour." *Source:* Component sourcing (Technical domain map); this repository's sourcing proposals in phase 8.

Add a box: "> **Reference: this repository.** The organisation ontology chose Oxigraph as its graph tool for its licence and because it loads the RDF export with no second loader (Technical domain map, 12 December 2026). It runs in CI as a report and is never the source."

### README

- Rules list: add **rule 26 (*Proposed*)**: "A runtime reads the ontology only through generated, read-only views and a decision interface that works with any provider. Model output is a proposal until it has been checked."
- "Status": add that the runtime material rests on one piece of evidence and no product has run it yet.

## 2. The six conflicts, for products

| | Options | Recommendation |
| --- | --- | --- |
| **(a) SWRL** | (a) leave it out for products too; (b) optional, only where SPARQL or SHACL cannot express the inference, with an ADR, a sourcing record for the reasoner, and derived facts kept in a separate named graph; (c) recommended | **(b).** It matches this repository's own "revisit only if" clause. |
| **(b) Graph store fed from the RDF export** | (a) yes: read-only, rebuilt from the export, versioned by revision; (b) yes, but fed from the authored source; (c) no runtime store | **(a).** One feed, from the export. The product chosen is per product, with a sourcing record. |
| **(c) One authored source, RDF generated** | (a) rule: exactly one authored source, any format; when it is not RDF, the RDF is generated and never committed; (b) YAML required; (c) per product | **(a).** The rule is "one source", not "this format". Whether a product may author RDF directly is for `tech-knowledge-engineering` to weigh. |
| **(d) Operation and permission nodes** | (a) authored by hand, as step 18 says now; (b) generated from OpenAPI and `permissions.yaml` once the product implements them, never by hand; (c) never in the graph | **(b).** Needs agreement from `tech-ai-agent-engineering`. |
| **(e) Stable IRIs** | (a) required once anything outside the build reads the export; (b) required from the start; (c) per product | **(a).** It is the same trigger as Decision 4. |
| **(f) n10s SHACL** | (a) advise against: one reference validator over one view; (b) allow as an adapter; (c) silent | **(a).** Two engines give two reports to reconcile. Name the pattern, not n10s. |

## 3. The 15 open decisions (proposal §12)

| Decision | Guidelines should | What to weigh, or why |
| --- | --- | --- |
| Ontology and graph representation | Give a rule | One authored source, generated views (conflict c). |
| Neo4j integration (generalised: runtime graph store) | Decide per product | Licence, edition, fed from the export, read-only, parity tests, hosting. Don't name Neo4j. |
| RDF and SPARQL implementation | Decide per product | Volume, concurrency, operations effort, licence. Make a sourcing record. |
| SHACL validation profile | Give a rule (one reference validator); outside my domain otherwise | Profile and severity are `tech-knowledge-engineering`'s. |
| SWRL reasoner and profile | Decide per product (conflict a) | Licence, supported profile, closure limits, the cost of running it. |
| Pydantic integration | Outside my domain | `tech-knowledge-engineering`. |
| Publication consistency | Give a rule, details per product | A view is published only as a whole, checked revision, and can be rebuilt and rolled back. How fresh it must be is per product. |
| Catalog extension mechanism | Outside my domain | `tech-knowledge-engineering`. |
| Tool registry ownership | Give a rule (already Established) | The registry is generated from OpenAPI and `permissions.yaml`. Who owns it is `tech-ai-agent-engineering`'s. |
| Provider deployment | Decide per product | Privacy, where data is stored, cost, availability, portability, exit, licence. Privacy and storage location are `bss-data-management-security`'s. |
| Decision score semantics | Give a rule | Never assume calibration, never invent a score. How to calibrate is per product. |
| Workflow representation | Decide per product | Whether a workflow engine already exists, typed services, how much is declared. |
| Acceptance policies | Decide per product | Link each policy to the capability's mode (guide 9). |
| Performance budgets | Decide per product, with no figures | The document's figures are illustrative (its §11.1). |
| Telemetry retention | Leave to policy | `bss-data-management-security` and records retention. The guideline points to their policy. |

## 4. The script points

Outside my domain (Knowledge Engineering and Delivery Practices).

## Proposals (labelled)

- **Rule 26 and the new guide 5 section** above build on the document §6 and §7.1 and on guide 5's Established authorization rule. To adopt them: the Technical Team's consensus, then approval by Standards (`mgmt-shared-operations`).
- **A runtime component sourcing record** (step 22, item 6) builds on this repository's phase 8 sourcing proposals. To adopt it, the record's fields need agreement from `bss-legal` (licence review), `bss-data-management-security` (data handling) and `bss-procurement-advisory` (vendor advice).

## Cross-team conflicts

- None found in this round. Step 18 item 2 (operation nodes authored) and the repository's group F condition 4 are not a conflict: condition 4 covers this repository only. A change to step 18 still needs agreement from `tech-ai-agent-engineering`. It would change no journey's stages, capability owner or specification outcome. If it is disputed, park it in the Technical domain map's open questions.

## Open questions and knock-on effects

- **Data sent to an outside decision-model provider.** Which US state privacy laws apply depends on where a product's customers and their data are. The states are not known, so this stays open. In Canada, cross-border transfer under federal privacy law may matter. No research was done in this round. This is for `bss-data-management-security`.
- **Jev.** Its licence, interface and data handling are not verified (document §11, item 5). No guideline text should rest on them.
- **Knock-on files:** `guidelines/product-ontology/05-contracts-and-tools.md`, `08-how-to-build.md` (steps 10, 14, 18, 21, 22), `README.md` (rules list and "Status"), possibly `09-capabilities-and-roles.md` (acceptance policy per mode).

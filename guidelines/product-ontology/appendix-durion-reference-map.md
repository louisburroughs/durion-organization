# Appendix: durion reference map

[durion](https://github.com/louisburroughs/durion) is the Positivity workspace: the hub for its ADRs, domain business rules, delivery capabilities, agent configuration and a generated navigation index. Its runtime assistant material lives in [durion-positivity-backend](https://github.com/louisburroughs/durion-positivity-backend).

This appendix records what reverse engineering durion as a product ontology found, so that [guide 8](08-how-to-build.md) can point to real examples. It is a **reference only**:

- durion is not a model to copy. It predates these guidelines, follows OKF v0.2 rather than v0.3, and mixes current, stale, generated and historical material.
- Nothing here asks for a change to durion.
- The facts were read on 2026-12-02 (durion `7506711`, backend `f1b5223`). Counts drift; check before relying on one.

## Artifact map

Where each kind of durion artifact would go in a product ontology built with guide 8. "Authority" is what the artifact is today, not what it claims to be.

| durion artifact | What it holds | Authority today | Becomes (guide 8 step) |
| --- | --- | --- | --- |
| `domains/<domain>/` (17) | One folder per business domain | Mixed | Domain concepts (3) |
| `domains/*/index.md` with `type: Domain Guide` | A curated index of the domain's documents with their status | Navigation | Folder `index.md` content (14) |
| `domains/*/.business-rules/DOMAIN_MODEL.md` | Entities, fields, state rules | Proposal; partly stale | Entity concepts and state models (5, 8) |
| `domains/*/.business-rules/AGENT_GUIDE.md` | "Normative" rules and a decision index | Unapproved; mixes business and technical | Policies, invariants, decisions; technical items to ADRs or standards (8) |
| `domains/*/.business-rules/DOMAIN_NOTES.md` | Each decision's alternatives, reasoning, owner recommendation | Proposal | Decision concepts (DDRs) (8) |
| `domains/*/.business-rules/*_STATE_MACHINE.md`, `*_WORKFLOW.md` | Lifecycles, mostly described through the implementing enum | Mixed | State-model concepts (8) |
| `domains/*/.business-rules/BACKEND_CONTRACT_GUIDE.md` | Curated capability contracts, with `draft` / `stable-for-ui` markers | Contract | Capability contracts (11) |
| `domains/*/.business-rules/BACKEND_API_REFERENCE.generated.md` | Generated API listing | Generated | Not carried over; regenerate from OpenAPI (12) |
| `domains/*/.business-rules/CROSS_DOMAIN_INTEGRATION_CONTRACT(S).md` | What a domain needs from others | Draft | Cross-domain contracts (11) |
| `domains/*/.business-rules/PERMISSION_TAXONOMY.md` | Permission names per domain | Tool artifact | `tools/` (12) |
| `domains/*/.business-rules/ERROR_CODES.md` | Error codes | Contract | `contracts/errors.md` (11) |
| `domains/*/.business-rules/STORY_VALIDATION_CHECKLIST.md` | Checks a story must pass | Quality | Agent contract checks (13) and ontology checks (14) |
| `domains/*/*-questions.*` (9 domains) | Open and answered clarification questions | Working notes | Open questions in domain concepts; answered ones to decisions (3, 8) |
| `domains/*/reference/`, `docs/ediwheel/` | Bookkeeping, inventory-control and vehicle-data references; tyre-distribution interface specifications | Evidence | RAG (9) |
| `domains/*/comp-*.md`, `plan-odoo-parity-*.md` | Comparisons with a competitor and parity plans | Evidence | RAG, kind `competitor-analysis` (9) |
| `domains/*/.research/` | Research findings and gate decisions | Evidence | RAG, kind `research-note` (9) |
| `domains/*/.ui/*.wf.md` (188) | Generated wireframes per frontend story, with generation metadata | Historical | Assets linked from specifications, or archive (7) |
| `domains/*/archive/` | Superseded reports and plans | Historical | Deprecated concepts or left out (2, 15) |
| `docs/capabilities/CAP-*/` (62) | Delivery capabilities: manifests linking issues, wireframes, rules, contracts; worksets listing operation ids; story files | Delivery records | Capability concepts and specifications (7) |
| Story files (199; Gherkin in 30) | Intent, actors, preconditions, rules, data, acceptance criteria | Proposal | Specifications and `.feature` files (7) |
| `docs/journeys/` | Persona reconciliation, journey seed, gap detection | Draft | Actor and journey concepts (6) |
| `docs/adr/` (about 80) | Architecture decisions with OKF front matter | Accepted (most) | `adr/`, linked from the catalog |
| `docs/architecture/AUTHORIZATION_MODEL.md` | The six access terms | Accepted with ADR-0079 | Glossary (5) |
| `knowledge-catalog/` | Generated OKF v0.2 pointer index over ADRs, domains, modules, platform documents | Generated | Folder `index.md` files (14) |
| `scripts/generate-knowledge-catalog.py` pins | Owner decisions on which domain owns a module | Decisions in code comments | Domain concepts (3) |
| `.claude/agents/domains/` (17) | Domain agent definitions | Agent configuration | Agent contracts (13) |
| Backend `pos-*/openapi.yaml`, `permissions.yaml` | Generated API descriptions; permission catalogs | Tool artifact | `tools/` (12) |
| Backend `pos-security-service/.../capabilities/*.yaml` | Access capabilities: job-shaped permission bundles | Tool artifact | `tools/access-capabilities/` (12) |
| Backend `pos-mcp-server/.../rag/` (50) | Assistant documents with RAG id, scope and required permissions, verified against code | Evidence | RAG, kind `product-help` (9) |
| Backend `pos-mcp-server/.../scope-graph/entities.yaml` | Entity lexicon: terms in three languages, identifiers, relations, schemas, tools, screens | Hand-curated runtime data | Evidence for the glossary and graph; generated lexicon (5, 10, 12) |

## What reverse engineering found

These are the patterns guide 8 is written to avoid or keep.

### Keep

- **Traceability records.** Capability manifests that link issues, wireframes, rules, contracts and operation ids.
- **Decision reasoning.** Each decision's alternatives, reasons and implications are written down.
- **Verified product facts.** Assistant documents note which code each statement was checked against.
- **Multilingual terms.** The entity lexicon gives every entity terms in English, French and Spanish.
- **Generated, never hand-edited.** OpenAPI specs, permission manifests and the navigation index are regenerated, with checks for format and freshness.
- **History with a purpose.** A domain index says what each historical report is still good for.

### Avoid

| Finding | Why it matters | Guide 8 answer |
| --- | --- | --- |
| No named human stewards; agents described as the "final authority" on their domains, with no record of a person accepting, rejecting or deferring | The agent's expertise is right, but nothing shows who is accountable for each decision | Steps 1, 13 |
| Decisions and rules carry no status, approver or date | Nothing distinguishes a proposal from accepted meaning | OKF `status` and `verified` (step 8) |
| Business decisions mixed with engineering standards in one index | Agents treat a logging rule and a business policy alike | Rule kinds; ADRs for technical choices (step 8) |
| Stale statements read as current (retired frontend frameworks, a retired tenancy field) | In OKF, no `status` means `stable` | Currency in the inventory (step 2) |
| "Knowledge catalog" names a generated pointer index | The guidelines use the term for the authoritative content | Indexes are `index.md` files (step 14) |
| One word, "capability", with three meanings | Specifications and access reviews talk past each other | Separate terms (step 5) |
| Domain boundaries decided in a generator's configuration | Boundary decisions are invisible to stewards | Domain concepts (step 3) |
| No glossary, no core/supporting/generic classification, no product knowledge graph | The first three outputs of the lifecycle are missing | Steps 3, 5, 10 |
| Gherkin inline in story Markdown, in a minority of stories | Specifications can't be run or traced | `.feature` files per capability (step 7) |
| Evidence scattered and unlabelled | Comparisons and research can be mistaken for requirements | RAG kinds and Reference concepts (step 9) |
| A domain named like the product (`positivity`), and a domain with two names (`workexec`, "Work Order") | Ambiguous ids and search results | Naming in the domain map (step 3) |
| Non-namespaced extension keys (`adr_status`, `doc_status`) | OKF v0.3 asks for `x-<producer>-<name>` | `x-durion-` keys |

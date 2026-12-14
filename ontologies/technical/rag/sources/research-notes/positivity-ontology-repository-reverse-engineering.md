---
id: tech:rag/research-note-positivity-ontology-repository-reverse-engineering
kind: research-note
status: draft
owner: TBD
reviewed: 2026-12-02
journeys: []
---

> **Evidence, not policy, and not a model to copy.** What reverse engineering the `durion` repository, Positivity's ontology repository, as a product ontology found, read on 2026-12-02 (durion `7506711`, backend `durion-positivity-backend` `f1b5223`). Counts drift; check before relying on one. It decides nothing and asks for no change to durion. Moved here from the product-ontology guidelines' appendix on 13 December 2026 (The Board): the guidelines may weigh it as evidence but do not point to Positivity as their example, because Positivity is to be improved by applying the guidelines, and citing it as the model would make the two rest on each other.

# Reverse engineering Positivity's ontology repository (durion)

[durion](https://github.com/louisburroughs/durion) is Positivity's ontology repository, which is to be fixed by applying the product-ontology guidelines; its name is the repository's, not the company's (Durion, the company, manages all the repositories). It is the hub for Positivity's ADRs, domain business rules, delivery capabilities, agent configuration and a generated navigation index. Its runtime assistant material lives in [durion-positivity-backend](https://github.com/louisburroughs/durion-positivity-backend). It predates the product-ontology guidelines, follows OKF v0.2 rather than v0.3, and mixes current, stale, generated and historical material.

## Artifact map

Each kind of durion artifact found, what it holds and what authority it had when read (not what it claims to be). Where each would go in Positivity's own ontology is for Positivity's Product Team to decide, not this note.

| durion artifact | What it holds | Authority when read |
| --- | --- | --- |
| `domains/<domain>/` (17) | One folder per business domain | Mixed |
| `domains/*/index.md` with `type: Domain Guide` | A curated index of the domain's documents with their status | Navigation |
| `domains/*/.business-rules/DOMAIN_MODEL.md` | Entities, fields, state rules | Proposal; partly stale |
| `domains/*/.business-rules/AGENT_GUIDE.md` | "Normative" rules and a decision index | Unapproved; mixes business and technical |
| `domains/*/.business-rules/DOMAIN_NOTES.md` | Each decision's alternatives, reasoning, owner recommendation | Proposal |
| `domains/*/.business-rules/*_STATE_MACHINE.md`, `*_WORKFLOW.md` | Lifecycles, mostly described through the implementing enum | Mixed |
| `domains/*/.business-rules/BACKEND_CONTRACT_GUIDE.md` | Curated capability contracts, with `draft` / `stable-for-ui` markers | Contract |
| `domains/*/.business-rules/BACKEND_API_REFERENCE.generated.md` | Generated API listing | Generated |
| `domains/*/.business-rules/CROSS_DOMAIN_INTEGRATION_CONTRACT(S).md` | What a domain needs from others | Draft |
| `domains/*/.business-rules/PERMISSION_TAXONOMY.md` | Permission names per domain | Tool artifact |
| `domains/*/.business-rules/ERROR_CODES.md` | Error codes | Contract |
| `domains/*/.business-rules/STORY_VALIDATION_CHECKLIST.md` | Checks a story must pass | Quality |
| `domains/*/*-questions.*` (9 domains) | Open and answered clarification questions | Working notes |
| `domains/*/reference/`, `docs/ediwheel/` | Bookkeeping, inventory-control and vehicle-data references; tyre-distribution interface specifications | Evidence |
| `domains/*/comp-*.md`, `plan-odoo-parity-*.md` | Comparisons with a competitor and parity plans | Evidence |
| `domains/*/.research/` | Research findings and gate decisions | Evidence |
| `domains/*/.ui/*.wf.md` (188) | Generated wireframes per frontend story, with generation metadata | Historical |
| `domains/*/archive/` | Superseded reports and plans | Historical |
| `docs/capabilities/CAP-*/` (62) | Delivery capabilities: manifests linking issues, wireframes, rules, contracts; worksets listing operation ids; story files | Delivery records |
| Story files (199; Gherkin in 30) | Intent, actors, preconditions, rules, data, acceptance criteria | Proposal |
| `docs/journeys/` | Persona reconciliation, journey seed, gap detection | Draft |
| `docs/adr/` (about 80) | Architecture decisions with OKF front matter | Accepted (most) |
| `docs/architecture/AUTHORIZATION_MODEL.md` | The six access terms | Accepted with ADR-0079 |
| `knowledge-catalog/` | Generated OKF v0.2 pointer index over ADRs, domains, modules, platform documents | Generated |
| `scripts/generate-knowledge-catalog.py` pins | Owner decisions on which domain owns a module | Decisions in code comments |
| `.claude/agents/domains/` (17) | Domain agent definitions | Agent configuration |
| Backend `pos-*/openapi.yaml`, `permissions.yaml` | Generated API descriptions; permission catalogs | Tool artifact | `tools/` (12) |
| Backend `pos-security-service/.../capabilities/*.yaml` | Access capabilities: job-shaped permission bundles | Tool artifact | `tools/access-capabilities/` (12) |
| Backend `pos-mcp-server/.../rag/` (50) | Assistant documents with RAG id, scope and required permissions, verified against code | Evidence | RAG, kind `product-help` (9) |
| Backend `pos-mcp-server/.../scope-graph/entities.yaml` | Entity lexicon: terms in three languages, identifiers, relations, schemas, tools, screens | Hand-curated runtime data | Evidence for the glossary and graph; generated lexicon (5, 10, 12) |

## What reverse engineering found

Patterns a real product builds up, which the product-ontology guidelines take into account. The last column names the guide 8 step that answers each finding.

### Keep

- **Traceability records.** Capability manifests that link issues, wireframes, rules, contracts and operation ids.
- **Decision reasoning.** Each decision's alternatives, reasons and implications are written down.
- **Verified product facts.** Assistant documents note which code each statement was checked against.
- **Multilingual terms.** The entity lexicon gives every entity terms in English, French and Spanish.
- **Generated, never hand-edited.** OpenAPI specs, permission manifests and the navigation index are regenerated, with checks for format and freshness.
- **History with a purpose.** A domain index says what each historical report is still good for.

### Avoid

| Finding | Why it matters | Guide 8 step that answers it |
| --- | --- | --- |
| No named human stewards; agents described as the "final authority" on their domains, with no record of a person choosing or approving | The agent's expertise is right, but nothing shows which person made each decision | Steps 2, 9 |
| Decisions and rules carry no status, approver or date | Nothing distinguishes a proposal from accepted meaning | OKF `status` and `verified` (step 16) |
| Business decisions mixed with engineering standards in one index | Agents treat a logging rule and a business policy alike | Rule kinds; ADRs for technical choices (step 16) |
| Stale statements read as current (retired frontend frameworks, a retired tenancy field) | In OKF, no `status` means `stable` | Currency in the inventory (step 3) |
| "Knowledge catalog" names a generated pointer index | The guidelines use the term for the authoritative content | Indexes are `index.md` files (step 20) |
| One word, "capability", with three meanings | Specifications and access reviews talk past each other | Separate terms (step 8) |
| Domain boundaries decided in a generator's configuration | Boundary decisions are invisible to stewards | Domain concepts (step 5) |
| No glossary, no core/supporting/generic classification, no product knowledge graph | The first three outputs of the lifecycle are missing | Steps 5, 8, 18 |
| Gherkin inline in story Markdown, in a minority of stories | Specifications can't be run or traced | `.feature` files per capability (step 15) |
| Evidence scattered and unlabelled | Comparisons and research can be mistaken for requirements | RAG kinds and Reference concepts (step 17) |
| A domain named like the product (`positivity`), and a domain with two names (`workexec`, "Work Order") | Ambiguous ids and search results | Naming in the domain map (step 5) |
| Non-namespaced extension keys (`adr_status`, `doc_status`) | OKF v0.3 asks for `x-<producer>-<name>` | `x-durion-` keys |

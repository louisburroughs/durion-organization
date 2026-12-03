# 8. How to build a product ontology, step by step

Guides 1 to 7 say what a product ontology must contain and who decides. This guide says **how to build one**, in order, whether you start from nothing or from an existing product whose knowledge is spread across documents, code and agent configuration.

The ontology is written in the **[Open Knowledge Format (OKF) v0.3](https://github.com/open-knowledge-format/open-knowledge-format/blob/main/SPEC.md)**: a directory of Markdown files with YAML front matter, which people can read without tools and agents can parse without an SDK. Guide 1 already says the catalog is "Markdown / OKF"; this guide applies OKF to the whole ontology and shows how its fields carry the provenance, status, stewardship and approval history that [guide 6](06-quality.md) asks for. Where OKF and a house convention differ, this guide follows OKF and says how the house convention maps to it.

Each step ends with a short **Reference** note on durion, the Positivity workspace. durion was not built as a product ontology and is not a model to copy: it predates these guidelines, follows an older OKF version (v0.2) and mixes generated, current and historical material. It is useful because it shows what a real product accumulates and where reverse engineering gets hard. The [durion reference map](appendix-durion-reference-map.md) lists its artifacts against the layers.

Every step is guidance on applying guides 1 to 6. Where this guide adds to them, the addition is marked **Proposed** and follows the same rules as any proposed rule: follow it unless your team has a reason not to, and record that reason.

## Contents

- [The ontology as an OKF bundle](#the-ontology-as-an-okf-bundle) (read this first)
- Phase 1, set up: [1. Name it](#step-1-name-the-ontology-its-stewards-and-its-bundle) · [2. Inventory](#step-2-inventory-what-already-exists)
- Phase 2, model the domain: [3. Domain map](#step-3-draw-the-domain-map) · [4. Context map](#step-4-draw-the-context-map) · [5. Glossary](#step-5-start-the-glossary) · [6. Actors and journeys](#step-6-describe-actors-and-journeys)
- Phase 3, capture meaning: [7. Capabilities and specifications](#step-7-organize-capabilities-and-write-specifications) · [8. Rules, decisions, states](#step-8-classify-rules-record-decisions-and-model-states) · [9. Evidence](#step-9-gather-the-evidence)
- Phase 4, connect and expose: [10. Graph](#step-10-build-the-knowledge-graph) · [11. Contracts](#step-11-write-the-contracts) · [12. Tools](#step-12-produce-the-tool-artifacts)
- Phase 5, operate: [13. Agents](#step-13-scope-the-domain-agents) · [14. Index and check](#step-14-index-and-check-the-bundle) · [15. Keep it current](#step-15-keep-it-current)
- [Checklist](#checklist)

The steps are a discovery sequence, not a waterfall ([guide 2](02-lifecycle.md)). Do them roughly in order the first time, then loop: each pass through steps 3 to 12 sharpens the others.

---

## The ontology as an OKF bundle

*Proposed.* The whole ontology folder is one OKF bundle. Its root `index.md` declares the OKF version. Every piece of knowledge (a domain, a term that needs more than a line, a capability, a rule, a decision, a contract, a RAG text copy) is an OKF **concept**: one Markdown file whose front matter has a `type`. Everything else is an **asset** or a plain file that OKF consumers skip:

| File | What OKF makes of it |
| --- | --- |
| `*.md` with a `type` in its front matter | A concept |
| `index.md`, `log.md` | Reserved: directory listing and change history, never concepts |
| `README.md` and other `.md` without `type` | Not part of the knowledge; skipped |
| `graph.yaml`, `manifest.yaml`, `*.feature`, `openapi.yaml`, diagrams, PDFs | Assets that concepts link to |

### Layout

This is the layout from [guide 1](01-structure.md). Lines marked `+` are Proposed additions; each is explained in the step that fills it.

```
<product>-ontology/                 the bundle root
  index.md                          OKF bundle metadata and listing (step 1)
  log.md                            dated history of changes (step 15)
  README.md                         for people: scope, team, stewards, prefix
  domain-models/
    domain-map.md                   core, supporting and generic domains
    context-map.md                  bounded contexts, relationships
    domains/<domain>.md           + one concept per domain (step 3)
    actors/<actor>.md             + personas and external actors (step 6)
    journeys/<journey>.md         + journeys and their stages (step 6)
    diagrams/                       Graphviz sources and rendered SVGs
  rag/
    manifest.yaml                   every source, with provenance and licence
    sources/<slug>.md               text copies as Reference concepts, beside the originals
  knowledge-graph/
    graph.yaml                      typed nodes and edges (step 10)
  knowledge-catalog/
    glossary.md                     the ubiquitous language
    concepts/<slug>.md            + terms that need more than a glossary line
    entities/<slug>.md            + business entities
    capabilities/<slug>.md        + one per capability: the traceability record (step 7)
    specifications/<slug>.md        one per capability, linking its .feature files
    specifications/<slug>/*.feature
    policies/  invariants/  state-models/
    decisions/                      DDRs
  contracts/
    <slug>.md                     + capability and cross-domain contracts (step 11)
    errors.md                     + the product's error vocabulary
  tools/                            OpenAPI.yaml, permissions.yaml, generated MCP catalog
    access-capabilities/          + job-shaped bundles of permissions (step 12)
  agents/<domain>.md              + one contract per domain agent (step 13)
adr/                                architecture decisions, linked from the catalog
```

### Identifiers: the path is the id

OKF identifies a concept by its path in the bundle, without `.md`. *Proposed:* the ontology id `<prefix>:<kind>/<slug>` and the concept path are the same thing, written two ways. The prefix names the bundle; the kind names a fixed folder; the slug is the file name.

| Kind | Concept path | OKF `type` |
| --- | --- | --- |
| `domain` | `/domain-models/domains/<slug>.md` | `Domain` |
| `actor` | `/domain-models/actors/<slug>.md` | `Actor` |
| `journey` | `/domain-models/journeys/<slug>.md` | `Journey` |
| `concept` | `/knowledge-catalog/concepts/<slug>.md` | `Concept` |
| `entity` | `/knowledge-catalog/entities/<slug>.md` | `Entity` |
| `capability` | `/knowledge-catalog/capabilities/<slug>.md` | `Capability` |
| `specification` | `/knowledge-catalog/specifications/<slug>.md` | `Specification` |
| `policy` | `/knowledge-catalog/policies/<slug>.md` | `Policy` |
| `invariant` | `/knowledge-catalog/invariants/<slug>.md` | `Invariant` |
| `state-model` | `/knowledge-catalog/state-models/<slug>.md` | `State Model` |
| `decision` | `/knowledge-catalog/decisions/<slug>.md` | `Decision` |
| `contract` | `/contracts/<slug>.md` | `Capability Contract` or `Cross-Domain Contract` |
| `rag` | `/rag/sources/<slug>.md` | `Reference` |

So `wks:decision/inventory-adjustment-approval` **is** `/knowledge-catalog/decisions/inventory-adjustment-approval.md`, and a reader or a script can go from one to the other without a lookup. The graph, contracts, tests and tool metadata use the `<prefix>:<kind>/<slug>` form; links inside the bundle use the path.

Ids are still stable ([guide 1](01-structure.md)): rename the `title`, never the file. When a concept really must move, OKF's rule applies: leave a short concept at the old path with `status: deprecated` and `superseded_by` pointing at the new one, so old links and stored ids keep working.

Graph nodes for things that are not knowledge documents (a single state, an API operation, a permission, an event) have no concept file. Their `sources` point at the concept or asset that defines them (step 10).

### Front matter

Use OKF's fields for everything OKF defines, and namespaced extension keys for the rest. OKF says future versions will never define keys that start with `x-`; *Proposed:* Durion products use `x-durion-`.

```yaml
---
type: Policy                                   # REQUIRED by OKF
title: Inventory adjustments above the threshold need a second person
description: An adjustment at or above the approval threshold posts only after someone other than its author approves it.
tags: [inventory, adjustments, approval]
status: stable                                 # draft | stable | deprecated
generated: { by: "human:jdoe", at: "2026-12-01T15:00:00Z" }
verified:
  - { by: "human:asmith", at: "2026-12-02T10:30:00Z" }     # the steward's approval
sources:
  - id: ddr
    resource: ../decisions/inventory-adjustment-approval.md
    title: Adjustment approval decision
  - id: sox-guide
    resource: /rag/sources/internal-control-guide.md
    title: Internal control guide
    author: "team:business-support-finance"
stale_after: "2027-06-01"
x-durion-steward: "human:asmith"
x-durion-rule-kind: application-policy         # step 8
x-durion-scope: [inventory]
---
```

How OKF carries the record-keeping fields of [guide 6](06-quality.md):

| Guide 6 asks for | OKF field |
| --- | --- |
| Stable id | The path (above) |
| Typed relationships | The knowledge graph (step 10). OKF links are untyped by design, and OKF has deferred typed relationships. |
| Provenance | `sources`, with a `[^id]` footnote on each claim that needs attribution |
| Status | `status` (mapping below) |
| Scope | `tags` and `x-durion-scope` |
| Owner / steward | `x-durion-steward`, written as an OKF actor (`human:<id>` or `team:<id>`) |
| Approval history | `verified`: each human confirmation, kept as history |
| Freshness | `stale_after` (an absolute date; "check again", not "false") |

### Status: how the house words map to OKF

*Proposed, agreed for this guide; [guide 6](06-quality.md) and the [catalog-entry template](../../ontologies/_templates/catalog-entry.md) still use the house words and should be brought into line.* OKF has three status values and derives trust from `verified`. The four house statuses map to them like this:

| House status | OKF fields | OKF trust tier |
| --- | --- | --- |
| `draft` (being worked out) | `status: draft` | unverified |
| `proposed` (ready for the steward) | `status: draft`, with `sources` and no current human `verified` event | unverified or machine-confirmed |
| `accepted` | `status: stable`, with a current `verified` event from the steward as `human:<id>` | human-reviewed |
| `accepted` under delegation (step 13) | `status: stable`, with a current `verified` event from the domain agent, and `x-durion-delegated-by` naming the person who deferred to it | machine-confirmed |
| `retired` | `status: deprecated`, with `superseded_by` when there is a replacement | — |

Two OKF rules make this safe in a corpus that agents edit:

- A verification counts only if it is **at or after `generated.at`**. When anyone, person or agent, changes the meaning of an accepted entry, its trust tier falls until the steward confirms it again. A formatting fix does not change `generated.at`.
- Only a `human:` actor earns *human-reviewed*. A `team:` or `process:` verification is *machine-confirmed*. So an agent may write and update entries, but an entry is *human-reviewed* only when a named person has verified it.

An agent that writes an entry sets `generated.by` to its own actor (`<tool>/<model>`). It adds a `verified` event for itself only when a person has deferred that decision to it for the session (step 13), and then the entry stays *machine-confirmed* until a person verifies it.

---

## Phase 1: Set up

### Step 1. Name the ontology, its stewards and its bundle

**Outputs:** `index.md` (bundle root), `README.md`

1. Choose a name and a short prefix (for example `wks` for Workshop, Positivity's ontology). The prefix is permanent.
2. Name a steward for each domain as an OKF actor (`human:<id>`), and record the team's decision rights for substantive changes, reached by consensus ([guide 3](03-knowledge-authority.md)).
3. Write the bundle-root `index.md` front matter:

   ```yaml
   ---
   okf_version: "0.3"
   title: Workshop, the Positivity product ontology
   description: Domains, rules, decisions, contracts and evidence for Positivity, a shop-management and point-of-sale product. Use it to answer what the product does and why.
   license: LicenseRef-Durion-Proprietary
   ---
   ```

   The `description` is one sentence an agent can use to choose this bundle among many. The licence follows [guide 3](03-knowledge-authority.md): the curated catalog is proprietary by default.
4. In `README.md`, for people: scope, team, stewards, and a table with the status of each layer (`empty`, `draft`, `in use`).

> **Reference: durion.** No statement of scope or stewardship exists. Ownership is implied: each domain agent calls itself "authoritative", each `AGENT_GUIDE.md` is "normative", and decisions carry an owner *recommendation*. No human steward is named anywhere, which is the first gap to close.

### Step 2. Inventory what already exists

**Output:** an inventory table (a working note, not part of the bundle)

List every existing artifact before writing anything:

| Column | What to write |
| --- | --- |
| Artifact | Path or pattern |
| Kind | Domain model, rule, decision, specification, contract, evidence, tool artifact, agent configuration, navigation, history |
| Target | The concept kind and folder it becomes (or "asset", or "leave where it is and link") |
| Authority | Evidence, proposal, or accepted meaning? Who says so? |
| Currency | Current, stale (names retired technology or structure), or historical |
| Generated? | Its source and generator; you curate the source, never the output |

Mark **currency** carefully. In OKF, a missing `status` means `stable`, so an unmarked historical document reads as current knowledge. Everything you bring in that is not current gets `status: deprecated` or stays out.

> **Reference: durion.** Typical findings ([full map](appendix-durion-reference-map.md)): decision records that still say "Vue calls Moqui proxy" although the frontend is now Angular; a domain model with an `organizationId` field that two later ADRs retired; generated API references stored beside hand-written contract guides. Its accounting index has a useful habit: a table saying what each historical report is still good for.

---

## Phase 2: Model the domain

### Step 3. Draw the domain map

**Outputs:** `domain-models/domain-map.md`, one `domain-models/domains/<domain>.md` per domain (*Proposed*)

1. List candidate domains from documents, code modules and agent scopes. Expect them not to match one to one.
2. Decide the domains. A domain is a business area with its own language and owner, not a module. Several modules may serve one domain; a platform utility belongs to none.
3. Classify each domain as **core**, **supporting** or **generic** ([guide 2](02-lifecycle.md), step 1), as `status: draft` until the stewards verify it.
4. For each domain write a concept (`type: Domain`): purpose, subdomains, owner, the modules that implement it and why, and its open questions in a `# Open questions` section.
5. Resolve naming clashes now. A domain named like the product, or named differently in code and in conversation, causes errors in every later step.

> **Reference: durion.** 17 domain folders, 50 backend modules, no core/supporting/generic classification. Module ownership is inferred by a script that counts mentions, then corrected by hand-written pins whose comments record owner decisions ("the image store is a platform utility owned by no business domain"). Those are domain-boundary decisions and belong in the domain concepts with their reasons, not in a generator's configuration. Two naming clashes: a domain called `positivity` (integrations, not the product), and `workexec` versus "Work Order".

### Step 4. Draw the context map

**Output:** `domain-models/context-map.md` and its diagrams

1. For each pair of domains that exchange anything, record what flows, in which direction, and the DDD relationship ([guide 2](02-lifecycle.md)).
2. Put an anti-corruption layer between the product and every external party.
3. Record which exchanges are messages and which are calls, and every permitted exception with its reason.
4. Link each relationship to the contract that realizes it (step 11) and to any ADR that constrains it.

APIs and events implement relationships; they don't define them.

> **Reference: durion.** The relationships exist only as architecture: an ADR that makes domains communicate by events and lists each allowed synchronous call as an exception, enforced by architecture tests, plus per-domain lists of what each needs from the others. Lift the business relationship into the context map and keep the ADR as how it is implemented.

### Step 5. Start the glossary

**Outputs:** `knowledge-catalog/glossary.md` (`type: Glossary`), `knowledge-catalog/concepts/<term>.md` for terms that need more

Start now and keep it growing. A term is ready when you can say what it is, what it is not, and which domain owns it.

| Column | Contents |
| --- | --- |
| Term | The preferred word, spelled the way the product spells it |
| Definition | One or two sentences in business language |
| Not to be confused with | Neighbouring terms and how they differ |
| Owner domain | A link to the domain concept |
| Synonyms | What people actually say |
| Terms by language | *Proposed:* the term in each language the product supports |
| Identifier format | *Proposed:* the human-facing identifier and its pattern, only when verified, with a `[^source]` footnote |

When a term needs examples, rules or a lifecycle, give it its own concept and link to it from its row.

Don't invent identifier formats: write "ask for the identifier as entered" until one is verified. Give each meaning of an overloaded word its own term before step 7 uses it.

> **Reference: durion.** No product glossary. The best raw material is an assistant document defining identifiers (`WO-YYYY-NNNN`), each with a note naming the code it was checked against, and an entity lexicon with terms in English, French and Spanish. "Capability" has three meanings there: a delivery unit (`CAP-002`), a bundle of permissions (ADR-0079), and the business capability these guidelines mean. This guide calls them *delivery capability*, *access capability* and *capability*.

### Step 6. Describe actors and journeys

**Outputs:** `domain-models/actors/<actor>.md`, `domain-models/journeys/<journey>.md` (*Proposed*)

1. Write one concept per actor: personas, external parties, and the system where it acts on its own.
2. Keep personas apart from access roles. A persona describes who does the work; a role grants permission.
3. Write one concept per journey: its family, start, end, outcome, stages, and the capabilities each stage uses (links).
4. Use journeys to find gaps: stages with no capability, capabilities in no journey.

> **Reference: durion.** A persona reconciliation that states a persona is "never evaluated for access", and a journey seed that defines journey family, journey and stage. Both are drafts; take the definitions, re-derive the content from the capabilities.

---

## Phase 3: Capture meaning

### Step 7. Organize capabilities and write specifications

**Outputs:** `knowledge-catalog/capabilities/<slug>.md`, `knowledge-catalog/specifications/<slug>.md` and `.feature` files

1. Group user stories into capabilities. A capability is something the business can do ("create and manage estimates"), not a screen or an endpoint.
2. Write one capability concept as the **traceability record**: actors, goal, preconditions, exceptions, and links to its specification, contract, journeys, owning domain and rules. Keep machine-read lists in extension keys:

   ```yaml
   ---
   type: Capability
   title: Create and manage estimates
   description: Give the customer an itemized, priced estimate to approve before work starts.
   tags: [workexec, estimates]
   status: draft
   generated: { by: "human:jdoe", at: "2026-12-03T14:00:00Z" }
   x-durion-steward: "human:asmith"
   x-durion-domain: wks:domain/workexec
   x-durion-actors: [wks:actor/service-advisor]
   x-durion-operations: [createEstimate, getEstimateById, addEstimateItem]
   x-durion-source-ids: ["CAP:002"]          # ids it had before the ontology
   ---
   ```

3. Write acceptance criteria as Gherkin in `.feature` files (assets) under `specifications/<slug>/`. The specification concept (`type: Specification`) lists and links them, names the rules each scenario depends on, and records its `sources`. A scenario names the business outcome, not the click path.
4. New terms go to the glossary; rules a scenario depends on go to step 8.

> **Reference: durion.** 62 delivery capabilities. Their manifests already link issues, wireframes, rule documents and contract guides, and list API operation ids per story: that is the traceability to keep. Only 30 of 199 story files contain Gherkin, inline in Markdown, and no `.feature` files exist.

### Step 8. Classify rules, record decisions and model states

**Outputs:** concepts in `policies/`, `invariants/`, `state-models/`, `decisions/`

For every rule you found:

1. **Classify it** in `x-durion-rule-kind`: `external-constraint`, `invariant`, `application-policy` or `configurable-policy` ([guide 3](03-knowledge-authority.md)). An external constraint or invariant must cite a RAG source in `sources`, with a footnote on the claim.
2. **Separate business meaning from technical choice.** Business meaning is a catalog concept. How software is built (transport, error envelopes, logging, rendering) is an ADR or engineering standard, linked where it implements a business decision.
3. **Record each material choice as a decision** (`type: Decision`, a DDR): context, options, choice, reasons. The approving steward is the `verified` event; the old id goes in `x-durion-source-ids`.
4. **Model each important lifecycle** (`type: State Model`): states, allowed transitions, guards, and who or what triggers each transition. Describe meaning, not the enum that implements it.
5. **Optional: attested computations.** When the product defines a figure that must always be computed one sanctioned way (a tax total, a margin, a ledger balance), OKF's `type: Attested Computation` records the computation, its parameters and how a consumer can check a run. Copy the computation from its sanctioned source; never write one.

Everything you bring in starts as `status: draft`. It becomes `stable` when its steward verifies it, or when a team member defers the decision to the domain agent (step 13).

> **Reference: durion.** Most of the knowledge is here. Each domain's agent guide indexes decisions (`AD-`, `DECISION-<DOMAIN>-`, `SEC-`, `AUD-SEC-` series) and a companion notes file gives each one's alternatives and reasoning: DDRs in all but name. But they mix kinds (inventory's index puts an approval-threshold policy next to "no XSS" and correlation-id rules), and none records approval. State models exist as prose about the enum that implements them. Nine domains keep a separate questions file.

### Step 9. Gather the evidence

**Outputs:** `rag/manifest.yaml`, `rag/sources/`

1. Look at the gaps: every external constraint without a source, every invariant without evidence, every term people use differently.
2. Find the evidence: standards, regulations, partner specifications, public datasets, manuals, practitioner interviews and observation ([guide 4](04-practitioner-research.md)), and the product's own help material.
3. Add each document to `manifest.yaml` with its kind, owner, licence and review date. Put the original in `rag/sources/` (as an asset) only if you are licensed to store it.
4. *Proposed:* beside each original, write a text copy as an OKF concept (`type: Reference`): `resource` points at the original, `sources` carries `author` and `last_modified`, and `stale_after` is the next review date. Catalog entries then cite it by path, and consumers see its credibility signals.
5. Keep evidence and policy apart. A Reference is cited by catalog concepts; it never becomes a rule on its own.

*Proposed* additional manifest `kind` values:

| Kind | What it is |
| --- | --- |
| `vendor-specification` | A partner's or supplier's interface specification |
| `public-dataset` | An external reference dataset and its documentation |
| `competitor-analysis` | A comparison with another product: evidence of what is possible, never a requirement |
| `product-help` | Explanations of the product's own behaviour, written for its users and assistant |
| `research-note` | The team's own attributed research findings |

> **Reference: durion.** Evidence is scattered and mostly unlabelled: tyre-distribution interface specifications, vehicle-data references, bookkeeping and inventory references, competitor comparisons and parity plans, research-gate notes. Its 50 assistant documents are `product-help` evidence: precise and checked against code, but where one disagrees with an accepted catalog entry, the entry wins and the document is corrected.

---

## Phase 4: Connect and expose

### Step 10. Build the knowledge graph

**Output:** `knowledge-graph/graph.yaml` (an asset in the bundle)

OKF links are untyped, and OKF has deferred typed relationships. The knowledge graph supplies the types, in the [shared lightweight format](../../ontologies/_schemas/README.md).

1. Add a node for every concept from steps 3 to 9. Its id is the concept's id (`wks:capability/create-and-manage-estimates`), so every node resolves to a file.
2. Add graph-only nodes for things that are not documents (a state, an API operation, a permission, an event). Their `sources` name the concept or asset that defines them.
3. Add the edges that answer competency questions: which capabilities **require, enable, precede or trigger** one another, which entities a capability acts on, which rules govern it, which states an entity moves through.
4. Keep the graph and the bundle's links consistent: an edge between two concepts should have a link between their files, and a link should usually have an edge.
5. Validate ([guide 6](06-quality.md)).

*Proposed* node and edge types, to agree with the Technical Team and add to the schema before use:

| Node type | For |
| --- | --- |
| `Domain` | A domain concept |
| `Journey` | A journey concept |
| `Specification` | A specification concept |
| `Contract` | A contract concept |
| `Decision` | A decision concept |
| `State` | A state in a state model (graph-only) |
| `Event` | A business event crossing a domain boundary (graph-only) |
| `Operation` | An API operation, by operation id (graph-only) |
| `Permission` | A permission an operation requires (graph-only) |

| Edge type | Meaning |
| --- | --- |
| `transitions_to` | A state can move to the target state |
| `specified_by` | A capability's behaviour is in the target specification |
| `realized_by` | A contract is implemented by the target operation or event |
| `emits` / `consumes` | Publishes or reacts to the target event |
| `requires_permission` | An operation needs the target permission |
| `decided_by` | A rule was set by the target decision |
| `supersedes` | Replaces the target (mirrors OKF's `superseded_by`) |

Author the graph from the catalog. Runtime artifacts that need graph-like data are generated from the graph and glossary (step 12), never kept beside them by hand.

> **Reference: durion.** No product graph. Two partial ones show the need: the navigation generator links domains, modules and ADRs, and the assistant's entity lexicon links entities to each other and to schemas, tools and screens. Both are evidence for nodes and edges; neither is a source of meaning.

### Step 11. Write the contracts

**Outputs:** `contracts/<slug>.md`, `contracts/errors.md` (*Proposed*)

1. For each capability, write a **capability contract** (`type: Capability Contract`): inputs, outputs, preconditions, guarantees, error behaviour, and the rules it enforces ([guide 5](05-contracts-and-tools.md)).
2. For each context-map relationship that carries information, write a **cross-domain contract** (`type: Cross-Domain Contract`): what is exposed and required, the owner, permitted interactions and shared meaning.
3. Keep one error vocabulary for the product (`type: Reference` or `Glossary`): codes, meanings, and what the caller or user should do next.
4. Link each contract to its capability, specification, rules, ADRs and decisions. Its `status` and `verified` tell a consumer whether it can rely on it.

Write the contract from the business side. The OpenAPI document describes the exposed interface; it does not replace the contract.

> **Reference: durion.** Per-domain contract guides with their own readiness markers (`draft`, `stable-for-ui`), cross-domain contracts still in draft, and error codes split across a shared envelope document, per-domain files and module READMEs.

### Step 12. Produce the tool artifacts

**Output:** `tools/`

1. Every API operation carries complete OpenAPI documentation, generated from the implementation and never hand-edited ([guide 5](05-contracts-and-tools.md)).
2. Keep `permissions.yaml` current, with a description a person can review for each permission.
3. *Proposed:* keep **access capabilities**: job-shaped bundles of permissions ("see the work-in-progress board") from which roles are built, each with a plain-language description, so a steward reviews access as work.
4. *Proposed:* generate a **lexicon** for any runtime component that narrows questions to entities, tools and documents: entity keys, terms by language, verified identifier patterns, related entities, schemas, tools and screens, all derived from the graph, glossary and OpenAPI.
5. Generate the MCP tool catalog in the delivery pipeline, and enforce authorization when a tool runs.

These files are assets. Link each from the capability and contract concepts that describe them, with `resource` where a concept describes one operation.

> **Reference: durion.** The most complete layer: generated OpenAPI per module, `permissions.yaml` per module, a workflow that regenerates specs and SDKs after every contract change, and an access-capability catalog with a check script. Its entity lexicon is hand-curated; in an ontology it would be generated.

---

## Phase 5: Operate

### Step 13. Scope the domain agents

**Output:** `agents/<domain>.md` (*Proposed*; plain Markdown, not a concept)

[Guide 7](07-domain-agents.md) sets the rules for domain agents: one per domain, who may invent, cross-referencing on shared topics, research sources and acting globally. This step adds how a person accepts, rejects or defers each recommendation.

A domain agent usually knows more about its domain than the Product Team: it has read the manuals, regulations, comparisons, research and the whole catalog. *Proposed:* so for its domain the agent is the **final authority in the sense of the last expert word**. It makes the recommendation the team decides on, and nobody overrules it without a reason. It is never the last word on its own: for every recommendation, a person chooses one of three outcomes.

| Outcome | Who | What is recorded | Trust tier |
| --- | --- | --- | --- |
| **Accept** | The domain's steward, or whoever the team's decision rights name | `status: stable`; the person's `verified` event as `human:<id>` | human-reviewed |
| **Reject** | The same | The concept stays `draft` or becomes `deprecated`; the reason goes in the concept or the domain's `# Open questions` | — |
| **Defer for the session** | Any team member | `status: stable`; the agent's own `verified` event; `x-durion-delegated-by: "human:<id>"` and `x-durion-delegation: <session id>`; a `stale_after` date | machine-confirmed |

A deferral is how a person delegates a decision, not a way around one. That person is accountable for what the agent decides in that session, which keeps it within the Established rule that AI must not make consequential decisions on its own ([guide 3](03-knowledge-authority.md)). It is recorded so that later readers can tell "a person checked this" from "a person let the agent decide": only the first earns *human-reviewed*. A steward upgrades a deferred decision later simply by verifying it.

**What a deferral can't cover.** These always need a person to accept or reject them:

- external constraints (regulation, tax, legal obligations) and new domain invariants;
- anything that changes permissions, security, privacy or the flow of money;
- anything hard to reverse;
- anything that contradicts a concept that is already *human-reviewed*.

**What the agent owes the person deciding.** Every recommendation names its sources, the options it rejected and why, and how confident it is. A rejection records the person's reason: it is often the tacit knowledge the agent lacked, and it belongs in the catalog.

**Deferred decisions come back.** Each one gets a `stale_after` date (90 days unless the team sets another), and each domain reviews its decisions accepted under delegation on a regular cycle, so that each is either verified by a person or reopened.

For each domain agent, write a contract that states:

- **Scope:** its domain, and the decisions it may never take under a deferral (above).
- **Inputs:** the bundle's root `index.md` first, then the concepts, specifications, contracts and References it needs.
- **What it produces:** recommendations as concepts with `status: draft` and `generated.by` set to its own actor, with sources, rejected options and confidence. Under a deferral, it also sets `status: stable`, its own `verified` event and the delegation keys.
- **What it reads as rules:** concepts with `status: stable`, knowing which are *human-reviewed* and which were accepted under delegation; everything else as proposals or evidence.
- **Escalation:** when knowledge is missing or contradictory, it adds a question to the domain's `# Open questions` and tells the steward. It never fills a gap with a plausible rule.

> **Reference: durion.** 17 domain agents, each with a navigation-first step, a validation checklist and a duty to escalate missing guidance; those parts transfer. Each is also described as the "final authority" on its domain with "creative authority" to author stories. Under this step, that becomes the last expert word, with a person accepting, rejecting or deferring each recommendation.

### Step 14. Index and check the bundle

**Outputs:** `index.md` in each folder, CI checks, competency questions

1. **Generate `index.md`** in each folder: one section per group, one line per concept with its `description` (OKF §8). Agents read the root index first and go one level at a time. The generator must keep the root `index.md` front matter. Curate the concepts, never the indexes.
2. **Validate OKF conformance:** front matter parses as YAML; `index.md` and `log.md` follow OKF; every concept has `type`, `title`, `description`; every path field resolves.
3. **Validate the ontology rules:** every concept's path matches a kind in the id table; every graph node resolves to a concept or has `sources`; every `stable` concept in the catalog has a steward and either a current `human:` verification or a delegation record; no decision accepted under delegation falls in a class that can't be deferred; every external constraint and invariant cites a source; no concept is past its `stale_after` at release.
4. **Run the checks in [guide 6](06-quality.md):** graph, permissions, API documentation, contract compatibility. Run the freshness checks on a schedule as well as on pull requests: a pull-request check cannot see a source that changed elsewhere.
5. **Write competency questions** per domain ("Why is this workorder blocked?", "Which capabilities change if the approval threshold changes?") and test against them before a release.

> **Reference: durion.** Its `knowledge-catalog/` folder is a generated OKF v0.2 index of pointers, with format and nightly freshness checks. Note the naming: there "knowledge catalog" means the navigation index; in these guidelines it means the authoritative content, and the index is just `index.md`. It also maps its own status words to OKF's and keeps the original in a non-namespaced key, which OKF v0.3 now asks to be written `x-<producer>-<name>`.

### Step 15. Keep it current

**Output:** `log.md`, and a working change-control loop

1. **Knowledge first.** When business meaning changes, change the concept, trace the impact through the graph, then update specifications, contracts, tests, code and tool metadata ([guide 3](03-knowledge-authority.md)). Changing the meaning updates `generated.at`, which drops the concept to unverified until its steward verifies it again.
2. **Implementation fixes don't need a rule.** Only changes in meaning go through the catalog.
3. **Retire, don't delete.** Set `status: deprecated` and `superseded_by`. To move a concept, leave a deprecated stub at the old path.
4. **Review on schedule.** Set `stale_after` where a review date is known; don't invent one.
5. **Log structural changes** in `log.md`: dated `YYYY-MM-DD` headings, newest first, one prose line per change, no front matter (OKF §9).
6. **Feed discoveries back.** A question that support, sales or an agent could not answer is a gap: add it to the domain's open questions and the competency questions.

---

## Checklist

| Step | Done when |
| --- | --- |
| 1 | The root `index.md` declares `okf_version: "0.3"`, a routing `description` and a licence; stewards are named as `human:` actors |
| 2 | Every existing artifact has a target, an authority and a currency; nothing historical comes in without `status: deprecated` |
| 3 | Every domain is a concept with a classification, an owner and the reasons for its module mapping |
| 4 | Every inter-domain flow has a relationship type; every external party has an anti-corruption layer |
| 5 | Every term used in a specification is in the glossary |
| 6 | Personas are separate from roles; every capability belongs to a journey |
| 7 | Every capability is a concept with a specification and at least one `.feature` file |
| 8 | Every rule has a rule kind; every material choice is a decision; accepted ones are `stable` with a current steward verification or a delegation record |
| 9 | Every external constraint and invariant cites a Reference with a licence and a review date |
| 10 | Every graph node resolves to a concept or has sources; the graph validates |
| 11 | Every capability has a contract; every context-map flow with data has a cross-domain contract |
| 12 | Every operation has documentation and a permission entry; the MCP catalog and lexicon are generated |
| 13 | Every domain agent has a contract; every recommendation was accepted, rejected or deferred by a person, and deferred ones are on the review cycle |
| 14 | Indexes are generated, OKF and ontology checks pass, competency questions pass |
| 15 | The last change in meaning went through the catalog first and is in `log.md` |

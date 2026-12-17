# 8. How to build a product ontology, step by step

Guides 1 to 7 say what a product ontology must contain and who decides. This guide says **how to build one**, in order, whether you start from nothing or from an existing product whose knowledge is spread across documents, code and agent configuration.

The ontology is written in the **[Open Knowledge Format (OKF) v0.3](https://github.com/open-knowledge-format/open-knowledge-format/blob/main/SPEC.md)**: a directory of Markdown files with YAML front matter, which people can read without tools and agents can parse without an SDK. Guide 1 already says the catalog is "Markdown / OKF"; this guide applies OKF to the whole ontology and shows how its fields carry the provenance, status, stewardship and approval history that [guide 6](06-quality.md) asks for. Where OKF and a house convention differ, this guide follows OKF and says how the house convention maps to it.

The order of the steps is the order in which the organization ontology in this repository was built (*Proposed* for product ontologies): frame, model the domain, set up agents and checks, find capabilities, roles and journeys, then capture meaning, connect, check, and last of all build the tools. Some steps end with a **Reference: this repository** note. Others end with a **From the evidence** note: a general lesson from reverse engineering an existing product's ontology repository, kept as evidence in the Technical Team's RAG ([research note](../../ontologies/technical/rag/sources/research-notes/positivity-ontology-repository-reverse-engineering.md)). That product is not a model to copy, and these guidelines do not use it as their example (The Board, 13 December 2026). The examples in this guide are **SilverGraph** (prefix `sg`), the Durion Product Team's product: this organization ontology and the tools built from it to run Durion (The Board, 14 December 2026). Each example restates real content from this repository under SilverGraph's prefix, so none is invented: the Management Team's offer of employment, its policy on published roles and base pay, and the decision behind it.

Every step is guidance on applying guides 1 to 6. Where this guide adds to them, the addition is marked **Proposed** and follows the same rules as any proposed rule: follow it unless your team has a reason not to, and record that reason.

*Proposed:* **A product that generates its code from its ontology** adds two layers and a binding. The **data layer** describes the data each capability acts on (step 16a). The **UI layer** describes what people do on screens, linked to the business journeys and capabilities and never redefining them (step 13). A **binding** maps the approved ontology to one technology stack (step 22). Contracts come first: the API description, the permissions and the tools are generated from the published ontology, never the other way round. Technology names (Go, Angular, PostgreSQL and the like) may appear in these guides, in a binding, an ADR or a build-or-buy record, but never in the business, data or UI layers. *Source for every addition marked "17 December 2026" below: The Board, 17 December 2026 (Technical domain map, Decisions from review, "How do the backend and frontend ontology specifications enter the ontology?" and "What do the guidelines take from the backend and frontend ontology specifications?"); evidence: `tech:rag/backend-business-ontology-specification`, `tech:rag/frontend-ontology-specification`.*

## Contents

- [The ontology as an OKF bundle](#the-ontology-as-an-okf-bundle) (read this first)
- [How the ontology grows](#how-the-ontology-grows)
- Phase 1, frame and set up: [1. Organization and output](#step-1-draw-the-organization-and-what-it-produces) · [2. Name it](#step-2-name-the-ontology-its-stewards-and-its-bundle) · [3. Inventory](#step-3-inventory-what-already-exists) · [4. Working rules](#step-4-write-the-working-rules-down)
- Phase 2, model the domain: [5. Domain map](#step-5-draw-the-domain-map) · [6. Review by question](#step-6-review-the-domain-map-by-question-and-answer) · [7. Context map](#step-7-draw-the-context-map) · [8. Glossary](#step-8-start-the-glossary)
- Phase 3, set up agents and checks: [9. Agents](#step-9-scope-the-domain-agents) · [10. Checks](#step-10-add-the-checks-early)
- Phase 4, find capabilities, roles and journeys: [11. Candidate capabilities](#step-11-propose-candidate-capabilities) · [12. Gap review](#step-12-review-the-gaps) · [13. Actors, roles and journeys](#step-13-describe-actors-roles-and-journeys) · [14. Degree of automation](#step-14-classify-capabilities-by-degree-of-automation)
- Phase 5, capture meaning: [15. Capabilities and specifications](#step-15-organize-capabilities-and-write-specifications) · [16. Rules, decisions, states](#step-16-classify-rules-record-decisions-and-model-states) · [16a. Data](#step-16a-describe-the-data-each-capability-acts-on-proposed) · [17. Evidence](#step-17-gather-the-evidence)
- Phase 6, connect: [18. Graph](#step-18-build-the-knowledge-graph) · [19. Contracts](#step-19-write-the-contracts)
- Phase 7, check and keep current: [20. Index and check](#step-20-index-and-check-the-bundle) · [21. Keep it current](#step-21-keep-it-current)
- Phase 8, build the tools: [22. Tools](#step-22-build-the-tools)
- [Checklist](#checklist)

The steps are a discovery sequence, not a waterfall ([guide 2](02-lifecycle.md)). Do them roughly in order the first time, then loop: each pass through steps 5 to 19 sharpens the others.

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
  index.md                          OKF bundle metadata and listing (step 2)
  log.md                            dated history of changes (step 21)
  README.md                         for people: scope, team, stewards, prefix
  domain-models/
    domain-map.md                   core, supporting and generic domains
    context-map.md                  bounded contexts, relationships
    capability-map.md             + generated from the graph (guide 9)
    role-map.md                   + generated from the graph (guide 9)
    domains/<domain>.md           + one concept per domain (step 5)
    actors/<actor>.md             + personas and external actors (step 13)
    roles/<role>.md               + roles: sets of responsibilities (step 13)
    journeys/<journey>.md         + journeys and their stages (step 13)
    reviews/                      + working records, not concepts: the disposition register (step 3), reviews/pilots/ (step 22)
    diagrams/                       Graphviz sources and rendered SVGs
  rag/
    manifest.yaml                   every source, with provenance and licence
    sources/<slug>.md               text copies as Reference concepts, beside the originals
  knowledge-graph/
    graph.yaml                      typed nodes and edges (step 18)
  knowledge-catalog/
    glossary.md                     the ubiquitous language
    concepts/<slug>.md            + terms that need more than a glossary line
    entities/<slug>.md            + business entities
    value-types/<slug>.md         + shared and product value types: money, quantity, date (step 16a)
    events/<slug>.md              + business events and their payloads (step 16a)
    capabilities/<slug>.md        + one per capability: the traceability record (step 15)
    specifications/<slug>.md        one per capability, linking its .feature files
    specifications/<slug>/*.feature
    specifications/quality-requirements/<slug>.md  + measurable requirements (step 22)
    policies/  invariants/  state-models/
    decisions/                      DDRs
  ui/                             + the UI layer, linked to the business layer (step 13)
    personas/  user-goals/  ui-journeys/  views/  ui-actions/
    design-system.md              + tokens, archetypes, component contracts (step 15)
  contracts/
    <slug>.md                     + capability and cross-domain contracts (step 19)
    errors.md                     + the product's error vocabulary
  tools/                            OpenAPI.yaml, permissions.yaml, generated MCP catalog
    operations/<capability>.yaml  + one tool design per capability (step 22)
    bindings/                     + binding records: stack names per operation id (step 22)
    access-capabilities/          + job-shaped bundles of permissions (step 22)
  agents/<domain>.md              + one contract per domain agent (step 9)
adr/                                architecture decisions, linked from the catalog
```

### Identifiers: the path is the id

OKF identifies a concept by its path in the bundle, without `.md`. *Proposed:* the ontology id `<prefix>:<kind>/<slug>` and the concept path are the same thing, written two ways. The prefix names the bundle; the kind names a fixed folder; the slug is the file name.

| Kind | Concept path | OKF `type` |
| --- | --- | --- |
| `domain` | `/domain-models/domains/<slug>.md` | `Domain` |
| `actor` | `/domain-models/actors/<slug>.md` | `Actor` |
| `role` | `/domain-models/roles/<slug>.md` | `Role` |
| `journey` | `/domain-models/journeys/<slug>.md` | `Journey` |
| `concept` | `/knowledge-catalog/concepts/<slug>.md` | `Concept` |
| `entity` | `/knowledge-catalog/entities/<slug>.md` | `Entity` |
| `capability` | `/knowledge-catalog/capabilities/<slug>.md` | `Capability` |
| `specification` | `/knowledge-catalog/specifications/<slug>.md` | `Specification` |
| `policy` | `/knowledge-catalog/policies/<slug>.md` | `Policy` |
| `invariant` | `/knowledge-catalog/invariants/<slug>.md` | `Invariant` |
| `state-model` | `/knowledge-catalog/state-models/<slug>.md` | `State Model` |
| `decision` | `/knowledge-catalog/decisions/<slug>.md` | `Decision` |
| `decision-definition` *(Proposed)* | `/knowledge-catalog/decision-definitions/<slug>.md` | `Decision Definition` (step 16) |
| `contract` | `/contracts/<slug>.md` | `Capability Contract` or `Cross-Domain Contract` |
| `rag` | `/rag/sources/<slug>.md` | `Reference` |
| `value-type` *(Proposed)* | `/knowledge-catalog/value-types/<slug>.md` | `Value Type` (step 16a) |
| `event` *(Proposed)* | `/knowledge-catalog/events/<slug>.md` | `Event` (step 16a) |
| `quality-requirement` *(Proposed)* | `/knowledge-catalog/specifications/quality-requirements/<slug>.md` | `Quality Requirement` (step 22) |
| `persona`, `user-goal`, `ui-journey`, `view`, `ui-action` *(Proposed)* | `/ui/personas/<slug>.md`, `/ui/user-goals/<slug>.md`, `/ui/ui-journeys/<slug>.md`, `/ui/views/<slug>.md`, `/ui/ui-actions/<slug>.md` | `Persona`, `User Goal`, `UI Journey`, `View`, `UI Action` (step 13) |

*Proposed (17 December 2026):* an entity record (`entity`) describes an entity or an aggregate, with its attributes as rows (step 16a). An archetype is a graph node (`<prefix>:archetype/<slug>`) defined in `/ui/design-system.md`, and a scenario's id is a tag in its `.feature` file (step 15); neither has a concept file of its own.

So `sg:decision/published-base-pay` **is** `/knowledge-catalog/decisions/published-base-pay.md`, and a reader or a script can go from one to the other without a lookup. The graph, contracts, tests and tool metadata use the `<prefix>:<kind>/<slug>` form; links inside the bundle use the path.

Ids are still stable ([guide 1](01-structure.md)): rename the `title`, never the file. When a concept really must move, OKF's rule applies: leave a short concept at the old path with `status: deprecated` and `superseded_by` pointing at the new one, so old links and stored ids keep working.

Graph nodes for things that are not knowledge documents (a single state, an API operation, a permission, an event) have no concept file. Their `sources` point at the concept or asset that defines them (step 18). *Proposed (17 December 2026):* a business event that crosses a domain boundary does have a record in the data layer (step 16a); its node's `sources` point at it.

### Front matter

Use OKF's fields for everything OKF defines, and namespaced extension keys for the rest. OKF says future versions will never define keys that start with `x-`; *Proposed:* Durion products use `x-durion-`.

```yaml
---
type: Policy                                   # REQUIRED by OKF
title: Every role has a published base pay rate
description: The Management Team sets each role and its base pay and publishes them on the company intranet; in the US every rate is benchmarked to the South Carolina market.
tags: [roles, pay, publication]
status: stable                                 # draft | stable | deprecated
generated: { by: "human:jdoe", at: "2026-12-01T15:00:00Z" }
verified:
  - { by: "human:asmith", at: "2026-12-02T10:30:00Z" }     # the steward's approval
sources:
  - id: ddr
    resource: ../decisions/published-base-pay.md
    title: Published base pay decision
  - id: operating-model
    resource: /rag/sources/organizational-operating-model.md
    title: Durion Organizational Operating Model
    author: "team:management"
stale_after: "2027-06-01"
x-durion-steward: "human:asmith"
x-durion-rule-kind: application-policy         # step 16
x-durion-scope: [pay]
---
```

How OKF carries the record-keeping fields of [guide 6](06-quality.md):

| Guide 6 asks for | OKF field |
| --- | --- |
| Stable id | The path (above) |
| Typed relationships | The knowledge graph (step 18). OKF links are untyped by design, and OKF has deferred typed relationships. |
| Provenance | `sources`, with a `[^id]` footnote on each claim that needs attribution |
| Status | `status` (mapping below) |
| Scope | `tags` and `x-durion-scope` |
| Owner / steward | `x-durion-steward`, written as an OKF actor (`human:<id>` or `team:<id>`) |
| Approval history | `verified`: each human confirmation, kept as history |
| Freshness | `stale_after` (an absolute date; "check again", not "false") |

*Proposed (17 December 2026):* three more extension keys, and one rule.

- `x-durion-class`: the record's data class, one of Business Support's four classes (Public, Internal, Confidential, Restricted). The owning part proposes it and the Data steward approves it; an AI never sets it (EP-SEC-11).
- `x-durion-retired: true`: the house status `retired` (below).
- `x-durion-disposition: kept | changed`, with a `decision`: only on a record recovered from a product that is being rebuilt (step 3).
- A record's dependencies are **graph edges, never front matter**. A generator that wants a `dependsOn` list builds it from the graph, so a relationship is written once (step 18).

### Status: how the house words map to OKF

*Proposed, agreed for this guide; [guide 6](06-quality.md) and the [catalog-entry template](../../ontologies/_templates/catalog-entry.md) still use the house words and should be brought into line.* OKF has three status values and derives trust from `verified`. The four house statuses map to them like this:

| House status | OKF fields | OKF trust tier |
| --- | --- | --- |
| `draft` (being worked out) | `status: draft` | unverified |
| `proposed` (ready for the steward) | `status: draft`, with `sources` and no current human `verified` event | unverified or machine-confirmed |
| `accepted` | `status: stable`, with a current `verified` event from the steward as `human:<id>` | human-reviewed |
| `retired` | `status: deprecated`, with `superseded_by` when there is a replacement | — |
| `deprecated` *(Proposed)*: still served, being replaced | `status: deprecated`, with `superseded_by` | as before it was deprecated |

*Proposed (17 December 2026; replaces the `retired` row above when Standards approves):* the house status **`deprecated`** means still served but being replaced: an old contract version, operation, event, data record or route that callers may still use until a stated date. **`retired`** means no longer served. Both map to OKF `status: deprecated`; `deprecated` carries `superseded_by`, and `retired` carries `x-durion-retired: true` (and `superseded_by` when there is a replacement). Where a source uses other words, map them: *needs-review* is `proposed`, *approved* is `accepted`.

Two OKF rules make this safe in a corpus that agents edit:

- A verification counts only if it is **at or after `generated.at`**. When anyone, person or agent, changes the meaning of an accepted entry, its trust tier falls until the steward confirms it again. A formatting fix does not change `generated.at`.
- Only a `human:` actor earns *human-reviewed*. A `team:` or `process:` verification is *machine-confirmed*. So an agent may write and update entries, but an entry is *human-reviewed* only when a named person has verified it.

An agent that writes an entry sets `generated.by` to its own actor (`<tool>/<model>`) and never adds a `verified` event for itself.

---

## How the ontology grows

The four layers ([guide 1](01-structure.md)) are not built one after another. Each phase adds a little to several of them, and every step below says what it adds. Tools come last, because they are generated from the other three. *(Proposed)*

| Phase | RAG (evidence) | Knowledge graph (relationships) | Knowledge catalog (meaning) | Tools |
| --- | --- | --- | --- | --- |
| 1. Frame and set up | Founding documents | – | – | – |
| 2. Model the domain | – | Domains and subdomains, once agreed | Glossary terms | – |
| 3. Set up agents and checks | – | Checked from here on | – | – |
| 4. Find capabilities, roles and journeys | Outside frameworks used in the gap review | Candidate capabilities, roles and journeys; mode and provider | – | – |
| 5. Capture meaning | Sources for every constraint and invariant | Agreed candidates stop being candidates | Capabilities, specifications, rules, decisions, state models | – |
| 6. Connect | – | Every concept a node; typed relationships | Contracts | – |
| 7. Check and keep current | Review dates | Validated | Indexed and verified | – |
| 8. Build the tools | – | – | – | API documentation, permissions, lexicon, MCP tool catalog |

*Proposed (17 December 2026):* in a product that generates its code, phase 4 also starts the UI layer (step 13), phase 5 adds the data layer, formal rules and closed state models (steps 16 and 16a), phase 6 adds their nodes (step 18), and phase 8 generates the API description, permissions, bindings and MCP tools from one published revision (step 22).

The domain models sit between the layers: a model is drafted and decided there, and only what is agreed moves into the graph and the catalog ([guide 3](03-knowledge-authority.md)). Candidates are the exception: they go into the graph early, marked `candidate`, so they can be counted, checked and linked while they are still being discussed.

---

## Phase 1: Frame and set up

### Step 1. Draw the organization and what it produces

**Output:** a one-page diagram (*Proposed*)

**Adds to the ontology:** Nothing yet. The diagram frames what the layers will describe.

Start with a picture, before any folder or file. It gives everyone the same frame for everything that follows.

1. Draw the organization the ontology describes: its teams or parts, and how they relate.
2. Show **what the organization produces**: its products, services or other outputs, and who receives them. Start from the output, not from the parts of the ontology.
3. Show how the organization works where that shapes everything else (who decides, who serves whom).
4. Keep it to one page. Keep the source so it can be redrawn, and bring it up to date when a decision changes what it shows.

The diagram is a frame, not a model: the domain map (step 5) is where the modelling starts.

> **Reference: this repository.** The first thing added was the [poster](../../poster/): Durion's teams, how they work together, and what Durion produces. Durion's output is product ontologies, which is why the poster shows the layers of an ontology; another organization's diagram would show its own output instead.

### Step 2. Name the ontology, its stewards and its bundle

**Outputs:** `index.md` (bundle root), `README.md`

**Adds to the ontology:** The empty bundle: the folders for the RAG, the domain models, the knowledge graph, the knowledge catalog and the tools.

1. Choose a name and a short prefix (for example `sg` for SilverGraph, this guide's example product). The prefix is permanent.
2. Name a steward for each domain as an OKF actor (`human:<id>`), and record the team's decision rights for substantive changes, reached by consensus ([guide 3](03-knowledge-authority.md)).
3. Write the bundle-root `index.md` front matter:

   ```yaml
   ---
   okf_version: "0.3"
   title: SilverGraph, the ontology of the tools that run Durion
   description: Domains, rules, decisions, contracts and evidence for SilverGraph, the Durion Product Team's tools for running the company. Use it to answer what the tools do and why.
   license: LicenseRef-Durion-Proprietary
   ---
   ```

   The `description` is one sentence an agent can use to choose this bundle among many. The licence follows [guide 3](03-knowledge-authority.md): the curated catalog is proprietary by default.
4. In `README.md`, for people: scope, team, stewards, and a table with the status of each layer (`empty`, `draft`, `in use`).

> **From the evidence.** An existing product often has no statement of scope or stewardship. Ownership is only implied: agents call themselves authoritative, documents call themselves normative, and no person is named as having approved anything. Naming a human steward is the first gap to close.

### Step 3. Inventory what already exists

**Output:** an inventory table (a working note, not part of the bundle)

**Adds to the ontology:** **RAG:** the founding documents, each with a manifest entry.

List every existing artifact before writing anything. Bring the founding documents (an operating model, a product brief) into the RAG first, as evidence with a manifest entry (step 17): they are what the first domain map is drafted from, and they are not policy.

Inventory columns:

| Column | What to write |
| --- | --- |
| Artifact | Path or pattern |
| Kind | Domain model, rule, decision, specification, contract, evidence, tool artifact, agent configuration, navigation, history |
| Target | The concept kind and folder it becomes (or "asset", or "leave where it is and link") |
| Authority | Evidence, proposal, or accepted meaning? Who says so? |
| Currency | Current, stale (names retired technology or structure), or historical |
| Generated? | Its source and generator; you curate the source, never the output |
| Disposition | *Proposed, rebuild only:* kept, changed or dropped, and the decision record that says so |

Mark **currency** carefully. In OKF, a missing `status` means `stable`, so an unmarked historical document reads as current knowledge. Everything you bring in that is not current gets `status: deprecated` or stays out.

*Proposed:* **When the product will be rebuilt on a new technology,** its code, generated contracts and screens are evidence of behaviour, never the target. Draft from them only at the team's request, from masked artifacts, inside the team's own environment, and with no values copied. Send nothing to a hosted AI provider without an approved data-handling entry. Give each behaviour and contract found a disposition (kept, changed or dropped) and the decision behind it: a recovered record carries `x-durion-disposition` and its `decision`, and a dropped behaviour, which has no record, goes in a disposition register in `domain-models/reviews/` with its source ids and its decision. Compare the recovered contracts with the old product's own API description: each difference is a question for the steward, never an automatic failure. List a conflict between code and documents as a gap for the steward. *Source: The Board, 17 December 2026 (points 1 and 3 of the second row: the reverse engineering may start, as evidence only); the accepted reverse-engineering entry `tech:capability/reverse-engineer-existing-product` (only at the team's request; masking first, C-05; the team's own environment and no values, P-69); Business Support's policy on data sent to a hosted AI provider; rules 2, 5 and 6 (Established). Evidence: backend specification section 17 step 1, frontend specification section 15.*

> **From the evidence.** Typical findings: decision records that describe an architecture the product has since left; a domain model with a field that later decisions retired; generated references stored beside hand-written contracts. One habit worth keeping: a table saying what each historical report is still good for.

### Step 4. Write the working rules down

**Output:** `CLAUDE.md` (or the team's equivalent), at the root of the repository (*Proposed*)

**Adds to the ontology:** Nothing in the layers. These are the rules for building them.

Agents and people need the same short set of rules from the first day, and the rules change as decisions are made.

1. Write down what the ontology is, its layout, and the order knowledge moves through the layers ([guide 1](01-structure.md), [guide 3](03-knowledge-authority.md)).
2. Record the vocabulary as it is settled: the preferred words and the ones never to use.
3. Record the working agreements: one branch and pull request per piece of work, knock-on effects fixed or listed, questions asked instead of guessed.
4. State what must never be stored (personal data, unlicensed material) and which jurisdiction comes first ([guide 7](07-domain-agents.md)).
5. Update the file in the same change as each decision that alters a rule. Keep a short list of known gaps at the end.

> **Reference: this repository.** [`CLAUDE.md`](../../CLAUDE.md) was added after the first three domain models and has been edited with almost every decision since. Its "Known gaps" section carries the current counts of candidates.

---

## Phase 2: Model the domain

### Step 5. Draw the domain map

**Outputs:** `domain-models/domain-map.md`, one `domain-models/domains/<domain>.md` per domain (*Proposed*)

**Adds to the ontology:** **Domain models:** the first draft. Nothing goes into the graph from a draft.

1. List candidate domains from documents, code modules and agent scopes. Expect them not to match one to one.
2. Decide the domains. A domain is a business area with its own language and owner, not a module. Several modules may serve one domain; a platform utility belongs to none.
3. Classify each domain as **core**, **supporting** or **generic** ([guide 2](02-lifecycle.md), its first step), as `status: draft` until the stewards verify it.
4. For each domain write a concept (`type: Domain`): purpose, subdomains, owner, the modules that implement it and why, and its open questions in a `# Open questions` section.
5. Resolve naming clashes now. A domain named like the product, or named differently in code and in conversation, causes errors in every later step.

> **From the evidence.** Domains may exist only as folders and code modules, with no core, supporting or generic classification, and decisions about domain boundaries may be recorded only in a generator's configuration. Those decisions belong in the domain concepts, with their reasons. Watch for a domain named like the product, and for one domain with two names.

### Step 6. Review the domain map by question and answer

**Output:** a "Decisions from review" table in `domain-models/domain-map.md` (*Proposed*)

**Adds to the ontology:** **Domain models:** the decisions table. **Knowledge graph:** once the domains and subdomains are agreed, one node for each.

A first domain map always leaves questions open. Settle them before drawing links.

1. List the open questions in the map itself.
2. Put them to the steward **one at a time**, each with a short set of options and a recommendation ([guide 7](07-domain-agents.md#asking-the-steward)).
3. Ask where a responsibility sits, never what the policy should be. A policy question is parked, not answered here.
4. Record each answer in the "Decisions from review" table as soon as it is given, in the steward's meaning and plain words.
5. Carry the answer through at once: move, rename, split or remove the subdomain, and fix every table, diagram and count that names it ([guide 3](03-knowledge-authority.md)).
6. When an answer moves a responsibility between teams or products, record it in both.

A proposal becomes a decision only when it is in that table.

> **Reference: this repository.** Each team's domain map ends with its decisions table; the Management Team's holds over a hundred rows. Early answers moved payroll and finance transactions to the Management Team and kept financial advice in Business Support.

### Step 7. Draw the context map

**Output:** `domain-models/context-map.md` and its diagrams

**Adds to the ontology:** **Domain models:** the links. Agreed relationships enter the graph in step 18.

1. For each pair of domains that exchange anything, record what flows, in which direction, and the DDD relationship ([guide 2](02-lifecycle.md)).
2. Put an anti-corruption layer between the product and every external party.
3. Record which exchanges are messages and which are calls, and every permitted exception with its reason.
4. Link each relationship to the contract that realizes it (step 19) and to any ADR that constrains it.
5. *Proposed:* edit the diagram's source, render it and look at it before accepting it; keep the tables and diagrams in step, and record a link that crosses to another team or product in both maps ([guide 2](02-lifecycle.md)).

APIs and events implement relationships; they don't define them.

> **From the evidence.** Relationships between domains may exist only as architecture: a decision record that makes domains communicate by events and lists each allowed direct call as an exception, enforced by tests, plus lists of what each domain needs from the others. Lift the business relationship into the context map and keep the architecture record as how it is implemented.

### Step 8. Start the glossary

**Outputs:** `knowledge-catalog/glossary.md` (`type: Glossary`), `knowledge-catalog/concepts/<term>.md` for terms that need more

**Adds to the ontology:** **Knowledge catalog:** its first entries, the glossary terms.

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

Don't invent identifier formats: write "ask for the identifier as entered" until one is verified. Give each meaning of an overloaded word its own term before step 15 uses it.

> **From the evidence.** A product may have no glossary. Good raw material: documents that define identifiers, each with a note of what it was checked against, and lexicons with terms in several languages. Look for one word with several meanings: "capability" can mean a delivery unit, a bundle of permissions and a business capability. This guide calls them *delivery capability*, *access capability* and *capability*.

---

## Phase 3: Set up agents and checks

### Step 9. Scope the domain agents

**Output:** `agents/<domain>.md` (*Proposed*; plain Markdown, not a concept)

**Adds to the ontology:** Nothing in the layers. The agents read all of them and draft into them from here on.

[Guide 7](07-domain-agents.md) sets the rules for domain agents. This step adds how they work with the steward.

For most domains, the domain agent is the foremost expert. A human steward still makes the decisions, in two places:

- **While writing.** When a document or specification needs a decision, the agent asks the steward to choose. It gives a short set of options, recommends one and says why. The choice goes into the document, or into a decision concept if it matters beyond that document.
- **At approval.** The steward decides whether a document is approved. Approval is the steward's `verified` event (`human:<id>`), and it moves the concept to `status: stable`. The steward may approve a large batch at once; each concept still gets its own `verified` event.

Expect several rounds of review. A first version doesn't need to be perfect: approve what is good enough and improve it in the next round. A change in meaning updates `generated.at`, so the changed document goes back to the steward in the next batch.

For each domain agent, write a contract that states:

- **Scope:** its domain, from the domain map.
- **Inputs:** the bundle's root `index.md` first, then the concepts, specifications, contracts and References it needs.
- **What it produces:** drafts (`status: draft`, `generated.by` set to its own actor), with sources, and options with a recommendation wherever a decision is needed. It never adds a `verified` event.
- **What it reads as rules:** approved concepts (`status: stable`); everything else as proposals or evidence.
- **Questions:** one at a time, about placement rather than policy, each recorded as it is answered ([guide 7](07-domain-agents.md#asking-the-steward)).
- **Batches:** when every agent is asked the same thing, each writes a structured file that a script applies ([guide 7](07-domain-agents.md#proposing-in-batches)).
- **Escalation:** when knowledge is missing or contradictory, it adds a question to the domain's `# Open questions` and tells the steward. It never fills a gap with a plausible rule.

*Proposed (17 December 2026; from AI & Agent Engineering):* **map every agent role the build uses to one kind.** A domain agent analyses and proposes meaning (the only kind that may invent, and only as a labelled proposal). The compiler and the checks are deterministic, not agents. An implementation agent writes only behind extension seams (step 22). A verification agent writes tests from the approved scenarios, not from the code. *Also rests on: EP-OPS-15; this repository's invention rule.*

> **From the evidence.** Existing domain agents often have parts that transfer: a navigation-first step, a validation checklist and a duty to escalate missing guidance. An agent described as the "final authority" on its domain, free to author its own requirements, does not fit this step: the agent stays the expert, and the steward makes the choices and approves the documents.

### Step 10. Add the checks early

**Output:** check scripts and a CI workflow (*Proposed*)

**Adds to the ontology:** Nothing in the layers. The checks protect the graph and the generated views as they grow.

Add the automatic checks as soon as there is a graph and a generated file, not at the end. They keep later steps honest while many candidates are being added.

1. Validate every graph: schema, id prefixes, duplicate ids, edges to missing nodes ([guide 6](06-quality.md)).
2. Check that every generated view (agents, indexes, capability, role and journey maps) matches its source.
3. Run both on every pull request and on the main branch.
4. *Proposed:* export the graph to RDF by the published mapping (step 18) and add the first shapes, the checks that span the graph ([guide 6](06-quality.md)). Start each new shape as a warning; make it an error once it has run cleanly or the stewards decide so. *Source: The Board, the Technical domain map's Decisions from review, 11 December 2026.* *Proposed:* write down, next to the shapes, that they run on the asserted graph (the authored facts, before any inference).
5. *Proposed:* if the product uses the shared check tooling, give each check a time limit and three results: **passed**, **findings** or **could not run** ([guide 6](06-quality.md)). Only a passed run counts as a clean run when a shape is promoted from warning to error.
6. *Proposed:* if the product will have a runtime that reads the ontology, decide now which checks the published revision must pass before the runtime may read it ([guide 5](05-contracts-and-tools.md#publish-the-ontology-as-a-revision-proposed)).

*Source for items 5 and 6: The Board's decision of 14 December 2026 on the runtime orchestration proposal (Technical domain map, Decisions from review).*

7. *Proposed:* if the product generates code from its ontology, add the reproducibility and hand-edit checks with the first generator, before any generated code is merged. In a new repository, the generation and contract checks block from the start; the other checks start as warnings and become errors after five clean runs. Each team runs them in its own pipeline, and an exception is decided by whoever decides the rule the check enforces ([guide 6](06-quality.md)). *Source: 17 December 2026 (point 9 of the second row); from Delivery Practices & Tooling; EP-ARC-04.*

Step 20 adds the OKF and ontology checks once the catalog has content.

> **Reference: this repository.** Three checks run in CI: `validate_graphs.py`, `generate_agents.py --check` and `generate_capability_maps.py --check`. Since December 2026 the graph checks are SHACL shapes over the RDF export (`ontologies/_schemas/shapes/`); new shapes started as warnings and became errors by Governance's rule.

---

## Phase 4: Find capabilities, roles and journeys

### Step 11. Propose candidate capabilities

**Outputs:** `Domain`, `Subdomain` and `Capability` nodes in `knowledge-graph/graph.yaml`; a generated `domain-models/capability-map.md` (*Proposed*)

**Adds to the ontology:** **Knowledge graph:** candidate capability nodes, each tied to its subdomain and the subdomains it spans.

Before writing specifications, find out what the business has to be able to do. [Guide 9](09-capabilities-and-roles.md#candidate-capabilities) sets the rules; these are the steps.

1. Put the agreed domains and subdomains in the graph, with stable ids.
2. Ask each domain agent to propose candidate capabilities for its own subdomains, for breadth and not depth. Each belongs to one subdomain and notes what every other subdomain it spans contributes or receives.
3. Mark each as `candidate`, and as restating the domain map or as the agent's proposal.
4. Have each agent write a structured file and apply the files with a script that validates them first ([guide 7](07-domain-agents.md#proposing-in-batches)).
5. Generate the readable capability map from the graph. Never edit it by hand.

A candidate is not yet a catalog concept; step 15 turns agreed candidates into capability concepts.

> **Reference: this repository.** The 29 domain agents proposed the first candidates in one batch; later rounds brought the total to 680, one was later folded into another (679), and four were added so that every team fills every slot of the common hiring shape (683). None is agreed yet.

### Step 12. Review the gaps

**Outputs:** more rows in the decisions tables; added and corrected candidate capabilities; new context-map links (*Proposed*)

**Adds to the ontology:** **RAG:** any outside framework used, as evidence. **Domain models:** more decisions and links. **Knowledge graph:** added and corrected candidates.

A first list of capabilities has holes. Look for them deliberately.

1. **Walk failure scenarios.** For each thing that can go wrong (a breach, a chargeback, a member leaving, a product being retired), ask which capability handles it and where it sits.
2. **Compare with an outside framework** of business processes. Treat it as evidence of what may be missing, never as a requirement ([guide 3](03-knowledge-authority.md)).
3. **Interview the steward on what the reviews found**, one question at a time, as in step 6.
4. **Add or correct the capabilities** each answer calls for, through the domain agent that owns them.
5. **Carry each decision through in the same piece of work:** the context-map links it implies (tables and diagrams, in both maps for a link that crosses), the capability wording, and the other documents that name what changed.

> **Reference: this repository.** A failure-scenario review and a comparison with a published process framework led to several rounds of placement decisions and over two hundred added capabilities. The working agreement that links follow each decision was written down after links had been left behind once.

### Step 13. Describe actors, roles and journeys

**Outputs:** `domain-models/actors/<actor>.md`, `domain-models/roles/<role>.md`, `domain-models/journeys/<journey>.md` (*Proposed*)

**Adds to the ontology:** **Knowledge graph:** role and journey nodes, the accountable role of each capability, and the capabilities each journey stage uses.

1. Write one concept per actor: personas, external parties, and the system where it acts on its own.
2. Keep personas apart from access roles. A persona describes who does the work; an access role grants permission.
3. Write one concept per **role** (`type: Role`): a named set of responsibilities, not a person or a position. Give it a home domain and the other domains it works in ([guide 9](09-capabilities-and-roles.md)). A role is neither a persona nor an access role.
4. Write one concept per journey: its family, start, end, outcome, stages, and the capabilities each stage uses (links).
5. Use journeys to find gaps, both ways: stages with no capability, capabilities in no journey. Add the missing journeys and capabilities, merge journeys that duplicate one another across domains, and put the questions the journeys raise to the steward as in step 6. [Guide 9](09-capabilities-and-roles.md#journeys) sets out how to build them and the steps this repository took.
6. *Proposed (17 December 2026; from Architecture & Standards and Knowledge Engineering):* **a product with screens adds a UI layer**, in `ui/`, linked to the business layer and never redefining it:
   - A **persona** (`<prefix>:persona/<slug>`) refers to one or more roles and never grants a permission.
   - A **user goal** (`<prefix>:user-goal/<slug>`) refers to a capability.
   - A **UI journey** (`<prefix>:ui-journey/<slug>`) refers to the business journey whose stages it serves. A business journey says how work flows; a UI journey says how a person moves through screens to do one stage of it.
   - A **view** (`<prefix>:view/<slug>`) serves a user goal, and a **UI action** (`<prefix>:ui-action/<slug>`) on a view invokes one operation (step 22).
   - A capability with no UI journey is marked headless.
   - Screen states (loading, empty, saving) are not business states; they stay in the UI layer (step 16).
   - A view takes the class of each field it shows from the data layer (step 16a). Browser and device storage follow EP-UX-12 and EP-SEC-13, and a revealed value is never cached. Nothing above Internal goes into a URL, an analytics event or telemetry unless a Security policy & risk rule allows it (*Proposed* until that rule is written). Route guards are for navigation only; the server decides (EP-SEC-08).

   Example (SilverGraph): the view `sg:view/offer-of-employment-review` serves a user goal that refers to `sg:capability/offer-of-employment`, and its UI action `sg:ui-action/approve-offer` invokes the operation `sg:operation/offer-of-employment/approve-offer`, carrying the expected version (EP-DOM-15) and a retry key (EP-ARC-11). *Source: 17 December 2026 (point 7 of the first row); from Data Management & Security for the last bullet; evidence: frontend specification sections 4, 5 and 7.*

> **From the evidence.** Persona and journey drafts may already exist, for example a statement that a persona is never used to decide access, or definitions of journey family, journey and stage. Take the definitions, and re-derive the content from the capabilities.

### Step 14. Classify capabilities by degree of automation

**Output:** `mode` and `provider` on each capability (*Proposed*)

**Adds to the ontology:** **Knowledge graph:** mode and provider on every capability.

Knowing how each capability would be done shows how much of people's time the product needs and which applications to build or source.

1. Record two attributes on every capability:

   | Attribute | Values |
   | --- | --- |
   | **Mode** (how the work is done) | Deterministic (rules or code, no judgement); AI-autonomous (AI within set limits, reviewed afterwards); AI-led and human-approved (AI does the work, a role approves each result); AI-assisted (a person does the work with AI help); human-only |
   | **Provider** (who does it) | In-house; or a third-party expert service (legal and regulatory, tax, audit and the like), which may itself be a person, AI or both |

2. Give one primary mode, the one that determines how much of a person's time the capability needs, and optional secondary modes. Don't split a capability by mode.
3. For a third-party capability, the mode describes the team's own part in it.
4. Ask each domain agent to classify its own capabilities, with a one-sentence reason each. The values are candidates.
5. Record cross-cutting decisions (for example that legal advice comes from an outside service) in the decisions table, then reclassify what they touch.
6. *Proposed:* **the mode also limits what a product's runtime may do without a person** ([guide 5](05-contracts-and-tools.md#runtime-decisions-over-the-ontology-proposed)):

   | Mode | What a runtime may do |
   | --- | --- |
   | Deterministic | Rules choose and run the tool; no decision model or language model chooses |
   | AI-autonomous | A model may choose and run the tool within set limits; the result is reviewed afterwards |
   | AI-led and human-approved | A model may propose; the approval always comes before anything changes |
   | AI-assisted | A model suggests; a person chooses |
   | Human-only | No model chooses the tool |

   An AI-led or AI-assisted choice records which outcomes need a person to confirm them (its acceptance policy).
7. *Proposed:* a capability whose choice a runtime makes by machine (which intent, which capability, which tool) records that choice as a **decision definition** in the catalog (step 16): what is decided, where candidates come from (a named query), and what happens when no candidate fits. Its thresholds are `configurable-policy` rules, not code. For an AI-autonomous or AI-led capability, also name the measure that shows it is working (for example, how often the right tool is chosen, how often it abstains) before it gets a tool in step 22.

*Source for items 6 and 7: The Board's decision of 14 December 2026 on the runtime orchestration proposal (Technical domain map, Decisions from review); the mode values are the Management Team's decision (below).*

Bought software is not a provider value. Build or buy is a separate question for when applications are chosen.

> **Reference: this repository.** The attributes and the primary-mode rule are decisions in the Management Team's domain map. Of 683 capabilities, 39 were proposed as human-only and 33 as third-party.

---

## Phase 5: Capture meaning

### Step 15. Organize capabilities and write specifications

**Outputs:** `knowledge-catalog/capabilities/<slug>.md`, `knowledge-catalog/specifications/<slug>.md` and `.feature` files

**Adds to the ontology:** **Knowledge catalog:** capability concepts and specifications. An agreed candidate stops being a candidate here.

1. Group user stories into capabilities. A capability is something the business can do ("make an offer of employment"), not a screen or an endpoint. *Proposed:* where stories are thin, start from **candidate capabilities** proposed by the domain agents per subdomain ([guide 9](09-capabilities-and-roles.md)); a candidate becomes a capability concept once it is agreed.
2. Write one capability concept as the **traceability record**: actors, goal, preconditions, exceptions, and links to its specification, contract, journeys, owning domain and rules. Keep machine-read lists in extension keys:

   ```yaml
   ---
   type: Capability
   title: Offer of employment
   description: Make the corporation's offer of employment to the person a team has selected, with the published role, its base pay and conditions, and record whether the person accepts.
   tags: [hiring, offers]
   status: draft
   generated: { by: "human:jdoe", at: "2026-12-03T14:00:00Z" }
   x-durion-steward: "human:asmith"
   x-durion-domain: sg:domain/human-resources
   x-durion-actors: [sg:actor/people-and-pay-framework-steward]
   x-durion-accountable-role: sg:role/people-and-pay-framework-steward   # Proposed (guide 9)
   x-durion-operations: [proposeOffer, approveOffer, recordOfferAnswer]
   x-durion-source-ids: ["mgmt:capability/offer-of-employment"]   # ids it had before
   ---
   ```

3. Write acceptance criteria as Gherkin in `.feature` files (assets) under `specifications/<slug>/`. The specification concept (`type: Specification`) lists and links them, names the rules each scenario depends on, and records its `sources`. A scenario names the business outcome, not the click path. *Proposed (17 December 2026):* give each scenario a stable id as a tag on the line above it, `@id:<slug>`, unique in its specification; rename the scenario, never the id. Its full id is `<prefix>:scenario/<capability-slug>/<slug>`, and each behaviour a program carries out names the scenario ids that test it.
4. New terms go to the glossary; rules a scenario depends on go to step 16.
5. *Proposed (17 December 2026):* **give each open question its weight.** An open question in an entry or a contract says what it `blocks` (`generation`, `release` or `nothing`), who decides it (a role, or the steward) and, where it blocks, the operations it blocks. A generator stops on a question that blocks generation (step 22).
6. *Proposed (17 December 2026; from Architecture & Standards):* **a product with screens keeps its own design system as records** in `ui/design-system.md`: **design tokens** (a semantic purpose, a value per theme, checked foreground and background pairs: EP-UX-03); **archetypes** (repeatable screen patterns with required slots and an acceptance suite that covers EP-UX-07 and EP-UX-09's outcomes); and **component contracts** (inputs, outputs, keyboard behaviour, accessible name, focus policy and states: EP-UX-02). Tokens and component contracts are rows in the record; each archetype is also a graph node that views follow (step 18). The product may adopt the Technical Team's shared design system and archetype catalog, or keep its own. *Also rests on: EP-UX-13; point 10 of the second row.*

> **From the evidence.** Delivery records often hold the traceability to keep: manifests that link issues, wireframes, rule documents and contract guides, and list the API operations per story. Acceptance criteria, by contrast, are often missing or written inline in prose, with no specification files that can be run.

### Step 16. Classify rules, record decisions and model states

**Outputs:** concepts in `policies/`, `invariants/`, `state-models/`, `decisions/` (and, *Proposed*, `decision-definitions/`)

**Adds to the ontology:** **Knowledge catalog:** policies, invariants, state models and decisions.

For every rule you found:

1. **Classify it** in `x-durion-rule-kind`: `external-constraint`, `invariant`, `application-policy` or `configurable-policy` ([guide 3](03-knowledge-authority.md)). An external constraint or invariant must cite a RAG source in `sources`, with a footnote on the claim.

   *Proposed (17 December 2026, point 6 of the second row):* **formalize each rule a program enforces.** Keep the prose and add one formal form: a decision table (typed inputs, how overlapping rows are resolved, a default, and what happens when an input is unknown) or a typed expression in the product's rule language, which an ADR chooses. Give each rule examples that come out true, false, on the boundary and unknown, as a Gherkin scenario outline in its specification. An external constraint keeps its evidence and may stay prose. A rule with no formal form is enforced by hand or blocks generation. Never run arbitrary code as a rule. *Also rests on: EP-DOM-13.*
2. **Separate business meaning from technical choice.** Business meaning is a catalog concept. How software is built (transport, error envelopes, logging, rendering) is an ADR or engineering standard, linked where it implements a business decision.
3. **Record each material choice as a decision** (`type: Decision`, a DDR): context, options, choice, reasons. The approving steward is the `verified` event; the old id goes in `x-durion-source-ids`.
4. **Model each important lifecycle** (`type: State Model`): states, allowed transitions, guards, and who or what triggers each transition. Describe meaning, not the enum that implements it.

   *Proposed (17 December 2026):* **model each lifecycle a program enforces as a closed state model:** its states, the initial state, the terminal states, each allowed transition with the operation that triggers it and the rules (by id) that guard it, and the error code an illegal transition returns. A transition not listed is forbidden. A state changes only through an operation, never by editing a field. Screen states are not business states and stay in the UI layer (step 13). Example (SilverGraph): the life of a capability contract, from `draft` through `proposed` and `accepted` to `deprecated` and `retired`. *Also rests on: EP-DOM-09, EP-DOM-10.*
5. **Optional: attested computations.** When the product defines a figure that must always be computed one sanctioned way (a tax total, a margin, a ledger balance), OKF's `type: Attested Computation` records the computation, its parameters and how a consumer can check a run. Copy the computation from its sanctioned source; never write one.

6. **Sort the conflicts before asking the steward.** *Proposed.* Writing entries brings up conflicts between capabilities, teams and sources; the domain agents report them and do not resolve them ([guide 7](07-domain-agents.md)). Put a conflict to the steward, one at a time (step 6), only when its answer would change a journey's stages, a capability's owner or a specification's outcome. Park every other conflict as an open question in the owning domain map, with the entries it touches, until a later step needs the answer (usually the contracts in step 19 or the tools in step 22).

7. *Proposed:* **Decision definitions.** A choice the product's runtime makes by machine gets its own concept, `type: Decision Definition`, kind `decision-definition` (`sg:decision-definition/<slug>`). It is neither a DDR, which records a choice made once, nor an ADR, which records an architecture choice: it describes a choice the product makes again and again, and it cites the ADR behind it. It names its owner, purpose, version, candidate query id, input and output models, shapes, fallback and evaluation set (step 20). Its thresholds are `configurable-policy` rules, and **a steward approves each threshold**; evaluation results are evidence for that choice, never the choice itself. It is versioned, validated and released inside the published revision ([guide 5](05-contracts-and-tools.md#publish-the-ontology-as-a-revision-proposed)). *Source: The Board's decision of 14 December 2026 on the runtime orchestration proposal (Technical domain map, Decisions from review).*

Everything you bring in starts as `status: draft`. It becomes `stable` when its steward approves it (step 9).

> **Reference: this repository.** The first slice, the journey *Hiring a team member*, raised three conflicts that changed the journey (whether intake approves a hire, whether the checks come before the employment agreement, where a background check sits); each went to the steward and is in a decisions table. Three that changed nothing in the journey were parked in the Management Team's open questions.

> **From the evidence.** Much of a product's knowledge sits in decision indexes and notes that give each decision's alternatives and reasons: decision records in all but name. They usually mix kinds (a business approval threshold next to a secure-coding rule), record no approval, and describe state models only through the code that implements them. Open clarification questions are often kept in separate files.

### Step 16a. Describe the data each capability acts on *(Proposed)*

**Outputs:** `knowledge-catalog/entities/`, `value-types/` and `events/`

**Adds to the ontology:** **Knowledge catalog:** the data layer. **Knowledge graph:** a node for each entity, aggregate, value type and event (step 18).

The data layer says what the business needs to hold, never how it is stored. Tool designs point to its records by id; they never hold field names or data types themselves.

1. **Write one record per entity or aggregate** (`<prefix>:entity/<slug>`, with `kind: entity` or `aggregate`). List its **attributes as rows**, never as files or graph nodes. Each row gives: the name, its meaning (a glossary term), its type (a value type or a primitive), its unit, whether it is required and what "missing" means, who sets it (a role, or "system" for values the system sets on its own clock: EP-ARC-14), whether it changes over time (dated entries: EP-DOM-07), its data class (Public, Internal, Confidential or Restricted) and, separately, whether it can hold personal data. The owning part proposes the class; the Data steward approves it, never an AI. Card data is never an attribute.
2. **An aggregate record** names its members, the invariants that hold inside it (rule ids), the operations allowed to change it, and whether it carries a version that stops a silent lost update (EP-DOM-15).
3. **A reference to another aggregate** names its target, how many it may hold, and what happens when the target goes: restrict or transfer, never cascade. Disposal under the retention schedule, or a deletion a privacy law requires, is its own recorded operation and checks for a legal hold first.
4. **Use shared value types before defining your own:** money (every amount carries its currency: EP-ARC-16), quantity with unit, civil date and instant, effective-dated value, identifier (EP-ARC-13) and version token. They are kept in the Technical Team's shared semantic model registry; the team that built each one governs it.
5. **Write each business event as a record:** the fact it records, the capability and operation that emit it, its payload (by data-record ids), its version, its ordering scope, its known consumers and the cross-domain contract it crosses. It is written with the change and sent afterwards; a receiver handles a repeat harmlessly; a breaking change is a new version beside the old (EP-ARC-06, EP-ARC-07).
6. **Name the records' retention-schedule entry** by its id, never a period, or *not set* where Records management & retention has none yet.
7. **Scope every record and query by tenant**, taken only from the verified identity (EP-SEC-04). A single-tenant product still carries one fixed tenant id.

Example (SilverGraph): `sg:entity/capability-contract` has the attributes *status* (type `sg:value-type/record-status`, set by the steward's decision), *version* (`sg:value-type/semantic-version`, set by the system) and *steward* (an `sg:role/...` id). SilverGraph is single-tenant with a fixed tenant id (The Board, 17 December 2026, point 7 of the second row), and its data layer writes the first versions of the shared value types for the registry.

*Source: 17 December 2026 (point 6 of the first row; points 7 and 8 of the second row); from Knowledge Engineering, with Data Management & Security for the class, the personal-data flag, disposal and the retention entry; EP-ARC-06, -07, -13, -14, -16, EP-DOM-07, -13, -15, EP-SEC-04, -11; Business Support's policies on data classification and on retention schedules and legal holds.*

### Step 17. Gather the evidence

**Outputs:** `rag/manifest.yaml`, `rag/sources/`

**Adds to the ontology:** **RAG:** the sources behind every external constraint and invariant.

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

> **From the evidence.** Evidence is usually scattered and unlabelled: partner interface specifications, reference material, competitor comparisons and parity plans, research notes. Help documents checked against the code are good `product-help` evidence, but where one disagrees with an accepted catalog entry, the entry wins and the document is corrected.

---

## Phase 6: Connect

### Step 18. Build the knowledge graph

**Output:** `knowledge-graph/graph.yaml` (an asset in the bundle)

**Adds to the ontology:** **Knowledge graph:** complete. Every catalog concept is a node, and the typed relationships between them are edges.

OKF links are untyped, and OKF has deferred typed relationships. The knowledge graph supplies the types, in the [shared lightweight format](../../ontologies/_schemas/README.md).

1. The graph was started in step 11. Add a node for every concept from steps 5 to 17. Its id is the concept's id (`sg:capability/offer-of-employment`), so every node resolves to a file.
2. Add graph-only nodes for things that are not documents (a state, an API operation, a permission, an event). Their `sources` name the concept or asset that defines them. *Proposed:* operation and permission nodes are **generated** from `OpenAPI.yaml` and `permissions.yaml` once the product implements them, never authored by hand. *Proposed (17 December 2026; replaces the previous sentence when Standards approves EP-OPS-06 and EP-SEC-06 version 2):* operation and permission nodes are **generated from the authored tool designs** (step 22), the same records `OpenAPI.yaml` and `permissions.yaml` are generated from, never authored by hand in the graph; so are the edges from an operation (`reads`, `writes`, `emits`, `consumes`, `requires_permission`, `audited_by`) and the `invokes` edge from a UI action. They go into their own generated named graph (a separately labelled set of facts in the RDF export), apart from the authored and the inferred facts, and are released in the same revision; the product may publish that graph or hold it back. A permission node names a permission and the operations it covers, never who holds it. Generated nodes **never define relationships between capabilities**: those stay in the authored graph ([guide 3](03-knowledge-authority.md)). *Source: The Board's decision of 14 December 2026 on the runtime orchestration proposal (Technical domain map, Decisions from review).*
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
| `Operation` | An API operation, by operation id (graph-only; *Proposed:* generated, item 2) |
| `Permission` | A permission an operation requires (graph-only; *Proposed:* generated, item 2) |

| Edge type | Meaning |
| --- | --- |
| `transitions_to` | A state can move to the target state |
| `specified_by` | A capability's behaviour is in the target specification |
| `realized_by` | A contract is implemented by the target operation or event |
| `emits` / `consumes` | Publishes or reacts to the target event |
| `requires_permission` | An operation needs the target permission |
| `decided_by` | A rule was set by the target decision |
| `supersedes` | Replaces the target (mirrors OKF's `superseded_by`) |

*Proposed (17 December 2026):* the data and UI layers add these types. The authored ones go in `graph.yaml`; the generated ones come with the operation nodes (item 2).

| Node type | Layer | Id | Authored or generated |
| --- | --- | --- | --- |
| `Entity` (exists) | data | `<prefix>:entity/<slug>`, `props.kind`: `entity` or `aggregate` | authored |
| `ValueType` | data | `<prefix>:value-type/<slug>` | authored |
| `State` | data | `<prefix>:state/<entity-slug>/<state-slug>` | authored |
| `Event` | data | `<prefix>:event/<capability-slug>/<fact-slug>` | authored |
| `AuditRequirement` | data | `<prefix>:audit-requirement/<slug>` | authored |
| `Persona`, `UserGoal`, `View`, `UIAction` | UI | `<prefix>:persona/<slug>`, `user-goal`, `view`, `ui-action` | authored |
| `Archetype` | UI (design system) | `<prefix>:archetype/<slug>` | authored |
| `Operation` | tools | `<prefix>:operation/<capability-slug>/<action>` | generated |
| `Permission` | tools | `<prefix>:permission/<slug>` | generated |

| Edge type | From → to | Meaning |
| --- | --- | --- |
| `transitions_to` | State → State | `props.trigger` (an operation id), `props.guards` (rule ids) |
| `refers_to` | Entity → Entity | a reference across aggregates; `props.cardinality`, `props.on_delete` (`restrict` or `transfer`) |
| `serves` | UserGoal → Capability; View → UserGoal | the UI links to the business layer and never redefines it |
| `follows_archetype` | View → Archetype | the screen pattern a view follows |
| `realized_by` | Capability → Operation | generated |
| `reads`, `writes` | Operation → Entity | generated from the tool design |
| `audited_by` | Operation → AuditRequirement | generated from the tool design |
| `invokes` | UIAction → Operation | generated |

Membership uses the existing `part_of` (an entity in its aggregate, a state in its entity's lifecycle, a UI action on its view); a rule that governs an operation, an event or a view uses `governed_by` (a view is governed by the accessibility rules EP-UX-01 to -15). A threat model is a `Document` with `props.kind: threat-model`. **Attributes, routes, design tokens, component contracts and error outcomes are not nodes:** they are rows in their records. Where a query needs an attribute's class or personal-data flag, the RDF export expands the rows into a separate generated named graph. *Source: 17 December 2026 (point 8 of the second row); from Knowledge Engineering, Architecture & Standards (archetypes) and Data Management & Security (audit requirement).*

*Proposed (17 December 2026):* **bindings stay out of the authored graph.** A binding names a technology, so it is never a node in `graph.yaml`. Its versions are entries in the register of recommended components, and the link from each generated file to its semantic id is in the revision's traceability manifest (step 22). From those two sources the export generates a separate named graph for the revision's bindings (for example `<revision>/bindings`), holding only binding versions, their stack, `binds` edges to the operations and views they realize, and `supersedes` edges between versions. A query reads it only when it names it (step 20). *From Architecture & Standards and Knowledge Engineering.*

*Proposed:* candidate capabilities and roles use the types the organization graphs already use ([guide 9](09-capabilities-and-roles.md)): `Capability` and `Actor` nodes, `part_of` for the owning subdomain, `owned_by` from a capability to its accountable role, and `relates_to` with a note for spans, the domains a role works in, and contributing roles.

Author the graph from the catalog. Runtime artifacts that need graph-like data are generated from the graph and glossary (step 22), never kept beside them by hand.

*Proposed:* **the RDF export is generated, never authored.** The graph can be exported to RDF by a published mapping (in this repository, "The RDF mapping" in [`semantic-tooling.md`](../../ontologies/technical/domain-models/reviews/semantic-tooling.md) and [`scripts/export_rdf.py`](../../scripts/export_rdf.py)), so that shapes and queries any stack can run work on it. Edit the graph, never the export. An edge a query or rule derives is not an authored fact ([guide 3](03-knowledge-authority.md)). *Source: The Board, the Technical domain map's Decisions from review, 11 December 2026.*

*Proposed:* **keep exactly one authored source.** `graph.yaml` is the default. Where the authored source is not RDF, the RDF is generated and never committed.

*Proposed:* **a runtime reads a published revision.** If a product's runtime queries the graph, it loads a store from the RDF export (never from the YAML, never by hand), pinned to a published revision ([guide 5](05-contracts-and-tools.md#publish-the-ontology-as-a-revision-proposed)). The store is read-only, runs inside the Product Team's environment, and answers queries with the caller's authorization and tenant scope; no personal data leaves the Product Team's environment. It is never the source: it is rebuilt from a new export, and nothing writes to it directly. Each export carries a revision id, the mapping version and the derivation versions.

*Proposed:* **once anything outside the build reads the export** (a runtime, a store, another team, a customer), fix the base IRI and publish it. From then on IRIs are stable: rename a label, never an IRI, and a changed IRI is a versioned breaking change ([guide 1](01-structure.md#identifiers-proposed)).

*Source for these three paragraphs: The Board's decision of 14 December 2026 on the runtime orchestration proposal (Technical domain map, Decisions from review); evidence: `tech:rag/ontology-driven-ai-orchestration-v2`.*

> **Reference: this repository.** These runtime rules are for products. This repository has no runtime, and its own choices stand as decided on 11 to 13 December 2026: `graph.yaml` is its only authored source, its graph tool loads the export and is never the source, its tool-design facts stay private and are never exported, and its base IRI stays a placeholder.

> **Reference: this repository.** For the first slice (the journey *Hiring a team member*) no type was added to the schema: policies and invariants became `Rule` nodes, specifications and contracts `Document` nodes with a `kind` property, glossary terms `Concept` nodes, and the edges were `governed_by`, `documented_by` and `relates_to`. The Technical Team's agent proposed that representation and listed the types to ask for later. The typed edges between capabilities came from the contracts of step 19, so the two steps ran together: 43 edges from 19 contracts, with two pairs where the agents disagreed kept in the review notes.

> **From the evidence.** A product may have no knowledge graph, only partial ones: a navigation generator that links domains, modules and decision records, or an assistant lexicon that links entities to schemas, tools and screens. Both are evidence for nodes and edges; neither is a source of meaning.

### Step 19. Write the contracts

**Outputs:** `contracts/<slug>.md`, `contracts/errors.md` (*Proposed*)

**Adds to the ontology:** **Knowledge catalog:** the contracts, which the tools are generated to honour.

1. For each capability, write a **capability contract** (`type: Capability Contract`): inputs, outputs, preconditions, guarantees, error behaviour, and the rules it enforces ([guide 5](05-contracts-and-tools.md)).
2. For each context-map relationship that carries information, write a **cross-domain contract** (`type: Cross-Domain Contract`): what is exposed and required, the owner, permitted interactions and shared meaning.
3. Keep one error vocabulary for the product (`type: Reference` or `Glossary`): codes, meanings, and what the caller or user should do next.
4. Link each contract to its capability, specification, rules, ADRs and decisions. Its `status` and `verified` tell a consumer whether it can rely on it.

Write the contract from the business side. The OpenAPI document describes the exposed interface; it does not replace the contract.

*Proposed (17 December 2026; from Delivery Practices & Tooling):* the OpenAPI document is generated from the contract, the operation records and the data layer. It describes the exposed interface and never replaces the contract.

*Proposed (17 December 2026; from Knowledge Engineering and AI & Agent Engineering):* a contract states, for idempotency, events, the state model, concurrency and screens, either what applies or *not applicable* with a reason; a generator treats an absent answer as missing, not as "not needed". The error vocabulary gains a `conflict` class (the record has moved on: its version, a retry key used with a different request, or its lifecycle stage), the product maps each class to its transport answer once, in one table, and a code of class `undecided` blocks generation of the operation that raises it ([guide 5](05-contracts-and-tools.md), [error template](../../ontologies/_templates/errors.md)).

> **Reference: this repository.** The Technical Team's agent proposed the method first (a contract template, an error scheme of `<prefix>.<class>.<condition>` codes in seven classes, one error file per team); then six domain agents wrote 19 capability contracts and 6 cross-domain contracts for the journey. Writing them surfaced what the earlier steps had not: hand-overs with no context-map row (the selected person's applicant record, the recruiting-partner services), context-map rows the two teams word differently, and a missing stage (nobody made the offer). That last one went to the steward, was decided the same day, and came back as a new candidate capability, a new journey stage and a nineteenth contract. Nearly half of the 56 error codes (27) are `undecided`: cases no rule covers yet.

> **From the evidence.** Contracts are often per-domain guides with their own readiness markers, cross-domain contracts left in draft, and error codes spread across a shared document, domain files and module READMEs.

---

## Phase 7: Check and keep current

### Step 20. Index and check the bundle

**Outputs:** `index.md` in each folder, CI checks, competency questions

**Adds to the ontology:** Nothing new. Every layer is indexed and checked.

1. **Generate `index.md`** in each folder: one section per group, one line per concept with its `description` (OKF §8). Agents read the root index first and go one level at a time. The generator must keep the root `index.md` front matter. Curate the concepts, never the indexes.
2. **Validate OKF conformance:** front matter parses as YAML; `index.md` and `log.md` follow OKF; every concept has `type`, `title`, `description`; every path field resolves.
3. **Validate the ontology rules:** every concept's path matches a kind in the id table; every graph node resolves to a concept or has `sources`; every `stable` concept in the catalog has a steward and a current `human:` verification; every external constraint and invariant cites a source; no concept is past its `stale_after` at release.
4. **Run the checks in [guide 6](06-quality.md):** graph, permissions, API documentation, contract compatibility, and that generated views (indexes, capability and role maps, agents) are current. Run the freshness checks on a schedule as well as on pull requests: a pull-request check cannot see a source that changed elsewhere. *Proposed:* when a runtime reads the ontology, also run the publication checks in [guide 5](05-contracts-and-tools.md#publish-the-ontology-as-a-revision-proposed). If the product chooses tools at run time, also check that every tool in the MCP catalog maps to a capability and every write operation carries the approval its mode requires, and keep a test that a tool hidden from the list still fails authorization when it is called.
5. **Write competency questions** per domain ("Why is this workorder blocked?", "Which capabilities change if the approval threshold changes?") and test against them before a release. *Proposed:* test a question by query where its kind allows (dependency, impact or placement), and by reading otherwise ([guide 6](06-quality.md)). *Proposed:* a competency query declares which graphs it reads (asserted, inferred) and runs from an approved template; a runtime never sends free text to the store as a query.
6. *Proposed:* **Keep an evaluation set for each decision definition** (step 16): a labelled set of test requests that includes unsupported, ambiguous, cross-domain and adversarial requests, and requests for restricted operations. Run it against the product's baseline and performance budgets before a release and on a schedule. Its results are evidence for the steward; they never set a threshold.

7. *Proposed (17 December 2026):* **if the product generates code, add the checks for the new layers** ([guide 6](06-quality.md)): every record parses into a strict typed model that refuses unknown fields and wrong types, before the shapes run; every attribute has a type and a class; every state model is closed; every formal rule gives its stated outcome on its true, false, boundary and unknown examples; every view and UI action resolves to an accepted capability and operation; and no record in the business, data or UI layers names a language, framework, database or library (only a binding does).

*Source for the additions to items 4 to 6: The Board's decision of 14 December 2026 on the runtime orchestration proposal (Technical domain map, Decisions from review); guide 5's Established authorization rule. Source for item 7: The Board, 17 December 2026; from Knowledge Engineering and Experimentation & Innovation (the technology-name check).*

> **Reference: this repository.** For the first slice, two scripts were added to CI: `validate_catalog.py` (ids against paths, links, sources, graph nodes, error codes, and that every rule a contract enforces has a `governed_by` edge) and `generate_catalog_index.py` (an `index.md` per catalog and per folder, each entry described by its own first sentence, since the entries have no `description` field). Three domain agents then proposed 24 competency questions for the journey and tested them: 5 answered, 16 partly, 3 not. The questions found what the checks could not: contracts and graph that disagreed on an edge, a rule enforced in a contract but missing from the graph, stale stage numbers, and hand-overs with no agreed message. The repository's front matter is not OKF's (`id`, `status`, `steward` in place of `type`, `title`, `description`), and no `stable` status, `stale_after` or verification record is in use yet.

> **From the evidence.** A product may already have a generated index called a "knowledge catalog" that only points at documents, with format and freshness checks. In these guidelines the knowledge catalog is the authoritative content, and an index is just `index.md`. Watch also for extension keys that are not namespaced: OKF v0.3 asks for `x-<producer>-<name>`.

### Step 21. Keep it current

**Output:** `log.md`, and a working change-control loop

**Adds to the ontology:** Nothing new. The loop that keeps every layer true.

1. **Knowledge first.** When business meaning changes, change the concept, trace the impact through the graph, then update specifications, contracts, tests, code and tool metadata ([guide 3](03-knowledge-authority.md)). Changing the meaning updates `generated.at`, which drops the concept to unverified until its steward verifies it again.
2. **Implementation fixes don't need a rule.** Only changes in meaning go through the catalog.
3. **Retire, don't delete.** Set `status: deprecated` and `superseded_by`. To move a concept, leave a deprecated stub at the old path. *Proposed:* an ADR that replaces another is marked `superseded_by`; a runtime choice is never changed without a new ADR. *Proposed (17 December 2026):* while the old concept is still served, its house status is `deprecated`; once it is no longer served, it is `retired` and also carries `x-durion-retired: true` (see "Status" above).
4. **Review on schedule.** Set `stale_after` where a review date is known; don't invent one.
5. **Log structural changes** in `log.md`: dated `YYYY-MM-DD` headings, newest first, one prose line per change, no front matter (OKF §9).
6. **Feed discoveries back.** A question that support, sales or an agent could not answer is a gap: add it to the domain's open questions and the competency questions.
7. *Proposed:* **Settle what is open in one cycle, not piecemeal.** Once decisions are recorded, their knock-on effects leave open points. Settle them in one cycle:
   1. Gather every open item into one register.
   2. Sort each item by kind: settled, work, a team's design choice, policy content, a role question, or needs evidence.
   3. Put only the design choices to the teams, in one consensus round of at most three rounds.
   4. The steward chooses where the teams cannot agree, then confirms the whole set.
   5. Carry the set through in one apply.
   6. List what the apply leaves open, then ask the steward the points to confirm, all at once, each with options and a recommendation.

   Policy content, role questions and evidence stay open and are listed, not put to the teams.
8. *Proposed:* **Rebuild derived facts when their sources change.** When a source fact, a mapping or a derivation changes, rebuild the inferred graph; never keep a derived fact whose source is gone.
9. *Proposed:* **Runtime signals are questions, not facts.** A repeated violation, low confidence or a frequent fallback opens a question in the domain's open questions. It proposes a change; it never changes the catalog or the graph by itself.

*Source for the additions to items 3, 8 and 9: The Board's decision of 14 December 2026 on the runtime orchestration proposal (Technical domain map, Decisions from review).*

> **Reference: this repository.** Each team's catalog has a `log.md` from the first slice on, written by hand: one dated heading, one line per structural change. Changes of meaning go through the domain map's "Decisions from review" first and are then carried into the catalog, the graph and the generated views in the same pull request ([guide 3](03-knowledge-authority.md)); the decision on who makes the offer was the first to go round that loop after contracts existed, and it reached the catalog entries, contracts and specifications of two teams, three graphs and the generated maps.

> **Reference: this repository.** Item 7 is the `settle-open-items` skill. It was first run on 9 December 2026, after the steward survey's knock-on effects had been fed through the teams a few points at a time and the steward asked for one list instead. The cycle went like this:
> - **Register:** gathering and sorting produced one register of 439 items. Those that repeated another were marked as duplicates.
> - **Consensus round:** 176 design choices went through it. Three consent rounds left 20 for the steward to choose between, and the steward confirmed all 176.
> - **Kept open:** the policy, role and evidence items were listed, unanswered, as one open question.
> - **Apply and confirmations:** one apply carried the decisions through and listed what it left open, including 29 points to confirm. The steward answered them one at a time. Two answers needed a proposal first: a domain agent proposed four accountable roles, and the Technical Team proposed a way to show a branch inside a journey.
>
> The files are in `ontologies/management/domain-models/reviews/open-register/`.

---

## Phase 8: Build the tools

### Step 22. Build the tools

**Output:** `tools/`

**Adds to the ontology:** **Tools:** the layer that agents and applications run on.

This is the last step of the build, and what the earlier ones are for: the tools are how agents and applications use the ontology, so they are only as good as the catalog, graph and contracts under them. *Proposed:* choose which capabilities get tools first from their degree of automation (step 14): deterministic and AI-autonomous capabilities need a tool to run at all, AI-led and AI-assisted ones need tools a person can check, and a third-party capability needs the hand-over to its provider.

1. Every API operation carries complete OpenAPI documentation, generated from the implementation and never hand-edited ([guide 5](05-contracts-and-tools.md)). *Proposed (17 December 2026; replaces this item when Standards approves EP-OPS-06 version 2):* every API operation's OpenAPI documentation is generated from the published ontology revision (the contracts, the tool designs and the data layer) and never hand-edited.
2. Keep `permissions.yaml` current, with a description a person can review for each permission.
3. *Proposed:* keep **access capabilities**: job-shaped bundles of permissions ("see the work-in-progress board") from which roles are built, each with a plain-language description, so a steward reviews access as work.
4. *Proposed:* generate a **lexicon** for any runtime component that narrows questions to entities, tools and documents: entity keys, terms by language, verified identifier patterns, related entities, schemas, tools and screens, all derived from the graph, glossary and OpenAPI. *Proposed:* the lexicon and any candidate query read the same published revision.
5. Generate the MCP tool catalog in the delivery pipeline, and enforce authorization when a tool runs.
6. *Proposed:* **before a runtime uses the ontology to choose tools,** add the decision definitions (step 16) and their evaluation sets (step 20), and set a performance budget (calls, latency, context size, retries), evaluation metrics with a baseline, and a rollback path to the previous revision and to the previous way of working. Publish the ontology the runtime reads as a revision ([guide 5](05-contracts-and-tools.md#publish-the-ontology-as-a-revision-proposed)), and record each runtime choice in an ADR. Run each decision in shadow before enforcing it ([guide 5](05-contracts-and-tools.md#runtime-decisions-over-the-ontology-proposed)).
7. *Proposed:* **make a build-or-buy record for each runtime component:** the decision-model provider, the RDF store, the graph store and any reasoner. Each record covers the licence (reviewed by Legal), the data the component receives (checked against Business Support's security and privacy policies), where it runs, its cost, how to leave it, and the contract points a bought product must honour. *Proposed (17 December 2026; from Architecture & Standards):* the list also covers any retrieval index and each library of the product's binding. The graph store has no default in these guides; it is chosen by ADR.

*Source for the additions to items 4, 6 and 7: The Board's decision of 14 December 2026 on the runtime orchestration proposal (Technical domain map, Decisions from review); evidence: `tech:rag/ontology-driven-ai-orchestration-v2`.*

The items below are *Proposed* (17 December 2026) for a product that generates its code from its ontology.

8. **Choose a binding and record it in an ADR** ([guide 5](05-contracts-and-tools.md)). The Technical Team's Go and Angular bindings are a reference architecture: a product adopts one, adapts it or uses its own. The ADR names the binding's version, its OpenAPI dialect (pinned from the Technical Team's reference profile), its generator versions, the ontology revision it was generated from and the business decision it implements (EP-ARC-17). A binding version stays *trial* until it has been generated and measured on SilverGraph and on one Product Team's pilot. *From Architecture & Standards, Delivery Practices & Tooling and Experimentation & Innovation; point 2 of the second row.*
9. **Choose what is generated by the capability's `realization`.** `build`: a generated API, bindings and extension seams. `buy` and `open_source`: a generated API that is the acceptance test for the adapter in front of the product (EP-ARC-09). `buy_and_extend`: the same, plus bindings and seams for the extension only. `provider_handover`: the hand-over and hand-back operations behind one adapter. `manual`: no binding. `not_decided`: nothing is generated; it blocks generation like an open question. The tool design names each operation's `operation_id`, its transport and its extension seam; the stack's own names (package, public interface, component) go in the product's binding record in `tools/bindings/`, keyed by `operation_id`, and never in the tool design. *From AI & Agent Engineering.*

   Example (SilverGraph): `sg:capability/mentor-capacity-monitoring` is to be built, so its operation `sg:operation/mentor-capacity-monitoring/check-mentor-capacity` gets a generated API and a Go binding; the binding version is the register entry `sg:binding/go/1.0.0`, and a query that joins the bindings graph with the product graph lists the capabilities that version realizes. `sg:capability/offer-of-employment` is to use an open-source product, so its operations get only the generated API that the product's adapter must pass.
10. **Check a capability is ready to generate.** Every operation has its class, consistency and idempotency (or *not applicable* with a reason), its outcomes with retry guidance, and its measurable requirements and audit requirement where they apply. No code it raises is `undecided`, it is not `open: true`, its realization is not `not_decided`, and no open question naming it `blocks: generation`. An absent block is a missing answer, not "not needed", and a missing input is a failure, never a pass. *From AI & Agent Engineering and Knowledge Engineering.*
11. **Record each operation's measurable requirements** that apply (latency, throughput, concurrency, data volume, dependency time-out, availability, recovery point and recovery time) as `quality-requirement` records: scope, metric and unit, threshold, workload and environment assumed, how it is measured, the role that owns it and the acceptance criterion. A threshold no steward has set is recorded as *not set*; the generator never fills it in. Retention is not one of them: name the retention-schedule entry that applies to the operation's records, by its id, never a period, and where no entry exists record it as *not set* and ask Records management & retention. *From Delivery Practices & Tooling and Data Management & Security; EP-OPS-12; Business Support's policy on retention schedules and legal holds.*
12. **Name the audit requirement of every command:** what is recorded, by which stable actor id, with which retention-schedule entry (an id, never a period). *From Data Management & Security; EP-SEC-10.*
13. **Generate the telemetry with the operation.** Each operation's traces and metrics are named from its stable operation id; every log line and trace carries the correlation id (EP-OPS-05); log levels follow EP-OPS-09; no sensitive value appears in a span, metric label or log (EP-SEC-14). A screen's telemetry events carry no sensitive values either. *From Delivery Practices & Tooling.*
14. **Rebuilding on a new technology: pilot first.** Before generating the whole product, generate and test a few pilot slices, one for each kind of behaviour the product has (for example a simple record with create, read, update and delete; a multi-step transaction; a workflow heavy with conflicts and errors). The team chooses them from capabilities whose records are approved and whose realization is `build`, or the extension of `buy_and_extend`. Keep a pilot record in `domain-models/reviews/pilots/` for each: what it tests, the ontology revision it was generated from, what was measured, the baseline from its first run, and the outcome (adopt, revise or drop). Targets are set by a steward after the baseline, never assumed. Then change one ontology record on purpose, regenerate, and check that only the expected outputs change. *From Experimentation & Innovation; rule 26.*
15. **Where the work runs.** The generators and checks are developed in the Technical Team's tools-development sandboxes, on synthetic data only. A product's pilots run in the Product Team's own product-development sandbox, under that team's data rule. A copy of the product's code enters a Technical sandbox only as code, configuration and schema, with no secrets, production addresses or personal data, and with the team's agreement. *From Experimentation & Innovation; the Technical Team's sandbox policy (points 2 and 4).*
16. **Run old and new side by side until the switch.** Plan the switch as a migration with a defined overlap (EP-ARC-07): what runs where meanwhile, how data moves, how to go back, and when the old code is retired. *From Experimentation & Innovation.*

These files are assets. Link each from the capability and contract concepts that describe them, with `resource` where a concept describes one operation.

> **Reference: this repository.** An organization's ontology has no implementation to generate from, so the first slice ran this step *specification-first*: for each of the journey's 19 capabilities the owning domain agent wrote one operations file from the contract (operations by kind, inputs and outputs by kind of fact, preconditions and guarantees by contract number, error codes, one permission per operation, who may call it, whether an AI agent may, and the human approval point the capability's mode requires). `permissions.yaml`, access capabilities and the lexicon are assembled from those files, and two scripts check them in CI. A separate agent then proposed, per capability, whether it would be bought, built, handed to a provider or left manual, and grouped the 19 into four applications, each with the contract points a bought product must honour: the acceptance test for sourcing. The step found that the approval rule for AI-led capabilities reads as a gate when applied to a team's own request, that the two sides of a hand-over name its event differently until they agree, and 17 failure cases no contract covers. Nothing is implemented; when something is, its generated OpenAPI replaces the design as the source. *Proposed (17 December 2026; from AI & Agent Engineering):* contracts come first, so the design is the source from which OpenAPI is generated.

> **Reference: this repository.** The second journey was run as one standard pass through phases 5 to 8 instead of four separate ones: a script plans the work from the graph (which capabilities a journey uses, what each lacks, which domain agent owns it); each agent writes entry, specification, contract and tool design for its capabilities from one standing brief and reports in one notes format; a script carries the notes into the shared files (error vocabulary, glossary, graph, permissions), runs every check and writes the review notes; a second, short pass adds competency questions, rules from new evidence and the sourcing proposal. Fourteen capabilities across four teams took two rounds of agents and passed every check on the first apply. Writing a failure's error code with its contract removed the missing-code problem, and letting only the emitting side name an event removed the mismatched event ids.

> **From the evidence.** The tools layer is often the most complete: generated OpenAPI and permission catalogs per module, a workflow that regenerates specs and SDKs after each contract change, and an access-capability catalog with a check. A hand-curated entity lexicon is common; in an ontology it is generated.

---

## Checklist

| Step | Done when |
| --- | --- |
| 1 | One page shows the organization, how it works and what it produces, and its source is kept |
| 2 | The root `index.md` declares `okf_version: "0.3"`, a routing `description` and a licence; stewards are named as `human:` actors |
| 3 | Every existing artifact has a target, an authority and a currency; nothing historical comes in without `status: deprecated` |
| 4 | The working rules are in one file at the root, and the last decision that changed a rule changed the file too |
| 5 | Every domain is a concept with a classification, an owner and the reasons for its module mapping; every decision is in a decisions table and carried into the maps |
| 6 | Every open question about where something sits has an answer in a decisions table, or is listed as open |
| 7 | Every inter-domain flow has a relationship type; every external party has an anti-corruption layer |
| 8 | Every term used in a specification is in the glossary |
| 9 | Every domain agent has a contract; the steward chose at each decision point and approved each stable document |
| 10 | Graph validation and the generated-view checks run on every pull request |
| 11 | Every subdomain has candidate capabilities in the graph, and the capability map is generated from it |
| 12 | Failure scenarios and an outside comparison have been walked; every decision's links and wording are carried through |
| 13 | Personas, roles and access roles are separate; every role has a home domain; every capability belongs to a journey |
| 14 | Every capability has a primary mode and a provider, each with a reason |
| 15 | Every capability is a concept with a specification and at least one `.feature` file, and one accountable role (or a recorded reason why not) |
| 16 | Every rule has a rule kind; every material choice is a decision; accepted ones are `stable` with a current steward verification; *Proposed:* every rule a program enforces has a formal form and its four kinds of example, and every lifecycle it enforces is a closed state model |
| 16a | *Proposed:* every entity a capability acts on has a record; every attribute has a type, a class and a personal-data flag |
| 17 | Every external constraint and invariant cites a Reference with a licence and a review date |
| 18 | Every graph node resolves to a concept or has sources; the graph validates |
| 19 | Every capability has a contract; every context-map flow with data has a cross-domain contract |
| 20 | Indexes are generated, OKF and ontology checks pass, competency questions pass |
| 21 | The last change in meaning went through the catalog first and is in `log.md` |
| 22 | Every operation has documentation and a permission entry; the MCP catalog and lexicon are generated; *Proposed:* the binding is recorded in an ADR and every generated capability passed the readiness check |

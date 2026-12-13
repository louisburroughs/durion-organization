---
id: tech:domain-model/review/semantic-tooling
status: draft
owner: Technical Team (Knowledge Engineering)
version: 0.2.0
---

# Pydantic, SHACL, SPARQL and SWRL in the ontology build (Proposal)

From `tech-knowledge-engineering`, subdomains *Ontology quality & validation tooling* and *Ontology engineering methods*. **Everything designed below is a Proposal**, not a decision. Facts about the repository are kept apart and cite their files. No outside research was used: where a library or standard is described, that is our understanding, **unverified**, and marked so. Nothing else in the repository was changed.

## Decided since

- 11 December 2026 (Technical domain map, Decisions from review): The Board accepted the recommendation on all five questions for the steward, (a) in each case, and reworded rule 25 as the reviewers suggested (see "Changes to the guidelines"). The guideline changes stay *Proposed* until the Standards subdomain approves them; the CI steps wait for a Governance decision. The other concerns in "Review by the ontology topic" are not decided.
- 11 December 2026, the same day (Technical domain map, Decisions from review, item 5): The Board **amended** answer 5. SHACL still takes on new rules first, as warnings. Once that first step has been validated, a later step of the migration plan moves the existing Python graph checks to SHACL too. This changes our earlier recommendation that existing checks stay in Python; the sections changed are marked "Changed by The Board, 11 December 2026". The Board also asked for a migration plan for all the repository's current content; it is in "Migration plan" below.
- 11 December 2026 (Technical domain map, Decisions from review): The Board answered the migration questions: M1 (a) and M2 (a) as recommended; on M3 it chose none of the options: the parallel run lasts **at most five runs**. Wave 8's exit criterion follows that answer where it differs from the text below.
- 11 December 2026 (Technical domain map, Decisions from review): The Board set the plan's **scope**. A Product Team chooses whether its own product ontology uses this structure (the models, the RDF export, shapes and queries); it is optional. This repository's own Product Team ontology, `ontologies/product-team/` (prefix `pt`), the generic Product Team that serves as the default and example, is still migrated with the other three teams' content. See "Scope" in the migration plan.
- 11 December 2026 (Management domain map, Decisions from review): Governance decided, and The Board confirmed, **when the checks join CI**. A generated-file `--check` blocks as soon as its wave is finished (`generate_schema.py --check` now); other new checks start as reports. A new shape becomes an error after five clean runs in a row on `main`; a rewritten Python check becomes a shape error in the pull request that retires it. Competency query results never fail CI and run in a separate job, but a query file that cannot run fails the main check.
- 12 December 2026 (Management domain map, Decisions from review): The Board, deciding for Governance, **retired the graph checks (groups A to D) in wave 9** as soon as they met the exit, without waiting for groups E and F. See "Wave 9 result" below.
- 12 December 2026, the same day (Management domain map, Decisions from review): The Board, deciding for Governance, **retired groups E and F too**, waiving the five clean runs for these two groups only, after AI & Agent Engineering agreed for group F with five conditions. See "Wave 9 result: groups E and F retired" below. The six wave 6 findings were fixed in the same pull request, with The Board's answers on the two that needed a choice (Management and Product Team domain maps, Decisions from review).

- 13 December 2026 (Management domain map, Decisions from review): The Board, deciding for Governance, **made the new shapes S1 to S6 errors now**, without waiting for five clean runs. See "After wave 9" below.

## Addenda

- 12 December 2026: [a runtime orchestration architecture compared with this plan](semantic-tooling-addendum-runtime-orchestration.md). It finds that the architecture does not fit this plan and contradicts the decisions on SWRL, Neo4j, the authored source and the group F conditions. It changes no decision.

## Answer

Three of the four tools have a place; SWRL does not.

- **Pydantic** checks single records (one graph file, one catalog front matter, one operations file). It belongs in phase 3 (step 10) and phase 8 (step 22) as shared typed models for the Python scripts. It is repository tooling, not a method we ask Product Teams to use.
- **SHACL** checks rules that span the whole graph. It should start by adding the rules that **no script checks today** (rules 20 and 23: one subdomain, one accountable role, every capability in a journey), not by re-writing checks that already work. *Changed by The Board, 11 December 2026:* once the export and those first shapes are validated, the existing graph checks move to SHACL as well, after a period in which both give the same findings (see "Migration plan", wave 8).
- **SPARQL** turns the graph-answerable competency questions (kinds *dependency*, *impact*, *placement*) into tests with expected answers, in phase 7 (step 20). The others (*exception*, *hand-over*) are answered from contract prose and stay agent-read.
- **SWRL** is left out: it needs OWL and a reasoner, and nothing we need is missing without it.
- **A graph tool** is for exploration. No check depends on it yet. *Decided by The Board, 12 December 2026:* it is **Oxigraph**, loaded from the RDF export, in place of Neo4j loaded from `graph.yaml`, and it may run in CI as well as locally (see "Neo4j's place").

All of this needs one prerequisite: a published **mapping from `graph.yaml` to RDF**.

### Terms used here

- **RDF** (Resource Description Framework): a W3C standard for writing a graph as three-part statements (subject, predicate, object), called *triples*, with web-style identifiers (*IRIs*). **Turtle** is a text format for RDF.
- **OWL** (Web Ontology Language): a W3C language on top of RDF for describing classes and properties so that a program called a *reasoner* can infer new facts.
- **SHACL** (Shapes Constraint Language): a W3C language for writing *shapes*, rules that an RDF graph must meet, and getting a report of every place it doesn't.
- **SPARQL**: the W3C query language for RDF.
- **SWRL** (Semantic Web Rule Language): an if-then rule language for OWL. Our understanding is that it is a W3C *Member Submission*, not a W3C Recommendation.
- **Cypher**: Neo4j's query language for *property graphs*, graphs whose edges carry their own properties, as `graph.yaml`'s edges do.
- **Pydantic**: a Python library that checks data against typed classes and can write a JSON Schema from them.

## From the repository

- The graph format is a property graph: nodes and edges both carry a free `props` object (`ontologies/_schemas/README.md`; `ontologies/_schemas/knowledge-graph.schema.json`, where `props` is `{"type": "object"}` with no inner rules). The four graphs hold 16,543 edges between them (counted with a search on `graph.yaml`, 11 December 2026).
- Some props hold ids (`replaces`, stage `roles`, deviation `capability`); some hold free text that names other things without ids. An example is `hands_to` on Technical journeys ("Knowledge Engineering: product-ontology guideline drafting ..."), a property the schema README does not list.
- `scripts/validate_graphs.py` checks the JSON Schema, id prefixes, duplicate ids, dangling edges, abstract and concrete journeys, and branches. **It does not check** that a capability is `part_of` one subdomain, is `owned_by` one role, or is used by a journey. Those rules (one-page rules 20 and 23, `guidelines/product-ontology/README.md`) are only read by the generators (`scripts/generate_capability_maps.py`, `scripts/journey.py`), which do not fail on a breach.
- `scripts/validate_catalog.py` and `scripts/validate_tools.py` read YAML and Markdown as plain dictionaries; `scripts/tools_common.py` shares graph loading between the tool scripts only.
- CI installs only `pyyaml` and `jsonschema` (`.github/workflows/checks.yml`).
- Guide 6 asks for constraints "in machine-interpretable form so agents can check them" and lists coverage, freshness and consistency measures (`guidelines/product-ontology/06-quality.md`).
- Competency questions carry a *kind* (`dependency`, `impact`, `placement`, `exception`, `hand-over`) and a *How* that is already a traversal in words (`ontologies/product-team/domain-models/competency-questions.md`, `pt-hiring-01` to `-08`).
- The recorded tests found that the graph and the contracts disagree: `pt-hiring-02` and `pt-hiring-04` were only "partly" answered because a `requires` or `governed_by` edge is in a contract but not in the graph. CLAUDE.md lists, under known gaps, "no check that a contract's 'Related capabilities' table matches the graph's typed edges".
- One-page rule 8 (*Established*): the MCP catalog is regenerated from OpenAPI and `permissions.yaml`. Guide 5 calls the API contract "the backbone of the MCP tool catalog".
- Shared semantic models are kept in the Knowledge Engineering *Shared semantic model registry*, separate from the components register; the team that built a model governs it (`ontologies/technical/domain-models/domain-map.md`, Decisions from review).

## Where each tool fits

*Proposal.* It builds on guide 8's phases, guide 6's checks and the scripts as they stand.

### By phase and step

| Phase, step | Pydantic | RDF export, SHACL | SPARQL | SWRL |
| --- | --- | --- | --- | --- |
| 1–2 (frame, domain map, context map, glossary) | — | — | — | — |
| 3, step 10 (checks early) | Typed models for graph files | The export, and the first shapes as **warnings** | — | — |
| 4, steps 11–14 (capabilities, roles, journeys, automation) | Typed `mode`, `provider`, `status`, `basis` | Shapes for rules 20 and 23; they warn while candidates are being added | — | — |
| 5, steps 15–17 (specifications, rules, evidence) | Catalog front matter | A shape beside an invariant **only** where the invariant is about the ontology's own structure (see below) | — | — |
| 6, step 18 (graph) | — | Shapes for catalog concepts: a capability `documented_by` one specification and one contract | — | — |
| 6, step 19 (contracts) | — | — | Supplies the graph side of the contract-table check; the check itself stays Python | — |
| 7, step 20 (index and check) | — | Shape report feeds the consistency measure | Competency tests with expected answers; the impact query | — |
| 7, step 21 (keep current) | — | — | Impact query for "knowledge first" changes | — |
| 8, step 22 (tools) | Models for `tools/operations/*.yaml` | — | — | — |

**Why invariants rarely get a shape here.** SHACL checks data. This repository's graph holds no instance data: no actual hires, no actual decisions. An invariant such as `pt:invariant/consensus-not-voting` constrains what happens at run time, so a shape cannot check it against this graph. A Product Team's ontology with entities (a workorder, an invoice) is where a shape beside an invariant earns its place, checked against that product's own data.

**What SHACL does not do.** It checks that the graph is *consistent*. It cannot check that a rule is *right*. That method stays with Ontology quality & validation tooling, and the review itself stays in the Product Team's Catalog stewardship & change control (Technical domain map, Decisions from review).

### By script

| Script | Change | Replaces or adds |
| --- | --- | --- |
| `validate_graphs.py` | Load files through Pydantic models | Replaces untyped dictionary access. Id, prefix, duplicate and dangling checks and the journey shape and branch checks stay at first; they move to SHACL in a later wave (changed by The Board, 11 December 2026; "Migration plan", waves 8 and 9) |
| `validate_catalog.py` | Parse front matter through a model | Replaces the hand-written status and kind checks. Links, sources and error codes stay |
| `validate_tools.py`, `generate_tools.py`, `tools_common.py` | One operations model, shared | Replaces repeated field handling. Approval-per-mode logic stays |
| New `export_rdf.py` | Writes Turtle for all four graphs to a build folder | Adds |
| New `validate_shapes.py` | Runs the shapes (pySHACL) | Adds rules 20 and 23 and the catalog-concept rules; later takes over the ported checks |
| New `run_competency_queries.py` | Runs `.rq` files, compares with expected answers | Adds |
| Generators (maps, diagrams, agents, indexes), `journey.py` | None at first | May read the models later |

### Pydantic: what it is not for

The starting analysis proposed contract inputs and outputs as Pydantic models feeding MCP tool input schemas. **We advise against it, for two reasons.**

- Rule 8 (*Established*) makes OpenAPI the source of MCP tools. A second source would drift from it.
- Product Teams' stacks are their own choice. The Positivity backend, for example, is Java and Spring, not Python.

The contracts here also describe inputs "by kind of fact", not as fields, so there is nothing typed to model yet. This touches MCP tool generation: needs agreement from `tech-ai-agent-engineering`.

## The RDF mapping

*Proposal*, for `ontologies/_schemas/README.md`. The export is **generated, never committed and never edited**. `graph.yaml` stays the only authored source, as guide 8 step 18 asks ("Author the graph from the catalog").

### Identifiers

Each id maps to an IRI by its prefix: `pt:capability/member-selection-and-hiring` becomes `<BASE>/pt/capability/member-selection-and-hiring`. The id never changes, so only `<BASE>` can, and since the export is generated, changing `<BASE>` is one line. Our understanding is that Turtle needs `/` escaped in a short name. The export therefore declares one prefix per team and kind (`ptcap:` for `<BASE>/pt/capability/`), which keeps queries readable.

No base IRI is recorded for Durion, and we don't invent one (question 4).

### Vocabulary

A small vocabulary, `dv:` (Durion vocabulary):

- one class per node type (`dv:Capability`, `dv:Journey`, and so on), and one property per edge type (`dv:part_of`, `dv:uses`, and so on);
- written in RDFS, the plain W3C vocabulary for classes and properties, with **no OWL axioms**, so nothing is inferred by accident;
- the eleven node types and eleven edge types the schema has **today**, not the ones guide 8 step 18 proposes but nobody has adopted.

The vocabulary is itself a reusable semantic model. We propose it as the first entry in the Shared semantic model registry, governed by the Technical Team as the team that built it.

### Edge properties: the main design choice

Most edges carry props: every journey `uses` edge carries its `stage`, and branched edges carry `branch` and `replaces`. A plain triple cannot hold them. One journey can also use the same capability at two stages, which gives the same triple twice with different props.

| Option | How | For | Against |
| --- | --- | --- | --- |
| A. Plain triple plus a qualified edge node | Every edge is written as a plain triple. An edge with props is **also** written as a blank node (an unnamed node) with `dv:from`, `dv:edgeType`, `dv:to` and one `dvp:<key>` per prop | Simple paths in queries and shapes use the plain triples. Two uses at two stages stay two nodes. Works in every RDF tool | Two forms to keep in step, but the exporter writes both |
| B. RDF-star (RDF 1.2 triple terms) | Annotate the triple itself | Compact | Our understanding: two annotations on the same triple merge, so stage 2 and stage 5 of the same use can no longer be told apart. Tool support is still uneven (unverified) |
| C. Standard reification | `rdf:Statement` per edge | Oldest standard form | Verbose; queries lose the plain path unless the triple is also written, which makes it A with a worse vocabulary |
| D. A named graph per edge | Props on the graph name | Keeps triples plain | Thousands of named graphs; awkward for SHACL |

**Proposal: A.** For example:

```turtle
ptj:member-hiring dv:uses ptcap:member-selection-and-hiring .
[] a dv:Edge ; dv:from ptj:member-hiring ; dv:edgeType dv:uses ;
   dv:to ptcap:member-selection-and-hiring ; dvp:stage 5 .
```

### Props

| Kind of prop | Example | In RDF |
| --- | --- | --- |
| Scalar | `status`, `mode`, `provider`, `basis`, `abstract`, `stage` | `dvp:<key>` with a typed literal (a plain value) |
| Holds an id | `replaces`, stage `roles`, deviation `capability` | `dvp:<key>` pointing at the IRI |
| List of objects | `stages`, `deviations`, `branches`, `variants` | One node per item, IRI `<node IRI>#stage-3` and so on, with `dvp:order` |
| Free text naming other things | `hands_to`, `hands_from`, `trigger`, `outcome` | Literal. The export does not guess ids from text |
| Not listed anywhere | — | `dvp:<key>` literal, plus an export warning listing the key |

The Pydantic models tell the exporter which props hold ids. That is why Pydantic comes first.

The `sources` list becomes `dv:source` links. Aligning these with PROV (the W3C provenance vocabulary) is possible later; we don't propose it now.

### Derived edges

A derived edge is one a query or rule computes, such as "A requires B by way of C", or "this journey crosses the Business Support Team". The exporter puts such edges in a **separate named graph**, `<BASE>/inferred`, and **never writes them into `graph.yaml`**. If someone wants one as an authored edge, it is a proposal like any other (rule 5).

The starting analysis proposed marking such edges `props.basis: inferred`. We disagree: that value would only be needed if derived edges reached `graph.yaml`, and they should not.

## Neo4j's place

*Proposal.*

*Decided by The Board, 12 December 2026 (Technical domain map, Decisions from review):* Neo4j was named here only for reference. The local graph tool is **Oxigraph**, as Component sourcing proposed below. The bullets after the table are the earlier reasoning for Neo4j. They still hold for Oxigraph (a copy only, never written back), except that it may also run in CI (The Board, the same day: local use is not a requirement; a check on it joins CI by Governance's rules for new checks), and Oxigraph loads the RDF export, not `graph.yaml`, and queries are tried in SPARQL, not Cypher.

**Component sourcing's proposal (12 December 2026, `tech-architecture-standards`; The Board chose Oxigraph the same day).** Licences were read from each project's GitHub repository.

| Tool | Licence | Query language | Verdict |
| --- | --- | --- | --- |
| Oxigraph | Apache-2.0 or MIT | SPARQL 1.1; the server has a browser query page | **Proposed** |
| Apache AGE with AGE Viewer | Apache-2.0 | openCypher, inside PostgreSQL | Second choice: shows a node-and-edge picture, but needs a local PostgreSQL server |
| Apache Jena Fuseki, Eclipse RDF4J | Apache-2.0; BSD-3-Clause | SPARQL | Open source; their browser pages were not checked |
| Kuzu | MIT | Cypher | Ruled out: archived on 10 October 2025 |
| Memgraph, ArangoDB | Business Source License 1.1 | Cypher; AQL | Ruled out: source-available, not open source |
| FalkorDB | SSPLv1 or AGPLv3 | openCypher | Ruled out: AGPLv3 is stricter than the GPL, not simpler |

What choosing Oxigraph would change:

- It loads the Turtle files that `scripts/export_rdf.py` writes. There is no `graph.yaml` loader to write.
- The side step's check becomes "the store's counts equal the export's".
- A query tried in the browser is already SPARQL, so the Cypher stage disappears.
- Results show as tables, not as a picture, so tracing impact by eye is weaker.

Not verified: the year of the latest Oxigraph and AGE releases; whether the browser page can draw a graph; whether the licences suit Durion in law (not reviewed by `bss-legal`, as with Neo4j's).

- **Local only, never a gate.** The Board has Neo4j in its local build environment. CI is GitHub Actions and has no Neo4j. A check that only runs on one machine cannot protect `main`. Our understanding is that GitHub Actions can start a Neo4j service container, but a server adds start-up time and gives nothing that an in-process RDF library does not give for a graph this size.
- **Loaded straight from `graph.yaml`, not from the RDF export.** `graph.yaml` is already a property graph: nodes become Neo4j nodes and edges become relationships with their props, one to one, with no mapping decisions. Going through RDF and neosemantics (n10s, the Neo4j plugin for RDF) would turn every edge with props into an extra node and add a plugin whose fit with the installed Neo4j version we have not checked. The starting analysis suggested n10s SHACL validation locally. We advise against it: two SHACL engines over two shapes of the same data would give two reports to reconcile.
- **What it is good for:** looking at the graph, tracing impact by eye, and trying out a competency query in Cypher before it is written in SPARQL.
- **A copy only.** Nothing edited in Neo4j goes back to `graph.yaml`. The graph holds no personal data (schema README), so a local copy raises no privacy point.
- **Licence and sourcing** of Neo4j, rdflib, pySHACL and Pydantic are a Component sourcing call: needs agreement from `tech-architecture-standards`.

## What stays in Python

*Changed by The Board, 11 December 2026.* Our first recommendation was that the existing graph checks stay in Python. The Board amended that: they move to SHACL in a later wave, after the export and the first shapes are validated, and after a period in which SHACL and Python give the same findings ("Migration plan", waves 8 and 9). Some checks still stay in Python, because SHACL never sees what they check. *Proposal*, our understanding of SHACL, unverified:

| Stays in Python | Why SHACL cannot do it |
| --- | --- |
| Loading a file and checking its record format (YAML that parses; the Pydantic models and the generated JSON Schema) | SHACL runs on the RDF export, and the export can only be written once the file has loaded. A file that does not load never reaches SHACL. |
| Anything about files and folders: an id against its path, a file in no known folder, a source path or link that does not exist | The export holds the graph's meaning, not the disk. Copying every path into it would make the shape a slower copy of a file test. |
| Reading Markdown prose: a contract's numbered preconditions and guarantees, its "Related capabilities" table, the eight-sentence limit on `when_to_use` | These are parsed from text. SHACL can compare what the parser finds with the graph, and the graph side of these checks does move, but the parsing stays Python. |
| RAG manifest ids named as sources | The RAG does not migrate (see "What does not migrate"), so its ids are not in the export. |
| Whether a generated file is up to date (every `--check`) | This compares a file with what a script would write now. It is not a fact about the graph. |
| Every generator, and `journey_apply.py`'s text edits to `graph.yaml` | They write files; SHACL only checks. |

Two checks look impossible in RDF but are not, provided the exporter records extra facts, and they move with the rest:

- **Duplicate ids across files.** In RDF two nodes with the same IRI become one, so the duplicate disappears. The exporter therefore writes one *definition record* per node occurrence (`dv:defines`, `dv:inGraph`), and a shape counts them.
- **A node's id against its file's prefix.** The same definition record names the graph file, so a shape can compare them.

The journey-shape checks (deviations that "match no real difference", stage order, slots filled) can be written only as SHACL-SPARQL constraints over the stage nodes. They will be harder to read than the Python. The Board's amendment settles that they move; the parallel run in wave 8 shows whether the SPARQL version finds the same things.

### Run SHACL and Python side by side?

*Changed by The Board, 11 December 2026.* We first advised against a parallel run. Under the amended decision there is one, but for a fixed purpose and a limited time: each ported check runs beside its Python original on the same content until both report the same findings, and only then is the Python check retired ("Migration plan", waves 8 and 9). New rules are still written in SHACL from the start.

## Order of work and a first slice

*Proposal.* Each step is useful on its own and can stop there.

1. **Decide the mapping** (questions 1 to 4).
2. **Pydantic models for graph files** (`scripts/models.py`), used by `validate_graphs.py`. Models allow extra props at first and list the unknown keys as warnings, because today's graphs carry props the schema README doesn't list. Unknown keys become errors only once listed.
3. **`export_rdf.py`.** Round-trip check: as many nodes and edges in the RDF as in the YAML, and every prop either mapped or listed.
4. **`validate_shapes.py`**, a short shapes file in `ontologies/_schemas/shapes/`, run in CI as **warnings** until clean, then as errors. *Added by The Board's amendment, 11 December 2026:* once this step is validated, the existing Python graph checks are ported to shapes and run beside the Python until both agree ("Migration plan", waves 8 and 9).
5. **`run_competency_queries.py`**, with queries beside the questions.
6. **A graph tool**, documented. *Since 12 December 2026:* Oxigraph, loading the RDF export; it may run in CI.
7. **SWRL: none.** Revisit only if a needed inference can't be written as a SPARQL query or a SHACL rule. Our understanding is that SHACL Advanced Features (a W3C Working Group Note) has rules that pySHACL can run; unverified.

### First slice: `pt:journey/member-hiring`

The journey already has competency questions with recorded answers, so a query has something to match.

- **Scope:** all four graphs are exported, because the journey's edges cross teams. Shape results are read first for the journey's capabilities.
- **Shapes (six):**
  - S1: a non-slot capability is `part_of` exactly one `Subdomain`.
  - S2: it is `owned_by` exactly one `Actor` of its own team.
  - S3: `mode` is one of the five values, and `provider` one of the two.
  - S4: every non-slot capability is used by at least one journey.
  - S5: a capability that fills no slot is `documented_by` exactly one specification and one contract `Document`.
  - S6: every journey `uses` edge has a `stage` between 1 and the number of stages. S6 tests the qualified edge nodes.

  S1, S2 and S4 are new. S5 overlaps a file check in `validate_catalog.py` and is the one place where the two are compared.
- **Queries (three):**
  - `pt-hiring-01` (dependency): outgoing `requires`, incoming `precedes`.
  - `pt-hiring-03` (impact): incoming `governed_by` from `pt:invariant/consensus-not-voting`, intersected with the journey's `uses` targets.
  - `pt-hiring-04` (impact).

  The expected answer is written as "must contain" sets taken from the recorded answers, not as an exact list, so that adding a candidate does not break a test.
- **What it should show:** `pt-hiring-04` should reproduce the recorded gap. The query finds only Management nodes because the `governed_by` edge from `pt:capability/member-selection-and-hiring` is missing. That shows why the query needs the contract-table check beside it.
- **Done when:** the round trip is exact, the six shapes run in CI as warnings, and the three queries give the recorded answers or a reported difference.

## Migration plan

Asked for by The Board on 11 December 2026. **Everything in this section is a Proposal** except the counts, which are facts about the repository. It plans within the decisions recorded in the Technical domain map on 11 December 2026 (see "Decided since") and reopens none of them. Nothing is built.

**The plan in one paragraph.** Ten waves, each one a pull request or a short series of them, each able to stop safely. The first five only *read* today's files through typed models and prove that nothing is lost; no authored file changes. Waves 5 to 7 add the RDF export, the new shapes and the competency queries. Waves 8 and 9 move the existing Python graph checks to SHACL, as The Board's amendment asks, retiring each Python check only after both have reported the same findings. A graph tool (Oxigraph since 12 December 2026, loading the RDF export) can be added at any point after wave 5; it may run in CI, and a check on it starts as a report.

### Scope

*Set by The Board on 11 December 2026.*

- **Migrated: all of this repository's content**, the four teams' graphs, catalogs, tool designs and competency questions. That includes the generic Product Team ontology, `ontologies/product-team/` (prefix `pt`: 1,267 graph nodes, 4,246 edges, 180 tool designs and 302 competency questions). It describes how every Product Team runs and is the default and example a Product Team starts from, so it moves in every wave with the Management, Business Support and Technical content.
- **Optional for Product Teams.** A Product Team's own product ontology (Workshop for Positivity is expected first) chooses whether to use this structure at all. If it does, it takes the published RDF mapping, the shapes and the query templates as a service (rule 25 as The Board reworded it); if it does not, nothing in this plan applies to it, and no check in this repository reads it. Its own stack and tooling stay its choice.
- **What this changes in the waves:** nothing in the order or the exit criteria. Wave 7's competency queries for the `pt` questions are written by the Product Team's domain agents, as M1 decided for every owning agent; they test this repository's generic Product Team, not any product.

### What "all current content" is

Counted on 11 December 2026 with searches over the files (line patterns, not a YAML parser, so a count may be off by a handful; wave 0 recounts them with the parser).

| Content | Count | Notes |
| --- | --- | --- |
| Knowledge graphs, four `graph.yaml` files | **5,096 nodes**: 1,807 `Concept`, 1,640 `Document`, 711 `Capability` (705 candidates and 6 slots), 545 `Journey` (one of them abstract), 140 `Actor`, 106 `Rule`, 147 `Team`, `Domain` and `Subdomain`. No `Entity` or `Activity` nodes | 7 nodes carry `abstract: true` (the hiring shape and its 6 slots) |
| | **16,543 edges**: 5,491 `uses`, 3,843 `relates_to`, 3,536 `governed_by` and `documented_by`, 2,093 `requires`, `triggers`, `precedes` and `parallel_with`, 1,552 `owned_by` and `part_of`, 28 `is_a` | **11,435 edges carry props.** 5,489 `uses` edges carry a `stage` (two in the Technical graph appear not to; wave 1 confirms). 3,294 edges carry a `role` prop |
| | Journey structure: 4 journeys with `deviations` (the four teams' hiring journeys), 6 with `branches`, 7 `variants` lists, 11 branched `uses` edges (`branch` or `replaces`) | Stage `of:` keys link a concrete journey's stages to the shape's |
| | 185 comment lines across the four files | Comments are part of the authored file and must survive |
| The record format, `ontologies/_schemas/knowledge-graph.schema.json` | 11 node types, 11 edge types, `props` open | Becomes generated (decision 1) |
| Catalog front matter | 711 capability entries, 953 contracts, 105 policies, 2 invariants, 4 error vocabularies, 4 glossaries, 4 logs (YAML front matter); 699 specifications (`.feature` files, whose header is in `#` comment lines, not YAML) | `index.md` files are generated and are not migrated as content |
| Rows inside catalog files | 5,012 error codes (about 615 marked retired); about 1,757 glossary rows; 5,422 scenarios | Rows are read through a model; the text is not rewritten |
| Tool designs | 695 `tools/operations/*.yaml` files with 3,006 operations | Authored |
| Assembled tool files | 3,006 permissions (2,973 with a hand-written description, `described: true`), 1,735 access capabilities (1,719 described), 1,807 lexicon entries, across 4 × 3 files | Generated, but the described text is authored and must survive |
| Competency questions, four `competency-questions.md` files | **1,294 questions**; recorded results 155 answered, 1,006 partly, 133 not | Kinds below. CLAUDE.md gives slightly different totals (151, 1,003, 140); the files are taken as current |
| Scripts in `scripts/` | 11 files. Nine read graphs, catalog or tool files and would load through the models (`validate_graphs.py`, `validate_catalog.py`, `validate_tools.py`, `generate_tools.py`, `tools_common.py`, `generate_capability_maps.py`, `generate_diagrams.py`, `journey.py`, `journey_apply.py`); `generate_catalog_index.py` reads front matter; `generate_agents.py` reads only domain maps | `journey_apply.py` edits `graph.yaml` as text, to keep comments and layout |

**Competency questions by kind** (counted from each question's *Kind* line):

| Kind | Count | Testable by query? |
| --- | --- | --- |
| dependency, impact, placement | 576 (163 impact, 74 placement, the rest dependency; about 15 name a second kind) | **Yes, the graph part.** These are the kinds the note already named |
| accountability | 116 | **Probably**, through `owned_by` and `relates_to` edges. An estimate, not tested |
| exception and hand-over | 323 | No: answered from contract prose |
| failure, boundary, precondition | 246 | Mostly no: answered from contracts and specifications. An estimate |
| other kinds | 33 | Not looked at |

So **at most 576 questions (45%) convert in the first pass**, perhaps 692 with accountability. That is an **estimate**: many dependency questions also say "confirm in the contract", and a query can test only the graph half. The rest stay tested by reading.

### What does not migrate, and why

| Stays as it is | Why |
| --- | --- |
| RAG documents and `rag/manifest.yaml` | Evidence, never policy (CLAUDE.md, layer 1). None of the settled decisions touches it, and no check over it would gain from typed models |
| Prose: domain maps, context maps, review notes, guidelines, the bodies of catalog entries and contracts, Gherkin scenario text | Written for people. The models read only their front matter or table rows, and never rewrite text |
| Generated views: capability, role and journey maps, diagrams, catalog `index.md`, domain agents, `.claude/README.md` | They are output. Their generators keep their `--check`; they may read through the models later, but what they write stays byte-for-byte the same |
| The `graph.yaml` files as files | They stay the only authored source (guide 8, step 18). The models read them and never write them (see the risk below) |

**A limit, not a choice: `graph.yaml` cannot round-trip byte-for-byte through the models.** It holds 185 comments and hand-kept layout, and `journey_apply.py` edits it as text to keep them. A YAML library that writes the data back loses both. So the proof for the graphs is **equal data**, not equal bytes, and no script may write a graph through a model. Byte-for-byte proof is possible, and required, only for files that are already written by a script (the assembled tool files).

### How ids become IRIs

The rule from "The RDF mapping", applied to every kind of id in the repository. `<BASE>` stays a placeholder (decision 4).

| Id today | IRI |
| --- | --- |
| `pt:capability/member-selection-and-hiring` (every graph node) | `<BASE>/pt/capability/member-selection-and-hiring` |
| `bss:catalog/specification/access-review` (catalog entries) | `<BASE>/bss/catalog/specification/access-review` |
| `tech:operation/mentor-matching/list-suited-mentors` (two-level slugs) | `<BASE>/tech/operation/mentor-matching/list-suited-mentors`, written as a full IRI in Turtle, because a short prefixed name cannot hold the inner `/` (our understanding, unverified) |
| `tech.not-ready.hand-over-not-approved` (error codes) | `<BASE>/tech/error/not-ready.hand-over-not-approved` |
| A journey's stage 3 | `<journey IRI>#stage-3`, with `dvp:order 3` |
| A shape's stage with key `need` | `<abstract journey IRI>#stage-need` |
| A branch, a deviation, a variant | `#branch-<key>`, `#deviation-<n>`, `#stage-<n>-variant-<branch key>` |
| A qualified edge node | `<BASE>/<prefix>/edge/<hash>`, the hash taken from source, type, target and props |

The last row refines the note's earlier example, which used an unnamed node. A named, stable node lets a SHACL report and the parallel run in wave 8 point at the same edge each time. Two edges with the same hash would be exact duplicates, which the duplicate check reports.

### How journey structure survives the qualified-edge mapping

Every piece of a journey's structure keeps its meaning and its order.

- **Stages.** Each item of `props.stages` becomes a stage node with its `name`, `dvp:order`, `gap` (text) and `roles` (links to the role IRIs). A `uses` edge's `stage: 3` becomes, on its qualified node, `dvp:stage 3` and also a link `dvp:atStage <journey>#stage-3`, so a query can go from an edge to its stage without arithmetic.
- **Two uses at two stages.** Two qualified nodes, one triple (decision 2). The plain triple count will therefore be lower than the edge count; the difference is reported, not lost.
- **Branches.** Each branch becomes a branch node with `when`, `from_stage`, `to_stage`, `rejoins`, `omits` (links) and `decision`. A branched `uses` edge's qualified node carries `dvp:branch <journey>#branch-<key>` and either `dvp:adds true` or `dvp:replaces <capability IRI>`. **Its plain triple is still written**, so a simple "which capabilities does this journey use" query still finds it; a query that must follow one route filters on `dvp:branch`.
- **Variants.** A stage's variant becomes a node linked to its stage and its branch, with its own list of roles.
- **Abstract and concrete journeys.** `abstract: true` becomes `dvp:abstract true` on the shape and on each slot. `is_a` stays a plain triple (no props). A concrete stage's `of: need` becomes `dvp:of <shape>#stage-need`, resolved through the journey's `is_a` edge, so it points at a real node.
- **Deviations.** Each becomes a deviation node with `kind`, `dvp:stage` (the shape stage's IRI), `capability` (a link), `name`, `reason` and `decision`.
- **Free text** (`hands_to`, `hands_from`, `trigger`, `outcome`, `gap`, `reason`, `basis`, `note`): literals. The export never guesses an id from text.

### The waves

Sizes are rough, our own estimate, in the units of this repository's earlier runs (one PR, a batch of agent runs).

| Wave | What changes | Generated or authored | How we prove nothing was lost | Entry | Exit | Needs | Size |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **0. Baseline** | A script counts everything in the content table above, by parser, and saves the counts and the current output of every check (errors, warnings, coverage, the 83 tool warnings) as the baseline | Generated, kept in a build folder, not committed | The counts are the yardstick for every later wave | The settled decisions (recorded). Library choice and licences for Pydantic, rdflib and pySHACL | Baseline agreed; recounts match this table or the difference is explained | `tech-architecture-standards` (Component sourcing, licences) | Small: one script |
| **1. Graph models** | `scripts/models.py`: one model for the graph file, one per node type with typed props (stages, branches, deviations, variants included), one per edge type. `validate_graphs.py` loads through them. Unknown prop keys are listed as warnings | Authored (models) | For each of the four files, the data loaded through the models and dumped back is **equal** to the data loaded directly, lists in the same order. `validate_graphs.py` gives the same output as the baseline, line for line | Wave 0 | 5,096 nodes and 16,543 edges load; data equal; same check output; the list of unlisted prop keys is published | Steward question M2 (what to do with unlisted keys) | Medium: about 30 model classes, one PR |
| **2. Schema generated** | `knowledge-graph.schema.json` is written from the models and checked with `--check` (decision 1) | Generated | Every graph passes both the old and the new schema. The new schema is no looser than the old one: a review lists every difference | Wave 1 | `--check` passes locally. Adding it to CI waits for Governance | `mgmt-strategy-governance` for the CI step; `tech-delivery-practices-tooling` to add it | Small |
| **3. Catalog models** | Models for each kind of front matter (capability, contract, policy, invariant, glossary, errors, log), for the specification header in comments, and for error-code and glossary rows. `validate_catalog.py` and `generate_catalog_index.py` read through them | Authored (models) | Every file's front matter loads to the same data as today. `validate_catalog.py` gives the same errors and the same coverage numbers as the baseline; `generate_catalog_index.py --check` passes | Wave 1 | 1,783 front-matter files and 699 specification headers load; 5,012 codes and the glossary rows load; checks unchanged | None beyond wave 0 | Medium |
| **4. Tool design models** | One operations model shared by `validate_tools.py`, `generate_tools.py`, `tools_common.py` and `journey_apply.py`. The model stops at the design stage: no OpenAPI, no MCP schema | Models authored; assembled files stay generated | **Byte-for-byte**: `generate_tools.py --check` passes, so all 12 assembled files, and every one of the 2,973 + 1,719 described texts, are unchanged. `validate_tools.py` gives the baseline's 83 warnings and no new error | Wave 1 | 695 files and 3,006 operations load; byte-for-byte check passes | `tech-ai-agent-engineering` confirms the model stays at design (their condition) | Medium |
| **5. RDF export** | `export_rdf.py` writes Turtle for all four graphs together (edges cross graphs), the definition records, and the journey structure above | Generated, never committed | Counts: 5,096 typed resources; 5,096 definition records; one qualified node per edge with props (11,435); plain triples equal to the number of distinct source-type-target triples, with the difference reported. **Reverse check:** the edges rebuilt from the RDF equal the YAML edges, props included. Every prop key is mapped or on the listed-keys warning | Waves 1 and M2 answered | Counts and reverse check exact on all four graphs | None | Medium |
| **6. New shapes, warnings** | S1 to S6 ("First slice"), first for the hiring journey, then for all graphs. New rules only | Shapes authored; report generated | The report is checked by hand against the slice's capabilities; each finding is either real (listed for the owning agent) or a shape bug (fixed) | Wave 5 | Shapes run on all graphs; every finding sorted; no shape bug left. **This is the "initial validation" The Board's amendment refers to:** waves 5 and 6 both exited | Governance decision for a CI step and for when a warning becomes an error | Small to medium |
| **7. Competency queries** | Query templates per kind, then one query and one expected answer per convertible question (see below) | Queries and expected answers authored; results generated | Each query's result is compared with the recorded answer. The recorded results are not changed by the run | Wave 5; steward question M1 | The pilot (the hiring journey's questions) matches or explains every difference; then batches by team until the 576 are done or set aside with a reason | Owning domain agents; `pt-product-ontology` (results never block a release) | Large: 576 questions, in batches of about 100 |
| **8. Port existing checks, parallel run** | Each Python graph check gets a shape, grouped as below. Both run on the same content | Shapes authored; reports generated | **Same findings.** A comparison script matches every Python message with a SHACL result on the same node or edge. On top of real content, a set of *seeded faults* (copies of a graph with one deliberate error each, one per check) must be caught by both | **Waves 5 and 6 exited**, and a Governance decision allowing shapes to run in CI | Each group shows identical findings over the agreed run (question M3) and catches every seeded fault | `mgmt-strategy-governance`; `tech-delivery-practices-tooling` (CI); `tech-ai-agent-engineering` for the tool-design facts in the export | Large |
| **9. Retire Python checks** | For each group that passed wave 8, the Python check is removed and the shape becomes the check | Authored (deletions) | The shape's report equals the last Python output for that group | Wave 8 exit for that group | The group's Python code is gone; CLAUDE.md "Checks" and `.github/workflows/checks.yml` updated | Governance decision to turn the shape's warnings into errors | Small per group |
| **Side step: graph tool** (Oxigraph; until 12 December 2026, a Neo4j loader) | The Turtle that `export_rdf.py` writes (`build/rdf/knowledge-graph.ttl` only, never the private tools facts) is loaded into an Oxigraph store, locally or in CI; no separate loader | Generated; data is a copy | The store's counts equal the counts `export_rdf.py` reports | Wave 5 | Documented; may run in CI as a report that does not fail it | `tech-delivery-practices-tooling` to document it | Small |

**The check groups for waves 8 and 9** (from the scripts as they stand):

| Group | Comes from | In SHACL as |
| --- | --- | --- |
| A. Ids: prefix of the file, duplicate ids, edges to missing nodes | `validate_graphs.py` | Core shapes over the definition records and the node types |
| B. Abstract journeys and slots: keys, no roles, no home domain, `is_a`, slot not `part_of` and unowned | `validate_graphs.py` | Core shapes |
| C. Concrete journeys and deviations: every shape stage present once, in order; slots filled or recorded; added or omitted capabilities recorded; a deviation that matches no real difference | `validate_graphs.py` | SHACL-SPARQL constraints. The hardest group; it goes last |
| D. Branches and variants: keys, stage ranges, `rejoins`, `replaces` and `adds`, `omits`, variant roles, every branch used | `validate_graphs.py` | Mostly core shapes on the branch and qualified-edge nodes; ranges and "used" as SHACL-SPARQL |
| E. Catalog to graph: `graph_nodes` resolve, a capability entry has a graph node, a contract's capability exists, a rule a contract enforces has a `governed_by` edge, a graph node's catalog sources exist | `validate_catalog.py` | Core shapes, once the export also writes the front-matter facts (a separate named graph, `<BASE>/catalog`) |
| F. Tool design to graph: capability exists and is the team's, mode and provider equal the graph's, roles and inputs and outputs are graph nodes, approvals per mode, events' counterparts | `validate_tools.py` | Core shapes, once the export writes the operations' facts (named graph `<BASE>/tools`). Approval-per-mode is a set of conditional shapes |

What stays in Python, with the reason, is in "What stays in Python" above.

### Wave 0 result (11 December 2026)

Run with `python3 scripts/migration_baseline.py` on commit `f82c9f1`. It writes `build/migration-baseline/` (not committed): `counts.json` (145 counts, read with a YAML parser), the output and exit code of each of the eight checks, and `summary.md`, which sets the counts beside this plan's table. All eight checks pass; `validate_tools.py` gives the 83 warnings, as the plan expected. Later waves compare with this baseline.

40 of the plan's 45 figures match. The five that differ, and why:

| Count | Plan | Parser | Why |
| --- | ---: | ---: | --- |
| Branched `uses` edges (`branch` or `replaces`) | 11 | 8 | 8 edges carry `branch`; the 2 that carry `replaces` also carry `branch`. 11 is the number of `uses` edges marked `optional`, so the plan's figure is taken to be a mix-up. |
| Glossary rows | about 1,757 | 1,809 | The plan's figure was an estimate; the parser counts every row of the four `Term` tables. |
| Scenarios | 5,422 | 5,423 | One more `Scenario:` line is found by the parser's pattern. |
| Permissions with a written description | 2,973 | 2,969 | The plan's search also counted the comment line ("set `described: true`") at the top of each of the four files. |
| Access capabilities with a written description | 1,719 | 1,715 | The same comment line, in the four access files. |

**Found while counting.** The 5,012 error codes match, but 68 of them sit below a blank line that cuts them off from their table's header: line 1547 of the Management `contracts/errors.md` and line 1261 of the Product Team's. `validate_catalog.py` reads them, because it reads lines, but in Markdown they do not show as a table. Removing the blank lines fixes it; that is a content edit, not part of wave 0.

**Libraries.** `tech-architecture-standards` (Component sourcing) checked the licences on GitHub: Pydantic v2 MIT, rdflib BSD 3-Clause, pySHACL Apache-2.0 and its dependency owlrl the W3C Software Notice and Licence, neosemantics Apache-2.0, Neo4j GPLv3. Its **Proposal**: adopt Pydantic, rdflib and pySHACL (with owlrl) at pinned versions; keep Neo4j and neosemantics an optional local tool, never in CI, never bundled. Whether the GPL is acceptable for that local use is a legal judgement that needs `bss-legal`. Not decided.

**Exit criterion:** "Baseline agreed; recounts match this table or the difference is explained." **Met on 11 December 2026:** The Board agreed the baseline and accepted the library proposal above (Neo4j's GPL for local use is parked by The Board, not put to `bss-legal` for now). The same day the two blank lines were removed, so the 68 error-code rows are back in their tables; no code or text changed, so the baseline's counts stand (68 rows outside a table becomes 0). Wave 1 can start.

### Wave 1 result (11 December 2026)

`scripts/models.py` holds the graph models: one for the graph file, one per node type (11) with its typed props, one per edge type (11), and models for a journey's stages, stage variants, branches and deviations. They are strict: a value of the wrong type (a stage number written as text) or outside its listed values (a `mode` no one defined) is an error, and an unknown key on a node, an edge or the file is an error, as in the JSON Schema. A `props` key no model names still loads and is reported as a warning. The models only read; they never write a `graph.yaml`.

`scripts/validate_graphs.py` now loads every file through the models and runs its checks on the data they loaded. CI installs Pydantic at the pinned version 2.13.5, as The Board's library decision asked; that adds a dependency, not a new check.

Exit criteria, all met:

- **5,096 nodes and 16,543 edges load** through the models (`python3 scripts/models.py`).
- **Data equal:** for each of the four files, the data dumped from the models equals the data read directly.
- **Same check output:** all eight checks give the same output as the wave 0 baseline, line for line. The only count that changed is the number of scripts (the new `models.py`).
- **Unlisted keys published:** every key in use is listed in [`ontologies/_schemas/README.md`](../../../_schemas/README.md), "Property keys in use" (M2); eleven of them were not described there before. No key is unlisted, so the check gives no warning.
- **Planted faults** are caught: a `mode` outside the list, a stage number as text, an unknown key on a node, an unknown edge type (errors), and a new `props` key (a warning).

**Found while modelling** (the data was left as it is, as M2 decided):

- `hands_to` and `hands_from` hold a journey id in most places but words in some (for example in the Technical graph), so the models take text there, not an id.
- One role, `mgmt:role/outside-financing-counsel`, has a `basis` that names the decision that added it (open register 3, R-19) rather than `map` or `proposal`. The models accept text for a role's `basis`.
- `rule_kind` takes the three values in use plus the two other kinds of rule in guide 3 (configurable policy, domain invariant), so a future rule of those kinds loads.

Wave 2 (the JSON Schema generated from the models) can start. Adding its `--check` to CI waits for a Governance decision.

### Wave 2 result (11 December 2026)

`ontologies/_schemas/knowledge-graph.schema.json` is now **generated** from the models by `python3 scripts/generate_schema.py`, as decision 1 asked; `--check` fails if the file differs from what the models give. Nobody edits the schema by hand any more: a new type or key goes into `scripts/models.py` and the schema is regenerated. CLAUDE.md, the schema README, `ontologies/README.md` and the `promote-to-catalog` skill now say so.

One change to the models came first. An optional key had been typed so that it also accepted `null`, which the hand-kept schema refused. The models now refuse `null` too: a key may be left out, but a key that is present needs a real value. The round trip is still equal and no file changed.

Exit criteria:

- **Every graph passes both schemas,** the old hand-kept one and the generated one (`jsonschema`, Draft 2020-12; the generated schema is itself a valid 2020-12 schema).
- **No looser than the old one.** The same 22 faults were planted in a copy of the Management graph and checked against both. Every fault the old schema rejected, the new one rejects too. It also rejects four the old one let through, because it types the `props`. An unknown `props` key is still accepted by both, as M2 decided (the models report it as a warning).

| Planted fault | Old schema | New schema |
| --- | --- | --- |
| top-level extra key | rejects | rejects |
| prefix bad pattern | rejects | rejects |
| version a number | rejects | rejects |
| nodes not a list | rejects | rejects |
| node without id | rejects | rejects |
| node without label | rejects | rejects |
| node id bad pattern | rejects | rejects |
| node extra key | rejects | rejects |
| unknown node type | rejects | rejects |
| description a number | rejects | rejects |
| description null | rejects | rejects |
| sources a string | rejects | rejects |
| props a list | rejects | rejects |
| edge without to | rejects | rejects |
| edge extra key | rejects | rejects |
| unknown edge type | rejects | rejects |
| edge from bad pattern | rejects | rejects |
| mode outside the list | accepts | rejects |
| stage as text | accepts | rejects |
| journey kind outside the list | accepts | rejects |
| stage without a name | accepts | rejects |
| unknown props key | accepts | accepts |

- **`--check` passes locally.** All eight existing checks give the baseline's output, line for line.
- **Not done: adding `generate_schema.py --check` to CI.** That waits for a Governance decision (`mgmt-strategy-governance`), with `tech-delivery-practices-tooling` to add the step. Until then, a change to `models.py` without regenerating the schema is caught only by running the check by hand.
- *Since done:* Governance decided on 11 December 2026 that a generated-file check joins CI as soon as its wave is finished (Management domain map, Decisions from review), and `generate_schema.py --check` now runs in CI.

Wave 3 (models for the catalog front matter) can start.

### Wave 3 result (11 December 2026)

`scripts/catalog_models.py` holds the catalog models: one for each kind of front matter (capability, contract with its context-map link, policy and invariant, glossary, error vocabulary), one for a specification's header (the `# key: value` lines above `Feature:`, a value running on over lines indented with `#` and spaces), and one each for an error-code row and a glossary row. They are strict, like the graph models: a status, rule kind or contract kind outside its list, a version not written `x.y.z`, a missing key or an unknown key is an error. They only read; no entry is rewritten.

`validate_catalog.py` reads every front matter and specification header through the models and reports what a model refuses as an error; `generate_catalog_index.py` reads each entry's status through them. No check reads the rows' cells yet, so the row models are used only by `python3 scripts/catalog_models.py`, which loads everything and proves the front matter unchanged. No new dependency.

Exit criteria:

- **1,779 front-matter files and 699 specification headers load**: 711 capability entries, 953 contracts, 105 policies, 2 invariants, 4 glossaries, 4 error vocabularies. The plan's 1,783 counted the four `log.md` files, which have no front matter, so they have no model.
- **Same data:** every front matter dumped from its model equals the data YAML reads directly.
- **Checks unchanged:** all eight checks of the baseline give its output line for line, and `generate_schema.py --check` passes. The one exception is a fix, below: three catalog indexes now count their glossaries correctly.
- **Rows: all 5,012 error codes and all 1,810 glossary rows load**, once the two faulty rows below were fixed (before the fix, 5,011 and 1,808 of wave 0's 1,809 rows).
- **Planted faults:** twelve faults planted one at a time in Management entries. Every fault the old `validate_catalog.py` caught, the new one catches too; it also catches five it let through (a version as a number, a version not `x.y.z`, an unknown front-matter key, `graph_nodes` as text, a contract with no `supersedes`). Where the old script already reported a fault, the model's message is added beside it.

**Found while modelling, and fixed** (The Board asked for the three data faults to be fixed, 11 December 2026; no text changed, only the markup):

- **58 sources read as a mapping.** Their text held `: ` unquoted (for example `context-map.md (section 3, Other Durion teams: Product Teams ...)`), so YAML read each as a one-key mapping, not as text. They are now quoted, in 50 files, and read as the same text. The models now accept a source only as text, so an unquoted one is an error.
- **One error-code row had six cells:** `mgmt.undecided.ip-record-holder` (Management `contracts/errors.md`, line 224) lacked the divider between *Retry* and *Rule or decision behind it*. The divider is added.
- **One glossary line held two rows:** in the Product Team glossary (line 20), *Membership need* ran on into *Candidate (person)*, with no line break. It is now two rows, so *Candidate (person)* shows as a term.

With these fixed, **all 5,012 error codes and all 1,810 glossary rows load.**
- **Fixed: glossary counts in the catalog indexes.** `generate_catalog_index.py` skipped every row whose text began `| Term`, which drops the header but also eight terms that begin with the word (*Term sheet*, *Termination case* and six others). It now reads the rows through the model, and the Business Support, Management and Product Team indexes count 406, 557 and 466 terms (they said 405, 552 and 463; the Product Team's 466 includes *Candidate (person)*).

Wave 4 (the tool-design models) can start; it depends only on wave 1.

### Wave 4 result (11 December 2026)

`scripts/tool_models.py` holds the tool-design models: one for an operations file (`tools/operations/<capability-slug>.yaml`) with its operations, inputs, outputs, callers, approval and events, and one each for the three assembled files (permissions, access capabilities, lexicon). They are strict, like the graph and catalog models, and they stop at the design stage: inputs and outputs are facts in words, with no data types, no OpenAPI and no MCP input schema.

`tools_common.py` loads every operations file through the models, so `validate_tools.py` and `generate_tools.py` read the same model; `validate_tools.py` reports what a model refuses as an error. `generate_tools.py` reads the described entries of the assembled files through the models and checks each file it builds against its model before writing it; `journey_apply.py` does the same when it adds the agents' descriptions. No new dependency.

Exit criteria, all met:

- **695 files and 3,006 operations load,** with the 12 assembled files, and every one loads to the same data as read directly (`python3 scripts/tool_models.py`).
- **Byte-for-byte:** `generate_tools.py --check` passes, and running `generate_tools.py` and `journey_apply.py`'s tools step for real changes no file. So the 12 assembled files and every described text are unchanged.
- **Same check output:** all eight checks of the baseline give its output line for line, with `validate_tools.py`'s 83 warnings and no new error; `generate_schema.py --check` passes.
- **Planted faults:** eleven faults planted one at a time in a Management operations file. Every fault the old `validate_tools.py` caught, the new one catches too; it also catches five it let through (an `on_behalf_of` outside its list, `personal_data` as text, a version not `x.y.z`, `open` as text, an unknown key on an operation).
- **Design only:** `tech-ai-agent-engineering` (MCP tool generation) read the models and confirmed they stay at design, with nothing to remove. Its **Proposal**, not decided: when MCP tools are generated, their input schemas and the OpenAPI go in a separate model file, so this one stays free of implementation detail.

**Found while modelling, and fixed** (The Board asked for the fix, 11 December 2026): `mode_secondary` was a list in every file but one, `business-support/tools/operations/kaizen-and-gemba-walk-organization.yaml`, which wrote a single mode as text. It is now a list, as in the graph, and the models accept only a list.

Wave 5 (the RDF export) can start: it needs wave 1 and the M2 answer, both done.

### Wave 5 result (11 December 2026)

`python3 scripts/export_rdf.py` writes the four graphs together as one Turtle file, `build/rdf/knowledge-graph.ttl`, which is never committed. It then reads the file back and checks it. It follows "The RDF mapping" and "How journey structure survives the qualified-edge mapping" above. It reads the graphs through the models, which tell it which props hold an id, and it uses rdflib 7.6.0, pinned as The Board's library decision asked.

- **Base IRI:** a placeholder, `https://ontology.durion.invalid`, as decision 4 asked. `.invalid` is a top-level domain reserved never to resolve, so no real domain is invented, and changing it is one line.
- **Prefixes:** one per team and kind. The plan's example wrote `ptcap:`; the export spells each one out (`pt-capability:`), so it reads as the id does. Where a short name cannot hold an id (a stage, a branch, an edge node), the full IRI is written.
- **Order:** lists of plain values (`hands_to`, `subdomains`, `mode_secondary`) are written as RDF lists, so their order survives. A stage's roles are written as plain links, so their order is not kept; no check depends on it.

Exit criteria, all met:

| Count | RDF | Expected |
| --- | ---: | ---: |
| Typed resources (one per node) | 5,096 | 5,096 |
| Definition records (which file defines each node, and where) | 5,096 | 5,096 |
| Qualified edge nodes | 11,436 | 11,435 edges with props, plus 1 (below) |
| Plain edge triples | 15,934 | 15,934 distinct source-type-target triples |

- **The difference, reported:** 609 of the 16,543 edges share a source, type and target with another edge and differ only in their props (a journey using a capability at two stages, for example). They are one plain triple and two qualified nodes. One edge has no props but shares its triple with an edge that has props; without a node of its own it would vanish into the other, so it gets a qualified node with no props. That is the one above 11,435.
- **Reverse check: exact.** The 16,543 edges rebuilt from the RDF equal the YAML edges, props included, on all four graphs. Planting a fault in the exporter (dropping one prop key) makes the check fail and name each edge it changed.
- **Every prop key is mapped:** no key falls back to the unlisted-key warning.
- **Journey structure:** all 32 concrete stages with `of` and all 10 deviations link to the shape's stage nodes; every `uses` edge with a stage links to its stage node.

**In CI as a report.** At The Board's go-ahead (11 December 2026), the export runs in CI as a report that does not fail it, as Governance decided for a new check of this kind; CI installs rdflib 7.6.0 for it (about 18 seconds a run). A failure shows on the step but does not block a pull request.

Wave 6 (new SHACL shapes, as warnings) can start: it needs wave 5.

### Wave 6 result (11 December 2026)

The six shapes of the first slice are written in `ontologies/_schemas/shapes/graph-shapes.ttl`, and `python3 scripts/validate_shapes.py` runs them with pySHACL 0.40.2 (pinned, as The Board's library decision asked) over the RDF export, built in memory. Every shape is a warning, as Governance decided for new shapes (11 December 2026); the script fails only on an error, and there is none. `--journey <id>` shows only the findings on one journey and the capabilities it uses.

- **What the shapes say.** S1 to S6 as in "First slice" above, with two exact readings. A *slot* (an abstract capability, `props.abstract: true`) is exempt from S1 to S4, as the graphs already treat it. A capability that fills a slot (`is_a`) is exempt from S5, as `validate_catalog.py` accepts its binding entry. S2 also checks that the owner is defined in the capability's own graph. S5 counts only *capability* contracts: a capability may also be documented by cross-domain contracts.
- **First slice, then all graphs.** On `pt:journey/member-hiring` the first run gave one finding (S5 on `mgmt:capability/new-hire-intake`). It was a **shape bug**: that capability is documented by its own contract and by three cross-domain contracts, and S5 counted all four. Fixed by counting only `contract_kind: capability`. The slice now gives no finding.
- **Speed.** The first run over all graphs took about five and a half minutes, nearly all of it in S6: rdflib ran its `FILTER NOT EXISTS` query once per journey. S6 now uses a SPARQL target (a SHACL extension) that picks out, in one pass, only the journeys with a bad `uses` edge; the constraints that write the message then run on those alone. A whole run now takes about 45 seconds, export included.
- **Seeded faults.** One deliberate fault at a time, planted in a copy of the export: a capability with no subdomain, with two, with no owner, with an owner from another team, with a mode outside the five, with no provider, used by no journey, with no specification, with two capability contracts; a `uses` edge with no stage, and one at stage 99. Each was caught by its own shape and by no other. A slot stripped of its subdomain, owner and mode gave no finding.

**Every finding over all four graphs, sorted.** Six findings; all are real, none is a shape bug. None of them is seen by the Python checks: `validate_catalog.py` checks that a specification *file* exists, and the four S5 findings have one; what is missing is the *graph node*.

| Shape | Capability | What is missing | For |
| --- | --- | --- | --- |
| S2 | `mgmt:capability/termination-decision` | No `owned_by` edge: no accountable role | `mgmt-human-resources` (Employment & separation) |
| S4 | `pt:capability/plan-service-level-confirmation` | Used by no journey | `pt-product-development` (SRE) |
| S5 | `bss:capability/people-practice-materials-feedback` | No specification node or `documented_by` edge, though `specifications/people-practice-materials-feedback.feature` exists | `bss-people-enablement` |
| S5 | `bss:capability/training-provider-review` | The same, for `training-provider-review.feature` | `bss-people-enablement` |
| S5 | `pt:capability/marketing-material-compliance-check` | The same, for `marketing-material-compliance-check.feature` | `pt-go-to-market` |
| S5 | `tech:capability/placed-person-admission` | The same, for `placed-person-admission.feature` | `tech-team-management` (Membership & hiring) |

**All six fixed, 12 December 2026** (see "Wave 9 result: groups E and F retired"): the four S5 findings by a specification node and its `documented_by` edge each, as the other specifications have; S2 by an `owned_by` edge to the Employment and separation officer (The Board's answer, Management domain map); S4 by using the capability at stage 2 of *Changing a price or plan* (`pt:journey/price-and-plan-change`), as an optional step (The Board's answer, Product Team domain map). `validate_shapes.py` now gives no S finding. When the table was written they were listed, not fixed: the plan's exit asks that each finding be sorted, and changing a graph is the owning agent's work. Under Governance's rule a finding closes only when it is fixed or recorded with an owner; the table records the owners.

**In CI as a report.** The run is a step that does not fail CI, as Governance decided for new shapes; CI installs pySHACL 0.40.2 for it. A shape group becomes an error after five clean runs in a row on `main`; with the six findings above still open, no group is clean yet except S1, S3 and S6.

Exit criteria met: the shapes run on all graphs, every finding is sorted, and no shape bug is left. With waves 5 and 6 both done, this is the "initial validation" The Board's amendment refers to, so wave 8 (port the existing checks, side by side) may start: its other entry condition, Governance's decision allowing shapes in CI, is recorded. Wave 7 (competency queries) may start too: it needs wave 5 and steward question M1, both done.

### Wave 7 result: the pilot (12 December 2026)

Wave 7 has started with its pilot, the 24 questions of the journey *Hiring a team member* (`pt:journey/member-hiring`). The batches by team follow in later pull requests.

- **Templates** (Knowledge Engineering, as M1 decided): `ontologies/_schemas/competency-queries/`, with `dependency.rq`, `impact.rq`, `placement.rq` and a README on the format. After reviewing the pilot, Knowledge Engineering added a list of starting nodes, document and term blocks in impact, a stage-roles block in placement, and a rule against weak matches (README version 0.2.0).
- **Runner:** `python3 scripts/run_competency_queries.py` builds the RDF export in memory, runs each query and compares its answer with the expected file; it writes a report to `build/competency-queries/report.md`, which is not committed. A run never changes a question's recorded result. With `--check-files` it only checks that every query and expected file can run (syntax, ids, pairs), without the export.
- **Queries** (the owning agents, as M1 decided): 14 of the 24 questions are of a kind a query can test (dependency, impact, placement); `pt-management` wrote `pt-hiring-01` to `05`, `bss-people-enablement` wrote `bss-hiring-01` to `04`, and `mgmt-human-resources` wrote `mgmt-hiring-01` to `05`. Knowledge Engineering reviewed every one, and the owners acted on the review. The other 10 (exception and hand-over) stay tested by reading, as the plan expected.
- **Speed:** a whole run takes about 20 seconds, nearly all of it the export.

**Result: 10 of 14 match; the 4 differences are all explained.** Each reproduces a graph gap its recorded answer names, as its owner intended: `bss-hiring-01` (no edge to hiring and interviewing training), `bss-hiring-04` (no edge from the Membership coordinator), `mgmt-hiring-02` (no edge between the stage-7 set-up and the agreement or eligibility check) and `pt-hiring-02` (no `requires` edge from consensus to responsibility allocation). The first run also found that the graph has moved since the answers were recorded on 4 December: a later decision put eligibility verification before the agreement (`mgmt-hiring-01`, mgmt-094), and the edges behind three recorded gaps have been added (`mgmt-hiring-03`, `mgmt-hiring-04`, `pt-hiring-04`); and the policy in `bss-hiring-02` now governs about 11 more nodes than its recorded list. The owners updated their expected files and added a dated retest note under each question; no recorded result was changed. Removing the `requires` edges of member selection, or the owner of budget planning, from a copy of the data made `pt-hiring-01` and `pt-hiring-05` differ, as they should.

**In CI.** As Governance decided (11 December 2026): `--check-files` runs in the main job, so a query file that cannot run fails it; the full run is a separate job whose result never fails CI.

**Before the batches** (Knowledge Engineering's recommendations, not done): compare (answer, path) pairs where the expected file asks, so a query can show that something only comes before a capability and is not a precondition (`pt-hiring-01`, `pt-hiring-02`); and a fourth template, "reverse dependency" (incoming `requires` and `precedes`), which `mgmt-hiring-04` needed. Both need a runner change.

The pilot's exit criterion is met. Next: the batches by team, about 100 questions each, until the 576 convertible questions are done or set aside with a reason.

### Wave 7 result: batch 1, the Product Team (12 December 2026)

**Runner changes first.** Both of Knowledge Engineering's recommendations from the pilot are done. An expected file can now name a node together with the link that reaches it (`{node, via}`), so a query can show that something only comes before a capability and is not a precondition. And a fourth template, `reverse-dependency.rq`, lists what requires a capability or comes after it.

**Queries.** The Product Team's seven domain agents took the team's remaining 135 convertible questions. They wrote 131 queries and set 4 aside, each with its reason on its Query line. In all four (`pt-channel-03`, `pt-prodenv-03`, `pt-emergency-01`, `pt-kaizen-03`), the thing the question starts from is not a node in the graph: a decision or a glossary term rather than a `Rule`, or a person's judgement. `pt-management` also moved the pilot's `pt-hiring-01` to (node, via) pairs and `pt-hiring-02` to the dependency template. The Product Team now has 136 queries: 71 dependency, 39 impact, 22 placement, 1 reverse dependency and 3 custom. The 3 custom queries (`pt-venture-03`, `pt-innovintake-01`, `pt-handover-01`) were judged justified.

**Knowledge Engineering's review.** It found few weak matches.
- `pt-privreq-02` returned 8 rows where the answer is a closed list of 2; it now uses a stage filter and returns exactly the 2.
- `pt-payout-02` had two starts, and a match could not tell them apart; it now has one, and its note says which part is not tested.
- `pt-proposal-03`, `pt-employment-03` and `pt-contract-03` return far more rows than they name (139, 104 and 64); their notes now record the count and say only the named nodes are proved.

From the owners' nine proposals, Knowledge Engineering changed the templates (README version 0.4.0):
- impact: a stage filter;
- dependency: optional blocks for what runs in parallel, a slot's own edges, and what comes after (the reverse-dependency blocks as "onward" blocks);
- placement: several stages at once, and a block for the rules over a capability;
- the README: a recorded gap stays in "must contain" and shows as missing; missed nodes go in "must not contain" only when the question asks what a traversal misses.

It declined a one-step-back `triggers` block, which only one query needed. It left a `?start` column for later, because the runner must change first. With these changes, nine custom queries were rewritten from the templates, keeping their expected sets.

**Result: 74 of 136 Product Team queries match; every one of the 62 differences is explained.** The owners sorted each one:
- 42 show only a graph gap that the recorded answer names, as intended.
- 20 show that the graph has changed since the answers were recorded on 4 to 6 December. The changes come from later decisions: the steward survey, the conflicts and the open registers. Some edges were added (for example, product handover now requires continuity planning, version history and on-call), some were removed or retyped (an edge from consensus facilitation is now `requires`, not `precedes`), and some journeys changed their stages. For each, the owner added a dated retest note under the question and in the expected file, and changed neither the expected sets nor the recorded result.
- None was a broken query, except one stage path in `pt-support-review-01`, which its owner fixed.

Across all three teams' queries, 80 of 145 match; the pilot's Business Support and Management queries are unchanged (3 intended differences).

**Not done.** The recorded results are not re-graded; that is for the owners and The Board, with the contract side. Next: batch 2, Business Support (127 questions, 20 flagged for retest), then Management (145) and the Technical Team (164).

### Wave 7 result: batch 2, Business Support (12 December 2026)

**Queries.** Business Support's 127 remaining convertible questions went to its nine domain agents (Data Management & Security in two runs, for its 45 questions). Questions proposed under the earlier agent names `bss-coaching-mediation` and `bss-procurement-vendors` went to their domains' agents now, Coaching & Advice and Procurement Advisory. They wrote 123 queries and set 4 aside, each with its reason on its Query line:
- `bss-marketing-lifecycle-03` and `bss-capacity-shortfall-03`: the answer rests on contract and tool-design text, or on a decision that is not a `Rule` node;
- `bss-existing-ontology-03`: the rule it asks about is not a node;
- `bss-product-purchase-01`: the recorded answer is that no link touches the capability, and an expected file must name at least one node.

Business Support now has 127 queries (with the pilot's 4): 76 dependency, 30 impact, 16 placement, 1 reverse dependency and 4 custom. The custom ones each join two templates from one start, or collect every edge of one capability.

**Knowledge Engineering's review.** It found few weak matches. `bss-separation-03` (75 rows for 3 named nodes) and `bss-onboarding-coaching-03` (29 for 4) now name each node with the link that reaches it. Four queries that return far more rows than they name (88 to 139) now record the count in their notes. Of the seven queries with more than one start, Knowledge Engineering judged six sound, because each start reaches different nodes. For `bss-strategy-01`, the note now says that a match cannot tell which start each link belongs to; that waits for the `?start` column.

From the owners' nine proposals, Knowledge Engineering changed the templates (README version 0.5.0):
- dependency: optional blocks for preconditions two steps back, the accountable role (`owned_by`), and a journey filter that keeps a row only when the journey uses both ends;
- impact: an optional block that returns the journeys using the governed nodes;
- the README: a fixed list of `kind` values, which the runner will check later.

It declined a rules-only placement mode, because (node, via) pairs already pick out the rules. It left two changes for later because they need the runner to change: an expected file that lists only "must not contain" nodes, so that a "no link" answer can be tested; and the check on `kind`. A per-question "answered on" date belongs to the format of the competency-question files, not to the templates; it is not done. With the new blocks, four custom queries were rewritten from the templates, keeping their expected sets.

**Result: 78 of 123 new Business Support queries match; every one of the 45 differences is explained.** The owners sorted each one:
- 16 show only a graph gap that the recorded answer names, as intended.
- 29 show that the graph has changed since the answers were recorded, mostly through the steward-survey decisions of 7 December carried through on 9 December. For example, some links between capabilities in the same journey were removed (People Enablement 3 and 5, Procurement Advisory 8), some "comes before" links became "requires" (Marketing & Analytics Enablement 1, Financial Advisory 1), and some journeys lost a stage (Financial Advisory 10). For each, the owner added a dated retest note under the question and in the expected file, and changed neither the expected sets nor the recorded result. Several recorded answers now need rewriting before their next test (among them `bss-intake-01` and `bss-upkeep-01`).
- One expected file was wrong and was fixed (`bss-internal-system-01`).

One change has no decision behind it that its owner could find: in `bss-rebuild-01`, a new `requires` link to TMLU procedure stewardship cites only a contract precondition. Its retest note says so; tracing it is left to Coaching & Advice. Across all three teams' queries, 158 of 268 match.

**Not done.** The recorded results are not re-graded, as in batch 1. Batch 3, Management, follows.

### Wave 7 result: batch 3, Management (12 December 2026)

**What was done.** Management's six domain agents, and the Product Team's Management agent for the common hiring shape, wrote 135 queries for the Management questions the pilot had not covered. Ten questions were set aside, each with a "Query: none" line giving the reason:
- six ask about a rule or decision that is not a `Rule` node, so the query has no start (`mgmt-ownhiring-03`, `mgmt-voluntary-03`, `mgmt-portfolio-03`, `mgmt-reportingstd-02`, `mgmt-owndeadlock-03`, `mgmt-kaizenwalk-03`);
- two have a recorded answer that nothing is linked, and an expected file must name at least one node (`mgmt-limits-03`, `mgmt-controltest-cert-01`);
- two rest on contract text or error codes, with no graph node to expect (`mgmt-mktlifecycle-03`, `mgmt-secpolicy-02`).

Management now has 140 queries with the pilot's 5. The 135 new ones are 86 dependency, 35 impact, 3 placement, 1 reverse dependency and 10 custom. A custom query joins two templates from one start, or gives each of several starts its own label.

**Knowledge Engineering's review.** It found three weak matches and they were fixed:
- `mgmt-corppurchase-03` named only 2 plain nodes among 47 rows; it now ties each node to the policy that reaches it.
- `mgmt-termination-03` could not tell which of its two starts reached which node; each start now has its own label, and the result fell from 179 rows to 63.
- `mgmt-opbudget-03` (96 rows for 3 entries) and `common-hiring-04` (443 rows for 37 pairs) now record the count in their notes.

It confirmed the owners' own checks. `common-hiring-03` is right not to expect the budget slot as a direct precondition of the hand-over, because the 5 December decision puts the budget condition on vacancy definition; its note now asks for a positive test of that two-step link at the next retest. `mgmt-close-01` takes its expected set from a 9 December retest line, not the original answer, which is now out of date.

From the owners' seven proposals, Knowledge Engineering changed the templates (README version 0.6.0):
- placement: an optional block for the capabilities that fill a slot;
- dependency: optional blocks for contributing roles, the rules that govern the start, and the journeys that use the start;
- reverse dependency: the same journey block;
- impact: an optional block for what requires a governed node, and one for the documents of the governed nodes at the chosen stage.

It declined a separate filler block in impact (the slot block already returns the fillers), "triggers" in impact (reverse dependency already covers it), and start names inside labels (this waits for the `?start` column). A runner warning when a journey filter names a journey that does not use the start was left for later, because it needs the runner to change.

**Result: 102 of 135 new Management queries match; every one of the 33 differences is explained.** The owners sorted each one:
- 12 show only a graph gap that the recorded answer names, as intended.
- 21 show that the graph has changed since the answers were recorded, almost all through the steward-survey decisions of 7 December carried through on 9 December. For example, new "requires" links were added to escalated deadlock resolution, the outside auditor arrangement and corporate communications (Strategy & Governance 7 to 9); a journey stage now uses team spend reporting instead of budget spend tracking; and regulatory filings dropped out of a journey's stage 6. For each, the owner added a dated retest note under the question and in the expected file, and changed neither the expected sets nor the recorded result.
- No expected file or query was wrong.

Two changes have no decision behind them that their owners could find:
- in `mgmt-capital-01`, capital allocation now `requires` investment case management;
- in `mgmt-sharedvendor-01`, a "runs alongside" (`parallel_with`) link to billing configuration was removed.

Their retest notes say so; tracing them is left to Finance & Investor Relations and Shared Operations. Across all three teams' queries, 260 of 403 match.

**Not done.** The recorded results are not re-graded, as in batches 1 and 2, and out-of-date answer lines such as `mgmt-close-01`'s are not rewritten. Batch 4, the Technical Team, follows.

### Wave 7 result: batch 4, the Technical Team (12 December 2026)

**What was done.** The Technical Team's seven domain agents wrote 156 queries for the team's 164 questions; Architecture & Standards and AI & Agent Engineering each worked in two runs. Eight questions were set aside, each with a "Query: none" line giving the reason:
- three ask about a rule that is not a `Rule` node, so the query has no start (`tech-hiring-03`, `tech-agent-tooling-03`, `tech-feature-delivery-04`);
- three have a recorded answer that names no graph node to expect, or only one that rests on contract text (`tech-graduate-01`, `tech-agent-identity-01`, `tech-non-conformance-01`);
- one has every precondition met inside the capability itself (`tech-help-content-accessibility-01`);
- one rests on contract, tool-design and context-map text, its only graph part being a property (`tech-capacity-practice-01`).

The 156 queries are 73 dependency, 14 impact, 16 placement, 3 reverse dependency and 50 custom. Most custom queries exist only to give each of several starts its own label, because the runner cannot yet say which start reached a row. A few follow a path no template does, such as a three-step chain (`tech-evaltool-03`) or placement along "runs alongside" (`tech-incident-learning-03`).

**Knowledge Engineering's review.**
- **Weak matches.** Six queries (`tech-role-pay-02`, `tech-capacity-practice-03`, `tech-scouting-04`, `tech-employment-03`, `tech-external-training-02`, `tech-onboarding-03`) started from a rule that governs hundreds of nodes but checked one capability. Each was narrowed to the team, journey or stage the answer names: `tech-onboarding-03` fell from 322 rows to 31, `tech-role-pay-02` from 175 to 33. `tech-billing-integration-03` (251 rows for 11 entries) records its count, because the question asks what lies beyond the capability.
- **Labels.** None of the custom queries that build labels from their start has the empty-label fault, but one built its label in a way that only worked for one kind of start, and it now gives each start a fixed label.
- **Slot.** For `tech-employment-01`, role and pay frameworks is now reached through the common-hiring slot that the Technical capability fills, as the slot block allows; the budget-planning and staffing-need links stay as removed by the 5 December decision.

From the owners' proposals, Knowledge Engineering changed the templates (README version 0.7.0): placement gains an optional block for the subdomains of another team that the start `relates_to`, and the README says that a `?via` label contains no commas (a comma breaks the expected file) and that a label built from part of an id is empty for a start of another kind. It declined a standard "tagged" label form for queries with several starts, because it would be a third label scheme to undo later. It recommends a `?start` column in the runner, with an optional `start:` key in the expected file, as the root cause of most custom queries. The Board asked for it on 12 December 2026, and it was added (README version 0.8.0): every template now selects `?start`, an expected pair may name the start that must reach the node, and the files check fails when a pair names a start the file does not list or the query does not select `?start`. The results of all 559 queries are unchanged. The custom queries written before it keep working; moving them to a template is left to their owners.

**Result: 112 of 156 Technical queries match; every one of the 44 differences is explained.** The owners sorted the 50 first-run differences:
- 22 show only a graph gap that the recorded answer names, as intended.
- 22 show that the graph has changed since the answers were recorded, through the steward-survey decisions of 7 December carried through on 9 December (among them Architecture & Standards 7, 8, 10 and 13; Talent Development 3 and 6; Team Management 6), the 5 December decision that there is no budget confirmation, and the open registers (C-30 item 3, R-50, pt2-006). For each, the owner added a dated retest note under the question and in the expected file, and changed neither the expected sets nor the recorded result. Every change was traced to a decision.
- 6 were mistakes: five were fixed and now match (four custom queries built their labels before the start was known, so the labels came out empty; one expected file named a node the answer takes from a contract), and one question was set aside because, without its contract-only node, nothing was left to expect.

Across all four teams' queries, 372 of 559 match.

**Not done.** The recorded results are not re-graded, as in the earlier batches. With this batch, every dependency, impact and placement question in the four teams' files has a query or is set aside with a reason; a "no link" form of the expected file and the check on `kind` still wait for runner changes.

### Wave 7: custom queries moved to templates (12 December 2026)

The Board asked that the custom queries be moved to the templates once the runner had its start column (README version 0.8.0). Each owning domain agent looked again at its custom queries, 68 across the four teams, and moved a query only where one template, with several starts and only the blocks it needs, reaches every node the expected file names by the same kind of link.

- **39 moved:** 19 to placement, 16 to dependency, 3 to impact and 1 to reverse dependency. Each pair now uses the template's label, and where the old label carried the start's name, the pair names its start instead (`start:`). The expected nodes, `basis` and the retest lines are unchanged, and each `note` says the query was moved.
- **29 stay custom**, each with its reason in one line of its `note`. Most follow a path no template has: a chain of two or three different links, placement along "runs alongside", governing links in both directions, or a start that is a journey. Others narrow a result in a way a template cannot, such as keeping only one team's capabilities, filtering two journeys at once, or telling two stages' roles apart.
- **No result changed.** A full run before and after gives the same 372 of 559 matches and the same missing and unwanted nodes for every query. Seven moved queries return a few more rows than before (at most 27, for `tech-billing-integration-01`), because a template's fixed blocks add rows that no expected entry depends on.

All 559 queries are now 324 dependency, 122 impact, 77 placement, 7 reverse dependency and 29 custom.

### Wave 8 result: the graph checks, groups A to D (12 December 2026)

Every check in `validate_graphs.py` that reads the graph's meaning now also exists as a SHACL shape, in `ontologies/_schemas/shapes/graph-checks.ttl`. The Python checks stay in force; the shapes run beside them. Groups E and F (catalog and tool design against the graph) followed later the same day: see their results below.

- **40 shapes for 41 checks.** A1 to A3 (ids), B1 to B6 (abstract journeys and slots), C1 to C14 (concrete journeys and deviations), D1 to D17 (branches and variants). Each shape's name is its check's code, and each message is the Python message word for word, so a finding can be matched by its node and its text. A Python error is a SHACL warning, as Governance decided for new shapes; a Python warning (5 checks) is SHACL information. One Python check has no shape: an unknown deviation kind. The models in `scripts/models.py` already refuse it, so a file with one never reaches the export; it stays in Python with the other format checks.
- **Two small additions to the export.** Branches and stage variants now carry their place in their list (`dvp:order`), as stages and deviations already did. In RDF, two branches with one key, or two variants for one branch, become one node; with an order each, they show as one node with two orders, and D1 and D13 count those. The export's counts and reverse check are unchanged.
- **The comparison:** `scripts/compare_checks.py` runs `validate_graphs.py` and the shapes, and matches every finding by its level, its node and its text. On today's graphs both give none.
- **Seeded faults:** `compare_checks.py --seeded` makes 49 copies of the graphs, each with one deliberate fault, at least one per check, and runs both on each copy. A fault often sets off other checks too (a stage out of order also leaves capabilities in the wrong stage); those findings must match as well. **All 49 are caught by both, with the same findings.**
- **In CI as a report:** the comparison runs after the shapes, and the seeded faults run in a job of their own because they take several minutes. Neither fails CI. The Board set the parallel run at five runs at most (M3); each run on `main` from now on counts.

What the work found:

- **A crash in the Python check.** If a stage of an abstract journey has no key, `validate_graphs.py` stops with an error at the line that lists the shape's keys (line 104), before it reports anything, whenever a journey follows that shape. The shape (B3) reports the missing key. The seeded fault for B3 therefore uses an abstract journey no journey follows, where Python reports it too. The Python check is not changed here, because it is the one in force; this is for `tech-knowledge-engineering` (Ontology quality & validation tooling), and the crash goes away when wave 9 retires the check (it did, on 12 December 2026).
- **What rdflib needs to run the shapes in reasonable time.** The first full run took nine minutes. Two causes, both fixed. rdflib starts a query from whichever triple looks most selective, and `?e dv:edgeType dv:uses` looks selective but matches about 11,000 edge nodes. The shapes now leave it out wherever another fact already marks a uses edge (only uses edges have a stage link, a branch or a stage number). The branch checks also now pick out their journeys in one pass. A whole run of all shapes, S1 to S6 included, takes about a minute.
- **An rdflib limit.** When a nested group, such as a `UNION`, sits inside `FILTER NOT EXISTS`, rdflib loses the outer query's bindings, and every deviation was reported as matching nothing. C14 is therefore written as six constraints, one per kind of deviation, with the same name and message. The shapes are harder to read than the Python, as "What stays in Python" expected; the comments say what each query checks.
- **Inner results.** A core shape that uses `sh:node` also returns the inner shape's results as details; `validate_shapes.py` now reports only the outer result.

**Group F: AI & Agent Engineering's answer** (asked 12 December 2026; confirmed by The Board the same day with the changes below). The agent agrees that the export writes the operations' facts into a separate named graph, only for the group F checks, and does not see this as breaking its wave 4 condition. It sets four conditions:

1. only the fields `validate_tools.py` reads;
2. no new vocabulary that looks like an interface: no terms such as `inputSchema`, `tool`, `parameters` or `paths`, and no JSON types or descriptions;
3. private to the checks: built in memory or under `build/`, never committed, and kept out of the competency queries, any published RDF and the Neo4j loader;
4. no promotion without its agreement: neither group F nor wave 9 turns operations into graph nodes.

It lists the most the export may carry:

- **per file:** id, status, capability, mode, secondary mode, provider and contract;
- **per operation:** id, kind, permission, error codes, the ids its inputs come from and its outputs go to, roles, whether an AI agent calls it, whether approval is needed, the approver's role, and whether it is open;
- **per event:** id, direction, counterpart, cross-domain contract and operation;
- **from the assembled files:** each permission's id and roles, and each access capability's id, permissions and basis.

Prose stays out. It also asks who decides that wave 9 may delete the group F Python checks.

**Knowledge Engineering's review and The Board's decision** (12 December 2026). Asked by The Board for an independent view, Knowledge Engineering agreed with all four conditions and checked the field list against `validate_tools.py`. The list left out facts the approval-per-mode rule reads, and it carried two that no check reads. It proposed three changes, and AI & Agent Engineering agreed to all three:

- **P1, the field list.** Add the approval's moment (before or after the action takes effect), each operation's own mode, whether an operation has an approval at all, and whether its approver is named only in words (a yes or no; the words stay out). Drop the per-file secondary mode and the roles on each permission, which no check reads (roles are checked on access capabilities, which keep them). Two more fields the script reads, `realization` and the action in an operation's id, feed checks that are not about the graph, so they stay in Python.
- **P2, condition 4.** No operation becomes a node in any `graph.yaml`. Inside the private tools graph, operations are resources, because a shape needs something to check.
- **P3, wave 9.** When wave 9 retires a group F check, Governance decides, as the wave 9 row says, and AI & Agent Engineering is consulted. Only the checks that test the graph move to shapes; the format, prose, contract-number and error-code checks stay in `validate_tools.py`.

The Board confirmed the four conditions with P1 to P3 (option b), recorded in the Technical domain map's Decisions from review. Group F may now start.

### Wave 8 result: group F, the tool-design checks (12 December 2026)

The checks in `validate_tools.py` that test the graph now also exist as SHACL shapes, in `ontologies/_schemas/shapes/tool-checks.ttl`. The Python checks stay in force; the shapes run beside them.

- **22 shapes, F1 to F22.** Tool designs: the capability is this team's graph node (F1), mode and provider equal the graph's (F2, F3). Operations: inputs and outputs point at a graph node, an external party or an open point (F4, F5); calling roles are roles, and there is at least one (F6, F7); the approver is a role unless named only in words (F8); an operation's own mode is the capability's or a secondary one (F9); a query has no approval (F10); the approval rule for each mode (F11 to F14). Events: the counterpart is a graph node (F15), the operation is the design's own (F16), and the other side mirrors the event (F17, information, as it is a warning in the Python). Assembled files: an access capability grants only listed permissions, is held by some role, and only by roles (F18 to F20); every permission an operation names is listed and in some access capability (F21, F22). As in groups A to D, each shape's name is its code and each message is the Python message word for word.
- **What stays in Python** (P3): the format checks (parsing, the models, ids against their path or pattern, unknown values, a duplicate operation id, a missing assembled file), the prose checks (when-to-use, `open` without a note, descriptions still TODO), the contract checks (a contract or cross-domain contract the catalog does not have, precondition and guarantee numbers), the error-code check, and the checks that read `realization` or the action in an operation's id (the verb, the permission's name, approving or declining unattended, a provider hand-over). Whether a contract exists is a catalog fact, so it belongs with group E.
- **The private facts.** `scripts/tool_facts.py` builds them in memory, as a graph named `<BASE>/tools` with its own terms (`<BASE>/vocab/design#`: design, operation, event entry, access capability). It carries fewer facts than the agreed list allows: no contract, error code, status or `open`, because no shape reads them. Nothing is written to a file; `export_rdf.py`, the competency queries and the graph tool never see the facts. Only `validate_shapes.py` and `compare_tool_checks.py` build them, and add them to the export in memory for the run. No `graph.yaml` changes.
- **The comparison:** `scripts/compare_tool_checks.py` runs `validate_tools.py` and the shapes, and matches each finding by its level, what it is about and its text. On today's designs both give the same 18 findings (the event warnings: 24 lines in the Python, naming 18 distinct events), and none differs.
- **Seeded faults:** `compare_tool_checks.py --seeded` makes 26 copies of the designs, each with one deliberate fault, at least one per check. **All 26 are caught by both, with the same findings.**
- **In CI as a report:** a job of its own, `tool-parity`, in two shards, that never fails CI. `validate_shapes.py` now runs F1 to F22 with the other shapes; the older shapes' findings are unchanged.

What the work found:

- **rdflib's query order matters here too.** rdflib orders the triples of a pattern before it knows which values are bound, so a check that starts from every tool design and then picks out operations of one mode took 12 seconds. Naming the mode first takes a fraction of a second (F11 to F14). F17 first counts the directions of each event id in one pass, rather than looking for the other side once per event. A whole run of every shape, groups A to F with S1 to S6, takes about a minute and a half on one core.
- **A design whose capability fails F1 is not checked further,** because the Python stops there; each query repeats that condition, and an operation whose id does not start with its design's operation prefix is skipped in the same way.
- **pySHACL refuses a nested query in a constraint** unless it returns the focus node. F17 therefore uses the counting query only to pick its targets; the constraint, which runs only on those, uses a plain test.

**Not done:**

- **Wave 8's exit for groups E and F.** Each needs five clean runs in a row on `main` (see "Wave 8 exit: counting the clean runs" below). *Since done another way: The Board waived the five runs and both groups were retired (see "Wave 9 result: groups E and F retired").*
- **The six wave 6 findings.** They are unchanged and still with their owners. *Since fixed (see "Wave 6 result").*

### Wave 8 result: group E, the catalog checks (12 December 2026)

The checks in `validate_catalog.py` that test the graph now also exist as SHACL shapes, in `ontologies/_schemas/shapes/catalog-checks.ttl`. The Python checks stay in force; the shapes run beside them.

- **9 shapes, E1 to E9.** A specification's capability is a graph node (E1); every node an entry names in `graph_nodes` is one (E2); a capability entry has its graph node (E3) and a specification, its own or the one of a slot it fills (E4); a capability contract's capability is a graph node (E5) and has a catalog entry (E6); every rule a contract enforces that is in the graph has its `governed_by` edge (E7); every catalog entry a graph node names as a source exists (E8); and a rule, document or concept in the graph names its sources (E9, a graph check that sits in `validate_catalog.py`). Each message is the Python message word for word.
- **What stays in Python:** front matter that does not parse or that the models refuse, ids against their path, statuses, stewards, rule and contract kinds, sources in the RAG manifests or the catalog, source paths and links, an external constraint or invariant with no source, the error codes, and a graph node's RAG sources. They read the catalog's or the RAG's own text, not the graph.
- **The catalogs' facts.** `scripts/catalog_facts.py` builds them in memory, in the named graph `<BASE>/catalog` the plan names for group E, with their own terms (`<BASE>/vocab/catalog#`). It carries only what the shapes read: each file's id (from its path), kind and team, its `graph_nodes`, a specification's or capability contract's capability, a contract's kind and the rules it enforces. It reads the front matter as `validate_catalog.py` does: through the models, or as written where a model refuses it. Group E had no conditions of its own; the facts are handled as group F's are (in memory, never written, not in `build/rdf/`, not read by the competency queries or the graph tool), so the published export does not change.
- **The comparison:** `scripts/compare_catalog_checks.py`. On today's catalogs both give no finding. **All 10 seeded faults are caught by both, with the same findings.** A copy for a fault holds its own graphs and catalogs and links to the rest of the repository, so the catalogs' links resolve in it as they do here.
- **In CI as a report:** a job of its own, `catalog-parity`, that never fails CI. `validate_shapes.py` now runs E1 to E9 with the other shapes.

### Wave 8 exit: counting the clean runs (12 December 2026)

`scripts/parity_runs.py` reads the logs of the parity jobs in `main`'s CI runs and counts, for each group, its clean runs in a row: every job finished, no difference on the real content, every seeded fault caught by both with the same findings, no step that failed. The parity jobs never fail CI, so a green job alone says nothing.

| Group | Clean runs in a row on `main` | Wave 8 exit |
| --- | --- | --- |
| A to D (graph checks) | 5 of 5 (12 December 2026, from `66ba31ce` to `e68884f4`) | **Met.** Retired in wave 9 the same day (see below) |
| F (tool designs) | 1 of 5 (`e68884f4`, its first run on `main`; `40d10f24` was then in progress) | **Waived by The Board.** Retired in wave 9 the same day (see below) |
| E (catalogs) | 1 of 5 (`40d10f24`, its first run on `main`) | **Waived by The Board.** Retired in wave 9 the same day (see below) |

Runs come only from pushes to `main`; none is started just to add to the count. With every group retired, there is nothing left to count: `parity_runs.py` was removed with the parity jobs.

### Wave 9 result: the graph checks, groups A to D, retired (12 December 2026)

The Board, deciding for Governance, retired groups A to D as soon as they met the wave 8 exit (Management domain map, Decisions from review). Groups E and F stay in their parallel run.

- **`validate_graphs.py` has two steps now.** First the format, in Python: each file loads through the models, and where the models reject a file the JSON Schema adds its messages. Then, if every file loaded, the graph checks as shapes (`graph-checks.ttl`) over the RDF export, built in memory. The Python code of the 41 checks is gone. The command, its message form (`error: <node>: <text>`) and its summary line are unchanged, so the skills, agents and READMEs that tell people to run it still hold.
- **The shapes are errors.** A former Python error is now `sh:Violation` and fails the script and CI; a former Python warning is `sh:Warning`. In `validate_shapes.py`'s report, which never fails CI, the graph checks now show as violations.
- **Same output.** On today's graphs the new script prints what the old one did: 4 files, 5,096 nodes, no warning, no error. A run takes about 14 seconds instead of about 3, because it builds the export; CI already installed rdflib and pySHACL for this job.
- **The seeded faults stay, as a test of the shapes.** The Python checks' findings for each of the 49 faults, from their last run (against `main` at `40d10f24`), are kept in `ontologies/_schemas/shapes/graph-checks.seeded.yaml`. `scripts/seeded_graph_checks.py` (formerly `compare_checks.py`) plants each fault again and checks that the shapes give exactly those findings. It runs in the `seeded-faults` job, as a report that does not fail CI. The `graph-parity` job is removed: there is no Python left to compare.
- **`parity_runs.py`** no longer counts groups A to D.
- **One pull request for the four groups,** not one each as "Rollback" planned: their Python was one script, with groups B and C in one loop, and they met the exit together. Reverting the pull request restores all four, and `compare_checks.py` with it.
- **The B3 crash is gone** with the Python check.

### Wave 9 result: groups E and F retired (12 December 2026)

The Board, deciding for Governance, retired the catalog checks (group E) and the tool-design checks (group F) the same day, waiving the rule of five clean runs for these two groups only (Management domain map, Decisions from review). Each had one clean run on `main` and gave the same findings as its Python on the real content and on every seeded fault. For group F, AI & Agent Engineering was consulted first, as P3 requires; it agreed, with five conditions, all kept here.

- **`validate_catalog.py` and `validate_tools.py` run the shapes as errors.** Each first does its own checks in Python (format, front matter, ids, prose, contracts, error codes; what "What stays in Python" lists), then builds the RDF export with its facts in memory (`catalog_facts.py` or `tool_facts.py`; never written) and runs its shapes (`catalog-checks.ttl`, `tool-checks.ttl`). A former Python error is now `sh:Violation` and fails the script and CI; F17, the one former Python warning (an event the other side does not mirror), is `sh:Warning`. The Python code of the 31 checks is gone. A shape's finding prints as `error: <subject>: <message> (<check>)`; the subject is the id the shape reports (a catalog file's id, a node, a tool design, an operation, or a file's event or access capability), not the file path the Python printed.
- **Same results.** On today's content both scripts pass, with the same counts and coverage lines. `validate_tools.py` prints 77 warnings instead of 83: an event listed several times in one tool design (by several operations) was warned about once per listing, and is now warned about once. The runs take longer, because each builds the export: about 26 seconds for the catalogs and 53 for the tool designs, instead of a few seconds. CI already installed rdflib and pySHACL for both.
- **The seeded faults stay, as a test of the shapes** (condition 4). The Python checks' findings for each fault, from their last run (12 December 2026, on this pull request's branch before the checks were removed), are kept in `catalog-checks.seeded.yaml` (10 faults) and `tool-checks.seeded.yaml` (26 faults). `seeded_catalog_checks.py` and `seeded_tool_checks.py` (formerly `compare_catalog_checks.py` and `compare_tool_checks.py`) plant each fault again and check that the shapes give exactly those findings. They run in the `seeded-faults` job, beside the graph checks' faults, one step per group so each result shows, as a report that does not fail CI. The `catalog-parity` and `tool-parity` jobs are removed, and with them `parity_runs.py`.
- **AI & Agent Engineering's conditions for group F:** (1) the tool facts carry only P1's fields; the list in `tool_facts.py` is fixed, and a new fact needs a decision of its own; (2) `tool_facts.py` names its callers (`validate_tools.py`, `validate_shapes.py`, `seeded_tool_checks.py`) and stays private: never written, not in `build/rdf/`, not read by the competency queries or the graph tool; (3) a tool design the models refuse is still reported, as an error by `validate_tools.py`, though it is left out of the facts; (4) the seeded faults stay in CI and visible; (5) no operation becomes a graph node (condition 4 and P2 still bind).
- **One pull request for both groups**, as for A to D. Reverting it restores the Python checks, the parity jobs and `parity_runs.py`.

### Side step result: the graph tool (12 December 2026)

The side step is done: the RDF export loads into an Oxigraph store, and the store holds all of it.

- **`scripts/graph_store.py`** writes the export as `export_rdf.py` does, loads `build/rdf/knowledge-graph.ttl` into a store in `build/oxigraph/` (not committed, replaced on each run), and compares 25 counts, each counted in the store with SPARQL and in the export with rdflib: every triple, the resources of each node type, the definition records, the qualified edge nodes and the triples of each edge type. Today: **154,560 triples and 5,096 nodes, all 25 counts equal.** It takes about 9 seconds. There is no separate loader.
- **Only the published export is loaded.** The private facts of the tool designs and the catalogs are never in the store, as group F's third condition requires.
- **Browsing.** With the Oxigraph command-line tool, `oxigraph serve-read-only --location build/oxigraph` opens a SPARQL query page at `http://localhost:7878`. The tool is not needed for the script; it is installed with `cargo install oxigraph-cli` or run from the project's Docker image, and its version should be a 0.5 release, as pyoxigraph's is (not tried here). Results show as tables, not as a picture, as Component sourcing noted.
- **In CI as a report:** a job of its own, `graph-store`, that uses an in-memory store (`--memory`) and never fails CI, as Governance's rule for a new check asks. No check depends on it.
- **The library:** pyoxigraph 0.5.14, the Python package of Oxigraph, licensed MIT or Apache-2.0 (read from its package metadata). Pinning that version is Component sourcing's call (`tech-architecture-standards`), as it was for rdflib and pySHACL; it is a point to confirm.

### After wave 9: the new shapes, the contract tables and the runner (13 December 2026)

The Board asked for four things left after wave 9. What was done:

1. **S1 to S6 are errors** (The Board, for Governance). `validate_graphs.py` runs `graph-shapes.ttl` with the graph checks, as errors; it reports nothing on the real graphs. Each shape's message now gives ids, not IRIs. S6's target no longer counts stages in a subquery (about 25 seconds on rdflib); it looks for a `uses` edge with no stage directly, and all six shapes now take about 8 seconds. `seeded_graph_checks.py` plants ten new faults, at least one per shape, and records their findings in `graph-checks.seeded.yaml`; two older faults (B2, C10) now also give an S finding, recorded there.
2. **A check that a contract's "Related capabilities" table matches the graph's typed edges** (group G, `contract-checks.ttl`, warnings). `catalog_facts.py` reads each capability contract's table into the catalog's private facts: a row's two capabilities, found by id, by label or by the contract's own title, and its edge type (`requires`, `precedes`, `triggers`, `parallel_with`). A row marked as a proposal in brackets is skipped. G1 reports a row that is not an edge of the graph; G2 reports a typed edge that neither capability's contract lists. `validate_catalog.py` runs them as warnings, with a warning for each row it cannot read: on 13 December 2026, 118 G1 and 185 G2 findings and 2 rows it could not read. They are differences for the owning agents to review, not errors: either the table or the graph is out of date. `seeded_contract_checks.py` plants five faults and checks each gives its one finding (`contract-checks.seeded.yaml`); it runs in CI as a report.
3. **The runner changes left from wave 7** (competency-queries README, version 0.9.0): an expected file may leave `must_contain` empty when `must_not_contain` is filled (the "no link" form); `kind` must be `dependency`, `impact` or `placement` (five Business Support files used the question's own wording and now give the nearest kind, quoting it in the note); and `--check-files` warns when a journey filter names a journey that uses none of the starts. The `?start` column was already adopted in version 0.8.0. No expected file was rewritten into the "no link" form: that is for the owning agents (for example `bss-product-purchase-01`).
4. **The guideline text is drafted**, all *Proposed*, citing The Board's decision of 11 December 2026: guide 3 ("Derived edges are not authored facts"), guide 6 (test by query where the kind allows; two new rows in "Checks to run"), guide 8 (step 10 item 4, step 18, step 20 item 5) and rule 25 on the one-page summary. It waits for the Standards subdomain's approval.

**Review of the 303 findings (13 December 2026):** the 27 domain agents reviewed them in two rounds and The Board decided the graph changes; no group G finding is left. Group G becomes an error after five clean runs in a row on `main` (The Board, for Governance). The outcome and what is still open are in [`contract-tables/README.md`](contract-tables/README.md#outcome).

### Converting the competency questions

- **Knowledge Engineering writes the templates:** one SPARQL template per kind (dependency: outgoing `requires`, incoming `precedes`; impact: incoming `governed_by` crossed with a journey's `uses`; placement: `part_of` and `owned_by` up to the domain). It also writes the expected-answer format: a "must contain" set and, where the recorded answer says so, a "must not contain" set.
- **The owning domain agent fills them in** for the questions in its domain: the starting node, the template, and the expected sets taken from the recorded *Answer*. Knowledge Engineering reviews each query. This is the recommendation in question M1.
- **Where they live:** beside the questions, one folder per team, `domain-models/competency-queries/<question id>.rq` and `<question id>.expected.yaml`. The question file gets only a pointer line.
- **The recorded results stay.** "Answered today: yes, partly, no" is the result of a reading test on a known date, and the query does not overwrite it. The run writes a generated report: for each question, whether the query matched its expected sets. A difference goes to the owning agent, who decides whether the graph, the expected answer or the recorded result is wrong, and records any change with a date.
- **Retesting.** Questions already flagged for retest (about 170 mentions of "retest" across the four files) are run first. A match on the graph part does not by itself turn "partly" into "yes", because many "partly" results come from the contract side; that waits for the contract-table check.
- **Order:** the hiring journey's questions as the pilot (they have the clearest recorded answers), then team by team.
- **Never a release gate.** The report goes to the Product Team's Catalog stewardship for its pre-release report (`pt-product-ontology`'s concern, not decided).

### Rollback

- **Waves 0 to 4** change only scripts. The authored files are untouched, so rollback is reverting the PR. Wave 2 also restores the hand-kept schema from history.
- **Waves 5 to 7** add files and outputs that nothing else depends on. Rollback is deleting them.
- **Wave 8** runs beside the Python checks, which stay in force. Rollback is removing the shapes.
- **Wave 9** is the only wave that removes something. Each group is retired in its own PR, so one group can be restored by reverting that PR, and the seeded faults show at once whether the restored check works.

### Preconditions not decided (stated, not decided here)

- Guideline changes need the Standards subdomain (`mgmt-shared-operations`).
- Adding any check to CI, and turning a warning into an error, need a Governance decision (`mgmt-strategy-governance`). Waves 2, 6, 8 and 9 wait for it at their CI step.
- Competency tests must not block a release (`pt-product-ontology`'s concern).
- The operations model stops at the design stage (`tech-ai-agent-engineering`'s concern). Wave 8 group F exports operations' facts only to check them; that needs their agreement.
- This repository is the Durion Product Team's product: the plan needs agreement from `pt-product-ontology` before wave 1 starts.

### Questions for the steward about the migration

*Answered by The Board on 11 December 2026: M1 (a), M2 (a), M3 at most five runs (see "Decided since").*

Only questions whose answer changes the plan.

- **M1. Who writes the competency queries and their expected answers?**
  - (a) Knowledge Engineering writes the templates; each owning domain agent writes its questions' queries and expected answers; Knowledge Engineering reviews.
  - (b) Knowledge Engineering writes all 576.
  - (c) Only the questions a team chooses, as `pt-product-ontology` proposed for Product Teams.

  **Recommendation: (a).** The owning agent knows what the answer must contain; (b) puts other domains' meaning in our hands; (c) leaves this repository's coverage unknown.
- **M2. Prop keys the schema README does not list** (for example `hands_from`, and any others wave 1 finds).
  - (a) List every key in use as it is, in the models and the schema README, with no change to the data.
  - (b) Clean up or rename keys first, then migrate.

  **Recommendation: (a).** It changes no file another team keeps, and makes wave 1's equal-data proof possible. Cleaning up can follow as ordinary proposals.
- **M3. How long the parallel run lasts before a Python check is retired.**
  - (a) Until the check group has given identical findings on every change merged to `main` over an agreed number of changes, and caught every seeded fault.
  - (b) A fixed calendar period.
  - (c) One run on today's content plus the seeded faults.

  **Recommendation: (a)**, with the number of changes set by the Governance decision on CI. It measures agreement on real edits, not on time passing.

## Changes to the guidelines this would need

All **Proposed**, none Established. Drafted in the guides on 13 December 2026 (see "After wave 9"). Each needs the Management Team's Standards subdomain (needs agreement from `mgmt-shared-operations`).

- **Guide 6, "Checks to run":** add "Shape validation of the graph (rules 20 and 23 and catalog concepts)" on every change to the graph, and "Executable competency queries" before a release and on every change to the graph. *Proposed.*
- **Guide 6, "Competency questions":** a question of kind dependency, impact or placement carries an executable query and a "must contain" expected answer; the other kinds are tested by reading. *Proposed.*
- **Guide 8, step 10:** add the RDF export and the first shapes, as warnings. *Proposed.*
- **Guide 8, step 18:** point to the RDF mapping, and say the export is generated, never authored. *Proposed.*
- **Guide 8, step 20, item 5:** competency questions are tested by query where their kind allows. *Proposed.*
- **Guide 3 (knowledge authority):** a derived edge is not an authored fact. It lives in the export's inferred graph, and adopting one is a proposal. *Proposed.*
- **One-page rules:** a new rule 25 (reworded by The Board on 11 December 2026, as the reviewers suggested): "A product ontology's graph can be exported to RDF by a published mapping, and checks that span the graph can be written in a form any stack can run (for example SHACL shapes or SPARQL queries). The Technical Team supplies the mapping, shapes and query templates as a service; a Product Team may use its own tooling." *Proposed.* Pydantic is **not** named in the guidelines: it is this repository's tooling, and Product Teams choose their own.
- **Not changed:** rule 8. MCP tools still come from OpenAPI and `permissions.yaml`.

## Questions for the steward

Only questions whose answer changes the design.

1. **Where the record format is defined.**
   - (a) The Pydantic models are the source; `knowledge-graph.schema.json` is generated from them, committed, and checked with `--check` like the other generated files.
   - (b) The JSON Schema stays hand-kept as the source, and the models are tested against it.
   - (c) No Pydantic.

   **Recommendation: (a).** The schema stays the language-neutral file other teams read, and there is one place to change.
2. **How edge properties become RDF.**
   - (a) A plain triple plus a qualified edge node.
   - (b) RDF-star.
   - (c) Standard reification.

   **Recommendation: (a)**, because it keeps two uses of one capability at two stages apart.
3. **The query language for competency tests.**
   - (a) SPARQL over the RDF export, in CI.
   - (b) Cypher, with Neo4j added to CI.
   - (c) Plain Python functions.

   **Recommendation: (a).** It runs in CI with no server, reuses the export SHACL needs, and is a W3C standard any Product Team can run.
4. **The base IRI.**
   - (a) A placeholder until the export is shared outside this repository.
   - (b) A Durion-owned web domain, once one is recorded.
   - (c) A persistent-identifier service.

   **Recommendation: (a).** The export is generated, so the base can change in one line until the vocabulary is published through the registry.
5. **What SHACL takes on.**
   - (a) New rules only (rules 20 and 23, catalog concepts), warnings first.
   - (b) Port every graph check to SHACL after a period running both.
   - (c) SHACL locally only.

   **Recommendation: (a).** The Board chose (a) and then amended it on 11 December 2026: after the first step is validated, the existing checks move to SHACL as well (see "Decided since").

## Cross-team conflicts

None found between the files we checked (topic `ontology-and-agents`: `pt-product-ontology`, `tech-ai-agent-engineering`, `mgmt-shared-operations`, `mgmt-strategy-governance`; topic `standards-and-architecture`: `tech-architecture-standards`, `tech-delivery-practices-tooling`, `pt-product-development`). Parts of the proposal need agreement from other agents:

- **New CI steps and dependencies** (`rdflib`, `pyshacl`, `pydantic`): needs agreement from `tech-delivery-practices-tooling` (CI/CD practices) and from `mgmt-strategy-governance`, which governs this repository.
- **Choice and licences of the libraries and of Neo4j:** needs agreement from `tech-architecture-standards` (Component sourcing).
- **Any MCP input schema drawn from contracts:** needs agreement from `tech-ai-agent-engineering` (MCP tool generation). We advise against it.
- **Guideline changes:** needs agreement from `mgmt-shared-operations`.
- **Product Teams keep their own tooling:** the methods are offered, not imposed, and stay consistent with `pt-product-ontology` and `pt-product-development`.

None of these changes a journey's stages, a capability's owner or a specification's outcome. If any becomes a disagreement, park it in the Technical domain map's open questions under Knowledge Engineering.

## Open questions and knock-on effects

- If adopted, these change: `ontologies/_schemas/README.md` (mapping section), `knowledge-graph.schema.json` (generated, under 1a), `.github/workflows/checks.yml`, CLAUDE.md "Checks", guides 3, 6 and 8, and the one-page rules.
- The props the schema README does not list (`hands_to`, `hands_from` and any others the models find) need listing or removing before unknown keys can become errors. That is a schema question for Knowledge Engineering, and it touches every team's graph.
- Guide 8 step 18 proposes node and edge types (`Operation`, `Permission`, `Event`, `State`, and others) that differ from the representation the schema README uses (`Document` with `props.kind`). The vocabulary follows the README until one is chosen.
- Competency questions flagged for retest (CLAUDE.md, known gaps) would be the natural next queries after the slice.
- The migration plan's waves 8 and 9 would also change `scripts/validate_graphs.py`, `validate_catalog.py` and `validate_tools.py` (checks removed group by group), and add `competency-queries/` folders to the four teams' `domain-models/`.

## Review by the ontology topic (11 December 2026)

The other agents on the `ontology-and-agents` topic (`.claude/topics.yaml`) read this note. Each **consented with concerns**; none objected and none reported a cross-team conflict. Their proposals are labelled as such and are not decisions.

| Agent | Concern | Their Proposal |
| --- | --- | --- |
| `pt-product-ontology` | Rule 25 says checks "are written as SHACL shapes or SPARQL queries". That fixes the format and contradicts "offered, not imposed" (Cross-team conflicts). Workshop for Positivity runs on another stack. | Say "can be", and supply the RDF mapping and shapes as a service. |
| `pt-product-ontology` | Competency tests "before a release" could become a release gate. | Results go into Catalog stewardship's pre-release report and never block a release. |
| `pt-product-ontology` | Writing queries for every dependency, impact or placement question is heavy. | Knowledge Engineering supplies query templates; teams automate only the questions they choose. |
| `mgmt-shared-operations` | Same point on rule 25: under guide README line 29 a team must follow a Proposed rule or record why not. | Word rule 25 as what the checks must achieve, with SHACL and SPARQL as examples. |
| `mgmt-shared-operations` | Every guideline change is tagged Proposed, but none cites the operating model or a recorded decision. | Before Standards can approve: the steward's answers to questions 1–5, the published RDF mapping, agreement from `tech-architecture-standards` and `tech-delivery-practices-tooling`, then Management consensus with the CTO. |
| `tech-ai-agent-engineering` | Agrees: no Pydantic contract models feeding MCP schemas (rule 8). But a shared Pydantic model of the operations file shapes what `generate_tools.py` writes into `permissions.yaml`. This repository has no OpenAPI and no MCP tool catalog yet. | The operations models stay repository tooling and stop at the design stage; any operations-to-OpenAPI mapping belongs to MCP tool generation. |
| `mgmt-strategy-governance` | The knowledge-authority rule holds. Adding checks to `.github/workflows/checks.yml`, and turning shape warnings into errors, need a Governance decision. The `dv:` vocabulary mirrors the schema's type list, so the type list would be defined in two places. | Governance records one decision covering the CI gates and when a warning becomes an error. |

No responsibility moves between teams. Rule review stays with Catalog stewardship & change control.

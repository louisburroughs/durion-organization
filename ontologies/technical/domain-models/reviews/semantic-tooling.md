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

## Answer

Three of the four tools have a place; SWRL does not.

- **Pydantic** checks single records (one graph file, one catalog front matter, one operations file). It belongs in phase 3 (step 10) and phase 8 (step 22) as shared typed models for the Python scripts. It is repository tooling, not a method we ask Product Teams to use.
- **SHACL** checks rules that span the whole graph. It should start by adding the rules that **no script checks today** (rules 20 and 23: one subdomain, one accountable role, every capability in a journey), not by re-writing checks that already work. *Changed by The Board, 11 December 2026:* once the export and those first shapes are validated, the existing graph checks move to SHACL as well, after a period in which both give the same findings (see "Migration plan", wave 8).
- **SPARQL** turns the graph-answerable competency questions (kinds *dependency*, *impact*, *placement*) into tests with expected answers, in phase 7 (step 20). The others (*exception*, *hand-over*) are answered from contract prose and stay agent-read.
- **SWRL** is left out: it needs OWL and a reasoner, and nothing we need is missing without it.
- **Neo4j** is for local exploration only, loaded straight from `graph.yaml`. No check depends on it.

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

- **Local only, never a gate.** The Board has Neo4j in its local build environment. CI is GitHub Actions and has no Neo4j. A check that only runs on one machine cannot protect `main`. Our understanding is that GitHub Actions can start a Neo4j service container, but a server adds start-up time and gives nothing that an in-process RDF library does not give for a graph this size.
- **Loaded straight from `graph.yaml`, not from the RDF export.** `graph.yaml` is already a property graph: nodes become Neo4j nodes and edges become relationships with their props, one to one, with no mapping decisions. Going through RDF and neosemantics (n10s, the Neo4j plugin for RDF) would turn every edge with props into an extra node and add a plugin whose fit with the installed Neo4j version we have not checked. The starting analysis suggested n10s SHACL validation locally. We advise against it: two SHACL engines over two shapes of the same data would give two reports to reconcile.
- **What it is good for:** looking at the graph, tracing impact by eye, and trying out a competency query in Cypher before it is written in SPARQL.
- **A copy only.** Nothing edited in Neo4j goes back to `graph.yaml`. The graph holds no personal data (schema README), so a local copy raises no privacy point.
- **Licence and sourcing** of Neo4j, rdflib, pySHACL and Pydantic are a Component sourcing call: needs agreement from `tech-architecture-standards`.

## What stays in Python

- **Id, prefix, duplicate and dangling-edge checks.** They are short, they read across files, and their messages name the file and line a person must fix.
- **Abstract and concrete journeys, and branches.** They match each listed deviation to a real difference, check stage order and report "matches no real difference". SHACL could express parts of this only through SPARQL-based constraints over nested stage lists, harder to read than the Python that works today. We disagree with the starting analysis here.
- **Everything that reads Markdown:** catalog links, front matter against paths, error codes, specifications present, and the missing check that a contract's "Related capabilities" table matches the graph's typed edges. SPARQL can supply the graph's side of that comparison, but parsing the table is Python.
- **Approval rules per mode** in the tool designs, and every generator.

### Run SHACL and Python side by side?

The starting analysis proposed running SHACL "alongside the Python checks until they agree", then moving across. Doubling every existing check doubles the upkeep and gains little. **Proposal:** SHACL takes only rules that are new. An existing Python check moves to SHACL only when it has to change anyway, and only if the shape is easier to read.

## Order of work and a first slice

*Proposal.* Each step is useful on its own and can stop there.

1. **Decide the mapping** (questions 1 to 4).
2. **Pydantic models for graph files** (`scripts/models.py`), used by `validate_graphs.py`. Models allow extra props at first and list the unknown keys as warnings, because today's graphs carry props the schema README doesn't list. Unknown keys become errors only once listed.
3. **`export_rdf.py`.** Round-trip check: as many nodes and edges in the RDF as in the YAML, and every prop either mapped or listed.
4. **`validate_shapes.py`**, a short shapes file in `ontologies/_schemas/shapes/`, run in CI as **warnings** until clean, then as errors.
5. **`run_competency_queries.py`**, with queries beside the questions.
6. **A local Neo4j loader**, documented and kept out of CI.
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

## Changes to the guidelines this would need

All **Proposed**, none Established. Each needs the Management Team's Standards subdomain (needs agreement from `mgmt-shared-operations`).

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

   **Recommendation: (a).**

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

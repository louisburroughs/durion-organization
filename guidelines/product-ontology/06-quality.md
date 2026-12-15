# 6. Quality and safeguards

AI-generated work stays subject to human accountability. These safeguards make that accountability practical. *(Proposed unless marked otherwise)*

## Record keeping

Every catalog entry, graph node and contract should record:

| Field | Why |
| --- | --- |
| Stable **id** | Links from specifications, contracts, tests and tools survive renaming |
| **Typed relationships** | The graph can answer dependency and impact questions |
| **Provenance** | Where the knowledge came from (RAG source, interview, decision) |
| **Status** | `draft`, `proposed`, `accepted` or `retired` |
| **Scope** | Which product, domain, configuration or jurisdiction it applies to |
| **Owner / steward** | Who validates changes |
| **Approval history** | Who approved what, and when |

Version authoritative knowledge *(Established)*: the catalog lives in version control, and changes go through review.

## Measures

Track, per product ontology:

- **Coverage:** do capabilities have specifications, contracts, catalog rules and tests? Do API operations have documentation and permission entries?
- **Freshness:** when was each RAG source last reviewed? Does the tool catalog match the deployed API version?
- **Consistency:** do the graph, the catalog and the contracts agree? Are there conflicting rules or orphaned ids? Do agents on a shared topic, and the product and organization maps, say the same thing about who holds what? Does every capability belong to one subdomain and have one accountable role (or a recorded reason why not), and does every role carry at least one capability ([guide 9](09-capabilities-and-roles.md))? Do any descriptions make a domain or subdomain act?

The Technical Team provides tooling for these measures (ontology quality and validation tooling); the Product Team runs it.

*Proposed:* **A business measure says exactly what it counts.** Each measure a product defines names its basis, what it includes and excludes, its period rule and its sources, and both sides of a ratio use one basis. A ranked, capped list also returns the total of the whole population, and a measure that needs two sources does not ship with only one. *Source: EP-DOM-12, Technical catalog policy [engineering-principles-domain-modelling](../../ontologies/technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), approved as a standard by The Board on 15 December 2026.*

*Proposed:* **Corrections count in the period they are made.** Never restate a closed period: date a correction on the day it is made, and report movement so the periods add up to the whole. Each period measure's specification states this basis and has a scenario for a correction that crosses a period boundary. *Source: EP-DOM-08, same policy.*

## Competency questions

Write the questions the ontology must be able to answer, and test against them. For example:

- Why is a work order blocked?
- What must happen before an invoice can be issued?
- Which capabilities are affected if this rule changes?

A competency question the ontology can't answer is a gap to fill. Where useful, express constraints in machine-interpretable form so agents can check them.

*Proposed:* **Write look-alike questions as two questions.** When two questions look alike but answer different needs (what moved in a period versus what stands today), write each as its own competency question and capability, with its own permission. A permission that no operation requires grants nothing, and the quality report should flag it. *Source: EP-DOM-03, Technical catalog policy [engineering-principles-domain-modelling](../../ontologies/technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), approved as a standard by The Board on 15 December 2026.*

**Test by query where the kind allows.** *(Proposed)* A question of kind *dependency*, *impact* or *placement* asks only what the graph holds, so it carries an executable query (for example SPARQL over the graph's RDF export) and an expected answer: what the result must contain and, where the answer says so, what it must not contain. A question of any other kind (an exception, a hand-over) turns on contract text and is tested by reading. A query's result never changes the question's recorded result: a difference goes to the domain agent that owns the question, who decides what is wrong. *Source: The Board, the Technical domain map's Decisions from review, 11 December 2026; the format in this repository is [`ontologies/_schemas/competency-queries/README.md`](../../ontologies/_schemas/competency-queries/README.md).*

## Checks to run

| Check | When |
| --- | --- |
| Graph validation (schema, id prefixes, duplicates, dangling edges), as in [`scripts/validate_graphs.py`](../../scripts/validate_graphs.py) | Every change to the graph |
| Tool permission validation, as in [`scripts/validate_tools.py`](../../scripts/validate_tools.py) and [`scripts/generate_tools.py --check`](../../scripts/generate_tools.py) | Every change to tools or permissions |
| Missing or stale OpenAPI documentation and `permissions.yaml` entries | Every build |
| Contract compatibility | Every build |
| Coverage, freshness and consistency report | Regularly, and before a release |
| Competency questions | Before a release |
| Shape validation of the graph: the structural rules over the graph's RDF export, for example that every capability belongs to one subdomain and has one accountable role (rule 20), every journey's stages are complete (rule 23), and catalog concepts resolve *(Proposed)*. Each shapes file states whether it runs on the asserted graph or after inference; a shape that runs before inference never demands a fact that inference adds *(Proposed)* | Every change to the graph |
| Executable competency queries: each query runs and its result is compared with its expected answer; a query that cannot run fails the check, a different result does not *(Proposed)* | Every change to the graph, and before a release |
| Generated domain agents match the domain map, as in [`scripts/generate_agents.py`](../../scripts/generate_agents.py) `--check` | Every change to the domain map |
| Generated capability and role maps match the graph, as in [`scripts/generate_capability_maps.py`](../../scripts/generate_capability_maps.py) `--check` | Every change to the graph |
| Catalog consistency (ids match paths, links and sources resolve, graph nodes exist, a capability entry has its specification, error codes are defined) and coverage, as in [`scripts/validate_catalog.py`](../../scripts/validate_catalog.py) | Every change to the catalog or the graph |
| Generated catalog indexes match the entries, as in [`scripts/generate_catalog_index.py`](../../scripts/generate_catalog_index.py) `--check` | Every change to the catalog |
| Publication: the staged revision validates, derived facts validate, and the previous revision stays live on failure ([guide 5](05-contracts-and-tools.md#publish-the-ontology-as-a-revision-proposed)) *(Proposed)* | Every publication, when a runtime reads the ontology |
| Runtime measures: each decision definition's evaluation set against the product's baseline and performance budgets ([guide 8](08-how-to-build.md) step 20); the results are evidence for the steward, never a threshold *(Proposed)* | Before a release and on a schedule, when a product chooses at run time |

### Check results (Proposed)

**A check has three results, kept apart:** *passed*, *findings*, or *could not run* (a crash, a file that does not parse, a feature the checker does not support, a time-out). Only *passed* counts as a clean run. A check that could not run is never reported as findings or as a pass. The guidelines name the results, not exit numbers; a product that uses the shared check tooling maps them to its own pipeline. *(Proposed)*

**Use one reference SHACL validator.** Its report is the result of record and the only gate. Another engine may run as an extra report, never as the result of record or a gate; if it runs, test that both give the same findings on seeded faults (faults planted on purpose to prove a check catches them). *(Proposed)*

*Source: The Board's decision of 14 December 2026 on the runtime orchestration proposal (Technical domain map, Decisions from review). How this repository's own check scripts report their results is its own Governance choice, not part of these guidelines.*

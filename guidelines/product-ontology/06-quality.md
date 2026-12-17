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
| **Acceptance** *(Proposed)* | Each behaviour a program carries out names the scenario ids that test it |
| **Data class** *(Proposed)* | Records that describe data carry Business Support's class (EP-SEC-11) |

*Proposed:* A fifth status, `deprecated`, marks a record that is still served but being replaced; it names what supersedes it ([guide 8](08-how-to-build.md), status table). *Source: The Board, 17 December 2026 (Technical domain map, "What do the guidelines take from the backend and frontend ontology specifications?", point 5). The two rows above are Knowledge Engineering's wording; source: The Board, 17 December 2026 (Technical domain map); EP-SEC-11.*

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
| Strict compiler input: every record parses into its typed model with no unknown field *(Proposed)* | Every change, before the shapes |
| Data layer: every attribute has a type and a class; every amount type carries a currency (EP-ARC-16); every reference names its target and delete behaviour *(Proposed)* | Every change to the data layer |
| State models are closed: one initial state, every transition names its operation, every state is reachable *(Proposed)* | Every change to a state model |
| Rule examples: each formal rule's true, false, boundary and unknown examples give their stated outcome *(Proposed)* | Every change to a rule |
| UI links: every view and UI action resolves to an accepted capability and operation *(Proposed)* | Every change to the UI layer |
| The ontology outlives its technology: records in the business, data and UI layers name no language, framework, database or library; only a binding does, and the check reports any name found elsewhere *(Proposed)* | Every change to the ontology |
| Ready to generate: every operation has its class, consistency and idempotency (or a stated reason they do not apply) and its outcomes, with no `undecided` code, no `open: true` and no open question that blocks generation ([guide 8](08-how-to-build.md) step 22) *(Proposed)* | Every generation |
| Generation is reproducible: a second clean generation from the same revision is identical *(Proposed)* | Every change to the ontology or a generator |
| No generated file is edited by hand; authored extensions and applied migrations are unchanged by generation ([guide 5](05-contracts-and-tools.md#generated-and-written-code-are-kept-apart-proposed)) *(Proposed)* | Every pull request |
| Contract compatibility between the previous and the new revision, with breaking changes listed ([guide 5](05-contracts-and-tools.md#contract-compatibility-between-revisions-proposed)) *(Proposed)* | Every publication |
| Traceability manifest and impact report produced for the revision *(Proposed)* | Every publication |
| Component list, vulnerability scan and licence list for the build, the licences checked against each library's build-or-buy record (EP-OPS-13) *(Proposed)* | Every build |
| Measurable requirements checked against their approved thresholds; a threshold no steward has set is reported as an open item, never as a pass *(Proposed)* | Before a release |

*Source for the rows added on 17 December 2026: The Board, 17 December 2026 (Technical domain map, "What do the guidelines take from the backend and frontend ontology specifications?"); evidence: `tech:rag/backend-business-ontology-specification` sections 12 and 15, `tech:rag/frontend-ontology-specification` section 12. The first five rows are Knowledge Engineering's wording, the technology-name row Experimentation & Innovation's, the readiness row AI & Agent Engineering's with Knowledge Engineering's blocking questions; the rest are Delivery Practices & Tooling's.*

*Proposed:* **A product compiler reads the ontology through typed models in strict mode** that refuse unknown fields and coerced types. The JSON Schema for authors is generated from those models, never kept by hand. The models check one record at a time; the shapes check across records. Neither replaces the other. *Source: The Board, 17 December 2026 (Technical domain map); wording from Knowledge Engineering.*

*Proposed:* **A vulnerability a scan finds is tracked once,** in Business Support's Security operations & incident response, with one notice to the owning team. The scan is the team's own check; the tracking is not a second copy of it. *Source: The Board, 17 December 2026 (Technical domain map); condition of Data Management & Security (round 2).*

### Check results (Proposed)

**A check has three results, kept apart:** *passed*, *findings*, or *could not run* (a crash, a file that does not parse, a feature the checker does not support, a time-out). Only *passed* counts as a clean run. A check that could not run is never reported as findings or as a pass. The guidelines name the results, not exit numbers; a product that uses the shared check tooling maps them to its own pipeline. *(Proposed)*

**A missing input is *could not run*, never *passed*:** a generator that did not run, a file that is absent. A blocking open question or an `undecided` error code gives *findings*. Neither is *passed*. *(Proposed; The Board, 17 December 2026 (Technical domain map); evidence: `tech:rag/backend-business-ontology-specification` section 15)*

**Use one reference SHACL validator.** Its report is the result of record and the only gate. Another engine may run as an extra report, never as the result of record or a gate; if it runs, test that both give the same findings on seeded faults (faults planted on purpose to prove a check catches them). *(Proposed)*

*Source: The Board's decision of 14 December 2026 on the runtime orchestration proposal (Technical domain map, Decisions from review). How this repository's own check scripts report their results is its own Governance choice, not part of these guidelines.*

### Gates (Proposed)

A **gate** is a set of automated checks a Product Team's own pipeline runs before a merge, a publication or a release. It is the team's own check, not an approval by another team, and each team runs it in its own pipeline. *(Proposed)*

- **What blocks from the start.** In a new repository, the generation and contract checks block from the first generated file: reproducibility, no hand-edited generated file, contract compatibility, and loading the compiler's input model. The other checks start as warnings and become errors after five clean runs in a row. *(Proposed)*
- **A warning check is not a warning policy.** A check that starts as a warning never makes the policy behind it a warning. A sensitive value in a log or a read across tenants found in a running product is a policy breach, and a suspected real leak goes to Business Support's Security operations & incident response as an incident (EP-SEC-14). *(Proposed)*
- **A gate is never switched off** to let an agent through (EP-OPS-15). *(Proposed)*
- **An exception is an exception record** (EP-ARC-04: reason, recorded decision, owner, review or expiry date) that also names the gate, its scope and the compensating tests. It is decided by whoever decides the rule the failing check enforces: the product's team for its own rules, Standards for an approved standard, and Security policy & risk, by Business Support's one exception route, for a security or privacy control. *(Proposed)*

The specifications' gates map to checks as follows. Each check's content comes from its owner (shapes from Knowledge Engineering, architecture rules from Architecture & Standards, security checks from Business Support's policies, MCP checks from AI & Agent Engineering); Delivery Practices & Tooling provides the pipeline that runs them, the three results, the exception fields and the promotion from warning to error. *(Proposed)*

| Gate (backend, frontend) | Checks | Blocking |
| --- | --- | --- |
| BE-G1, FE-G1 Completeness | Every in-scope record present and accepted; ready to generate | Warning first |
| BE-G2, FE-G2 Graph and model validity | Strict input model, shapes, references, coverage, revision manifest | Model load from the start; the rest warning first |
| BE-G3, FE-G3 Contract compatibility and alignment | OpenAPI, event and error lint; revision compatibility; the backend and frontend types generated from one revision agree | From the start |
| BE-G4, FE-G4 Reproducibility | Second generation identical; no hand-edited generated file | From the start |
| BE-G5, FE-G5 Architecture | Compile, static analysis and boundary rules (messages between domains, EP-ARC-05); the exception list (EP-ARC-04) | Warning first |
| BE-G6, FE-G6 Domain correctness and experience | Tests written from the approved scenarios, revert check (EP-OPS-08), typed test data (EP-OPS-07), browser scenarios | Warning first |
| BE-G7 Consistency and security | Concurrency, rollback, idempotency, outbox and tenant-isolation tests; redaction; component, vulnerability and licence lists | Warning first; the policies behind them bind as they are |
| BE-G8 Operability, FE-G7 Non-functional | Measurable requirements, backup and restore rehearsal (EP-OPS-11), telemetry present, accessibility (EP-UX-01), performance budgets | Before a release; *not set* is an open item |
| BE-G9, FE-G8 Change propagation | Change one record on purpose, regenerate, and check that only the expected outputs change; impact report and traceability manifest | Warning first |

*Source: The Board, 17 December 2026 (Technical domain map, "What do the guidelines take from the backend and frontend ontology specifications?", points 9 and 10); EP-ARC-04, EP-OPS-07, EP-OPS-08, EP-OPS-11, EP-OPS-15, EP-SEC-14 (approved standards); the context-map rule that interfaces to Product Teams are never routine approval gates; evidence: `tech:rag/backend-business-ontology-specification` section 15, `tech:rag/frontend-ontology-specification` section 12. The warning-policy item is Data Management & Security's condition (round 2); the change-propagation check is Experimentation & Innovation's (round 2).*

---
id: tech:domain-model/review/tool-implementation-spec-round-1-tech-delivery-practices-tooling
status: draft
owner: Technical Team (Delivery Practices & Tooling)
version: 0.1.0
---

# Round 1: Delivery Practices & Tooling on the backend and frontend specifications

Scope of this answer (from the [brief](../BRIEF.md)): G11 contract direction and the guide 5 sections it touches, the gates BE-G1 to BE-G9 and FE-G1 to FE-G8 as CI checks, reproducible generation, OpenAPI dialect pinning, and the non-functional and observability parts of G7. Everything below is a **Proposal**. Every guideline item is tagged *Proposed*.

## Answer

Contract-first can go into the guides with little change to the *intent* of today's rules. The rules already say the description is generated and never hand-edited. What changes is the **source**: the published ontology revision, not the code. But one approved standard, **EP-OPS-06**, says in its title and text that the API description is "generated from the code". The Board's decision on guide 5 rule 8 does not amend an approved standard. So EP-OPS-06 needs its own amendment through Standards before the new guide wording can bind. That is the main conflict.

The eighteen gates map well onto checks this repository's guides already describe (three results, warnings first, exception records). Eight of them need new tooling from my domain: a contract-diff check on ontology revisions, a reproducibility check, a hand-edit check on generated paths, a traceability manifest, and a non-functional record with "not set" thresholds.

## Position, interest, hard constraints, what would change my mind

**Position.** Generate OpenAPI, the permissions catalog, event and error specifications and the MCP tool catalog from one published ontology revision, with pinned generators, and check in CI that a second clean generation is identical and that no generated file was edited by hand. Treat the spec's gates as automated checks a Product Team runs in its own pipeline, not as approvals.

**Interest protected.** One source of truth per contract, so that the description agents read, the server that runs and the screen that calls it cannot drift apart. Product Team autonomy: the Technical Team supplies the checks, the team runs them (Technical Team scope; EP-OPS-04 to EP-OPS-08 "Technical Team / Product Teams" split).

**Hard constraints.**

1. **EP-OPS-06 is an approved standard** and binds as written until amended (`ontologies/technical/knowledge-catalog/policies/engineering-principles-delivery.md`; The Board, 15 December 2026). Its "never written by hand" and "pipeline rejects an incomplete description" parts stay whatever the source becomes.
2. **EP-OPS-01, -02, -04, -05** fix the error classification, the one shared failure shape with a correlation id, the last-resort handler and the correlation id on every log and trace (same file). Spec section 11's HTTP table must fit inside them.
3. **EP-OPS-09** (log levels, no sampling of security or audit logs) and **EP-SEC-14** (no sensitive value in logs, metric labels or error messages; `engineering-principles-security.md`), and Business Support's privacy, security and retention policies as they are.
4. **EP-ARC-04 exception record** (reason, recorded decision, owner, review or expiry date) and the single exception route for security and privacy policies (The Board, 15 December 2026; EP-OPS "Not settled" item 2).
5. **No invented figures.** Latency, throughput, availability, RPO/RTO and error budgets are set by a steward (brief ground rules; EP-OPS-12; spec section 14 itself).
6. **Guide 6 "Check results"** (*Proposed*): passed, findings, could not run, kept apart.
7. **The Technical Team runs nothing in production** and its checks are not approval gates for Product Teams (CLAUDE.md, context-map design rules).
8. **This repository's own tooling stands** (Technical domain map, 11 to 14 December 2026), including its assembled files whose descriptions are edited and marked `described: true`.

**What would change my mind.** (a) If Standards prefers to keep EP-OPS-06 unamended and read "code" broadly as "authored source", I would accept a clarifying note instead of a new version, provided the note is recorded as a Standards decision. (b) If the compatibility pilot (spec sections 11, 12) shows no OpenAPI dialect works end to end for Go and Angular generators, I would accept a per-binding dialect with a conversion step, checked for parity. (c) If a Product Team shows that blocking a gate from day one stops it shipping, I would accept warnings first for that gate, with a dated plan.

## From the repository

- **Guide 5** (`guidelines/product-ontology/05-contracts-and-tools.md`): "Document at the point of implementation" and "Generate the human and machine interfaces" are *Established* and assume implementation metadata; "Language independence" is *Proposed* and already allows "specification-first workflows" that produce equivalent `OpenAPI.yaml` and `permissions.yaml`. Its proposed CI controls (missing or stale documentation, contract compatibility, catalog refresh against the deployed version) are the seed of BE-G3 and FE-G3.
- **README rule 8** (*Established*): complete OpenAPI and a `permissions.yaml` entry per operation; MCP catalog regenerated from them.
- **Guide 8 step 22 item 1** repeats "generated from the implementation and never hand-edited"; **step 19** says the OpenAPI document does not replace the contract; **step 10** has warnings-first promotion and three results.
- **Guide 6 "Checks to run"** lists documentation, permissions and contract-compatibility checks "every build".
- **My own subdomain and graph text say "from its code"**: Technical domain map line 77 (API documentation & contract tooling), `tech:capability/openapi-specification-generation` ("generates a product's API description from its code"), `tech:journey/openapi-generation-onboarding` (accepted). These are accepted nodes; changing them is a knock-on effect, not mine to make here.
- **Existing capabilities the gates land on**: `tech:capability/pipeline-tooling-provision`, `documentation-and-permissions-checks`, `contract-compatibility-checking`, `openapi-specification-generation`, `mcp-catalog-refresh`, `component-inventory-tooling`, `dependency-watch-tooling`, `observability-pattern-design`, `monitoring-tooling-provision`, `capacity-planning-practice`, `release-and-roll-back-practice`, `backup-and-recovery-practice`.
- **Decision row** (Technical domain map, "How do the backend and frontend ontology specifications enter the ontology?", 17 December 2026): contract-first everywhere; rule 8's new wording is *Proposed* until Standards approves.

## From research

None added. No external fact is relied on. Candidates for the allow-list, should a later round need them: `spec.openapis.org` (the OpenAPI Specification, for dialect differences between 3.0 and 3.1) and `www.w3.org` (WCAG 2.2, for FE-G7). OpenTelemetry (`opentelemetry.io`) and Semantic Versioning (`semver.org`) are already allowed and are named below only as conventions to adopt, not as cited requirements.

## Related agents consulted

- `tech-architecture-standards` (owns technical standards and reference architectures): the dialect pin and the Go and Angular bindings are its side; my proposals on pinning are marked "needs agreement from `tech-architecture-standards`".
- `tech-ai-agent-engineering` (MCP tool generation): the MCP catalog generated from the same revision is its side; I give only the pipeline step.
- `tech-knowledge-engineering`: the kind of record a non-functional requirement becomes, and the traceability manifest's schema, are its side.
- `pt-product-development`: runs the pipelines and the gates; consistent, since every check below runs in the team's own pipeline.
- `bss-data-management-security`: telemetry redaction, audit records and supply-chain risk follow its policies as they are.
- `mgmt-shared-operations` (approves standards): the EP-OPS-06 amendment is its decision.

I read the brief's split and the approved principles, not the agents' files in full; no contradiction found within my part.

## 1. Gaps

| # | Verdict | Note |
| --- | --- | --- |
| G7 (non-functional and observability parts) | **Confirm, and widen.** | Today: EP-OPS-05, -09, -12 give the patterns but no product records measurable requirements. Widen to the frontend: per-view performance budgets, browser support matrix and frontend telemetry events without sensitive values (frontend spec section 9) have no home either. The *audit* half is `bss-data-management-security`'s. |
| G11 | **Confirm, and correct.** | Not only guide 5 rule 8: README rule 8, guide 5's two *Established* sections, guide 8 step 22 item 1, **EP-OPS-06 (an approved standard)**, my subdomain text and two accepted graph nodes all say "from the code". |

**Added gaps (tech-delivery-practices-tooling):**

| # | Gap | Current state |
| --- | --- | --- |
| G16 | **Breaking-change rules for an ontology revision.** Which change to an operation, type, permission, error, event or money meaning is breaking, and how the contract version moves. The spec says money, permission or data-ownership changes need review even when the schema stays compatible (section 13). | Guide 5 says "detect incompatible changes"; nothing says what counts. |
| G17 | **Reproducibility and hand-edit checks.** Two clean generations identical; generated paths unchanged by hand; authored extensions and applied migrations untouched (BE-G4, FE-G4). | No check; this repository even allows edited descriptions in assembled files (its own tooling, which stands). |
| G18 | **Traceability manifest and impact report as pipeline outputs.** Each generated file mapped to semantic id, revision and generator version; an impact report per revision (BE-G9, FE-G8). | None. |
| G19 | **Gate exceptions.** The spec's risk-based exception (scope, authority, expiry, compensating tests; section 15) versus EP-ARC-04's four-field record and the single security exception route. | Not mapped. |
| G20 | **Transition for a code-first product.** Positivity's existing generated OpenAPI is code-first. During the rewrite it is evidence; a parity check is needed between the reverse-engineered contract and the legacy description. | Spec section 3 says "reconcile and approve migration"; no guide covers it. Shared with `tech-experimentation-innovation`. |
| G21 | **Event and error contract outputs.** The spec generates event and error specifications; EP-OPS-06 asks for a versioned contract per asynchronous message. No output format is chosen for event contracts. | Events only by reference (G6, `tech-knowledge-engineering`). |
| G22 | **Supply-chain outputs per build** (component list, vulnerability scan, licence list; BE-G7, BE-G8). | Capabilities exist (component inventory, dependency watch); guides 5 and 6 don't list them as checks. |

## 2. Guideline wording

All *Proposed*. "Rests on" names the source.

### README, rule 8 (replaces the *Established* text only when Standards approves; until then both stand, the old one marked as under review)

> 8. Every API operation is defined in the ontology first. Its OpenAPI description, its `permissions.yaml` entry and its MCP tool are generated from the published ontology revision, never written by hand, and the pipeline rejects an incomplete one. *(Proposed)*

Rests on: The Board, 17 December 2026 (contract-first everywhere); EP-OPS-06 (completeness, never by hand), subject to Conflict C1.

### Guide 5, "Document at the point of implementation" becomes "Document at the point of definition" *(Proposed)*

> Every operation record in the ontology carries what its API description needs: its purpose and when to use it; inputs and outputs by reference to the data layer; every answer it can give, with its error codes; and a description of up to eight sentences that tells people and models the business intent, how to choose this operation over others, and its limits. The generator copies these into OpenAPI; nobody adds them later. A product that is still code-first keeps its annotations as the source until its migration to contract-first is approved; until then, the annotated code is the source and its generated description is evidence for the ontology. *(Proposed)*

Rests on: guide 5 (*Established* list of contents, kept); EP-OPS-06; spec section 3 ("reconcile and approve migration before treating them as generated").

### Guide 5, "Generate the human and machine interfaces" *(Proposed)*

> From one published ontology revision, generate in the product's own pipeline: `OpenAPI.yaml` (the machine description), the API explorer for people, `permissions.yaml`, the error vocabulary, the event contracts, the typed clients for each binding (for example Go server stubs and an Angular client), the MCP tool catalog, and a traceability manifest that maps each generated file to its semantic id, the revision and the generator version. Generation is a separate, explicit step, not part of an ordinary build. *(Proposed)*

Rests on: guide 5 (*Established* outputs kept); The Board, 17 December 2026; spec sections 3, 11 and 12 (evidence).

### Guide 5, "Language independence" (rewritten) *(Proposed)*

> The ontology is the language-independent source. Each language has a binding that is generated from it; no language's annotation mechanism is required (Go, for example, has none). The Technical Team validates the generators and publishes reference bindings; a Product Team pins the versions it uses.
>
> **Pin one OpenAPI dialect per product**, the one every generator the product uses supports end to end, and record it with the generator versions in an ADR. Don't use a construct until a test shows every generator handles it. *(Proposed)*
>
> **Generate reproducibly.** Pin the generator, its templates and their dependencies with a lockfile. Two clean generations from the same revision must give identical files. *(Proposed)*
>
> **Protect generated paths.** Each generated path is marked as generated; the pipeline regenerates and fails if any file differs. Authored extensions, applied migrations and hand-written scenarios live outside generated paths and the generator never overwrites them. *(Proposed)*
>
> Proposed CI controls: reject a missing or incomplete operation record, permission or error code; check contract compatibility between the previous and the new revision (below); check reproducibility; check that no generated file was edited; and refresh the MCP catalog from the revision, then verify it against the deployed API version. *(Proposed)*
>
> The Technical Team provides the generators and the pipeline tooling; each Product Team runs them in its own pipelines. *(Established text, kept.)*

Rests on: guide 5 "Language independence" (*Proposed*, extended); spec sections 11 and 12, frontend spec section 10 (evidence); EP-OPS-13 (one managed version, applied here to generators).

### Guide 5, new subsection "Contract compatibility between revisions" *(Proposed)*

> Every change to an operation, a type it uses, a permission, an error code or an event is classified as compatible or breaking before the revision is published. A change in the meaning of money, a permission or who owns data is reviewed as breaking even when the schema still matches. A breaking change gets a new major version of the contract, and the old operation is marked *deprecated* (still served, being replaced) with a date by which it is retired. *(Proposed)*

Rests on: guide 5 "Use contract validation … to detect incompatible changes" (*Established*); spec section 13 (evidence); The Board, 17 December 2026, point 8 (*deprecated* to be proposed). Uses Semantic Versioning's major, minor and patch meaning as a convention (`semver.org`), not as a binding requirement. Needs agreement from `tech-knowledge-engineering` (the *deprecated* status, G10).

### Guide 6, "Checks to run": rows to add *(Proposed)*

| Check | When |
| --- | --- |
| Generation is reproducible: a second clean generation from the same revision is identical *(Proposed)* | Every change to the ontology or a generator |
| No generated file is edited by hand; authored extensions and applied migrations are unchanged by generation *(Proposed)* | Every pull request |
| Contract compatibility between the previous and the new revision, with breaking changes listed *(Proposed)* | Every publication |
| Traceability manifest and impact report produced for the revision *(Proposed)* | Every publication |
| Component list, vulnerability scan and licence list for the build ([EP-OPS-13](../../ontologies/technical/knowledge-catalog/policies/engineering-principles-delivery.md)) *(Proposed)* | Every build |
| Non-functional checks against approved thresholds; a requirement whose threshold is not set is reported as an open item, never as a pass *(Proposed)* | Before a release |

And under "Check results", one sentence:

> A missing input (a generator that did not run, a file that is absent) is *could not run*, never *passed*. *(Proposed)* Rests on: guide 6 (*Proposed*); spec section 15 ("validator failure and missing input are not success").

### Guide 6, new subsection "Gates" *(Proposed)*

> A **gate** is a set of automated checks a Product Team's own pipeline runs before a merge, a publication or a release. It is not an approval by another team. A gate is blocking when every check in it is blocking; a new check starts as a warning and becomes blocking by the product's rule (guide 8 step 10). A gate is never switched off to let an agent through (EP-OPS-15). A deliberate exception is an exception record (EP-ARC-04) that also names the gate, the scope and the compensating tests; an exception that touches security or privacy goes by Business Support's single exception route. *(Proposed)*

Rests on: EP-ARC-04, EP-OPS-15, guide 8 step 10 (*Proposed*); spec section 15 (evidence); context-map design rule (no routine approval gates).

### Guide 8

- **Step 10**, add item 7: *Proposed:* "If the product generates code from its ontology, add the reproducibility and hand-edit checks with the first generator, before any generated code is merged." Rests on: spec sections 12 and 15.
- **Step 19**, last paragraph: replace "The OpenAPI document describes the exposed interface; it does not replace the contract" with: *Proposed:* "The OpenAPI document is generated from the contract, the operation records and the data layer. It describes the exposed interface and never replaces the contract." Rests on: The Board, 17 December 2026.
- **Step 22 item 1**: *Proposed:* "Every API operation's OpenAPI documentation is generated from the published ontology revision and never hand-edited ([guide 5](05-contracts-and-tools.md))." The *Established* text stands until Standards approves.
- **Step 22**, add item 8: *Proposed:* "**Record each operation's measurable requirements** that apply (latency, throughput, concurrency, data volume, dependency time-out, availability, recovery point and recovery time, retention): its scope, metric and unit, threshold, workload and environment assumed, how it is measured, the role that owns it and the acceptance criterion. A threshold no steward has set is recorded as *not set*; the generator never fills it in." Rests on: spec section 14; EP-OPS-12; brief ground rule on figures.
- **Step 22**, add item 9: *Proposed:* "**Generate the telemetry with the operation.** Each operation's traces and metrics are named from its stable operation id; every log line and trace carries the correlation id (EP-OPS-05); log levels follow EP-OPS-09; no sensitive value appears in a span, metric label or log (EP-SEC-14). A screen's telemetry events carry no sensitive values either." Rests on: EP-OPS-05, -09, EP-SEC-14; spec section 12 (OpenTelemetry named as the default; `opentelemetry.io` is the convention, needs agreement from `tech-architecture-standards`).

### Template and schema

Outside my domain (`tech-ai-agent-engineering` for the template, `tech-knowledge-engineering` for types). My input: the operation record needs a field for its stable operation id and a link to its non-functional requirements; the traceability manifest needs a published format. I name no types.

### The gates as CI checks

| Gate | Becomes | Tooling from (existing capability) | Blocking from |
| --- | --- | --- | --- |
| BE-G1, FE-G1 Completeness | Shapes and catalog checks over the revision: every in-scope record present and `accepted`, no blocking open question | `tech-knowledge-engineering` validation tooling | Warning first |
| BE-G2, FE-G2 Graph and IR validity | Model load, SHACL, reference and coverage checks; versioned manifest | `tech-knowledge-engineering` | Already the pattern here (guide 6) |
| BE-G3, FE-G3 Contract compatibility and alignment | OpenAPI, event and error lint; revision diff (G16); Go and Angular types generated from one revision agree | `contract-compatibility-checking`, `documentation-and-permissions-checks` | Blocking from the first generated contract |
| BE-G4, FE-G4 Reproducibility | Double generation and diff; hand-edit check (G17) | `pipeline-tooling-provision` | Blocking from the first generator |
| BE-G5, FE-G5 Architecture | Compile, `go vet`, custom analyzers; Nx and ESLint boundary rules; EP-ARC-04 exception list | `pipeline-tooling-provision`; rules from `tech-architecture-standards` | Warning first |
| BE-G6, FE-G6 Domain correctness and experience | Independent tests, revert check (EP-OPS-08), typed test data (EP-OPS-07), browser scenarios | `pt:capability/automated-testing` (no Technical testing capability yet: EP-OPS "Not settled" item 4) | Team's rule |
| BE-G7 Consistency and security | Concurrency, rollback, idempotency, outbox, tenant-isolation tests; redaction check; supply-chain outputs (G22) | `dependency-watch-tooling`, `component-inventory-tooling`; security side `bss-data-management-security` | Supply chain blocking per EP-OPS-13 and -14 |
| BE-G8 Operability, FE-G7 Non-functional | Benchmarks, backup and restore rehearsal (EP-OPS-11), telemetry presence, accessibility (EP-UX-01), performance budgets | `monitoring-tooling-provision`, `backup-and-recovery-practice`, `capacity-planning-practice` | Before release only; *not set* is an open item |
| BE-G9, FE-G8 Change propagation | Controlled revision, regeneration, impact report and traceability manifest (G18), tests re-run | `pipeline-tooling-provision` | Warning first |

## 3. Conflicts

**C1. EP-OPS-06 says "generated from the code"; The Board chose contract-first.** EP-OPS-06 is an approved standard and its title and text say the API description is generated from the code; its Product Team clause says "document each operation in the code". The Board's 17 December decision rewords guide 5 rule 8 but does not amend the standard.
- (a) **Amend EP-OPS-06 to version 2** through Standards: "generated from the product's authored contract source (its ontology; the code only while a product is still code-first), never written by hand". **Recommended**: it keeps every protective part and removes the contradiction.
- (b) Keep EP-OPS-06 and add a Standards note reading "code" as "authored source".
- (c) Leave EP-OPS-06 as it is and let the guide differ: not acceptable, because an approved standard prevails over a *Proposed* guide.
Knock-ons: my subdomain's text (Technical domain map line 77), `tech:capability/openapi-specification-generation`, `tech:journey/openapi-generation-onboarding` (both accepted), README rule 8, guide 5, guide 8 step 22.

**C2. Gates "fail closed" from the start versus warnings-first promotion.** Spec section 15 makes every gate mandatory and blocking; guide 8 step 10 and guide 6 start new checks as warnings.
- (a) **Split**: reproducibility, hand-edit and contract-compatibility checks block from the first generated file (a new repository has no backlog of findings); semantic shapes, architecture and change-propagation checks start as warnings. *Could not run* is never a pass in either case. **Recommended.**
- (b) Every gate blocks from the start.
- (c) Every check starts as a warning.

**C3. Gate exceptions.** The spec's exception (scope, authority, expiry, compensating tests) is not EP-ARC-04's four-field record.
- (a) **Use EP-ARC-04's record and add scope and compensating tests as fields of the gate exception**, security and privacy exceptions by Business Support's route. **Recommended.**
- (b) A separate gate-exception format.

**C4. Spec section 11's HTTP table versus EP-OPS-01 and -02.** The table puts version, idempotency and state conflicts together under 409 and asks for "safe messages". EP-OPS-01 classifies by the caller's next step and EP-OPS-02 fixes one failure shape. They look compatible, but the per-domain mapping must be checked against EP-OPS-01's test. Recommended: keep the approved principles as the rule and treat the table as a default to be checked against them. Detail is `tech-ai-agent-engineering`'s (G5).

**C5. Where the OpenAPI dialect is fixed.** The spec says an ADR per implementation.
- (a) **Per product ADR, with a Technical reference profile the product may adopt.** **Recommended**: it keeps choice with the Product Team.
- (b) A Durion technical standard for every product.
Needs agreement from `tech-architecture-standards`.

## 4. Questions for The Board

1. **EP-OPS-06** (changes an approved standard's rule): (a) amend to version 2, contract source not code (recommended); (b) a Standards note reading "code" as "authored source"; (c) leave it.
2. **Gates in a new repository** (changes guide 6's rule): (a) generation and contract checks block from the start, the rest warnings first (recommended); (b) all block from the start; (c) all warnings first.
3. **OpenAPI dialect** (changes who owns the choice): (a) each product's ADR, with a Technical reference profile (recommended); (b) one Durion standard.

## Proposals

Every wording above is a Proposal. It builds on the files cited with each item and the two specifications as evidence. To adopt it: Technical agents' consensus, then The Board's confirmation; the guide items stay *Proposed* until Standards approves them; C1 needs a Standards decision on EP-OPS-06.

## Cross-team conflicts

- **C1** touches `mgmt-shared-operations` (Standards approves the amendment). It changes a specification's outcome for no journey directly, but it changes an approved standard and an accepted capability's description, so it goes to the steward now.
- **Telemetry redaction and supply-chain risk**: no conflict found; they follow `bss-data-management-security`'s policies as they are. Changes nothing.

## Open questions and knock-on effects

- If C1(a) is chosen, these change: `engineering-principles-delivery.md` (new version), Rule node `tech:policy/ep-ops-06` label, Technical domain map line 77 (then `generate_agents.py`), `tech:capability/openapi-specification-generation` and `tech:journey/openapi-generation-onboarding` descriptions, and their catalog entry and contract.
- A **testing-practice capability** in the Technical Team (EP-OPS "Not settled" item 4) becomes more pressing: BE-G6 and FE-G6 have no Technical tooling owner.
- **Non-functional thresholds** for SilverGraph and Positivity's rewrite: which role sets them is a role question, parked in the Management domain map's open questions.
- The **traceability manifest's format** and the **non-functional requirement's record kind** wait for `tech-knowledge-engineering`.

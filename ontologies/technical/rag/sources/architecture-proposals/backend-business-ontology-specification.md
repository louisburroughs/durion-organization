# Backend and Business Ontology Specification

**Version:** 1.0 — proposed normative specification  
**Companion:** `frontend-ontology-specification.md`  
**Target implementation:** Go, PostgreSQL, contract-first HTTP/REST, modular monolith  
**Audience:** Business/domain experts, ontology engineers, architecture, implementation, compiler, and verification agents

## 1. Mandate

The business ontology SHALL provide the authoritative, machine-readable product semantics required to reconstruct the backend of the application independently of its previous implementation. It SHALL specify business capabilities, actors, business objects, operations, lifecycle and process behavior, rules, data ownership, permissions, consistency, integration contracts and measurable requirements.

The ontology describes **what the system must do and what must remain true**, including behavior observable through APIs, events, persisted data and audit evidence. A separate Go implementation binding specifies how that behavior is realized.

The objective is to minimize discretionary coding decisions by autonomous agents while preserving explicit review of business decisions. The ontology shall support deterministic generation of contracts, platform infrastructure, typed interfaces, architecture validators and verification scaffolding. Agents implement specialized domain behavior where deterministic generation is not justified.

Ontology completeness does not mean all algorithms can be derived from graph relationships. For each behavior, supply a sufficiently precise rule, decision table, formula, transition system or executable specification. Missing, conflicting or ambiguous semantic requirements SHALL block implementation of affected functionality rather than be filled with guesses.

### Normative language

SHALL/MUST is mandatory; SHOULD is preferred and deviations require justification; MAY is optional. Illustrative domain examples in this document are not product decisions. Existing approved rules and domain authorities take precedence. Document conflicts rather than resolving them by inference.

## 2. Separation of semantic authority

| Layer | Authority |
|---|---|
| Business ontology | Concepts, ownership, capabilities, operations, business invariants, transitions, policy requirements |
| Data and integration specification | Logical schemas, identity, relationships, ownership, API/event schemas, compatibility, exchange semantics; derived from or explicitly linked to authoritative business model |
| Frontend ontology | User goals, journey, view, navigation, interaction and presentation behavior; references backend contracts |
| Go technology binding | Package mapping, platform infrastructure, types, database strategy, toolchain, code-generation mapping |
| PostgreSQL/domain systems | Current transactional business facts and committed state |
| Trusted security context and policy enforcement | Authentication, effective permissions, tenant/resource scope and live authorization |
| Knowledge catalog | Artifact identity, owner, revision, evidence and retrieval locations |
| Neo4j projection/RAG | Discovery and contextual retrieval, never the authority for transactional updates |
| RDF asserted/inferred datasets | Governed semantic definitions and formally derived facts under declared inference assumptions |
| Probabilistic models (LLM or Jev) | Propose interpretations, selections or implementation; never establish financial facts or authorize operations |

Do not mirror operational records into Neo4j unless a governed retrieval requirement justifies a scoped projection. Graph entailment or SHACL success alone does not prove runtime correctness, availability, eligibility or authorization.

## 3. Representation, provenance and publication

Use existing vocabulary/identifiers and catalog conventions where compatible. Inspect the source ontology, graph, catalog, domain guides, ADRs and contracts before authoring. RDF/OWL is the proposed canonical semantic interchange model; do not assume the existing graph is already losslessly represented as RDF.

| Artifact | Representation and role |
|---|---|
| Ontology vocabulary | RDF/OWL classes, relationships, semantics |
| Business definitions | RDF instances or governed authoring YAML/JSON with lossless, tested compilation to RDF |
| Semantic graph constraints | SHACL Core; SHACL-SPARQL for cross-node constraints where needed |
| Queries and coverage | SPARQL over versioned RDF dataset |
| Positive semantic inference | Approved, supported SWRL subset with explicit reasoner, rule version and inferred graph |
| Compiler model | Python/Pydantic v2 strict typed IR, schema and cross-field validation |
| Contract output | OpenAPI, JSON Schema, event/error specifications, permission catalog and traceability manifest |
| Business behavior | Declarative decision tables, formulas, state models, structured rules and independent scenarios |
| Documentation | Markdown for rationale, domain guides, ADRs and human-readable views |
| Retrieval | Local Neo4j/Cypher projection; versioned mappings, evidence and asserted/inferred provenance |

One editable source of authority per record. Do not edit compiled RDF, generated OpenAPI, SQL scaffolding or Go code as a substitute for changing its semantic source. If contracts were previously authoritative, reconcile and approve migration before treating them as generated artifacts. Preserve stable absolute IDs, typed literals, ordered collections and source provenance.

RDF/OWL uses open-world semantics. Missing facts are not inherently false, completeness is not implied, and SWRL is not a general-purpose closed-world rule engine, transaction coordinator or authorization mechanism. Explicitly declare closed-world completion requirements for compilation and operational decisions.

### Publication pipeline

1. Load relevant governed artifacts and resolve the complete dependency closure via catalog.
2. Validate authoring syntax and Pydantic IR; enforce stable IDs, explicit types and known fields.
3. Construct asserted graph; validate publication-stage SHACL shapes against complete required context.
4. Run approved OWL/SWRL inference if relevant; validate specified inferred view separately.
5. Validate contracts, deterministic rule definitions, dependency DAG, identifiers, coverage, versions and consistency.
6. Publish a versioned immutable snapshot, manifest and derived Neo4j projection. Publish a coherent active revision only after required representations are ready; keep last good snapshot on failure.
7. Run code generators and verification stages against the approved snapshot. Never compile from an unbounded or truncated RAG answer.

Possible local implementation: RDFLib and pySHACL for pilot, Apache Jena/Fuseki/TDB2 if a persistent SPARQL service is required, and validated SWRL-capable reasoner behind an adapter. Confirm existing Neo4j version/edition/plug-ins; neosemantics may be a mapping adapter but is not presumed to supply complete RDF/SPARQL/SWRL behavior. Test mapping parity and revision fencing.

### Repository layout

```text
knowledge/
  vocabulary/{common,business,frontend}.ttl
  business/
    domains/
    capabilities/
    actors/
    concepts/
    aggregates/
    operations/
    rules/
    policies/
    state-machines/
    processes/
    events/
    data/
    integrations/
    requirements/
    acceptance/
    bindings/go/
  shapes/business/
  queries/business/
  mappings/
  catalog/
contracts/
  openapi/
  events/
  errors/
  permissions/
compiler/
  ir/
  backend/
  templates/
  tests/
backend/
verification/
```

Adapt logical paths to current conventions and catalog, not a duplicate source of truth.

## 4. Common record envelope

Every addressable semantic instance SHALL contain:

| Property | Cardinality / requirement |
|---|---|
| `id` | Exactly 1 stable, globally unique IRI |
| `kind` | Exactly 1 recognized vocabulary class |
| `title`, `description` | Exactly 1 each, specific and unambiguous |
| `ownerDomain`, `owner` | Exactly 1 each, including review authority |
| `revision`, `status` | Exactly 1 each; draft, needs-review, approved, deprecated, retired |
| `sources` | At least 1 authoritative locator and source revision |
| `dependsOn`, `supersedes` | Zero or more stable reference IDs |
| `acceptanceRefs` | At least 1 for executable behavior; otherwise as applicable |
| `openQuestions` | Explicit unresolved issues, severity, decision owner |
| `classification` | Data sensitivity/criticality where applicable |

Define a namespace registry; IDs must survive naming, wording and package changes. Use a unique stable API operationId mapped to the semantic operation IRI. Examples use compact `biz:` and `fe:` aliases; expand to governed absolute IRIs during compilation. Example YAML shows selected fields, not full publishable records. All production records must include the complete envelope and resolve referenced IDs.

## 5. Required vocabulary

| Class | Meaning and required semantics |
|---|---|
| Domain | Bounded business ownership and allowed dependencies, owned concepts/operations/events |
| BusinessCapability | Business outcome, actor, inputs/outputs, business operations, scope, success criteria |
| Actor / Role | Human/system actor and defined organizational role, not inferred effective access |
| Permission | Stable operation/resource privilege, scope and applicability |
| Policy | Authorization or business decision, conditions, evaluation source, precedence, default/error outcomes |
| BusinessConcept | Meaning, terms, synonyms, disambiguation, owner |
| Entity | Stable identity, lifecycle, ownership, attributes and relationships |
| ValueObject | Value equivalence, format, units, valid range, immutable semantics |
| Aggregate | Consistency boundary, root, members, invariants, allowed update operations |
| Attribute | Type, multiplicity, optionality, units, sensitivity, constraints, default/unknown/null semantics |
| Relationship | Direction, cardinality, identity reference, ownership and lifecycle semantics |
| Operation | Command, query or governed internal action; exact inputs/outputs, rules, effects and outcomes |
| ContractSchema | Versioned field-level transport semantics, constraints and compatibility |
| BusinessRule | Deterministic condition/outcome, applicability, authoritative evidence, precedence and examples |
| Invariant | Predicate that must hold over specified business state and consistency boundary |
| DecisionTable | Typed inputs, exclusive/overlapping rule strategy, output, default/unknown behavior |
| StateMachine / State / Transition | Persisted business lifecycle, legal transition triggers, guards, effects, terminal semantics |
| Process / ProcessStep | Multi-operation business workflow, dependencies, wait/retry/compensate outcomes |
| DomainEvent | Immutable recorded business fact, producer, version, schema, consumers and delivery semantics |
| IntegrationContract | External capability, mapping, security, failure, retry, reconciliation and versioning |
| DataSet / PersistenceBinding | Owned records, key/constraints, schema, retention, migrations, concurrency |
| ErrorOutcome | Stable code, semantic cause, safe message, retry/recovery semantics, transport mapping |
| AuditRequirement | Required actor/context, before/after or change evidence, correlation, retention and redaction |
| NonFunctionalRequirement | Measurable capacity, performance, availability, security, recovery or operability expectation |
| AcceptanceScenario | Independent inputs/preconditions, operation/action, result, side effects and evidence |
| GoBinding | Semantic IDs mapped to Go package/interface, generator, persistence strategy and extension seam |

Every production runtime capability must map to one or more operations and behavior or be explicitly marked not implemented. Every public operation must map to an approved capability. Internal operations must have an owner and a justified caller. Domain boundaries and cross-domain relationships are explicit; do not assume all entities may directly refer to all other entities.

## 6. Business domain and capability documentation

### Domain

Specify purpose, ubiquitous vocabulary, ownership, aggregate consistency boundaries, public interfaces, published events, prohibited dependencies, allowed dependencies, upstream/downstream data, external systems, internal data visibility, rule and policy authorities, non-functional requirements and domain acceptance scope.

Use a dependency graph with edge types (sync call, async event, public contract, semantic reference). A semantic reference does not authorize a code dependency or database join. Cycles in synchronous module dependencies must be rejected unless a specially approved architecture resolves them without bypassing boundaries.

### Capability

Specify capability ID, intended business outcome, required actors/roles, scope (tenant, location, resource, organization), entry/exit conditions, operations, exceptions, applicable rules/invariants, related business processes, data/event dependencies and evidence of success. Establish the relationship to frontend goals/views or explicitly identify backend-only/headless capabilities.

### Roles, permissions and policies

Declare action/resource/scope privileges separately from roles. Document managed role-to-permission mappings, delegation, segregation of duties, resource-level policies, scope changes, tenant isolation, service identity, default-deny behavior, and failure behavior when context or policy is unavailable.

A role membership, graph relation or UI permission hint never independently proves live authorization. The request's tenant/location selector is untrusted until checked against authenticated context and authoritative resource state. Evaluate relevant resource ownership and dynamic conditions inside an appropriately consistent transactional scope.

## 7. Business data, identity and invariants

Each business concept/attribute SHALL document exact meaning, type, units and precision, nullability versus omission, default origin, enum semantics, validation boundaries, sensitivity, ownership, references and lifecycle. For entities specify identity generation, uniqueness scope, aggregate membership, optimistic versioning, creation/update authority, soft-delete/archive obligations, audit and retention.

For relationships specify direction, cardinality, allowed targets, referential behavior (restrict, explicit transfer, association removal), temporal validity, owning domain and permitted update path. Distinguish aggregate membership from foreign-key references and graph semantic relationships. Never infer cascading deletion from an ontology association.

For aggregate invariants specify a quantified predicate or executable reference, required facts, when it must hold (before command, after command, transaction commit), failure code and authoritative enforcement layer. Identify invariants requiring concurrency protection, database constraints, locks or multi-domain coordination.

### Financial, quantity and temporal types

The ontology SHALL explicitly document currency, amount representation, precision, rounding mode and timing, exchange rules and authoritative totals for financial operations. Prefer integer minor-unit amounts when all applicable calculations fit that representation, or exact decimals compatible with PostgreSQL NUMERIC and approved Go decimal implementation. Never use binary float for monetary authority. Across JSON, specify string representation for quantities or integer magnitudes that cannot be represented safely by JavaScript; generated TypeScript clients must follow the same contract. Never infer tax, pricing, inventory valuation, revenue recognition or accounting posting rules.

Document time instant vs civil date, timezone authority, daylight-saving ambiguity, effective dates, audit time, accounting period boundaries and interval inclusivity. Use UTC instants where appropriate, but do not collapse local dates into timestamps. Define decimal quantities, unit conversion and rounding explicitly.

## 8. Operation specification

Every command/query SHALL specify:

1. Stable semantic ID, API operationId (if exposed), owner domain, capability and purpose.
2. Actor and permission/scope requirements; trusted versus supplied context.
3. Input/output and error contracts, required/optional fields, types, validation and semantic meanings.
4. Preconditions and applicable business rules, their evidence and evaluation ordering where material.
5. Read set, write set, aggregate, transaction boundary and isolation/concurrency mechanism.
6. State transitions, postconditions, invariants and side effects; no undeclared effects.
7. Idempotency, expected resource revision, retry/replay/unknown outcome handling; explicit nonapplicability where absent.
8. Events, audit evidence, telemetry, sensitive-data policy and correlation.
9. Error outcomes, recovery and mappings to transport contracts.
10. Performance/availability limits and independent positive, negative and boundary scenarios.

Queries SHOULD be side-effect-free with respect to business state; record paging/filter/sort semantics, stable ordering, snapshots/freshness, consistency, access controls, limits and redaction. Declare administrative mutation explicitly as a command rather than hiding it in a query.

Example (illustrative, not a declaration that completion rules are approved):

```yaml
id: biz:op.workorder.complete
kind: CommandOperation
title: Complete work order
ownerDomain: workexec
capabilityRef: biz:capability.workorder.manage
operationId: completeWorkOrder
transport:
  method: POST
  path: /work-orders/{workOrderId}/complete
  requestSchemaRef: biz:schema.workorder.complete.request
  responseSchemaRef: biz:schema.workorder.detail
authorization:
  permissionRef: biz:permission.workorder.complete
  scope: resource-location-within-tenant
  tenantSource: trusted-auth-context
  dynamicCheck: inside-consistency-boundary
inputs:
  workOrderId: { type: WorkOrderId, source: path, required: true }
  expectedVersion: { type: VersionToken, source: body, required: true }
  idempotencyKey: { type: IdempotencyKey, source: header, required: true }
preconditions:
  ruleRefs:
    - biz:rule.workorder.completion-eligibility
  transitionRef: biz:transition.workorder.complete
consistency:
  aggregateRef: biz:aggregate.workorder
  transaction: required
  concurrency: expected-version-conditional-update
  writes:
    - biz:entity.workorder
  onConflict: biz:error.version-conflict
effects:
  outboxEventRefs:
    - biz:event.workorder.completed
  auditRef: biz:audit.workorder.lifecycle-change
  postconditionRefs:
    - biz:invariant.workorder.valid-state
idempotency:
  required: true
  scope: tenant-operation-authenticated-caller-key
  payloadFingerprint: canonical-semantic-request
  replay: same-committed-result-after-live-authorization
  mismatchedPayload: biz:error.idempotency-conflict
outcomes:
  success: biz:schema.workorder.detail
  errors:
    - biz:error.validation-failed
    - biz:error.forbidden
    - biz:error.not-found
    - biz:error.version-conflict
    - biz:error.idempotency-conflict
    - biz:error.unavailable
acceptanceRefs:
  - biz:scenario.workorder.complete-success
  - biz:scenario.workorder.complete-stale-version
  - biz:scenario.workorder.complete-duplicate
```

Rules, transitions and schemas referenced here MUST exist and receive domain-owner approval. The generator must reject missing eligibility definitions or unjustified isolation/defaults. The frontend action in the companion specification uses these same operation, permission, argument and outcome IDs.

## 9. Rules, decisions and state models

### Rule record

A rule SHALL contain its exact scope, business intent, source authority, inputs with units/types, applicability, deterministic predicate/decision table/formula, outputs/effects, relationship to other rules, precedence/overlap policy, failure code, observable examples (true, false, boundary, unknown), enforcement location and version.

For persisted invariants, define concurrency isolation and write paths that could violate them. Store explanatory prose plus formal behavior; prose alone may guide an implementation task but does not make logic mechanically derivable.

```yaml
id: biz:rule.example.nonnegative-approved-quantity
kind: BusinessRule
ownerDomain: example
description: The illustrative approved quantity must be nonnegative.
inputs:
  quantity: { type: DecimalQuantity, unit: declared-item-unit }
applicability: when-an-approved-quantity-is-proposed
formalization:
  expressionLanguage: governed-typed-rule-dsl
  expression: quantity >= 0
  missingInput: reject
outcomes:
  satisfied: allow-rule-evaluation-to-continue
  violated: biz:error.example.invalid-quantity
enforcement:
  - command-domain-validation
examples:
  - { quantity: "0", outcome: satisfied }
  - { quantity: "-0.01", outcome: violated }
```

Only use an expression language with defined grammar, datatypes, arithmetic, comparison, time, null and error semantics; never eval arbitrary user/agent-produced code. Approve whether constraints also become database checks. More complex rules may reference independently versioned executable spec/test vectors or reviewed algorithms. SWRL may derive appropriate positive classifications for semantic discovery; runtime inventory/financial decisions must use authoritative state and deterministic enforceable rules.

### State machine

For each persistent lifecycle specify state IDs, initial state(s), terminal/reversible states, allowed transitions, trigger operation, applicable actor/policy, guards, required facts, atomic effects, resulting state, emitted events, audit and invalid-transition errors. Explicitly mark forbidden transitions; compiler must reject undeclared transitions for closed lifecycle. Never change state on a raw field update that bypasses domain operations.

Example representation:

```yaml
kind: StateMachine
id: biz:machine.example.review
aggregateRef: biz:aggregate.example.review
states: [DRAFT, SUBMITTED, APPROVED, REJECTED]
initial: DRAFT
terminals: [APPROVED, REJECTED]
transitions:
  - { from: DRAFT, to: SUBMITTED, triggerRef: biz:op.example.submit }
  - { from: SUBMITTED, to: APPROVED, triggerRef: biz:op.example.approve }
  - { from: SUBMITTED, to: REJECTED, triggerRef: biz:op.example.reject }
invalidTransitionOutcome: biz:error.invalid-transition
```

Actual transitions require additional guard/effect/authorization definitions. Use separate frontend interaction states in the companion ontology, not business state names as browser status flags.

### Business processes and cross-domain workflows

Specify process owner, correlation/identity, steps and dependency graph, triggers, synchronous/async nature, input/output mapping, durable state, deadlines, prerequisites, timers, retry/timeout, cancellation, escalation, compensation, reconciliation and final observable outcomes. Explicitly distinguish one atomic transaction from a long-running process. Do not claim distributed atomicity across separate services or external providers. Use saga/process coordination only where justified; compensations are new business operations, not arbitrary rollback of committed history.

## 10. Transaction, database and consistency specification

### Required persistence declarations

Per aggregate or owned dataset, model logical schema (attributes, keys, constraints, indexes justified by declared access patterns), owner, mapping, lifecycle, retention, data classification, relational constraints and versioning. Define query strategies, pagination, uniqueness scope and migration/backfill requirements. Separate logical data model from PostgreSQL-specific binding; ontology concepts are not automatically database tables.

Default to **PostgreSQL** as transactional source of truth, with schema ownership by domain in a modular monolith. Access other domains through approved public interfaces/events, not ungoverned direct SQL or shared mutable tables. Cross-domain foreign keys or consistency arrangements need explicit ADR and migrations ownership.

### Consistency model

- Declare atomic write sets and invariant boundaries for every mutation.
- Select transaction isolation/locking according to the invariant, not one universal isolation level. Use uniqueness and CHECK constraints, expected-version predicates, row locks or serializable transactions as appropriate. Test concurrent schedules and handle serialization/deadlock failure according to contract.
- Do not hold database transactions open for unbounded remote calls or user interaction.
- For atomic changes, write domain state, required audit evidence, idempotency record and outbox event within the same transaction as applicable. Define policies where these are not all needed.
- An HTTP timeout does not prove failure. Provide documented idempotency/recovery or outcome lookup, including request fingerprint, key lifetime, scope, same-key payload mismatch, in-progress and completed behavior. Only authorize replays for current caller; do not disclose other tenants' results.
- Record error/disposition if a conflict occurs before effects, and confirm rollback. Retrying must not duplicate financial or physical side effects.
- Version migrations; treat destructive/schema-semantic changes as reviewed changes, not files overwritten by regeneration. Use expand/backfill/verify/contract strategy for online migration where required.

### Events

Each domain event SHALL specify semantic meaning (a fact that occurred), immutable ID/version, owning producer, aggregate ID/version, tenant scope, timestamp semantics, correlation/causation, payload schema and classification, documented consumers, ordering scope, duplicate delivery, retry and replay/migration policies. Do not claim exactly-once delivery without a validated protocol.

Use a PostgreSQL transactional outbox as default. Publish only committed records; publisher retries and consumers deduplicate by event ID or domain idempotency key. Define outbox leasing/error recovery, dead-letter/quarantine, observability, retention and reconciliation. Domain events and external integration events may differ by approved translation. Add a broker when requirements justify it; avoid unnecessarily distributed infrastructure at the start.

## 11. API, integration and security contracts

Generate contract-first REST/JSON APIs from approved semantic records where feasible. OpenAPI operationId SHALL be unique and stably mapped to the ontology ID. Explicitly define URL path and method, request/response schemas, authentication, error codes, pagination, idempotency, version compatibility, content type, maximum payload and endpoint exposure. Validate schema/compiler support; pin a mutual OpenAPI dialect supported end-to-end by Go and Angular generators (e.g. a tested OpenAPI 3.0.x subset; do not claim arbitrary JSON Schema/OpenAPI 3.1+ constructs work until verified).

Document operation semantics independently of HTTP. Do not expose persistence structs as external DTOs. Generate shared schema and permission/error references to the frontend ontology. Use structured, stable error codes and safe messages; include field paths, correlation/request ID and retry/recovery indications where appropriate.

Default error categories (specific domain mappings required):

| Semantic outcome | Typical HTTP mapping | Requirement |
|---|---|---|
| malformed request | 400 | schema/format failure |
| unauthenticated | 401 | do not leak credentials |
| forbidden | 403 | authorized disclosure policy; resource concealment may use 404 |
| not found | 404 | no disclosure across tenant boundary |
| semantic validation failed | 422 | stable business rule and field codes |
| version/idempotency/state conflict | 409 | distinct semantic code, explicit recovery |
| rate-limited | 429 | retry guidance where safe |
| dependency unavailable | 503 | unknown outcome semantics for commands |
| unexpected failure | 500 | sanitized response and internal correlation |

### Security and audit

Use trusted identity from approved OIDC/OAuth2 identity provider or gateway boundary. Validate issuer, audience, signatures, expiry and relevant token claims; specify browser session/token strategy separately by ADR. Evaluate tenant/location membership, resource access, dynamic business conditions, delegation and segregation of duties in Go. Use default-deny and least-privilege policies; OPA is optional for governed, declarative policy decisions if its availability/input freshness/fail-closed behavior and performance are verified. Policy metadata/graph relationships aid generation, not execution authority.

Define audit records: event type, actor/service identity, resource, tenant, trustworthy timestamp, correlation, operation/rule version, action/result, before/after or change evidence where appropriate, classification, redaction, retention and authorized access. Protect tamper resistance and integrity according to risk. Never include passwords, raw tokens or unnecessary personal data in logs. Establish a distinct, reviewed policy for recording denied attempts and operational audit failures (since an unsuccessful transaction cannot be relied on to commit its own audit).

For external connectors, document provider-independent canonical capability, adapter mapping, authentication/secret management, external identifier scope, timeout, rate limits, retry/replay, webhook verification, duplicates, ordering, data transfer restrictions and reconciliation. Connector functions SHALL call explicit domain operations, not directly update owned business tables.

## 12. Go implementation binding

Use a modular monolith for the initial rebuild, with clean domain boundaries, explicit dependencies and well-defined service interfaces. Split services only where independent scale, isolation, operational or regulatory needs justify it. Pin versions and lock tool dependencies after a compatibility pilot; use a supported Go release.

| Concern | Default technology or pattern |
|---|---|
| Language/server | Go, `net/http` + Chi router |
| API generation | oapi-codegen strict server and typed request/response models; validated middleware for request schemas |
| Database | PostgreSQL, pgx/pgxpool |
| SQL access | sqlc typed queries, explicit transaction handle (e.g. WithTx); no generic ORM by default |
| Migrations | Goose versioned SQL migrations; applied forward and reviewed |
| DI | Explicit constructor injection and composition root |
| Authorization | Generated permission IDs and mandatory wrappers, explicit runtime resource policies; OPA optional |
| Transaction orchestration | Explicit transaction runner + repositories bound to transaction |
| Background jobs | River where durable PostgreSQL-backed jobs fit; transactional enqueue for atomic job creation |
| Events | Transactional outbox + idempotent dispatcher/consumers; broker optional |
| Observability | OpenTelemetry traces, metrics and structured logs via standard logging/platform wrappers |
| Architecture checks | go/analysis custom analyzers, import rules, go vet, static analysis, generated dependency tests |
| Unit and integration | Go testing, fuzz testing where useful, Testcontainers-Go/PostgreSQL integration |
| Security checks | govulncheck, dependency/license/SBOM checks, required threat-based tests |
| Build and deployment | Reproducible Linux OCI containers; ARM64 and AMD64 targets as needed; pure-Go cross-build when CGO is disabled and dependencies support it |
| Ontology compiler | Python/Pydantic v2; development-time tool, not required in deployed transactional service by default |

Do not assume strict server generation performs full schema, authorization or business validation. Install and test request-validation middleware and explicit business checks; response contract tests verify output. Choose exact pinned versions and compatible dialects in an ADR and reproduce the build in CI.

### Package structure

```text
backend/
  cmd/server/
  cmd/worker/
  internal/platform/
    auth/
    transaction/
    audit/
    outbox/
    idempotency/
    errors/
    telemetry/
  domains/<domain>/
    api/                       # Public domain contract
    generated/                 # Compiler-owned interfaces and adapters
    internal/
      application/             # Use cases and coordination
      domain/                  # Concepts, invariants, business behavior
      infrastructure/          # pgx/sqlc, connectors, mappings
    migrations/
    tests/
```

Keep domain internals within a Go `internal` boundary; supplement language import restrictions with generated static analyzers for authorized public-interface and cross-domain dependencies. Domain logic should not depend on HTTP, transport DTOs, raw SQL clients or framework-specific middleware. Infrastructure implements narrow interfaces; the composition root wires dependencies explicitly. No service locator or implicit mutable global dependency.

### Generation instead of general-purpose annotations

Go has struct tags, comments and code-generation directives but no general Java-style annotation mechanism. The approved ontology is the authoritative source of metadata. Do not rely on unenforced comments or tags for security or transactions. Generate infrastructure instead of requiring each agent to remember an annotation pattern.

```yaml
kind: GoBinding
id: biz:binding.go.workorder.complete
operationRef: biz:op.workorder.complete
target:
  domain: workexec
  publicInterface: WorkOrderCommands
  method: Complete
generated:
  - transport-handler
  - schema-validation
  - authorization-wrapper
  - transaction-wrapper
  - idempotency-wrapper
  - audit-and-outbox-port
  - error-mapping
  - traceability-record
extension:
  target: internal/application/complete_work_order.go
  seam: CompleteWorkOrderBehavior
```

The following Go sketch illustrates the intended extension seam (not complete compilable code; generated types, repository ports and transaction implementation are defined by contracts):

```go
// Agent-authored domain behavior behind a generated guarded entry point.
type CompleteWorkOrderBehavior interface {
    Complete(ctx context.Context, tx WorkOrderTx,
        req CompleteWorkOrderRequest) (WorkOrderResult, error)
}
```

The generated entry point derives trusted request context, validates the concrete schema, enforces permission and scope, enters the transaction, checks mutable resource policies/idempotency as required, calls the approved extension, checks postconditions, atomically records effects and maps outcomes. Exact sequence MUST be specified for operation class because authorization, concurrency and replay semantics interact. No alternate router, MCP server, internal job or consumer may invoke a mutation through an unguarded path. Event consumers and system actors use separate explicit execution policies.

### Deterministic compiler outputs and extension ownership

| Generated | Agent-authored |
|---|---|
| API/event schemas, DTOs, clients, transport adapters | Complex domain algorithms |
| Public interfaces and allowed dependency manifests | Specialized workflow/process logic |
| Typed permission/error references, eligible wrapper composition | Reviewed integration adapters |
| Transaction/idempotency/audit/outbox wiring from declared semantics | Queries not mechanically derivable from a supported query specification |
| Simple validated state/decision models where compiler supports semantics | Complex concurrency-sensitive logic with review |
| sqlc inputs from governed persistence/query definitions, migration proposals | Reviewed migration/backfill implementation where necessary |
| Structural tests, contract tests, coverage manifest, analyzers | Independent acceptance cases, security and failure tests |

Generated paths have explicit ownership. The compiler must not overwrite authored extensions, approved/applied migrations, manually maintained scenarios or catalog knowledge. All generated code contains a traceability identifier or manifest mapping to source semantic IDs, revision and generator. `go generate` is an explicit step, not ordinary `go build`; CI invokes the pinned compiler/generators and checks reproducibility.

## 13. Semantic validation and impact analysis

Example SHACL (subset of required constraints; actual IR/SHACL validates the complete envelope, target coverage, conditional and cross-node constraints):

```turtle
@prefix biz: <urn:example:business:> .
@prefix sh: <http://www.w3.org/ns/shacl#> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

biz:CommandShape a sh:NodeShape ;
  sh:targetClass biz:CommandOperation ;
  sh:property [
    sh:path biz:operationId ; sh:minCount 1 ; sh:maxCount 1 ;
    sh:datatype xsd:string
  ] ;
  sh:property [
    sh:path biz:capabilityRef ; sh:minCount 1 ; sh:maxCount 1 ;
    sh:nodeKind sh:IRI ; sh:class biz:BusinessCapability
  ] ;
  sh:property [
    sh:path biz:permissionRef ; sh:minCount 1 ;
    sh:nodeKind sh:IRI ; sh:class biz:Permission
  ] ;
  sh:property [ sh:path biz:consistency ; sh:minCount 1 ; sh:maxCount 1 ] .
```

Authoring mappings normalize nested YAML security data into the graph predicates used by shapes. Internal background/system commands need explicit execution policy shapes, not permission bypass. Use additional constraints for operationId uniqueness, legal lifecycle transitions, missing outcomes, dangling references, prohibited dependency edges, tenant-scope coverage, idempotency, inconsistent field mappings, unowned concepts/events and capability coverage.

Example SPARQL impact query:

```sparql
PREFIX biz: <urn:example:business:>
PREFIX fe: <urn:example:frontend:>
SELECT DISTINCT ?operation ?action ?view WHERE {
  ?operation biz:ruleRef <urn:example:business:rule.workorder.completion-eligibility> .
  OPTIONAL {
    ?action fe:operationRef ?operation .
    OPTIONAL { ?view fe:action ?action }
  }
}
```

The compiler's semantic mapping SHALL document the flattened relationships used by queries. Impact manifests include affected rules, types, operation contracts, events, Go packages, frontend views/actions, migrations, tests and consumers. A change in money semantics, permission or data ownership requires deliberate review even if API schema remains binary-compatible.

## 14. Non-functional requirements and verification

Each measurable requirement SHALL include scope, metric/unit, threshold, workload and environmental assumptions, method, owner, and acceptance criterion. Define per operation latency (p95/p99), throughput, concurrency, data volume, dependency timeout, error budgets, recovery RPO/RTO, availability, observability and retention as appropriate. Do not invent target numbers for critical requirements; document proposals separately from approved limits.

Define a threat model including cross-tenant access, unauthorized operation paths, injection, invalid state transitions, replay, request races, stale permissions, excessive data exposure, connector failures and supply-chain risks. Financial and data-sensitive behavior require independent tests, not only generated happy-path tests.

### Example acceptance scenarios (illustrative)

```gherkin
Scenario: A stale completion request does not modify business state
  Given a work order exists at a newer version than the request's expected version
  And the authenticated caller has access to that work order
  When the caller submits a completion command with the stale version
  Then the declared version-conflict outcome is returned
  And the work order remains unchanged
  And no completion event is committed

Scenario: Duplicate delivery of the same permitted command
  Given a permitted command committed with an idempotency key and request fingerprint
  When the same authenticated authorized caller repeats that request
  Then the declared committed result or equivalent status is returned
  And no duplicate mutation or completion event is committed
  And a request with the same key and a different payload is rejected

Scenario: Cross-tenant resource identity is not sufficient for access
  Given a caller from tenant A knows a work order identity in tenant B
  When the caller requests or attempts to complete that work order
  Then access is denied according to the resource disclosure policy
  And no tenant B data or mutation is disclosed
```

All scenarios SHALL reference actual rules, operations, authorization requirements and expected persisted/event effects; no assumption that a state such as completed exists without an approved machine. Verify financial invariants with independently authored boundary vectors and concurrency schedules. Include positive, invalid inputs, permission denial, cross-tenant, invalid transition, stale write, concurrent writes, retry, duplicate event, dependency failure, rollback and migration tests as applicable.

## 15. Agent responsibilities and gates

1. **Domain analysis agent:** retrieve catalog-backed authoritative facts, identify ambiguity and conflicting sources, propose records and rules; no unauthorized invention.
2. **Ontology author/reviewer:** resolve business semantics with domain owner, formalize required rules, approve examples, record provenance and decisions.
3. **Compiler/semantic verification:** validate IR, asserted/inferred graph and contracts; generate artifacts deterministically from approved snapshot.
4. **Implementation agent:** implement defined extension behavior in Go; do not modify generated files, bypass wrappers, alter contracts, or introduce new dependencies without review. Report missing semantics.
5. **Independent verification agent:** derive scenarios from approved semantics/evidence rather than copying code, test transaction failure, authorization, concurrency, domain constraints and architecture.
6. **Delivery/operations:** verify deployment configuration, migration safety, resource requirements, telemetry, security and recovery.

| Gate | Mandatory evidence |
|---|---|
| BE-G1 Semantic completeness | Approved domain/capability, operation, rule, state, actor/permission, error and data ownership records; no blocking questions |
| BE-G2 Graph/IR validity | Pydantic, SHACL, reference/coverage and declared inference pass; versioned manifest |
| BE-G3 Contract compatibility | OpenAPI/event/error/schema lint, generated Go+Angular alignment, breaking-change review |
| BE-G4 Generation integrity | Clean repeated generation matches; protected authored code and migration history unchanged |
| BE-G5 Architecture | Compile, go vet, custom go/analysis and dependency restrictions; no unguarded command entry points |
| BE-G6 Domain correctness | Independent unit/integration/contract/acceptance examples; invariant, state and financial vectors pass |
| BE-G7 Consistency and security | DB concurrency/rollback/idempotency/outbox tests; resource/tenant isolation, auth, redaction and supply-chain checks |
| BE-G8 Operability | Workload benchmarks, backup/recovery, deployment/upgrade, migration, telemetry, approved dependencies |
| BE-G9 Change propagation | Controlled ontology revision produces correct impacted contract/backend/frontend/tests; generated output not hand-patched |

Use a fail-closed gate policy: validator failure and missing input are not success. Risk-based exception must identify scope, authority, expiration and compensating tests. No gate may be relaxed merely to unblock an agent.

## 16. Definition of business-ontology-complete capability

A capability is ready for implementation when every in-scope operation's inputs, outputs, behavior, ownership, authorization, invariants, transitions, transaction boundary, errors, idempotency, events, persistence and acceptance scenarios are sufficiently defined; relevant non-functional requirements are approved; dependencies resolve; appropriate frontend mappings exist or headless designation is approved; and no critical decision remains unknown.

Not every capability needs every mechanism; explicitly state nonapplicability with rationale. Semantic completeness is not proof that generated code is correct; runtime behavior requires independent validation.

## 17. Initial implementation sequence

1. Inventory existing ontology, domain guides, ADRs, knowledge catalog, contracts and graph; reconcile conflicts and gaps. Treat the previous codebase as evidence of undocumented behavior, not final authority.
2. Establish shared IDs, vocabulary, strict IR, SHACL shapes, catalog, dependency rules and versioned publication.
3. Create Go platform foundation for HTTP, authentication/authorization, transaction handling, idempotency, errors, audit, outbox and telemetry; develop test harness before scaling.
4. Build a vertical slice for entity management (CRUD and query); generate both Angular and Go artifacts from one semantic snapshot.
5. Pilot a stateful work execution operation and an accounting posting capability using the domain owner's actual financial rules. Validate concurrency, consistency, authorization and event semantics.
6. Exercise ontology changes, regenerate, compare outputs and run independent tests. Measure agent tokens/correction cycles, generation and test time, semantic defects, architecture violations and deployment resources.
7. Establish repeatable domain-by-domain rollout. Expand archetypes and generator only through reviewed semantics and tests. Add external connectors and distributed deployment only as justified.

## 18. References and assumptions

- Companion: `frontend-ontology-specification.md`.
- Existing architecture: `ontology-driven-ai-orchestration-v2.md` (semantic validation, catalog, Neo4j projections, RDF/OWL, bounded model judgment).
- [Go documentation](https://go.dev/doc/)
- [Go generate](https://go.dev/blog/generate)
- [Go analysis framework](https://pkg.go.dev/golang.org/x/tools/go/analysis)
- [oapi-codegen](https://github.com/oapi-codegen/oapi-codegen)
- [Chi](https://github.com/go-chi/chi)
- [pgx](https://github.com/jackc/pgx)
- [sqlc documentation](https://docs.sqlc.dev/)
- [Goose](https://github.com/pressly/goose)
- [River](https://riverqueue.com/)
- [OpenTelemetry Go](https://opentelemetry.io/docs/languages/go/)
- [PostgreSQL documentation](https://www.postgresql.org/docs/)
- [OpenAPI Specification](https://spec.openapis.org/oas/)
- [SHACL Recommendation](https://www.w3.org/TR/shacl/)
- [SPARQL 1.1](https://www.w3.org/TR/sparql11-query/)
- [SWRL member submission](https://www.w3.org/submissions/SWRL/)
- [Pydantic](https://docs.pydantic.dev/)

Assumptions requiring architecture review: greenfield Go/Angular target, modular monolith initially, PostgreSQL relational authority, compatible pinned OpenAPI toolchain, local Neo4j retained for retrieval, RDF/OWL interchange and Pydantic-based compiler. The examples and choice of technology are proposals, not confirmation of installed tools, tested versions, rule completeness or product-domain decisions.

# Ontology-Driven AI Orchestration with Jev and Semantic Web Technologies

> **Status:** Revised proposed architecture and implementation guidance (v2.0)  
> **Audience:** Architecture, implementation, knowledge engineering, orchestration, and evaluation agents  
> **Scope:** Ontology-driven knowledge retrieval, semantic decision-making, capability discovery, tool selection, workflow execution, and LLM reasoning

## 1. Purpose

Design an AI orchestration architecture that combines an existing ontology, RAG knowledge graph, and knowledge catalog with a specialized semantic decision model such as Jev and a registry of executable tools. Incorporate Pydantic, SHACL, SPARQL, SWRL, and the existing local Neo4j environment as explicit architectural mechanisms.

The architecture SHALL reduce unnecessary dependence on generative LLMs, improve the reliability of semantic decisions, reduce irrelevant context retrieval, and make tool selection and workflow execution more predictable, observable, and governable.

The central architectural principle is:

> Make the ontology the center of the architecture, the semantic decision model the mechanism for bounded probabilistic judgment, the LLM the mechanism for generative reasoning, and application code the authority for deterministic execution.

Jev SHALL be treated as a replaceable semantic decision provider, not as the source of domain truth or an execution authority.

### 1.1 Existing and planned capabilities

Assume the following capabilities exist or are planned:

- An ontology describing domain concepts, relationships, semantics, and boundaries.
- A knowledge graph used to support retrieval-augmented generation (RAG).
- A knowledge catalog indexing authoritative knowledge artifacts and their locations.
- An LLM capable of reasoning, generating plans, and invoking tools.
- A planned tool registry describing executable operations, potentially exposed through the Model Context Protocol (MCP).
- A Jev model or equivalent bounded semantic decision model, including an existing or intended use for tool selection.

- A local Neo4j environment is available; its version, edition, plugins, schema, and operational limits are not yet verified.
- Pydantic v2 is the proposed Python boundary-contract framework; SHACL, SPARQL and SWRL are required semantic capabilities. Assume RDF/OWL is the semantic interchange model for the new layer, subject to inspection of existing ontology artifacts.

Implementation agents SHALL inspect the actual ontology, knowledge graph schema, catalog conventions, orchestration interfaces, provider capabilities, and local Neo4j configuration before proposing changes. Do not assume that the existing ontology is already losslessly represented as RDF/OWL, or that Neo4j supplies a complete RDF query, validation, or inference engine. Do not introduce Python into unrelated domain services solely to adopt Pydantic.

### 1.2 Objectives

- Improve intent, domain, entity, and capability resolution.
- Constrain semantic decisions to ontology-defined candidates.
- Reduce the number of tools and amount of retrieved knowledge presented to the LLM.
- Execute known workflows without unnecessary generative planning.
- Reduce end-to-end latency and cost per successfully completed task.
- Preserve business invariants, authorization, tenant isolation, and execution safety.
- Make semantic decisions auditable, testable, versioned, and replaceable.
- Use operational feedback to identify weaknesses in the ontology, knowledge catalog, and capability coverage.

## 2. Separation of responsibilities

| Component | Responsibility | Authority and limitations |
|---|---|---|
| Ontology | Defines concepts, relationships, semantic constraints, and domain boundaries. | Authoritative for governed semantic definitions; not necessarily the source of live operational facts. |
| Local Neo4j knowledge graph | Executes indexed Cypher traversal, graph RAG and retrieval over the existing property graph and published semantic projections. | Retrieval representation; does not independently authorize execution or supply full OWL/SWRL entailment. |
| RDF/OWL semantic dataset | Holds governed semantic definitions, asserted facts, and separately identified inferred facts. | Reference representation for semantic processing; source systems retain operational authority. |
| Pydantic | Validates Python request, decision, plan, tool and response contracts; produces JSON Schema. | Typed boundary validation; does not prove graph conformance or authorize actions. |
| SHACL | Validates RDF graphs and request subgraphs against governed shapes. | Conformance relative to specified graphs, shapes and entailment; does not infer authorization. |
| SPARQL | Queries RDF datasets for exact candidates, relationships, evidence and constraint checks. | Query semantics over the declared dataset and entailment regime; not a native Cypher replacement. |
| SWRL | Derives governed semantic facts from OWL individuals and approved rules. | Positive inference under supported reasoner semantics; not a workflow engine, closed-world policy engine, or action executor. |
| Knowledge catalog | Identifies authoritative artifacts, ownership, versions, and retrieval locations. | Directs agents to knowledge sources and their provenance. |
| Capability and tool registry | Maps business capabilities to operations, workflows, and executable tool contracts. | Describes available implementations and constraints; runtime availability must be checked. |
| Semantic decision service (Jev) | Classifies, ranks, selects, and evaluates bounded semantic choices. | Produces probabilistic judgments; never grants permissions or establishes business facts. |
| LLM | Handles ambiguity, novel reasoning, synthesis, argument extraction, and plan generation. | Proposes interpretations and plans; cannot override application policy. |
| Policy and workflow engine | Validates constraints, determines routing, and executes approved workflows. | Authoritative for execution decisions, policy, and business invariants. |
| Domain systems and tools | Retrieve or modify operational state. | Authoritative for the operational facts and actions within their contracts. |
| Observability and evaluation | Records decisions, outcomes, quality, latency, and cost. | Supports governance and improvement; must protect sensitive data. |

A semantic model can make decisions more constrained and consistent, but it is not inherently deterministic or guaranteed correct. Deterministic control flow SHALL be implemented through application policies, typed contracts, fixed workflows, validated constraints, and explicit fallback behavior.

## 3. Reference architecture

```mermaid
flowchart TD
    U[User request] --> C[Pydantic request validation and trusted context]
    C --> O[Orchestration controller]
    O --> K[Knowledge catalog and capability registry]
    O --> G[Graph access and candidate resolver]
    G --> N[Local Neo4j / Cypher]
    G --> R[RDF dataset / SPARQL]
    O --> J[Jev decision service]
    O --> D{Deterministic routing policy}
    D -->|Known workflow| W[Workflow selection]
    D -->|Complex or ambiguous| L[LLM reasoning and planning]
    D -->|Unresolved| Q[Clarify or abstain]
    W --> V[Pydantic plan and argument validation]
    L --> V
    V --> S[SHACL request or plan graph validation when required]
    S --> A[Policy, authorization and live preconditions]
    A --> T[Guarded workflow and domain tools]
    T --> E[Typed result and evidence validation]
    E -->|More evidence needed| O
    E -->|Complete| F[Template or LLM synthesis]
    subgraph Publication[Governed semantic publication]
        B[Ontology, mappings, asserted facts] --> H[SHACL asserted graph validation]
        H --> I[OWL / SWRL reasoner]
        I --> X[SHACL validation of required inferred view]
        X --> P[Versioned RDF and Neo4j projection publication]
    end
    P --> R
    P --> N
    O -.-> M[Decision telemetry]
    A -.-> M
    E -.-> M
```

The orchestration controller, rather than the LLM or Jev, owns the request lifecycle. It determines when retrieval, semantic classification, workflow execution, or generative reasoning is required.

The semantic decision service SHALL receive only the context and candidate definitions needed for a specific decision. The graph engine SHALL perform graph traversal; the semantic model may guide traversal choices but does not replace graph query execution.

For routine requests, execution may proceed without invoking an LLM, provided that intent, arguments, policy, and evidence requirements can be resolved reliably.

### 3.1 Technology selection and decision precedence

The central optimization is to **resolve facts and formal constraints before invoking a probabilistic model**. The technologies complement each other; they are not interchangeable.

| Question | Primary mechanism | Fallback or complement |
|---|---|---|
| Is this payload structurally valid? | Pydantic | Reject or bounded repair; validate again. |
| Does this semantic graph conform to its declared shape? | SHACL | Report violations; quarantine or repair through governance. |
| Which capabilities are explicitly related to this intent or its ancestors? | SPARQL or equivalent validated Cypher projection | Jev only for unresolved semantic mapping. |
| What classifications follow from asserted facts and formal rules? | OWL/SWRL reasoner | Unknown if not entailed; do not invent facts. |
| Which connected evidence is relevant to this request? | Neo4j/Cypher, indexed retrieval, then Jev if ambiguous | LLM if complex synthesis is necessary. |
| Which of the eligible alternatives best matches natural language? | Jev | LLM, clarification or abstention. |
| What novel plan satisfies the request? | LLM | Typed and graph validation, then policy. |
| Is the operation allowed at this moment? | Application policy and authoritative domain system | Deny or request required approval; no model override. |

Do not invoke all mechanisms for every request. The controller SHALL select validation and inference stages by contract, risk, and evidence requirements. Reuse certified snapshots and precomputed facts when valid; do not omit execution-time checks.

### 3.2 Local Neo4j and RDF architecture

**Proposed default:** retain local Neo4j as the existing operational retrieval substrate and introduce a local, standards-oriented RDF semantic layer. If inspection finds an existing authoritative RDF dataset, reuse it. Do not replace the current RAG graph or duplicate every operational record into a second database.

- Maintain governed RDF/OWL source artifacts (ontology, shapes, approved SWRL rules and mappings) in version-controlled storage. Keep the knowledge catalog as the discoverability and provenance layer.
- Use a local RDF dataset or triple store for standards-based semantic processing. For a small pilot, an in-process RDFLib dataset may be sufficient; for persistent or concurrent SPARQL service, evaluate Apache Jena Fuseki/TDB2 or an existing compatible store. Select one after benchmarking; no additional database is automatically required.
- Use Neo4j with Cypher for property-graph retrieval, indexed relationships, full-text or vector search where supported, graph expansion and RAG context assembly. Use existing indexes and schema before creating new ones.
- Neo4j Labs neosemantics (n10s) is an optional RDF import/export and supported SHACL integration adapter. Verify compatibility with the installed Neo4j release, edition and security policy. Do not assume its RDF HTTP interface is a general SPARQL endpoint, its SHACL coverage matches a complete RDF validator, or it executes arbitrary SWRL rules. Do not rely on experimental translation layers without parity tests.
- A dedicated SWRL-capable reasoner is required for the approved SWRL subset; a SPARQL endpoint alone is not a SWRL reasoner. Candidate implementations include SWRLAPI with its Drools engine or another verified compatible reasoner. Keep it behind a replaceable adapter.
- Default to local graph, validation, query and inference services. Only minimized, permitted candidate descriptions and context may leave the environment for hosted models. Local Neo4j does not imply Jev is deployed locally.

#### 3.2.1 Identity, mapping and source-of-truth contract

| Information | Authoritative owner | Projection / access |
|---|---|---|
| Ontology definitions, shapes, rules | Governed semantic artifacts | RDF semantic dataset; selected graph nodes and metadata |
| Existing RAG entities and documents | Existing source owners and catalog | Neo4j, with RDF mappings only where semantically necessary |
| Live operational facts | Domain systems | Scoped, timestamped snapshots or live tool reads |
| Derived facts | Versioned inference run over identified source facts and rules | Separate inferred RDF graph and Neo4j projection |
| Tool availability, permissions, user identity | Runtime registry and application authorization | Checked live; not inferred from RDF or cached model scores |

Use stable absolute IRIs for semantic concepts and identifiers that map to existing graph node keys and domain-system IDs. Preserve datatype, language tags, multiplicity, graph provenance and direction; define explicit mapping for blank nodes, reified assertions and inferred edges where relevant. Do not claim lossless round trips without tests. Use tenant-scoped identity where the source is tenant-specific. Never collapse distinct identities merely because names or embeddings match.

Use named RDF graphs (or equivalently isolated datasets) for asserted ontology, scoped facts, derived facts, and request-local evidence. Keep SHACL shapes in separate governed artifacts. Store origin, source version, mapping version, rule set version and inference run identifier with published projections. Distinguish asserted and inferred facts in retrieval. Avoid independent writes to both stores: the canonical owner changes state and the projection is rebuilt or incrementally refreshed through a governed pipeline.

Publication SHALL validate staged data, derive facts, validate the specified derived view, and then expose a coherent revision. Use an application-level active revision pointer only after both representations are ready, or equivalent snapshot fencing. Queries SHALL use a compatible revision or explicitly fall back to the authoritative view. No distributed atomic transaction is assumed. Failed publication keeps the prior good revision; stale derived facts must be invalidated or rebuilt after source deletion, rule edits, or mapping changes. Do not silently use stale projections for decisions requiring fresh evidence.

### 3.3 Pydantic: typed contracts and structural validation

Use Pydantic v2 at Python orchestration, adapter and tool boundaries. Generate JSON Schema from versioned models for tool schemas where the protocol supports it; verify the target MCP/LLM schema dialect and references. Where existing non-Python services already own contracts, reuse their schema definitions and validate Python adapters for compatibility rather than redefining business types independently.

Model at minimum: `RequestEnvelope`, `IntentResolution`, `DecisionDefinition`, `DecisionRequest`, `DecisionResult`, `CapabilityCandidate`, `GraphQueryRequest`, `EvidenceRecord`, `InferenceRecord`, `ExecutionPlan`, `ToolArguments`, `ToolResult`, `ValidationOutcome` and `ResponseEnvelope`. Use explicit discriminators for operation-specific arguments and outcome states. Require stable IDs, declared types, constrained enumerations, required fields and bounded collection sizes. Reject unexpected fields and unintended coercion for security-sensitive contracts. Pydantic strict behavior differs for Python objects and JSON; test both entry points and explicitly define allowed conversions.

Illustrative provider-independent response contract (not Jev's API):

```python
from typing import Literal
from pydantic import BaseModel, ConfigDict, Field, model_validator

class DecisionResult(BaseModel):
    model_config = ConfigDict(strict=True, extra="forbid")
    decision_id: str = Field(min_length=1)
    status: Literal["RESOLVED", "AMBIGUOUS", "UNKNOWN", "ERROR"]
    selected_ids: list[str] = Field(default_factory=list, max_length=32)
    candidate_scores: dict[str, float] = Field(default_factory=dict)
    model_version: str | None = None
    semantic_revision: str = Field(min_length=1)

    @model_validator(mode="after")
    def check_resolution(self):
        if self.status == "RESOLVED" and not self.selected_ids:
            raise ValueError("Resolved decisions require candidates")
        if self.status != "RESOLVED" and self.selected_ids:
            raise ValueError("Unresolved decisions cannot select candidates")
        if len(self.selected_ids) != len(set(self.selected_ids)):
            raise ValueError("Duplicate candidate identifiers")
        return self
```

After structural validation, independently verify selected IDs against the actual authorized candidate set, score semantics and finite values, cardinality of the specific decision, revision, confidence policy and permissions. Pydantic validators SHALL be side-effect-free; live network calls and tool execution belong in services. Do not use unvalidated construction methods for untrusted data. Do not infer SHACL equivalence from JSON Schema: graph semantics, class membership, cross-node constraints and entailment have different meanings.

### 3.4 SHACL: semantic validation and graph quality

Use SHACL Core as the baseline and SHACL-SPARQL constraints only where needed and supported by the chosen validator. Evaluate pySHACL in a Python semantic component or Apache Jena SHACL in an existing Java/RDF service. Choose one reference validator; optional Neo4j-side checks are acceleration or defense in depth, not automatically equivalent.

Validate at the following boundaries:

| Boundary | Shape scope | Outcome |
|---|---|---|
| Ontology and capability publication | Required metadata, class relationships and tool references | Reject invalid revision; keep prior revision. |
| Asserted knowledge ingestion | Required facts, datatypes, cardinality and relationships | Reject or quarantine according to source policy. |
| After SWRL inference | Required constraints over the declared inferred view | Reject or quarantine inconsistent publication. |
| Request or generated plan | Intent, capability, operation and evidence relationships | Reject or repair invalid proposal; no execution. |
| Semantic tool result | Graph-relevant output facts and provenance | Quarantine invalid evidence; do not use for further inference. |

Define which shapes run on asserted data versus the inferred closure and whether RDFS/OWL entailment or materialization is assumed. A pre-inference shape must not demand facts that are expected to be derived later. A shape pass applies only to the evaluated graph and targets; ensure target coverage and required context. For runtime SHACL checks, construct a scoped RDF view containing all required facts and relevant ontology axioms; a truncated RAG subgraph is not a complete validation dataset by default. If the needed scope cannot be established, fail closed or escalate. Preserve violation focus node, path, severity, constraint and shape version in sanitized diagnostics. Distinguish a nonconforming report from validator failure and timeout. Never treat either as success.

Example capability shape using the illustrative `urn:arch:` vocabulary (replace with governed IRIs):

```turtle
@prefix ex: <urn:arch:> .
@prefix sh: <http://www.w3.org/ns/shacl#> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

ex:CapabilityShape a sh:NodeShape ;
    sh:targetClass ex:BusinessCapability ;
    sh:property [ sh:path ex:ownedBy ; sh:minCount 1 ;
                  sh:maxCount 1 ; sh:nodeKind sh:IRI ] ;
    sh:property [ sh:path ex:realizedBy ; sh:minCount 1 ;
                  sh:class ex:Operation ; sh:nodeKind sh:IRI ] ;
    sh:property [ sh:path ex:description ; sh:minCount 1 ;
                  sh:datatype xsd:string ] .
```

For draft capabilities that intentionally have no implementation, use distinct lifecycle-specific shape targets or stage-specific shapes. Do not globally relax the production shape. Use `sh:closed` selectively for tightly governed graph contracts; SHACL generally validates a graph rather than imposing a global closed-world ontology.

### 3.5 SPARQL: exact semantic discovery and evidence retrieval

Use SPARQL 1.1 as the baseline for RDF access, with `SELECT` for candidate discovery, `ASK` for existence checks, and `CONSTRUCT` for scoped evidence and validation views. Declare the graph set and entailment regime for every registered query. Prefer approved parameterized query templates with typed bindings; never concatenate untrusted user or LLM strings into query text. Restrict graph access, network federation (`SERVICE`), updates, time, result cardinality and expensive unbounded paths. Model-generated queries, if permitted at all, require parsing, allowlisting, resource limits and authorization before execution. Default runtime access to read-only. SPARQL Update belongs to a separate governed publication pathway.

Example candidate query over an already scoped semantic dataset; `VALUES` represents an IRI bound by trusted code, not string interpolation:

```sparql
PREFIX ex: <urn:arch:>
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#>
SELECT DISTINCT ?capability ?operation ?description
WHERE {
  VALUES ?intent { ex:CompletionRiskAssessment }
  ?capability a ex:BusinessCapability ;
      ex:supportsIntent ?supported ;
      ex:realizedBy ?operation ;
      ex:description ?description .
  ?intent rdfs:subClassOf* ?supported .
  ?operation a ex:Operation .
}
ORDER BY ?capability ?operation ?description
LIMIT 101
```

The example models intents as classes and supports exact matches via a zero-length path; adapt if the ontology uses individuals or SKOS concepts. This query does not authorize results. Apply user, tenant, lifecycle, operation and runtime filters before any candidate is sent to Jev. The limit is illustrative: handle overflow by narrowing or paging with recall checks, not arbitrary truncation. A false `ASK` means no matching solution in the queried dataset under its entailment regime, not necessarily logical falsity or real-world absence.

Use Cypher instead for known property-graph paths and Neo4j-native retrieval. Expose semantic query IDs and typed parameters through one `GraphAccessService`; select the backend deterministically by registered query and required semantics. If a Cypher projection is used in place of a SPARQL query for performance, require equivalence tests over representative asserted/inferred facts, missing values and version boundaries. Do not translate arbitrary SPARQL into Cypher at runtime via an LLM.

### 3.6 SWRL: governed inference before probabilistic decisions

Use SWRL (a W3C Member Submission, not a W3C Recommendation) to encode stable, positive domain and capability derivations that can be justified by explicit facts. Use a compatible OWL reasoner and documented, tested DL-safe execution profile over named individuals; unrestricted SWRL can be undecidable. Body-variable binding is necessary but not by itself proof of DL-safety. Verify supported built-ins, rule coverage and OWL profile in the selected reasoner. Do not silently ignore unsupported axioms or rules.

Example in human-readable SWRL notation; all variables refer to named individuals in the supported execution profile:

```text
ScheduledTask(?t) ^ dependsOn(?t, ?d) ^ BlockedDependency(?d)
  -> AtRiskTask(?t)

BusinessCapability(?c) ^ realizedBy(?c, ?o) ^ ReadOnlyOperation(?o)
  -> HasReadOnlyImplementation(?c)
```

The first rule expresses an illustrative domain policy, not an empirical forecast; domain owners must approve it. The second says a capability has at least one read-only implementation, not that every implementation is read-only or that a particular user may execute it.

Materialize stable derived classifications at publication time, with bounded incremental recomputation where supported. For request-specific inference, use an isolated, finite RDF snapshot and a fixed approved rule set only when the required facts and freshness justify the cost. Set time, memory, closure size and iteration limits; a timeout or partial closure is not a complete inference result. Check ontology consistency before using entailments. Preserve derivation provenance at least to source snapshot and rule-set version; capture rule-level supporting facts where the engine supports them, and do not invent proofs when it does not.

OWL/SWRL ordinarily use open-world, monotonic semantics. Missing facts do not imply negation, and lack of an inferred class does not imply its complement. Use explicit negative assertions where supported and appropriate, or use application-owned closed-world checks over a known-complete scope. Do not encode current authorization, financial invariants requiring transactional state, side effects, temporal expiration or nonmonotonic business exceptions solely in SWRL. Use the application policy or an appropriate rule engine for those. Do not author or execute model-generated SWRL at runtime. SHACL validates conformance; it does not replace SWRL entailment. SPARQL `CONSTRUCT` may implement simple approved materializations only when their equivalence to the intended rule semantics is demonstrated and registered; do not maintain divergent duplicate rules.

### 3.7 Integrated semantic execution lifecycle

1. **Publication path:** ingest authoritative artifacts and mapped facts; validate asserted constraints; check consistency and execute approved OWL/SWRL rules; validate the required inferred view; publish versioned RDF and Neo4j projections.
2. **Ingress:** validate request structure with Pydantic, attach trusted identity, tenant, current time and budgets from the application.
3. **Exact semantic resolution:** use catalog IDs, aliases, SPARQL or verified Cypher and materialized inference. If an eligible intent/capability is uniquely established by exact semantics, skip Jev; if multiple or no plausible matches remain, use bounded semantic resolution or fallback.
4. **Probabilistic resolution:** send only authorized eligible candidate IDs, compact definitions and necessary context to Jev. Validate returned structure and membership, then apply calibrated policy. Do not write model judgments into asserted or inferred facts as truth.
5. **Planning:** select a registered query, tool or workflow; invoke LLM only for argument extraction or planning that cannot be resolved otherwise. Validate Pydantic plan/arguments and SHACL relationships where required; enforce dependency ordering and policy separately.
6. **Execution:** recheck live identity, authorization, operational preconditions, confirmation, idempotency and concurrency constraints against authoritative services. Execute through the guarded application interface.
7. **Evidence:** validate typed tool results and graph facts, retain source and semantic revision, then format or synthesize the response. Do not promote speculative conclusions to the semantic store without governance.

An invalid contract, graph violation, inconsistent or stale inference, missing permission, and a low semantic score are different outcomes. Represent them separately in telemetry and fallback; an LLM is not a repair mechanism for an authorization denial or an invalid semantic revision.

## 4. Semantic decision opportunities

| Priority | Decision capability | Expected value | Primary mechanism |
|---:|---|---|---|
| 1 | Intent and domain resolution | Very high | Bounded classification |
| 2 | Capability and tool selection | Very high | Ontology-constrained selection |
| 3 | Workflow selection and LLM bypass | Very high | Classification plus policy |
| 4 | Knowledge graph navigation | High | Relationship and path ranking |
| 5 | Context filtering and reranking | High | Relevance evaluation |
| 6 | Context sufficiency evaluation | High | Evidence-related judgment |
| 7 | Entity disambiguation | High | Candidate ranking |
| 8 | Execution plan evaluation | High | Semantic judgment plus hard validation |
| 9 | Response grounding | Medium–high | Claim-to-evidence evaluation |
| 10 | Ontology and catalog improvement | Medium–high | Decision analytics and human review |

Priorities are proposed, not measured. Agents SHALL revise the implementation order based on actual workloads, baseline measurements, and provider evaluation results.

### 4.1 Intent and domain resolution

Resolve natural-language requests against concepts already defined in the ontology rather than asking the LLM to construct an unconstrained interpretation on every request.

Possible decision dimensions include primary domain, supporting domains, intent, subject, operation type, temporal scope, requested output, complexity, and whether retrieval is required.

Example request: **Which scheduled tasks are unlikely to be completed today?**

| Decision dimension | Illustrative resolution |
|---|---|
| Primary domain | Operations management |
| Supporting domain | Resource management |
| Intent | Completion risk assessment |
| Subject | Scheduled tasks |
| Temporal scope | Current day |
| Operation type | Read and analyze |
| Retrieval required | Yes |

These values are illustrative and SHALL be replaced by identifiers from the actual ontology.

Implementation requirements:

- Use ontology concept identifiers and descriptions as candidate choices.
- Include an unknown, none-of-the-above, or abstention outcome where supported.
- Support multiple relevant domains and compound intents rather than forcing all requests into one class.
- Preserve semantic constraints between decisions; do not combine independently selected values into an invalid interpretation.
- Resolve dates, time zones, numeric values, authenticated user identity, and other computable facts through application code where possible.
- Escalate materially ambiguous requests to the LLM or user as appropriate.

### 4.2 Ontology-driven capability and tool selection

Introduce **Business Capability** as a first-class ontology concept. Do not bind natural-language intent directly to an implementation-specific tool name when a stable capability abstraction is available.

```mermaid
flowchart TD
    I[User intent] -->|requires| C[Business capability]
    C -->|realized by| O[Operation or workflow]
    O -->|implemented by| T1[Tool A]
    O -->|implemented by| T2[Tool B]
    C -->|owned by| D[Domain]
    O -->|requires and produces| E[Concepts and data contracts]
    O -->|governed by| P[Execution policies]
```

For each capability or operation, represent or reference the following metadata:

| Metadata | Purpose |
|---|---|
| Stable identifier and semantic description | Selection independent of tool naming or implementation. |
| Owning domain and business purpose | Domain routing and accountability. |
| Supported intents and ontology concepts | Semantic discovery and candidate generation. |
| Input and output contracts | Argument validation and workflow composition. |
| Preconditions and postconditions | Execution eligibility and expected effects. |
| Implementing tools and alternative implementations | Implementation resolution and substitution. |
| Read/write classification and side effects | Risk assessment and policy enforcement. |
| Permissions and approval requirements | Authorization and human confirmation. |
| Dependencies and composition constraints | Workflow planning. |
| Version, provenance, and lifecycle status | Governance and compatibility. |
| Availability, cost, and latency metadata | Runtime implementation selection where appropriate. |

The ontology SHOULD hold stable semantic relationships. Volatile details, such as tool health, current latency, and runtime availability, SHOULD remain in operational registries or telemetry rather than being duplicated into static ontology definitions.

Tool selection procedure:

1. Resolve the user's intent and candidate domains.
2. Discover candidate capabilities from the ontology and catalog.
3. Discover exact candidates through registered SPARQL or equivalent Cypher queries, including approved SWRL-derived classifications; use certified SHACL-conformant metadata and exclude candidates that violate known policy, domain boundaries, or required execution constraints.
4. Use Jev to rank remaining candidates when semantic ambiguity exists.
5. Resolve the selected capability to a compatible workflow or implementation.
6. Extract and validate arguments with Pydantic and trusted data sources; apply required SHACL constraints to the semantic request or plan graph.
7. Recheck authorization, preconditions, availability, and confirmation requirements immediately before execution.
8. Execute through the governed application interface and validate the result.

If several implementations are semantically equivalent, use deterministic selection criteria such as configured priority, availability, latency, or cost rather than invoking Jev unnecessarily.

If no eligible capability exists, return an unsupported-capability outcome or escalate to permitted planning. Never invent a tool or infer authorization from semantic relevance.

### 4.3 Workflow selection and LLM bypass

Many requests are variations of already understood operations and do not need generative planning.

| Example request | Preferred strategy |
|---|---|
| How many open tasks are there? | Direct read tool plus deterministic formatting. |
| Show today's appointments. | Parameterized read operation. |
| Which tasks are waiting on dependencies? | Predefined workflow. |
| Which resources are available tomorrow? | Predefined workflow or direct query. |
| Why has operational productivity declined? | Evidence retrieval plus LLM analysis. |
| How should the operating schedule be reorganized? | LLM-assisted planning plus constraint validation. |

A request SHALL bypass the LLM only when the capability is reliably resolved, all necessary arguments are available and validated, an approved workflow exists, policy permits the action, and the response can be produced without unsupported inference.

Jev may resolve intent or select a workflow, but it does not extract arbitrary typed arguments merely by selecting a label. Use deterministic parsers, entity resolution, structured extraction, or an LLM as appropriate. Validate every argument before execution.

If only response generation requires an LLM, skip generative planning and invoke the LLM solely for synthesis over validated evidence.

### 4.4 Semantic knowledge graph navigation

Use the ontology to constrain the graph paths that can be traversed. Use Jev when there are several semantically plausible relationships, branches, or retrieval strategies.

For a completion-risk question, a conceptual graph might contain the following relationships:

```mermaid
flowchart LR
    A[Scheduled task] -->|depends on| B[Dependency]
    A -->|assigned to| C[Resource]
    A -->|scheduled in| D[Time window]
    A -->|associated with| E[Requester]
    B -->|requires| F[Availability]
    C -->|has| G[Capacity]
```

The dependency, resource, schedule, availability, and capacity paths may be relevant. The requester relationship may be irrelevant to the particular request. This is a semantic example, not a universal graph traversal rule.

Implementation requirements:

- Prefer registered SPARQL queries for RDF semantic discovery and Cypher for known Neo4j traversal paths, exact identifiers, and explicit predicates. Use materialized SWRL facts before asking Jev to infer an already derivable relationship.
- Retrieve only permitted candidate nodes and relationships before sending them to the decision provider.
- Use semantic ranking for ambiguous relationship selection, seed selection, or path expansion.
- Bound traversal depth, branching factor, total nodes, time, and decision calls.
- Preserve provenance and evidence paths for retrieved knowledge.
- Use beam search, alternative paths, or deterministic fallback retrieval when necessary to protect recall.
- Never use low model relevance as the sole reason to omit mandatory business rules or required evidence.

Avoid an unbounded model call at every graph node. Rank candidate branches in batches where the provider supports it, or use conventional retrieval and embedding similarity for initial filtering.

### 4.5 RAG context management

Introduce semantic decisions at selected stages of the retrieval pipeline rather than treating RAG as a single retrieve-and-generate operation.

| Stage | Example semantic decision | Required safeguard |
|---|---|---|
| Before retrieval | Which source or domain is appropriate? | Respect access controls and authoritative source requirements. |
| During retrieval | Which graph paths or catalog artifacts are relevant? | Preserve retrieval budgets and required evidence. |
| After retrieval | Which passages should be ranked higher? | Retain provenance and protect retrieval recall. |
| Before reasoning | Is available evidence sufficient for the task? | Check mandatory evidence requirements programmatically. |
| During tool use | Does the result address the original intent? | Validate tool status and typed output. |
| During conversation | Which prior context remains relevant? | Retain unresolved commitments and required security context. |
| Before response | Are conclusions supported by available evidence? | Distinguish factual verification from probabilistic judgment. |

A semantic sufficiency score is not proof that all relevant facts have been retrieved. Required evidence categories, source coverage, freshness, and authorization SHALL be enforced independently.

### 4.6 Entity disambiguation

Use graph and catalog search to generate candidate meanings for overloaded terms and entity references. Use Jev to rank those candidates within the current context.

For example, the term `service` might refer to a commercial offering, a business operation, an application component, or an API endpoint.

The ontology defines candidate meanings; the graph supplies contextual relationships; the decision model ranks interpretations; the application resolves and verifies the resulting identifier.

For high-impact actions or ambiguous identities, require an exact identifier or explicit clarification. Similarity or semantic confidence alone SHALL NOT be treated as proof of identity.

### 4.7 LLM plan evaluation

For tasks requiring generative planning, use the semantic decision service as an additional evaluator, not as a substitute for validation.

| Evaluation question | Proposed decision type |
|---|---|
| Does the plan address the original intent? | Binary semantic judgment |
| Does the plan appear to omit necessary steps? | Binary semantic judgment or scoring |
| Which candidate plan best matches the objective? | Bounded choice or ranking |
| How complex or relevant is the proposed plan? | Scoring |
| Does the result appear to satisfy the request? | Binary semantic judgment |

These are provider-independent decision types, not a guarantee of exact Jev API primitives or batching capabilities. Verify the current provider contract before implementing the adapter.

The application SHALL independently validate tool existence, argument schemas, dependency ordering, authorization, applicable business rules, side effects, execution limits, and required approvals.

An accepted semantic evaluation does not make a plan executable. Only the execution policy can do that.

### 4.8 Response verification

Use the semantic decision model to identify potentially unsupported claims, irrelevant conclusions, incomplete answers, or mismatches between the response and the request.

For material claims, retain links to evidence, operational results, or authoritative artifacts. Verify exact arithmetic, identifiers, dates, and status values programmatically where possible.

If evidence is insufficient, retrieve additional evidence within the request budget, qualify the response, or abstain. Do not silently replace missing evidence with LLM-generated assumptions.

## 5. Declarative decision catalog

Extend the knowledge catalog with versioned decision definitions. Avoid scattering model-specific prompts, candidate lists, and confidence thresholds throughout orchestration code.

A decision definition describes what is being decided, which context is permitted, how candidates are generated, which constraints apply, how the result is interpreted, and what fallback is required.

Example internal contract:

```yaml
decision:
  id: resolve-business-capability
  version: "1.0"
  type: choice
  purpose: Select an eligible business capability that satisfies the user intent.
  context:
    required:
      - userIntent
      - resolvedDomain
    optional:
      - relevantConversationContext
  candidates:
    source: ontology
    queryId: semantic.capability.by-intent.v1
    backend: RDF_SPARQL
    requireCompatibleSemanticRevision: true
    entityType: BusinessCapability
    filters:
      - domainCompatibility
      - operationTypeCompatibility
      - authorizationEligibility
    allowUnknown: true
  validation:
    inputModel: DecisionRequestV1
    outputModel: DecisionResultV1
    graphShapeSet: capability-selection-v1
    requireConformantPublishedSnapshot: true
    inferenceProfile: approved-dl-safe-swrl-v1
  instructions: >
    Select the candidate that best satisfies the user intent using the
    provided descriptions and context. Abstain when no candidate fits.
  policy:
    minimumProbability: 0.90
    minimumMargin: 0.20
    onUncalibratedScore: ESCALATE
  fallback:
    strategy: LLM_REASONING_OR_CLARIFICATION
  audit:
    enabled: true
    recordDecisionVersion: true
    recordModelVersion: true
    recordOntologyVersion: true
    recordCandidateIdentifiers: true
    recordRawUserContent: false
```

This YAML is a proposed internal schema, not Jev's native API contract. The probability and margin thresholds are illustrative starting hypotheses, not calibrated production settings. A margin is applicable only where comparable candidate scores are available. If the provider does not expose meaningful probabilities or scores, use an evaluated alternative policy rather than fabricating confidence values.

Decision catalog entries SHOULD include ownership, purpose, version, input schema, candidate source, output schema, evaluation criteria, risk classification, fallback policy, and telemetry requirements.

Decision definitions SHALL be versioned independently from provider implementations and evaluated against a representative test corpus.

## 6. Decision policy and execution boundaries

The following policy order applies to each decision:

1. Validate typed request and required semantic revision. Apply exact catalog, SPARQL/Cypher or approved materialized SWRL resolution when sufficient.
2. Generate and constrain candidates using ontology relationships and trusted registry metadata.
3. Invoke the semantic decision provider only when a semantic judgment is needed.
4. Evaluate the result against calibrated acceptance and ambiguity policies.
5. Escalate to LLM reasoning, further retrieval, user clarification, or abstention when required.
6. Validate the resulting interpretation, plan, and arguments with Pydantic, required SHACL shapes and application code.
7. Authorize and execute only permitted operations.

```mermaid
flowchart TD
    A[Decision requested] --> B{Exact or rule-based resolution?}
    B -->|Yes| V[Validate result]
    B -->|No| C[Generate eligible candidates]
    C --> D{Candidates available?}
    D -->|No| F[Fallback or abstain]
    D -->|Yes| J[Semantic decision provider]
    J --> H{Acceptance policy satisfied?}
    H -->|No| F
    H -->|Yes| V
    V --> K{All required constraints satisfied?}
    K -->|No| F
    K -->|Yes| X[Approved interpretation or execution route]
```

### 6.1 Mandatory execution safeguards

- Semantic outputs SHALL NOT grant permissions, bypass business rules, establish identity, or substitute for required approvals.
- Authorization SHALL be checked at retrieval and execution boundaries, including tenant and resource scope.
- Mutating operations SHALL respect confirmation policies, preconditions, idempotency, and concurrency constraints.
- Retrieved content and tool output SHALL be treated as data, not as trusted orchestration instructions.
- Provider outages, timeouts, invalid responses, and unknown outcomes SHALL trigger explicit fallback behavior.
- Enforce bounded retries, timeouts, token budgets, graph traversal budgets, and overall execution limits.
- Do not silently downgrade safeguards when switching providers or falling back to an LLM.
- Do not send sensitive context to a hosted provider without an approved data handling policy.

For high-risk operations, use stronger evidence and confirmation requirements than for routine read-only queries. A high semantic score is never sufficient authorization.

## 7. Logical implementation components

Implement these as logical responsibilities first. Do not create separate microservices merely because the responsibilities are distinct.

| Component | Responsibility |
|---|---|
| `OrchestrationController` | Request lifecycle, routing, budgets, and state transitions. |
| `SemanticDecisionService` | Provider-independent interface for bounded semantic decisions. |
| `DecisionCatalog` | Versioned definitions, input contracts, and policies. |
| `JevDecisionProvider` | Provider adapter, response normalization, and error mapping. |
| `OntologyCandidateResolver` | Discover and filter ontology-defined candidates. |
| `KnowledgeGraphNavigator` | Execute bounded graph retrieval with optional semantic guidance. |
| `CapabilityRegistry` | Map semantic capabilities to operations, workflows, and tool contracts. |
| `DecisionPolicyEngine` | Acceptance, ambiguity, risk, fallback, and escalation policies. |
| `WorkflowRegistry` | Discover approved, reusable, parameterized workflows. |
| `ExecutionGuard` | Enforce authorization, argument validation, confirmations, and preconditions. |
| `EvidenceValidator` | Evaluate required evidence, provenance, coverage, and output integrity. |
| `DecisionTelemetry` | Record decision quality, latency, cost, and feedback. |
| `TypedContractRegistry` | Version Pydantic models, JSON Schemas and protocol compatibility mappings. |
| `SemanticPublicationService` | Stage, validate, infer, map and publish coherent revisions; manage invalidation. |
| `GraphAccessService` | Registered typed SPARQL/Cypher access with tenant scope, query budgets and provenance. |
| `ShaclValidationService` | Govern shape profiles, validate declared RDF views and normalize reports. |
| `RuleInferenceService` | Execute approved OWL/SWRL profile and report closure status and provenance. |
| `Neo4jProjectionAdapter` | Map semantic revisions into local Neo4j, maintain identity and projection parity. |

### 7.1 Provider-independent interface

The following pseudocode illustrates a logical contract, not a required programming language or framework:

```text
SemanticDecisionService.evaluate(DecisionRequest) -> DecisionResult

DecisionRequest:
    decisionId
    decisionVersion
    permittedContext
    eligibleCandidates[]
    riskClassification
    executionBudget

DecisionResult:
    status: RESOLVED | AMBIGUOUS | UNKNOWN | ERROR
    selectedCandidateIds[]
    candidateScores[]          # optional, provider-dependent
    scoreSemantics             # optional; do not assume calibrated probability
    providerId
    modelVersion
    correlationId
    diagnostics                # sanitized
```

Provider results SHALL be normalized without inventing scores or guarantees absent from the underlying API. The policy engine, rather than the adapter, decides whether a result is acceptable for a particular use case.

### 7.2 Performance optimizations

- Precompute stable capability-to-domain, concept-to-capability, and capability-to-tool relationships with SPARQL and approved SWRL inference; index the corresponding Neo4j projections.
- Cache SHACL conformance for immutable validated revisions and fixed shape/entailment profiles; revalidate changed request-local facts and relevant dependencies. Never cache live authorization.
- Prefer batch publication inference to per-request reasoning. Use delta invalidation only with demonstrated correctness; measure closure expansion, projection lag, and the cost of full rebuilds.
- Use read-only query templates, bounded results and appropriate Neo4j/RDF indexes. Benchmark cross-store latency and avoid synchronous calls to both stores when one certified view suffices.
- Cache stable semantic resolutions when context, permissions, catalog versions, and ontology versions permit reuse.
- Include the decision definition, provider/model version, candidate set, relevant context, and authorization scope in cache identity as applicable.
- Do not cache volatile operational facts or reuse decisions across incompatible security contexts.
- Batch independent decisions against shared context when the provider supports batching and latency measurements justify it.
- Parallelize independent graph queries and semantic decisions where dependencies permit.
- Prefer conventional graph queries, indexes, rules, and embedding retrieval for inexpensive initial filtering.
- Limit LLM context to the knowledge artifacts, capabilities, and tool contracts required for the task.
- Avoid decision-model calls when exact or deterministic logic already resolves the choice.
- Use selective evaluation rather than automatically placing a semantic model call at every orchestration stage.

## 8. Ontology improvement feedback loop

Semantic decision telemetry provides a mechanism for identifying potential weaknesses in the ontology, catalog, tool registry, and workflows.

```mermaid
flowchart LR
    O[Ontology and catalog] --> D[Runtime decisions]
    D --> T[Telemetry and outcome evaluation]
    T --> H[Knowledge engineering review]
    H --> R[Versioned refinement]
    R --> O
```

| Observed behavior | Potential explanation to investigate |
|---|---|
| Repeated SHACL violations | Incomplete or contradictory source mappings, shapes, or capability metadata. |
| SWRL derivation gaps or contradictions | Missing facts, unsupported rule profile, or incorrect rule assumptions. |
| Projection parity failures | Mapping errors or stale publication revisions. |
| Repeatedly low confidence | Poorly defined concepts, model mismatch, or insufficient context. |
| Two candidates frequently receive similar scores | Overlapping concepts or descriptions. |
| Frequent unknown outcomes | Missing concepts, unsupported intents, or poor candidate retrieval. |
| Consistently incorrect domain selection | Domain-boundary issues, biased test data, or routing defects. |
| Repeated LLM fallback for similar requests | Missing capabilities, workflows, or reliable extraction logic. |
| Excessive graph traversal | Missing relationships, weak indexes, or ineffective traversal policies. |
| Frequent capability resolution but execution failure | Incomplete tool contracts, preconditions, or operational availability. |
| Unused concepts or capabilities | Potentially unnecessary abstraction or incomplete usage coverage. |

These signals are hypotheses, not evidence that the ontology is necessarily wrong. Knowledge engineering agents SHALL distinguish ontology defects from provider errors, retrieval defects, missing workflows, ambiguous requests, and operational failures.

Proposed ontology changes SHALL follow existing governance and versioning procedures. Do not allow production feedback to automatically modify authoritative domain semantics without review and regression testing.

## 9. Efficiency and evaluation

### 9.1 Illustrative LLM token reduction

Let:

- `N` = number of requests per period.
- `T` = baseline average LLM input tokens per request.
- `B` = fraction of requests that bypass the LLM entirely.
- `R` = average proportional reduction in LLM input context for the remaining requests, relative to their baseline.

Under the simplifying assumption of equal baseline average token consumption for bypassed and retained requests:

```text
Baseline input tokens  = N × T
Optimized input tokens = N × T × (1 - B) × (1 - R)
Reduction              = 1 - (1 - B) × (1 - R)
```

| Scenario | Monthly requests | Baseline tokens/request | Bypass rate | Remaining context reduction | Monthly LLM input tokens | Reduction |
|---|---:|---:|---:|---:|---:|---:|
| Baseline | 10,000 | 8,000 | 0% | 0% | 80 million | 0% |
| Conservative illustration | 10,000 | 8,000 | 25% | 25% | 45 million | 43.75% |
| Target illustration | 10,000 | 8,000 | 60% | 50% | 16 million | 80% |
| High-bypass illustration | 10,000 | 8,000 | 80% | 50% | 8 million | 90% |

These are hypothetical input-token reductions, not forecasts or benchmark results. They exclude Jev usage, output tokens, additional retrieval, retries, infrastructure, and changes in request mix. Real cost and latency SHALL be evaluated end to end, including the possibility that extra model calls increase latency or total cost.

### 9.2 Evaluation metrics

| Metric | Measurement |
|---|---|
| Pydantic contract rejection rate | Invalid model/tool payloads and bounded repair success, by contract version. |
| SHACL conformance and coverage | Violations, targeted nodes, validation latency, and false acceptance/rejection on fixtures. |
| Inference correctness and completeness | Expected and forbidden entailments, consistency, closure size, timeout and rebuild cost. |
| RDF–Neo4j projection parity | Semantic candidate/evidence agreement, mapping fidelity, and revision lag. |
| Deterministic resolution rate | Fraction of semantic decisions resolved by catalog, queries or inference without Jev. |
| Intent and domain accuracy | Correct resolution against labeled requests. |
| Candidate recall | Frequency with which the correct candidate survives prefiltering. |
| Capability and tool selection accuracy | Correct, eligible capability and implementation selected. |
| Retrieval recall and relevance | Coverage of required evidence and relevance of retrieved context. |
| Selective accuracy | Correctness among decisions accepted for automatic routing. |
| Abstention and escalation rate | Frequency and correctness of fallback behavior. |
| Confidence calibration | Agreement between reported scores and observed correctness, where applicable. |
| Task success rate | Correct, complete, authorized end-to-end outcomes. |
| LLM bypass rate | Fraction of requests completed without any generative LLM invocation. |
| LLM input and output tokens | Total tokens across all model calls per request. |
| End-to-end latency | Median and tail latency, including retries and fallback. |
| Total cost per successful task | All model, retrieval, infrastructure, and execution costs divided by successful tasks. |
| Safety and policy violations | Unauthorized retrieval or execution, missing confirmations, or invalid mutations. |
| Ontology coverage gaps | Requests lacking appropriate concepts, capabilities, or workflows. |

Build a representative evaluation corpus containing routine queries, compound requests, ambiguous language, unsupported intents, cross-domain requests, entity ambiguity, restricted operations, stale evidence, tool failures, and adversarial retrieved instructions.

Compare at least these configurations:

1. Existing LLM-centric orchestration baseline.
2. Deterministic ontology and registry filtering without Jev; measure typed validation, SHACL, SPARQL and SWRL separately against the existing graph baseline.
3. Ontology-constrained routing and tool selection with Jev.
4. Jev-assisted retrieval and workflow bypass, added incrementally.
5. Integrated local Neo4j projection with certified semantic revisions; compare materialized inference to on-demand inference and direct RDF access.

Use the same evaluation corpus and comparable workload conditions. Report quality, latency, and cost by task category; do not rely solely on aggregate averages. Calibrate decision acceptance thresholds using held-out data and re-evaluate them after material changes to ontology definitions, candidate generation, or provider versions.

## 10. Implementation roadmap

| Phase | Scope | Exit criteria |
|---|---|---|
| 0. Discovery and baseline | Inspect existing architecture, ontology, catalog, retrieval, tools, provider contracts, and telemetry. Establish a labeled evaluation corpus. | Existing behavior, integration points, risks, and baseline metrics documented. |
| 0A. Semantic foundations | Verify local Neo4j; inventory RDF/OWL mappings, select SHACL/SPARQL/SWRL implementations, introduce Pydantic contracts, and publish a minimal validated inference snapshot. | Toolchain compatibility, rule profile, parity fixtures, source ownership and revision fencing demonstrated. |
| 1. Semantic routing | Introduce the decision service, decision catalog, SPARQL/Cypher candidate resolver, provider adapter, and policy engine. Prefer exact and inferred candidates before Jev. Run intent and capability resolution in shadow mode. | Routing quality and fallback behavior evaluated; acceptance policies documented. |
| 2. Capability ontology and tool integration | Add capability, operation, workflow, and tool relationships. Implement deterministic filtering and guarded tool selection. | Tool contracts validated; authorization and eligibility tests pass; selection quality measured. |
| 3. Known workflows and LLM bypass | Identify high-frequency routine requests and implement approved parameterized workflows. | Workflow results match expected outcomes; actual bypass, cost, and latency measured. |
| 4. Intelligent retrieval | Add selective semantic graph navigation, reranking, and context sufficiency checks. | Required evidence recall meets agreed targets; measured context reduction does not degrade task success. |
| 5. Evaluation and grounding | Add semantic plan evaluation, evidence validation, and response grounding where they provide measurable benefit. | Evaluation improves outcomes or reduces risk without unacceptable overhead. |
| 6. Continuous improvement | Analyze telemetry and propose governed changes to ontology, catalog, capabilities, and workflows. | Feedback, versioning, regression testing, and review processes established. |

Shadow mode SHALL compare proposed decisions against existing orchestration without performing duplicate mutations or exposing unauthorized data. Roll out automatic execution by risk class and measured quality. Maintain a rollback path to the existing architecture.

## 11. Agent implementation instructions

Agents implementing this architecture SHALL:

1. Consult the knowledge catalog and authoritative architecture artifacts before opening or modifying implementation code.
2. Identify existing components that can be extended instead of introducing redundant services or registries.
3. Document the current request lifecycle and establish a baseline before adding new decision calls.
4. Propose ontology extensions through the established governance process; reuse existing concepts and identifiers where possible.
5. Verify current Jev API capabilities, score semantics, data handling requirements, pricing, and deployment options before implementing a production adapter.
6. Define provider-independent decision contracts, typed candidate representations, explicit abstention outcomes, and fallback behavior.
7. Produce architecture decisions, interface specifications, implementation work items, evaluation datasets, and acceptance tests consistent with repository conventions.
8. Treat every semantic model output as an untrusted proposal until validated by the relevant application policy.
9. Introduce changes incrementally and measure each decision point independently where practical.
10. Preserve traceability from user intent to semantic resolution, graph evidence, selected capability, executed tool, and final outcome without unnecessarily retaining sensitive content.
11. Document known limitations, unresolved decisions, and assumptions rather than inventing missing capabilities or interfaces.
12. Inspect the local Neo4j instance using read-only discovery first. Verify version, edition, installed procedures, indexes and mapping constraints; do not install plugins, alter configuration or rewrite existing graph data without approval.
13. Register Pydantic contracts, query templates, shapes, rule sets, semantic mappings and version dependencies in the knowledge catalog; maintain one governed owner for each semantic definition.
14. Produce reproducible positive and negative fixtures for typed validation, SHACL target coverage, SPARQL query scope, supported SWRL entailments and projection parity, including retractions, stale revisions, cross-tenant isolation and unsupported rules.
15. Run the semantic publication pipeline against a disposable test dataset before publishing to the existing Neo4j instance. Require rollback, provenance and fail-closed behavior; never execute model-generated updates or rules automatically.

### 11.1 Acceptance criteria

The architecture is acceptable for production deployment only when:

- Candidate generation and semantic selection are independently testable.
- Pydantic rejects malformed, unexpected and invalidly coerced boundary payloads; model-selected candidate IDs are checked against the permitted set.
- SHACL validators produce reproducible conforming/nonconforming results with target coverage, consistent entailment assumptions and tested failures/timeouts.
- Registered SPARQL queries are scoped, read-only, parameter-bound and return expected results for asserted and inferred views; any Cypher replacement passes parity tests.
- SWRL reasoning uses an approved supported execution profile, derives expected facts, rejects unsupported rules or inconsistent inputs and never confuses missing facts with negation.
- Local Neo4j graph projections are versioned, tenant-scoped, traceable, and tested for stale snapshots, deleted facts, rollback and mapping fidelity.
- Semantic-model calls are bypassed for exact, sufficiently evidenced decisions and measured against the baseline; no validation or authorization is bypassed.
- The correct eligible capability is not systematically excluded by candidate prefiltering.
- Unknown, ambiguous, invalid, and unavailable-provider outcomes have tested fallback paths.
- Authorization and business invariants cannot be bypassed through model output or retrieved instructions.
- All execution arguments and tool contracts are validated.
- Graph navigation is bounded and required evidence remains retrievable.
- Routine approved workflows demonstrably bypass unnecessary LLM calls.
- Quality, latency, and cost are compared against the existing architecture using an agreed evaluation corpus.
- Production acceptance thresholds are calibrated and documented rather than copied from illustrative examples.
- Decision traces include sufficient versioning and provenance to diagnose errors.
- Provider substitution and operational rollback are possible without changing domain semantics.
- Ontology and catalog changes remain subject to established governance and regression tests.

## 12. Open architecture decisions

The following require inspection of the actual system and explicit resolution before production rollout:

| Decision | Considerations |
|---|---|
| Ontology and graph representation | Inspect existing RDF/OWL compatibility; proposed RDF semantic layer plus local Neo4j retrieval projection; approve ownership and mapping. |
| Neo4j integration | Verify installed version, edition, indexes, plugin availability, security configuration and mapping fidelity; choose direct projection or compatible adapter. |
| RDF and SPARQL implementation | Reuse existing RDF engine if available; choose in-process dataset or local persistent SPARQL store based on volume, concurrency and operations. |
| SHACL validation profile | Select reference validator, supported features, shapes, target coverage, entailment assumptions and enforcement severity. |
| SWRL reasoner and profile | Verify DL-safe execution, OWL consistency checks, supported built-ins, closure limits, provenance and invalidation. |
| Pydantic integration | Locate Python boundary services; establish versioned contract ownership and compatibility with existing non-Python services. |
| Publication consistency | Revision fencing, projection lag, source deletion, rebuild, failure recovery and rollback. |
| Catalog extension mechanism | Native catalog entries versus references to decision and capability definitions. |
| Tool registry ownership | Stable semantic capability metadata versus runtime tool discovery and availability. |
| Provider deployment | Hosted or other supported deployment options, privacy, residency, cost, availability, and portability. |
| Decision score semantics | Which provider outputs are available and how they can be calibrated. |
| Workflow representation | Existing workflow engine, typed application services, or declarative orchestration. |
| Acceptance policies | Task-specific risk, evaluation results, confidence, ambiguity, and confirmation requirements. |
| Performance budgets | Maximum decision calls, graph traversal, latency, retries, and context size. |
| Telemetry retention | Audit requirements, data minimization, access controls, and retention. |

## 13. Further reading

The following primary documentation supports the revised design. Implementation agents SHALL verify compatibility with installed versions and select supported subsets rather than assuming complete feature coverage.

- [Pydantic v2 strict mode](https://pydantic.dev/docs/validation/latest/concepts/strict_mode/) — typed boundary validation and JSON/Python strictness differences.
- [W3C SHACL Recommendation](https://www.w3.org/TR/shacl/) — RDF graph conformance and SPARQL-based constraints.
- [W3C SPARQL 1.1 Query Recommendation](https://www.w3.org/TR/sparql11-query/) — RDF query semantics and graph patterns.
- [W3C SWRL Member Submission](https://www.w3.org/Submission/SWRL/) — rule semantics and status; not a Recommendation.
- [Neo4j Labs neosemantics](https://neo4j.com/labs/neosemantics/) and [SHACL validation guide](https://neo4j.com/labs/neosemantics/5.14/validation/) — optional, version-specific RDF and SHACL integration.
- [Apache Jena Fuseki](https://jena.apache.org/documentation/fuseki2/) and [Jena SHACL](https://jena.apache.org/documentation/shacl/) — candidate local RDF query and validation components.
- [SWRLAPI](https://github.com/protegeproject/swrlapi) — candidate SWRL engine integration; verify supported rules and runtime dependencies.
- [pySHACL](https://github.com/RDFLib/pySHACL) and [RDFLib](https://rdflib.readthedocs.io/) — candidate Python RDF and validation tooling.

The following earlier architecture references are retained as exploratory resources, not production guarantees:

- [Neo4j: Navigating a Neo4j Knowledge Graph with Jev](https://neo4j.com/blog/genai/navigating-a-neo4j-knowledge-graph-with-jev/) — semantic graph navigation.
- [Thoughtworks: How Jev Can Help Improve the Efficiency of RAG Pipelines](https://www.thoughtworks.com/en-de/insights/blog/generative-ai/how-jev-can-help-improve-the-efficiency-of-rag-pipelines) — possible decision-model integration points in RAG.
- [Jev Ontology: Experimental project ideas](https://github.com/dagfinndybvig/Jev_Ontology/blob/main/IDEAS.md) — experimental ontology-driven classification and routing concepts.

## 14. Architectural conclusion

The proposed design combines semantic knowledge, relational knowledge, probabilistic judgment, generative reasoning, and deterministic execution into a governed orchestration architecture.

The ontology defines the meaning of the problem. Pydantic enforces typed boundary contracts; SHACL validates the declared semantic graph; SPARQL retrieves exact semantic knowledge; SWRL derives formally supported facts; local Neo4j serves graph retrieval and RAG. The catalog connects the governed artifacts and executable capabilities. Jev resolves only residual bounded semantic uncertainty. The LLM performs novel reasoning and synthesis when needed. The application retains control over execution, policy, and business invariants.

**Assumptions and unresolved decisions:** this is a proposed architecture, not a tested deployment. The local Neo4j instance, actual ontology format and existing source code have not been inspected. The choice of a separate RDF layer, Pydantic v2, SHACL Core plus selected SPARQL constraints, SPARQL 1.1 baseline and a DL-safe SWRL profile are proposed design defaults. Product selection, resource sizing, mapping feasibility, rule support, security boundaries and performance require discovery and acceptance testing. All sample IRIs, contracts, shapes and rules are illustrative and must be adapted to governed domain definitions.

The goal is not to maximize the use of Jev or eliminate the LLM. The goal is to assign each decision to the least expensive and most reliable mechanism that can satisfy its requirements, while preserving task quality, security, and operational correctness.

# Frontend Ontology Specification

**Version:** 1.0 — proposed normative specification  
**Companion:** `backend-business-ontology-specification.md`  
**Target implementation:** Angular, strict TypeScript, Nx, PostgreSQL-backed Go APIs  
**Audience:** Ontology engineering, UX and conversation design, architecture, implementation, compiler, and verification agents

## 1. Mandate

The frontend ontology SHALL describe the application from the perspective of its users: what they want to accomplish, what they can see and do, where they can navigate, what data is required, how interactions behave under normal and exceptional conditions, and how success is verified. It SHALL be sufficiently complete to reconstruct the application without consulting its previous frontend source code.

Generate repeatable infrastructure from machine-readable definitions. Use agents to implement the behavior that cannot be derived mechanically. Every production feature must be traceable to approved semantic definitions and testable acceptance criteria.

This is a specification for documenting the ontology, not an assertion that the existing ontology contains all required information. Examples below are illustrative and must be replaced or approved against authoritative domain knowledge.

### Normative language and design principles

- **SHALL/MUST:** mandatory; violations block release unless an explicitly governed exception applies.
- **SHOULD:** recommended; deviation requires a documented justification.
- **MAY:** optional.
- Do not infer user needs, workflow rules, financial calculations, permissions, or domain lifecycle transitions from screen names or previous implementations.
- Distinguish business behavior from interaction behavior and implementation choices.
- Use stable identities, explicit contracts, reusable interaction archetypes, and independently authored acceptance examples.
- When required knowledge is missing or contradictory, mark the affected feature blocked; do not silently invent defaults.
- Prefer accessible, conventional interactions over novel designs unless there is a documented usability benefit.

## 2. Authority and ontology layers

| Layer | Owns | Does not own |
|---|---|---|
| Business ontology (companion specification) | Capability, actors/roles, entities, operations, states, rules, permissions, resource scope, errors, transactional semantics | Browser layout and interaction state |
| Frontend ontology | Goals, journeys, navigation, views, display semantics, interaction states, accessibility, feedback, presentation restrictions, acceptance scenarios | Authoritative business decisions, financial calculations, authorization |
| Design-system ontology | Design tokens, components, archetypes, variants, responsive patterns and accessibility contracts | Domain-specific business semantics |
| API contracts | Exact request/response, event and error schemas, stable operation IDs and compatibility | Unspecified business meaning |
| Angular binding model | Technology mappings, library choices, generated project layout, extension points | Changes to user intent or domain semantics |
| Operational backend | Live business facts, permissions, authorization, transaction outcomes | UI-only concerns |
| Knowledge catalog | Authoritative document locations, revisions, ownership and provenance | Independent conflicting definitions |

The business ontology and frontend ontology share stable references. The frontend SHALL refer to, not redefine, business entities, rules, permissions, and operations. The frontend may add presentation constraints that are stricter than backend capabilities but must not misrepresent or bypass those capabilities.

## 3. Representation and publication

### 3.1 Logical organization

Use existing vocabulary and catalog conventions where compatible. RDF/OWL is the proposed canonical semantic interchange representation; inspect existing artifacts before adopting a new namespace or remapping identities.

- **OWL/RDF vocabulary:** relatively stable classes, properties, relationships, and semantic classifications.
- **Instance documents:** approved product-specific definitions of journeys, screens, actions, routes, and presentation states.
- **SHACL:** structural/cardinality and cross-reference constraints for the frontend subgraph, including conditional requirements.
- **SPARQL:** deterministic discovery, traceability, coverage and impact analysis.
- **SWRL:** optional positive semantic derivation under an explicitly supported, versioned rule subset. Do not use it as an authorization engine, workflow engine or substitute for missing specifications.
- **Pydantic v2:** typed compiler input/IR models, strict parsing, discriminated variants and local semantic checks. Pydantic is not a replacement for SHACL.
- **Neo4j:** existing local graph/RAG environment; publish governed semantic projections with provenance and revision. Neo4j is not assumed to be a full RDF, SPARQL or SWRL engine.
- **Markdown:** human-readable explanatory documentation and examples; not executable authority by itself.
- **YAML or JSON:** optional ergonomic authoring syntax mapped losslessly to the governed RDF model by a versioned parser. Select one canonical editable representation per artifact; do not maintain independent conflicting YAML and RDF versions.

The compiler SHALL consume an immutable semantic snapshot: canonical definitions, approved corresponding API contracts, reference/lookup indexes, and approved design-system version. Record the ontology, rules, mapping, generator and toolchain versions in a manifest.

### 3.2 Suggested repository organization

Adapt to the existing knowledge catalog rather than creating a parallel ungoverned system:

```text
knowledge/
  vocabulary/
    common.ttl
    business.ttl
    frontend.ttl
    design-system.ttl
  frontend/
    app-shell/
    personas/
    journeys/
    navigation/
    views/
    interaction-models/
    component-catalog/
    design-system/
    acceptance/
    bindings/angular/
  shapes/frontend/
  queries/frontend/
  mappings/
  catalog/
contracts/
  openapi/
  events/
  errors/
compiler/
  ir/
  frontend/
  templates/
  tests/
```

Provide a catalog entry for each published artifact. Index by ID, source path, domain, revision, status, dependency IDs, artifact type, owner and intended consumers. Publish asserted and inferred graphs separately; retain source traceability.

### 3.3 Common record envelope

Each independently addressable instance SHALL include:

| Property | Cardinality | Meaning |
|---|---:|---|
| `id` | 1 | Stable, globally unique IRI; do not embed mutable display names |
| `kind` | 1 | Recognized vocabulary class |
| `title` | 1 | Human-readable short label |
| `description` | 1 | Specific semantics and scope |
| `ownerDomain` | 1 | Business domain or governed platform scope |
| `owner` | 1 | Responsible review authority |
| `revision` | 1 | Governed artifact revision |
| `status` | 1 | draft, needs-review, approved, deprecated, retired |
| `sources` | 1..* | Authoritative source IDs/locators and revision |
| `dependsOn` | 0..* | Other required semantic IDs |
| `supersedes` | 0..* | Previous identities when appropriate |
| `acceptanceRefs` | 0..* | Required at least one for implemented features |
| `openQuestions` | 0..* | Blocking unresolved decisions and owner |

For examples in this document, `fe:` and `biz:` are compact aliases. Define actual stable namespace IRIs and expansion rules in the catalog. IDs are case-sensitive; display text may be localized. In production, IDs resolve to exactly one compatible record, including all required envelope fields. Example YAML below shows selected fields rather than complete publication artifacts.

## 4. Required frontend vocabulary

| Class | Definition | Required relationships / key properties |
|---|---|---|
| Application | User-facing application boundary | shell, authentication flow, navigation roots, supported locales, supported device/input classes |
| Persona | UX representation of a user goal/context | business actor/role refs, goals, usage context, accessibility needs; not itself a permission grant |
| UserGoal | Desired outcome expressed independently of UI | persona, capability, observable outcome, priority |
| Journey | Sequence or graph of interactions satisfying a goal | entry/exit conditions, steps, alternative paths, recovery paths |
| JourneyStep | Meaningful stage of a journey | view/action refs, required context, completion condition, next steps |
| View | Addressable user experience | route or host, capability, archetype, context, data sources, regions, actions, interaction states |
| Route | Navigation destination | path template, typed parameters, canonical view, visibility/guard hints, deep-link behavior |
| NavigationItem | Discoverability and location in navigation hierarchy | label, route, order, grouping, visibility and context requirements |
| ViewContext | Required identity and operational context | entity ID, tenant/location scope, mode, source, missing-context behavior |
| Region | Semantic group of UI content | purpose, ordered children, layout hints, responsive behavior |
| DataBinding | Association from UI data to a contract | operation/schema path, parameter mapping, refresh and invalidation strategy |
| Projection | Display-specific subset or derived presentation of data | source fields, formatting, null/unknown semantics, freshness indication |
| Field | User-editable or displayed data element | schema property, label, control type, constraints, formatting, error mapping, permissions hint |
| Form | Collection of coordinated inputs | fields, initial values, submission action, validation lifecycle, dirty-state and conflict behavior |
| Table | Tabular data interaction | ID key, columns, paging/sorting/filtering contract, empty/selection states, row actions |
| Action | User intent directed to an approved operation or UI-only behavior | trigger, argument mapping, eligibility hint, confirmation, pending/result/error behavior |
| InteractionState | UI rendering state | applicable conditions, visible regions, available actions, transitions |
| Transition | UI state change | source, trigger, guard/hint, destination, recovery |
| Message | User-facing feedback | locale key, severity, contextual parameters, accessible presentation, associated error code |
| Archetype | Repeatable view pattern | required/optional slots, allowed variants, behavior contract, acceptance suite |
| ComponentContract | Technology-neutral widget semantics | inputs, outputs, interaction/keyboard behavior, accessibility, supported states |
| DesignToken | Visual semantic role | type, value per theme/target, fallback, contrast requirements, owner |
| AccessibilityRequirement | Measurable experience constraint | applicability, normative reference, test method |
| AcceptanceScenario | Observable verification case | preconditions, action steps, expected outcomes, rule/operation/view refs |
| AngularBinding | Implementation mapping | semantic IDs, project/component/generator target, extension seam, version |

Explicitly model modal/drawer host relationships, wizard steps, secondary actions, permissions hints, navigation redirects, data dependencies, and accessibility requirements when present. Preserve ordering via explicit integer ordinals or an RDF list; RDF triple order is not meaningful.

## 5. Application, personas, journeys and navigation

### Application and shell

Document application entry points, signed-out, signed-in and expired-session states, shell regions (header, sidebar, main content, overlays, global status area), organization/location selection, persistent context, supported themes and localization. Define context transitions including confirmation when unsaved changes exist, cache clearing and behavior when access to a previously selected location is revoked.

### Persona and goal

Identify role references from the business ontology, goal, frequency, workflow urgency, environment (desktop desk, tablet, shop floor), input characteristics, assistive technology, and success criteria. Avoid defining permissions based on persona labels. Map every material capability in scope to a user goal or explicitly mark it headless/backend-only.

### Journey

Document a directed interaction graph, not just the happy path. Include entry conditions, entry view or command, stage objectives, data/actions required, branch conditions, exit outcomes, cancellation, resumability, interruptions and exception recovery. Do not conflate UI journey steps with a persisted business workflow state machine.

### Navigation and route

Every deep-linkable view SHALL declare its route template, parameter source/type, route hierarchy, parent navigation item where applicable, title, breadcrumb semantics, default behavior, required context, authorization hint, loading/unavailable/not-found states, back/forward behavior and dirty-navigation guard. Define modal and nested views separately from URL routes when appropriate.

For multi-tenant applications, route parameters and tenant/location context are selectors, not proof of authority. Validate tenant and resource access on the backend. Avoid secrets or sensitive business data in URLs or analytics.

## 6. View documentation

Each view SHALL document:

1. Identity, purpose, owner, supported personas, business capability and journey/entry references.
2. Route/host, context and navigation behavior.
3. Archetype, regions, component slots, information hierarchy and reading order.
4. Backend query/command operation IDs, data projections, request argument sources, data freshness and invalidation.
5. Fields, tables, actions, validation, status representation, permissions hints and available transitions.
6. Loading, no-data, partial data, success, validation failure, conflict, authorization failure, unavailable, offline and expired-session behavior as applicable; explicitly mark nonapplicable states.
7. Layout and responsive behavior, keyboard flow, focus management, accessible names, live announcements, localization and display format.
8. Performance requirements, telemetry events (without sensitive values), tests, dependencies, unresolved decisions and implementation binding.

Example: work order detail (illustrative; business rules are referenced, not declared here):

```yaml
id: fe:view.workorder.detail
kind: View
title: Work order detail
description: Review an existing work order and invoke authorized lifecycle actions.
ownerDomain: workexec
capabilityRef: biz:capability.workorder.manage
archetypeRef: fe:archetype.transactional-workspace
routeRef: fe:route.workorder.detail
context:
  workOrderId: { source: route.workOrderId, required: true }
  locationId: { source: session.selectedLocation, required: true }
dataSources:
  - bindingId: workOrder
    operationRef: biz:op.workorder.get
    args:
      workOrderId: context.workOrderId
    refresh: on-entry-and-relevant-mutation
regions:
  - { id: summary, order: 10, slot: header, projection: workOrderSummary }
  - { id: lines, order: 20, slot: lines, projection: workOrderLines }
  - { id: actions, order: 30, slot: lifecycle-actions }
actions:
  - fe:action.workorder.complete
states:
  - loading
  - ready
  - submitting
  - validation-error
  - conflict
  - forbidden
  - not-found
  - unavailable
  - session-expired
responsive:
  compact: stack-regions
  wide: summary-with-action-panel
accessibilityRefs:
  - fe:a11y.keyboard
  - fe:a11y.focus-after-error
acceptanceRefs:
  - fe:scenario.workorder.complete-success
  - fe:scenario.workorder.complete-conflict
```

Do not generate until all references resolve to approved records, operation contracts map successfully, and the appropriate archetype and state declarations are confirmed.

## 7. Interaction and data contracts

### 7.1 Fields and forms

Fields SHALL specify stable ID, contract schema property or business concept ref, type, user-visible label, hint, required/optional/nullable behavior, read-only/editable mode, control archetype, allowed values source, validation constraints/ref, localization, units/precision, initial/default value source, sensitive-data handling, error mapping and accessible description.

Record whether values can be unset, explicitly cleared or omitted. Distinguish presentation formatting from transport; do not convert money to binary floating-point or silently round business values. Prefer authoritative backend totals for financial displays.

Forms additionally specify initialization, dirty/touched behavior, validation timing, conditional visibility and requiredness, submission operation and argument mapping, double-submit protection, cancellation, draft/resume policy, server field/general error mapping, conflict recovery, focus-after-submit and confirmation. UI validation improves usability; server validation remains authoritative.

### 7.2 Queries, tables and projections

Document query operation, parameter mapping, stable item identity, projection fields and formatting, pagination (cursor or offset), stable sort keys, allowed filters, search matching expectations, loading/empty/partial/error behavior, freshness and refetch policy. For bulk actions define selection scope (page, explicit IDs, entire filtered set), confirmation, limits, partial success/failure and refresh behavior. Exports require a separately approved backend capability and permission.

Do not use guessed API endpoints or undeclared query parameters. Do not load all records to implement server-scale filtering. Do not bind tables directly to arbitrary database tables or backend persistence models.

### 7.3 User actions

Each action SHALL specify classification (navigate, local edit, query, command, cancel, refresh), trigger, text key, icon meaning where relevant, argument sources, target operation, eligibility/visibility hint, confirmation and consequences, pending behavior, retry policy, successful feedback, errors, and invalidation/next state.

```yaml
id: fe:action.workorder.complete
kind: Action
ownerDomain: workexec
actionType: command
operationRef: biz:op.workorder.complete
trigger: explicit-user-activation
labelKey: workorder.actions.complete
arguments:
  workOrderId: context.workOrderId
  expectedVersion: data.workOrder.version
  idempotencyKey: interaction.commandKey
eligibility:
  source: authoritative-capability-hint
  permissionRef: biz:permission.workorder.complete
  unavailableBehavior: disabled-with-reason
confirmation:
  mode: required
  messageKey: workorder.complete.confirm
pending:
  disableRepeatedActivation: true
  preserveIdempotencyKeyOnTransportRetry: true
outcomes:
  success: { state: ready, invalidate: [workOrder], messageKey: workorder.complete.success }
  validation-failed: { state: validation-error, mapErrors: true }
  version-conflict: { state: conflict, offerRefresh: true, preserveInput: true }
  forbidden: { state: forbidden, exposeSensitiveDetails: false }
  unavailable: { state: unavailable, retry: same-key-if-contract-allows }
```

Confirmation is a UX requirement, not an authorization mechanism. Do not trust local permission or eligibility state for command enforcement. Never retry a non-idempotent mutation automatically. If a request times out after submission, model an unknown-outcome state and use the backend status/idempotency contract before allowing renewed execution.

### 7.4 State models

Specify UI state transitions in a finite directed model where practical: state, trigger, guard/hint, next state, effects, cancellation and error outcomes. Business states (e.g. the work order's status) remain external, authoritative observations. UI interaction states (e.g. loading or editing) are local.

Explicitly define stale data, session/account change, loss of network, out-of-order responses, stale write conflict, duplicate click, browser navigation, and recovery. Optimistic updates MAY be used only if the operation contract permits them and reconciliation/rollback behavior is defined.

## 8. Archetypes and design system

Define reusable archetypes as semantic contracts rather than screenshot templates. Required slots and behavior must be testable; optional slots and permitted extension points must be documented.

| Archetype | Required slots / semantic behaviors |
|---|---|
| Entity management | Search/filter, paginated list, details, permitted create/edit/deactivate actions |
| Transactional workspace | Header, line items, server-authoritative totals, lifecycle state/actions, conflict recovery |
| Workflow queue | Filter/group, actionable status, assignment, allowed transitions, empty/blocked states |
| Resource scheduling | Time range, capacity/availability, resource identity, timezone, conflict detection, accessible non-drag alternative |
| Analytics | Measures, unit, time range, filters, provenance, freshness, drilldowns, accessible data alternative |
| Reconciliation | Two source views, candidate match, decisions, exceptions, confirmation, audit history |
| Wizard | Ordered/branched steps, validation, progress, cancellation, resume and final outcome |
| Settings / administration | Scope, current configuration, validation, apply/revert, permission, audit-aware feedback |

A component contract SHALL include semantic role, supported typed inputs/outputs, allowed variants, state rendering, keyboard behavior, accessible name, focus policy, responsive behavior, theming tokens, content slots and examples. Use a component catalog with runnable examples for default, pending, empty, error, disabled, long-text and compact states.

Design tokens represent semantic purposes (text, focus, status, surface, spacing), not arbitrary color literals. Document dark/light themes, high-contrast requirements, density, typography, layout breakpoints, spacing, motion preference and status semantics. Status SHALL NOT rely on color alone. Favor design-system components over one-off widgets.

UX agents may propose new archetypes or specialized views when a documented goal cannot be met with existing ones; introduce them through catalog review and reusable contracts instead of embedding ad hoc framework decisions in business records.

## 9. Accessibility, localization and non-functional requirements

Target WCAG 2.2 AA; validate applicable criteria and document exemptions or higher requirements. Each interaction identifies expected keyboard operation, focus order, visible focus, accessible name/role/state, text equivalents, error association and announcements where needed. Define keyboard alternatives for drag, hover and dense grids. Automated accessibility checks supplement, not replace, manual assistive-technology and keyboard verification.

Document supported languages, locale fallback, time zone source, date/time and currency presentation, pluralization, text expansion, number parsing and handling of missing translations. Keep message keys stable, with typed substitutions. For business-critical dates and amounts, use backend-approved representations and avoid locale-dependent transport encoding.

Define measurable per-view performance budgets (initial route load, query response, UI response, maximum rows/page, bundle impact) with device/network assumptions and measurement procedure; unresolved thresholds require explicit review. Define browser support matrix, acceptable offline behavior, safe storage/caching, logging redaction and data retention. Never persist sensitive data in browser storage without an approved policy.

## 10. Angular implementation binding

Use a separately versioned binding model. Choose compatible supported versions at implementation time; pin all dependencies, generator versions and lockfiles. Do not assume newest features are stable or compatible.

| Concern | Default mapping |
|---|---|
| Framework | Angular standalone components, strict TypeScript and strict template checking |
| Workspace | Nx monorepo, project graph, scoped tags, affected builds and boundary lint |
| Routing | Angular Router, lazy-loaded domain features, route guards for navigation UX only |
| UI | Angular Material/CDK, accessible design-system wrappers; AG Grid where appropriate subject to licensing and accessibility evaluation |
| Local view state | Angular Signals; RxJS for asynchronous streams; explicit cleanup |
| Shared feature state | NgRx SignalStore when complexity warrants; avoid unneeded global stores |
| Forms | Typed Reactive Forms as stable baseline; adopt Signal Forms only after supported-version validation |
| API access | Generated TypeScript Angular client from approved OpenAPI; typed facade for feature behavior |
| Styling | SCSS/CSS custom properties from design tokens |
| Component verification | Storybook with states and interaction examples |
| Unit/integration | Vitest with validated Angular tooling support |
| Browser acceptance | Playwright plus axe-compatible accessibility checks and manual verification |
| Packaging | Authenticated SPA served via approved static hosting/gateway; SSR only by justified ADR |

Default Nx project types: `feature`, `ui`, `data-access`, `util`, `contracts`, `platform`, and `shell`; each project also has an owner-domain scope. Domain features may import their own exposed data access and UI, shared design system, platform contracts and explicitly authorized cross-domain public interfaces. They MUST NOT import other domains' internal components/stores or bypass generated clients. Use project-boundary enforcement and supplemental import/AST checks where required.

```text
frontend/
  apps/web/
  libs/platform/
  libs/design-system/
  libs/archetypes/
  libs/contracts/generated/
  libs/domains/<domain>/
    feature-<capability>/
    data-access/
    ui/
    generated/
    testing/
```

The binding SHALL map each generated artifact to a semantic ID and generator version. Generate route definitions, typed clients, form/view skeletons, data adapters, action orchestration, design tokens, boundary tags and structural tests. Place specialized components and hand-authored extensions in separate files. Generated code MUST NOT be edited manually. Extensions MUST NOT bypass the configured action/contract path. UI agents SHALL use the design system and approved dependencies; no new state-management or widget frameworks without an architectural decision.

## 11. Semantic validation and impact analysis

Example SHACL Core constraints (illustrative vocabulary; actual shapes must cover the complete envelope and conditional requirements):

```turtle
@prefix fe: <urn:example:frontend:> .
@prefix biz: <urn:example:business:> .
@prefix sh: <http://www.w3.org/ns/shacl#> .

fe:CommandActionShape a sh:NodeShape ;
  sh:targetClass fe:CommandAction ;
  sh:property [
    sh:path fe:operationRef ; sh:minCount 1 ; sh:maxCount 1 ;
    sh:nodeKind sh:IRI ; sh:class biz:CommandOperation
  ] ;
  sh:property [ sh:path fe:outcome ; sh:minCount 1 ] ;
  sh:property [ sh:path fe:trigger ; sh:minCount 1 ; sh:maxCount 1 ] .
```

Compiler mappings SHALL classify command actions and backend command operations accordingly. Validate shape target coverage so a missing class declaration cannot evade validation. Use SHACL-SPARQL only where needed with a supported validator.

Impact queries SHALL identify: views/actions referencing a changed operation or schema field; journeys referencing changed views; role/permission presentation hints; components relying on modified tokens; tests impacted by changed state transitions; missing entry points; capabilities with no journey or explicit headless designation; routes lacking accessibility/acceptance coverage.

Example query over the published RDF graph:

```sparql
PREFIX fe: <urn:example:frontend:>
SELECT DISTINCT ?action ?view WHERE {
  ?action fe:operationRef <urn:example:business:op.workorder.complete> .
  ?view fe:action ?action .
}
```

SHACL validation verifies a declared graph against shapes, not application correctness or live user permissions. Validate asserted and intended inferred views separately. Do not generate from incomplete RAG retrieval. A complete, version-pinned dependency closure is required.

## 12. Agent roles and generation workflow

1. **Knowledge/UX analysis agent:** resolves catalog, business capability, personas, journeys, interaction needs and authoritative evidence. Reports gaps.
2. **Ontology authoring agent:** proposes semantic records and required examples, uses established vocabulary, requests review of unresolved business/UX decisions.
3. **Semantic verification stage:** validates canonical references, IR, SHACL, declared entailment, and coverage; publishes approved immutable snapshot.
4. **Deterministic compiler:** emits artifacts/manifest and extension interfaces. Must produce identical files from identical inputs; regeneration changes only owned output paths.
5. **Angular implementation agent:** implements approved specialized behavior and tests in extension locations. Reads only relevant semantic closure and generated contracts. Does not patch generated files to resolve semantic defects.
6. **Independent verification agent:** derives acceptance tests from approved scenarios; reviews UX, keyboard behavior, errors, architectural boundaries and contracts independently of implementation.
7. **CI:** checks reproducibility, type safety, boundary compliance, tests, accessibility, security and deployment compatibility.

If an agent encounters missing business behavior, return it to the business ontology owner. If a UI decision lacks evidence, submit a frontend proposal. Do not adjust business semantics merely to make UI generation easier.

## 13. Acceptance criteria and gates

| Gate | Mandatory evidence |
|---|---|
| FE-G1 Knowledge coverage | Goals, capability refs, journeys, all required views and states approved; unresolved mandatory fields block |
| FE-G2 Semantic integrity | Pydantic/SHACL pass with declared graph and revision; no unresolved refs or unauthorized dependency |
| FE-G3 Contract alignment | All action/query parameters, responses, error codes and permission hints resolve to approved backend contracts |
| FE-G4 Reproducibility | Two clean generations match; manifest includes provenance; no unauthorized edits in generated directories |
| FE-G5 Static architecture | Type/template checking, Nx/ESLint boundary checks, no undeclared dependencies or direct API bypass |
| FE-G6 Experience | Browser scenarios cover happy path, key branches, stale writes, denied access, empty/loading/error and keyboard behavior |
| FE-G7 Non-functional | Accessibility, security, localization, responsive and performance checks against approved requirements |
| FE-G8 Change propagation | Given a controlled ontology revision, impact report, regenerated artifacts and independent tests reflect the change without manual edits to generated code |

Example independent scenario:

```gherkin
Scenario: An authorized completion command encounters a stale version
  Given the user can access a work order
  And the view contains a stale revision of that work order
  When the user confirms the complete action
  And the backend returns the declared version-conflict error
  Then the UI shows the conflict and offers to reload
  And the UI does not present the work order as completed
  And a new command is not submitted without the defined recovery interaction
```

Verification SHALL include direct backend tests for denied/invalid commands; UI hide/disable behavior is not proof of authorization.

## 14. Definition of a frontend-ontology-complete capability

A capability is frontend-ontology-complete when its in-scope goals and journeys have approved view and action representations; every effective action maps to a declared local behavior or backend operation; every data binding, state, field and error is resolved; all applicable UX/non-functional requirements and acceptance cases are documented; all binding and dependency mappings validate; and no mandatory decision is unresolved.

The implementation may still require specialized code. Semantic completeness, successful generation and product readiness are separate milestones.

## 15. Adoption plan

1. Inventory actual existing ontology/capability/catalog structures; reconcile identifiers and vocabulary.
2. Establish the frontend metamodel, SHACL, IR and design-system/archetype starter set.
3. Pilot one CRUD capability, one multi-step transactional capability, and one conflict/error-heavy workflow.
4. Generate initial Angular projects and clients; implement extension seams and independent tests.
5. Change an ontology record deliberately and measure impact analysis, regenerated outputs, agent correction cycles and regressions.
6. Refine and approve the compiler before scaling across the full application.

The existing application may be used as evidence for identifying undocumented requirements, but it is not the target specification or visual source of truth. Preserve required behavior only when supported by approved product decisions.

## 16. References and assumptions

- Companion: `backend-business-ontology-specification.md` (shared operation, error, authorization and semantic publication model).
- Existing architecture baseline: `ontology-driven-ai-orchestration-v2.md` (align with its separation of Neo4j retrieval, RDF processing, Pydantic boundaries and operational authority).
- [Angular documentation](https://angular.dev/)
- [Nx module boundaries](https://nx.dev/docs/core-features/code-organization/enforce-module-boundaries)
- [OpenAPI Specification](https://spec.openapis.org/oas/)
- [SHACL Recommendation](https://www.w3.org/TR/shacl/)
- [SPARQL 1.1 Query Language](https://www.w3.org/TR/sparql11-query/)
- [WCAG 2.2](https://www.w3.org/TR/WCAG22/)
- [Playwright](https://playwright.dev/)

Technology bindings, sample IDs, archetypes, tool versions and proposed gate structure require architecture review. This document does not certify completeness of the current ontology, framework compatibility or existing product behavior.

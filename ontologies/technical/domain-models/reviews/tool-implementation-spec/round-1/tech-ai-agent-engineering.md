---
id: tech:domain-model/review/tool-implementation-spec-round-1-tech-ai-agent-engineering
status: draft
owner: Technical Team (AI & Agent Engineering)
version: 0.1.0
---

# Round 1: AI & Agent Engineering on the backend and frontend ontology specifications

Everything below is a **Proposal** of the AI & Agent Engineering domain agent. Nothing here is a decision. The two specifications are evidence (`tech:rag/backend-business-ontology-specification`, `tech:rag/frontend-ontology-specification`); "spec" means the backend one and "FE" the frontend one.

My part (brief, "Parts, by agent"): G4, G5, G15; what the tool-design template becomes; generated versus agent-authored code (spec 12); agent roles and gates (spec 15, FE 12); MCP tools generated from the same contracts.

## Position, interest, hard constraints, what would change my mind

**Position.** Keep the tool design as **one file per capability**, still written by the owning domain agent from the contract, and still the place for who may call an operation, whether an AI agent may, and the human approval point. Add four things to each operation: an **operation class**, a **consistency and idempotency** block, an **outcomes** block (error class, transport mapping, retry and recovery), and an optional **binding** block used only when the capability is built. Field names and types move out to the new data layer (The Board, 17 December 2026, point 6) and the tool design points to them by id. OpenAPI, `permissions.yaml`, the Go and Angular bindings and the MCP tool catalog are then **all generated from the same published revision**, so an MCP tool can never offer what the API does not.

**Interest it protects.** Safe agent tools. An MCP tool is only as safe as the operation record behind it: its permission, its AI-agent flag, its approval point, its idempotency and its refusal codes. The spec covers transactions well but says nothing about AI-agent callers or human approval; the current template covers those but nothing about transactions. The merge must lose neither.

**Hard constraints.**

1. **Authorization is enforced when a tool runs; filtering the tool list is not access control.** Guide 5, "Keep the MCP catalog in sync" (*Established*); EP-AI-12 and EP-SEC-08 (accepted 15 December 2026).
2. **A model's choice grants nothing, and the capability's mode limits what runs without a person.** Guide 5, "Runtime decisions", items 4 and 5 (The Board, 14 December 2026); EP-AI-03.
3. **No reveal operation is ever an agent tool**, excluded by permission and by path, with no setting to re-include it. EP-SEC-13 (accepted).
4. **A tool goes into the catalog only if its permission is defined in the published permissions catalog, and the catalog is built only from generated descriptions, never hand-written text.** EP-OPS-06 (accepted).
5. **A retried change never repeats its effect** (caller-made key, refusal on a mismatched repeat, status lookup before any resend). EP-ARC-11 (accepted).
6. **Every refusal is classified by the caller's next step, with one shared failure shape.** EP-OPS-01, EP-OPS-02 (accepted).
7. **Every unattended operation acts for a person unless an exception is recorded.** Round 7 decision (The Board; `ontologies/management/domain-models/reviews/approval/round-7-tool-designs/`).
8. **Sourcing stays a proposal per capability** (`realization`), not assumed to be "build". Round 7: mode, provider and realization stay proposals.
9. **Business Support's policies bind as they are**: data sent to a hosted AI provider, AI agent log retention, runtime access to a published ontology (guide 5).

**What would change my mind.** (a) If the knowledge-engineering agent's IR needs one record per operation, I accept splitting the authored file into per-operation records, provided the AI-agent, approval and realization fields move with them. (b) If Standards amends EP-OPS-01 to a different set of classes, I follow it. (c) Evidence that a product needs MCP tools that do not map to an API operation (for example tools over the ontology itself) would need a second, read-only tool kind, which I have not proposed here.

## 1. Gaps

| # | Verdict | Correction or note |
| --- | --- | --- |
| G4 Operation detail | **Confirm, widen.** | Missing today: operation class, transport, read and write sets, aggregate, transaction boundary, concurrency, idempotency, unknown-outcome handling, query paging and freshness (spec 8 items 5 and 7; spec 10). Approved standards already require parts of it: EP-DOM-15 (version), EP-ARC-11 (idempotency key, status lookup), EP-ARC-06 (change and message in one transaction). Read and write sets need the data layer first (G1, knowledge engineering). |
| G5 Error outcomes | **Confirm, correct.** | Our seven classes (`ontologies/_templates/errors.md`) have **no class for a collision** (version, idempotency key or lifecycle stage), which EP-OPS-01 requires as its own class and the spec maps to 409. Also missing: a transport mapping, retry guidance per outcome (the vocabulary has a "Retry" column, the tool design has none), the "unknown outcome" of a command when a dependency fails (spec 11, 503; EP-ARC-11), and a rule for `undecided` codes, which must block generation rather than reach a running product. |
| G15 Fit with sourcing | **Confirm.** | The spec assumes everything is built. For `buy`, the generated OpenAPI is the acceptance test the adapter in front of the bought product must pass (EP-ARC-09). For `provider_handover`, the spec's connector rules (spec 11, last paragraph) apply to the hand-over and hand-back operations. For `manual`, no binding is generated; the operations describe what is recorded. |
| **G16** (tech-ai-agent-engineering) | **New.** | **The spec's operation record has no AI-agent caller policy and no human approval point.** Our `ai_agent`, `on_behalf_of` and `approval` fields, tied to the capability's mode (guide 8 step 14, guide 9), have no place in it. Keep them; the generated MCP tool and its wrapper must enforce them. |
| **G17** (tech-ai-agent-engineering) | **New.** | **No MCP tool record.** The spec mentions MCP only to forbid an unguarded path (spec 12). Nothing says how an MCP tool is derived: name, title, description, input and output schema, which operations are excluded, how a business refusal is returned. The MCP specification (below) defines those parts. |
| **G18** (tech-ai-agent-engineering) | **New.** | **No reveal flag.** EP-SEC-13 needs a machine-readable mark so the generator can exclude reveal operations from agent tools by permission and by path. Neither the template nor the spec has one. |
| **G19** (tech-ai-agent-engineering) | **New.** | **System and event-consumer callers.** The spec says event consumers and system actors use "separate explicit execution policies" (spec 12); our `callers` has roles and AI agents only, and round 7 says an unattended operation acts for a person unless an exception is recorded. A system caller needs its own record with that exception. Ownership of the policy content is `bss-data-management-security`'s (EP-SEC-09). |
| **G20** (tech-ai-agent-engineering) | **New.** | **Outcome lookup.** EP-ARC-11 and spec 10 require a way to ask what happened to a command whose answer was lost. No operation class or template field names it, so no generated tool offers it. |
| **G21** (tech-ai-agent-engineering) | **New.** | **Extension seams and ownership of authored code.** The spec's split between generated code and agent-authored code (spec 12, table) has no counterpart in the guides: nothing names the seam, who may write behind it, or that a domain agent's invention never reaches it. |
| **G22** (tech-ai-agent-engineering) | **New.** | **Agent roles and gates are not mapped to ours.** Spec 15 and FE 12 name six and seven agent roles and gates BE-G1 to BE-G9, FE-G1 to FE-G8. This repository has domain agents (the only ones that may invent), support agents and founder agents. The spec's roles must be mapped, or a product repository will grow a second, unaligned agent model. |

## 2. Guideline wording

All items are *Proposed*. The source is named under each.

### Template `ontologies/_templates/tool-operations.yaml`

**Keeps:** one file per capability; `capability`, `contract`, `mode`, `provider`, `realization`; per operation `purpose`, `kind`, `when_to_use`, `when_not_to_use`, `preconditions`, `guarantees`, `errors`, `permission`, `callers`, `approval`, `open`, `proposed`; `events` by cross-domain contract.

**Moves to the data layer:** what the `inputs` and `outputs` describe. They keep `fact`, `from`/`to`, `personal_data` and `required`, and gain one field pointing to the data-layer record. Field names, types, units and money live there (knowledge engineering's part, G1).

**Changes in the header rules** (replace the first three RULES bullets):

> *Proposed:* - Name kinds of fact here; field names, data types and units live in the data layer, and an input or output points to its data record by id.
> *Proposed:* - Technology names may appear in a `binding` block, nowhere else in this file. No personal data. No vendor or product name for a bought product (that is the build-or-buy record's).
> *Proposed:* - This file is the source from which the API description, the permissions file, the language bindings and the MCP tool entries are generated. Never edit a generated artifact; change this file or the contract.

*Source: The Board, 17 December 2026 (Technical domain map, "How do the backend and frontend ontology specifications enter the ontology?", points 3, 4 and 6); EP-OPS-06.* The last bullet replaces the current text "When an implementation exists, its generated OpenAPI replaces this file as the source", which contract-first reverses.

**New fields per operation** (shown as the template would carry them):

```yaml
    class: command            # Proposed. query | command | outcome-lookup | event-handler
                              # (refines kind; outcome-lookup answers what happened to an earlier command, EP-ARC-11)
    reveal: false             # Proposed. true marks a reveal operation (EP-SEC-13): never generated as an agent tool,
                              # and ai_agent must be none
    consistency:              # Proposed. commands only; for a query write not_applicable with a reason
      aggregate: "<prefix>:aggregate/<slug>"     # data-layer id
      reads: ["<prefix>:entity/<slug>"]          # data-layer ids
      writes: ["<prefix>:entity/<slug>"]
      transaction: required   # required | not_applicable
      concurrency: expected-version   # expected-version | none | open  (EP-DOM-15)
      on_conflict: "<prefix>.conflict.<slug>"
    idempotency:              # Proposed. required on a command a caller may retry after an unknown outcome (EP-ARC-11)
      required: true          # true | false; false needs `reason`
      on_mismatch: "<prefix>.conflict.<slug>"
      outcome_lookup: "<prefix>:operation/<capability-slug>/<action>"   # the operation that answers "what happened"
      reason: ""
    query:                    # Proposed. queries only
      paging: open            # required | not_applicable | open
      freshness: authoritative  # authoritative | may-lag (EP-OPS-03: a lagging read answers "unavailable, retry after")
    outcomes:                 # Proposed. one row per error code above
      - code: "<prefix>.<class>.<slug>"
        retry: no             # no | same-key | after-change | after-delay
    binding:                  # Proposed. only when realization is build; omit otherwise
      transport: { method: "<HTTP method>", path: "<path template>" }
      operation_id: "<stable operationId, derived from the operation id>"
      go: { public_interface: "<name>", extension_seam: "<name>" }   # empty when fully generated
      angular_action: "<prefix>:ui/action/<slug>"                     # UI layer id, when one exists
```

The transport mapping per error class is **not** written per operation. It is written once per product in the error vocabulary (below), so one condition always gets one answer (EP-OPS-01).

*Source: spec 8, 10, 11 and 12 (evidence); EP-ARC-11, EP-DOM-15, EP-OPS-01, EP-OPS-03, EP-SEC-13 (accepted standards).* Exact field and value names are knowledge engineering's to align with its IR and schema types; I propose the facts, not their final spelling.

### Error vocabulary `ontologies/_templates/errors.md`

> *Proposed:* Add an eighth class, `conflict`: the record being changed has moved on (its version, an idempotency key used with a different request, or its lifecycle stage). The caller re-reads and decides again.
> *Proposed:* Each product publishes one table mapping each class to its transport answer, for example `not-permitted` to 403 (or 404 where the record's existence must not be disclosed), `declined` and `not-ready` to 422 or 409 by the product's choice, `conflict` to 409, `provider-unavailable` to 503 with "the outcome of a command is unknown, look it up". The table is part of the product's contract and every generated API, screen and MCP tool reads it.
> *Proposed:* A code of class `undecided` blocks generation of the operation that raises it: an undecided case is an open question, never a runtime answer.

*Source: EP-OPS-01, EP-OPS-02, EP-ARC-11 (accepted); spec 11 table (evidence).* The HTTP figures in the example come from the spec's table, which is evidence; the per-product table is the product's to set.

### Guide 5

New section after "Keep the MCP catalog in sync":

> **Generate MCP tools from the same revision (Proposed)**
> 1. An MCP tool is generated from one operation of the published revision: its name from the operation id, its description from `purpose`, `when_to_use` and `when_not_to_use`, its input and output schemas from the data layer. Never write a tool by hand. *(Proposed)*
> 2. A tool calls the same guarded entry point as the API: permission, tenant scope, approval, idempotency and audit are checked there, never in the MCP server alone. *(Proposed)*
> 3. Leave out of the agent catalog every operation with `ai_agent: none` and every reveal operation, by permission and by path, with no setting that puts one back. *(Proposed)*
> 4. An operation that needs a person's approval before it takes effect is offered to an agent only as a request for that approval; the tool never carries the approval itself. *(Proposed)*
> 5. A business refusal comes back to the agent as a tool result marked as an error, carrying the code and what to do next, never the failure's free text. *(Proposed)*
> 6. A command an agent may retry carries an idempotency key the tool keeps across its own retries, and the agent is offered the outcome-lookup tool after an unknown outcome. *(Proposed)*

*Source: guide 5 "Keep the MCP catalog in sync" (Established); EP-AI-03, EP-AI-12, EP-ARC-11, EP-OPS-02, EP-OPS-06, EP-SEC-13 (accepted); MCP specification 2025-06-18, Tools (below).*

"Generate the human and machine interfaces": "From the same implementation metadata" becomes "From the same published ontology revision". That wording is `tech-delivery-practices-tooling`'s part (G11); I only confirm it is what the MCP generators need.

New paragraph under "Backend contracts":

> *Proposed:* **Generated and written code are kept apart.** The generator owns the transport, validation, permission, transaction, idempotency, audit, outbox and error-mapping code and never overwrites code a person or an agent wrote. Code that cannot be derived (a complex calculation, a workflow, an adapter) is written behind a named extension seam the tool design declares. An implementation agent never edits generated code, never changes a contract and reports missing meaning back to the ontology instead of filling it.

*Source: spec 12 and 15 item 4, FE 12 item 5 (evidence); EP-OPS-06 (accepted); this repository's invention rule (CLAUDE.md, "Agents, skills and the invention rule").*

### Guide 8

- **Step 22, item 1:** "generated from the implementation and never hand-edited" becomes "generated from the published ontology revision (the contracts, the tool designs and the data layer) and never hand-edited". *(Proposed; The Board, 17 December 2026, point 4.)*
- **Step 22, new item after 5:** "*Proposed:* For each capability, choose the binding by its `realization`: `build` gets a generated API, bindings and an extension seam; `buy` gets a generated API that is the acceptance test for the adapter in front of the bought product; `provider_handover` gets the hand-over and hand-back operations behind one adapter (EP-ARC-09); `manual` gets no binding. Never assume every capability is built." *(Source: round 7, realization stays a proposal; EP-ARC-09.)*
- **Step 22, new item:** "*Proposed:* A capability is ready to generate when every operation has its class, consistency and idempotency (or a stated reason they do not apply), its outcomes with retry guidance, no `undecided` code and no `open: true`. Missing input is a failure, not a pass." *(Source: spec 16; guide 5 "Publish the ontology as a revision", last line.)*
- **Step 22, reference box:** replace "when something is, its generated OpenAPI replaces the design as the source" with "the design is the source from which OpenAPI is generated". *(Proposed.)*
- **Step 9 (scope the domain agents):** add "*Proposed:* Map every agent role the build uses to one kind: a domain agent analyses and proposes meaning (the only kind that may invent, and only as a labelled proposal); the compiler and the checks are deterministic, not agents; an implementation agent writes only behind extension seams; a verification agent writes tests from the approved scenarios, not from the code." *(Source: spec 15, FE 12 (evidence); CLAUDE.md invention rule; EP-OPS-15.)*

### Guide 9

> *Proposed:* The capability's mode sets the default `ai_agent` value and approval point of its operations, and a generated MCP tool enforces both. A binding never raises an operation above its mode.

*Source: guide 5 "Runtime decisions" item 5; guide 8 step 14.*

### README rules list

No new rule 27 from my part. Rule 26 (runtime reads a published revision; a model's choice is only a proposal) already covers the MCP principle; the items above extend guides 5, 8 and 9 under it.

## 3. Conflicts

**C1. "Generated from the code" against contract-first.** EP-OPS-06 (accepted) says an API description is "generated from the code, never written by hand", and EP-SEC-06 (accepted) says permissions are declared "in one machine-readable file next to its code". The Board chose contract-first everywhere (17 December 2026, point 4), and the spec generates both from the ontology. The core of both principles (generated, never hand-edited, checked for drift) survives; the source does not.
- **A.** Propose to Standards an amendment of EP-OPS-06 and EP-SEC-06: "generated from the approved ontology revision", with the drift check kept. **(Recommended.)**
- B. Read "code" as including the ontology's records, with no amendment.
- C. Keep both principles as they are and limit contract-first to design.
Needs agreement from `tech-delivery-practices-tooling` (EP-OPS-06, G11) and `bss-data-management-security` (permissions, EP-SEC-06). What it changes: a specification's outcome (what the documentation and permissions checks test).

**C2. Error classes.** Our seven classes have no collision class, which EP-OPS-01 requires; the spec has nine transport categories.
- **A.** Add `conflict` as an eighth class and map classes to transport once per product. **(Recommended.)**
- B. Fold collisions into `not-ready`, losing EP-OPS-01's "re-read and decide again".
- C. Adopt the spec's nine categories as classes, mixing transport into business meaning (against guide 8 step 16 item 2).
What it changes: a specification's outcome (scenarios for stale writes and repeated keys get their own code); about 5,000 existing codes need no change, only new ones.

**C3. The spec's operation record has no AI-agent policy or approval point** (G16). Not a conflict with a standard, but adopting the spec's record as it stands would drop guide 9's mode rule. **A.** Keep our fields in the merged record **(recommended)**; B. move them to a separate agent-policy record linked to the operation. What it changes: none of the three; park in the Technical domain map's open questions if not taken now.

**C4. The spec assumes every capability is built** (G15) against 397 buy, 33 provider hand-over and 54 manual proposals. **A.** Binding chosen by `realization` **(recommended)**; B. bindings for every capability, bought or not. What it changes: none of the three; park in the Technical domain map.

## 4. Questions for The Board

**Q1. Where does the ontology compiler sit inside the Technical Team?** The MCP tool generation subdomain today turns OpenAPI and `permissions.yaml` into the MCP catalog. Contract-first reverses its input: the ontology produces OpenAPI, permissions, Go and Angular bindings and MCP tools. This changes who owns something (inside the Technical Team, so no move between teams).
- **A.** Widen MCP tool generation to "generators from the published ontology revision to OpenAPI, permissions, language bindings and the MCP tool catalog"; the IR and its validation stay with Knowledge Engineering, the Go and Angular runtime components with Reusable frameworks & components, the gates with Delivery Practices & Tooling. **(Recommended.)** I note my own interest: this widens my domain.
- B. A new subdomain, "Ontology compiler", in Knowledge Engineering.
- C. Split by artifact: each artifact's generator sits with the domain that owns the artifact's practice.

**Q2. Is the tool design still one file per capability?** This changes a layer's shape.
- **A.** Yes, with the new blocks above; the compiler's IR may hold one record per operation, generated from it. **(Recommended.)**
- B. One authored record per operation, as in the spec.

**Q3. Do we propose amending EP-OPS-06 and EP-SEC-06** (C1) to Standards now, with the guide changes in the same pull request? **A.** Yes, in the same pull request **(recommended)**; B. after the Positivity pilot; C. no amendment, read "code" broadly.

## From research

- **MCP specification, Tools (revision 2025-06-18)**, https://modelcontextprotocol.io/specification/2025-06-18/server/tools. A protocol, no jurisdiction. A tool has a name, an optional title, a description, an input schema, an optional output schema and optional annotations; clients **must** treat annotations as untrusted unless the server is trusted; there **should** always be a person able to deny a tool call; servers **must** validate inputs, apply access controls, rate-limit and sanitize outputs; business-logic failures are returned as tool results marked `isError`, separate from protocol errors. For us: the tool record can be generated entirely from the operation and data-layer records, and our approval point and server-side authorization are what the specification's "should" asks for. Which MCP revision a product pins is open.

## Related agents consulted

- `tech-knowledge-engineering` (data layer, IR, schema types): my field names defer to theirs; read and write sets wait for G1.
- `tech-delivery-practices-tooling` (G11, gates as CI): wording of guide 5 "Generate the human and machine interfaces" is theirs; C1 needs their agreement.
- `tech-architecture-standards` (bindings as reference architecture, build or buy): the `binding` block's Go and Angular content is theirs to settle; G15's adapter rule rests on EP-ARC-09, which they steward.
- `bss-data-management-security`: G19 (system callers) and EP-SEC-06/13 content are theirs; my proposals apply their policies as they are.
- `pt-product-ontology`, `mgmt-shared-operations`: no file read in this round; the guide changes go to Standards through them. No contradiction found in what I read.

## Cross-team conflicts

None found in the files read. C1 touches Business Support's side (EP-SEC-06 applies its security policy): needs agreement from `bss-data-management-security`.

## Open questions and knock-on effects

- Which MCP specification revision a product pins (with the OpenAPI dialect pin, `tech-delivery-practices-tooling`).
- `scripts/tool_models.py`, `scripts/validate_tools.py` and `scripts/generate_tools.py` would need the new fields; this repository's own 695 tool designs keep working, since every new block is optional or `not_applicable` until a product generates code.
- The new `conflict` class touches `ontologies/_templates/errors.md` and every team's `contracts/errors.md` only for new codes.
- `tool-checks.ttl` (F shapes) would gain shapes for `reveal` against `ai_agent`, and for `binding` against `realization`.

# 5. Contracts and MCP tools

Capture business intent, then make software obligations explicit. **The API contract is the backbone of the MCP tool catalog.**

*Proposed:* **Contracts come first, everywhere.** Every product defines each operation in its ontology first and generates its OpenAPI description, its `permissions.yaml`, its error and event contracts and its MCP tools from the published ontology revision. The sections below marked *Established* that say the description is generated from the implementation stand until Standards approves the replacement written beside them, and version 2 of engineering principles EP-OPS-06 and EP-SEC-06, which moves only their source ([proposal](../../ontologies/technical/domain-models/reviews/tool-implementation-spec/EP-V2-PROPOSAL.md)). *Source: The Board, 17 December 2026 (Technical domain map, "How do the backend and frontend ontology specifications enter the ontology?", point 4, and "What do the guidelines take from the backend and frontend ontology specifications?", point 1).*

## Backend contracts (Established)

- **Capability contracts**, normally one per capability, define what a software module must deliver: inputs and outputs, preconditions, guarantees and error behavior.
- **Cross-domain contracts** define what information is exposed and required, the owning domain, permitted interactions and shared semantics.
- APIs and event contracts **realize** these agreements without imposing one domain's internal model on another.
- Link each contract to its capability, its Gherkin scenarios, the catalog rules it enforces, and any relevant ADRs or DDRs.
- Use contract validation to preserve behavior when a module is replaced and to detect incompatible changes.

Business meaning stays authoritative in the catalog. Contracts make that meaning enforceable at software boundaries.

*Proposed:* **Look-alike questions get separate operations and separate permissions.** When two questions look alike but serve different needs (what is physically there versus what can be promised), give each its own definition, inputs and permission, and holding one never grants the other. Where they are meant to give different numbers, say so in both contracts. *Source: EP-DOM-03, Technical catalog policy [engineering-principles-domain-modelling](../../ontologies/technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), approved as a standard by The Board on 15 December 2026.*

*Proposed:* **A contract never lets an approved document be edited.** Once a business document is approved, the contract offers a new version linked to the old one instead of an update, and a refusal always records its reason ([guide 3](03-knowledge-authority.md#change-control-established)). *Source: EP-DOM-09, same policy.*

*Proposed:* **No silent lost update.** A record several people can change carries a version, and a save made against an older version is refused, showing what changed and by whom. The contract and its specification state this rule, with a scenario for two people saving at once. *Source: EP-DOM-15, same policy.*

*Proposed:* **Say what applies, or why it does not.** Each contract states, for idempotency, events, state machine, concurrency and UI, either what applies or `not applicable` with a reason. A generator treats an absent block as a missing answer, not as "not needed". *Source: The Board, 17 December 2026 (Technical domain map); EP-ARC-11; wording from Knowledge Engineering.*

*Proposed:* **Every business event is a data record.** It names the fact it records, the capability and operation that emit it, its payload (by data-record ids), its version, its ordering scope, its known consumers and the cross-domain contract it crosses. It is written in the same transaction as the change and sent afterwards; receivers handle a repeat harmlessly; a breaking change is a new version beside the old (EP-ARC-06, EP-ARC-07). Never claim a message arrives exactly once. *Source: The Board, 17 December 2026 (Technical domain map); EP-ARC-06, EP-ARC-07; wording from Knowledge Engineering.*

## Document at the point of implementation (Established)

Every API operation, and its request and response objects, must carry comprehensive Swagger/OpenAPI documentation:

- the operation's **purpose** and **when to use it**;
- inputs and outputs, request and response **schemas**;
- **return codes** and **error conditions**;
- a detailed description, **up to eight sentences**, that tells both humans and models the business intent, how to choose this operation over others, and its limitations.

Keep annotations aligned with the actual capability and cross-domain contracts. The capability contract defines the intended obligation; OpenAPI describes its exposed interface.

## Document at the point of definition (Proposed)

*Replaces the section above when Standards approves version 2 of EP-OPS-06; until then both stand.*

Every operation record in the ontology carries what its API description needs: its stable operation id; its purpose and when to use it; its inputs and outputs, by reference to the data layer; every answer it can give, with its error codes; and a description of up to eight sentences that tells people and models the business intent, how to choose this operation over others, and its limits. The generator copies these into OpenAPI; nobody adds them later. *(Proposed)*

**Moving a code-first product.** A product that is still code-first keeps its annotations as the source until its move to contract-first is approved; until then, its generated description is evidence for the ontology, not its contract. When the product moves, a parity check compares the contract recovered from the ontology with the old generated description. Each difference is a finding that gets a disposition (kept, changed or dropped, with its decision), never an automatic failure, because the old code is evidence, not authority. *(Proposed)*

*Source: The Board, 17 December 2026 (Technical domain map); EP-OPS-06 (completeness, never by hand); evidence: `tech:rag/backend-business-ontology-specification` sections 3 and 17. The disposition wording is Experimentation & Innovation's (round 2, amendment A2).*

## Generate the human and machine interfaces (Established)

From the same implementation metadata, generate:

- **Swagger UI**, for people to explore and test the API;
- **`OpenAPI.yaml`**, the machine-readable description.

Maintain **`permissions.yaml`**, listing the permissions each operation requires. Together, `OpenAPI.yaml` and `permissions.yaml` are the inputs for generating the tool catalog and recalibrating the MCP server.

## Generate the interfaces from the published revision (Proposed)

*Replaces the section above when Standards approves version 2 of EP-OPS-06 and EP-SEC-06; until then both stand.*

From one published ontology revision, generate in the product's own pipeline:

- **`OpenAPI.yaml`**, the machine description, and an API explorer for people;
- **`permissions.yaml`**, one entry for every operation;
- the **error vocabulary** and the **event contracts**, one per event and version, in the format the product's binding ADR names;
- the **typed code for each binding** (for example Go server code and an Angular client; [Reference bindings](#reference-bindings-proposed));
- the **MCP tool catalog** ([below](#generate-mcp-tools-from-the-same-revision-proposed));
- a **traceability manifest**: one row per generated file, mapping it to its semantic id, the revision and the generator version. It is part of the revision's manifest ([Publish the ontology as a revision](#publish-the-ontology-as-a-revision-proposed), item 8).

Generation is a separate, explicit step, not part of an ordinary build. *(Proposed)*

The Technical Team provides one generator per output: the compiler's strict input model and shapes (Knowledge Engineering); OpenAPI, `permissions.yaml`, the error and event contracts and the traceability manifest, with their checks (Delivery Practices & Tooling); the MCP tool catalog (AI & Agent Engineering); the Go and Angular templates and the platform foundation (Architecture & Standards). Every generator reads the same published revision, so the outputs cannot drift apart. *(Proposed)*

*Source: The Board, 17 December 2026 (Technical domain map, "What do the guidelines take from the backend and frontend ontology specifications?", points 1 and 10); evidence: `tech:rag/backend-business-ontology-specification` sections 3, 11 and 12.*

## Generated and written code are kept apart (Proposed)

The generator owns the transport, validation, permission, transaction, idempotency, audit, outbox and error-mapping code, and never overwrites code a person or an agent wrote. Code that cannot be derived (a complex calculation, a workflow, an adapter) is written behind a named extension seam the tool design declares. Each generated path is marked as generated; the pipeline regenerates and fails if any file differs. Authored extensions, applied migrations and hand-written scenarios live outside generated paths. An implementation agent never edits generated code, never changes a contract, and reports missing meaning back to the ontology instead of filling it. *(Proposed)*

*Source: The Board, 17 December 2026 (Technical domain map); EP-OPS-06; this repository's invention rule. Wording from AI & Agent Engineering, with Delivery Practices & Tooling's check sentence and Architecture & Standards' binding item 3, merged in round 2. The checks are in [guide 6](06-quality.md#checks-to-run).*

## Keep the MCP catalog in sync (Established)

- Any change to an operation's behavior, contract, schema, permissions or suitability for a task must be reflected in its documentation and permission mapping.
- Regenerate the artifacts and **refresh the MCP catalog automatically** as part of the delivery pipeline.
- Where tools overlap, give clear guidance on which to use, so the model can pick the best one. Metadata improves selection but does not guarantee accuracy.
- **Enforce authorization at execution time.** Filtering the tool list is not a substitute for access control.

## Generate MCP tools from the same revision (Proposed)

1. **An MCP tool is generated from one operation of the published revision:** its name from the operation id, its description from `purpose`, `when_to_use` and `when_not_to_use`, its input and output schemas from the data layer. Never write a tool by hand. *(Proposed)*
2. **A tool calls the same guarded entry point as the API.** Permission, tenant scope, approval, idempotency and audit are checked there, never in the MCP server alone. A tool's input never carries the tenant, the actor or who it acts for; they come from the verified identity (EP-SEC-04). *(Proposed)*
3. **Leave out of the agent catalog** every operation with `ai_agent: none` and every reveal operation (EP-SEC-13), by permission and by path, with no setting that puts one back. *(Proposed)*
4. **An operation that needs a person's approval** before it takes effect is offered to an agent only as a request for that approval; the tool never carries the approval itself. *(Proposed)*
5. **A business refusal comes back to the agent** as a tool result marked as an error, carrying the code and what to do next, never the failure's free text. *(Proposed)*
6. **A command an agent may retry** carries an idempotency key the tool keeps across its own retries, and the agent is offered the outcome-lookup tool after an unknown outcome. *(Proposed)*

The MCP catalog generator reads the OpenAPI description and `permissions.yaml` generated from the same revision, never a hand-edited copy; a change to their format is agreed with MCP tool generation first. *(Proposed)*

*Source: The Board, 17 December 2026 (Technical domain map); this guide's "Keep the MCP catalog in sync" (Established); EP-AI-03, EP-AI-12, EP-ARC-11, EP-OPS-02, EP-OPS-06, EP-SEC-04, EP-SEC-13 (approved standards). Wording from AI & Agent Engineering, with Data Management & Security's consent (item 2 carries the runtime-access policy, item 3 EP-SEC-13, item 5 EP-SEC-14).*

## Security and privacy in generated code (Proposed)

1. **Point to the security and privacy policies; do not restate them.** A generated backend or frontend takes its authorization, tenant scope, classification, logging, audit and retention rules from Business Support's published policies, by id. Where a choice is left "to an ADR" or "to an approved policy" and a Business Support policy covers it, the policy decides; an ADR only records how the product meets it, and never weakens it (for example the session and credential rules of EP-SEC-03 and EP-SEC-07). A weaker choice is an exception record decided by Security policy & risk. *(Proposed)*
2. **Tenant from identity; place as a checked selector.** The tenant comes only from the verified identity, never from the request. A location or other place may arrive as a selector in a route or a request, and is checked against the caller's grant scope in the service that owns the data before anything is read. *(Proposed)*
3. **The data store keeps tenants apart itself** (EP-ARC-15). It filters on the tenant set from the verified identity, and shows nothing when no tenant is set. Checks in the application code stay as a second layer. *(Proposed)*
4. **An authorization engine fails closed.** A missing or unknown scope denies (EP-SEC-07). *(Proposed)*

*Example.* SilverGraph has one customer, Durion. It is single-tenant with a fixed tenant id on every query and record, taken from the verified identity only, so the same scope pattern serves SilverGraph and a multi-tenant product.

*Source: The Board, 17 December 2026 (Technical domain map, "What do the guidelines take from the backend and frontend ontology specifications?", point 7); Business Support policies [runtime access to a published ontology](../../ontologies/business-support/knowledge-catalog/policies/runtime-access-to-a-published-ontology.md) (rule 5) and the one exception route for security and privacy policies; EP-SEC-03, EP-SEC-04, EP-SEC-07, EP-ARC-15 (approved standards). Wording from Data Management & Security (items 1, 2 and 4) and Architecture & Standards (item 3).*

## Runtime decisions over the ontology (Proposed)

A product's runtime may use its ontology to choose an intent, a capability, a workflow or a tool, before or instead of calling a large language model. The aim is to **cut the cost of large-language-model calls and make responses more predictable** (The Board, 14 December 2026). Where the decision model runs is a choice for each product: inside the product's own environment, on Durion's own machines, or as a hosted service; none is assumed. This is a reference pattern a Product Team may adopt, not a requirement, and it applies only to a product that chooses tools or decisions at run time. It names what a component must do, never which product, provider or library does it. If a product adopts it:

1. **Choose a capability, then a tool.** Never map a request straight to a tool name. *(Proposed)*
2. **Find candidates first, then choose.** Rules and queries find the candidates the ontology allows; a model only chooses among them, or answers "none fits". Test the two steps separately. *(Proposed)*
3. **Skip the model when nothing needs judgement.** *(Proposed)*
4. **Treat model output as a proposal.** It grants no permission, proves no identity and replaces no approval. Check each chosen id against the candidates, validate every argument against the contract, and check authorization and tenant scope when the data is retrieved and again when the tool runs. *(Proposed)*
5. **The capability's mode limits what runs without a person** ([guide 9](09-capabilities-and-roles.md); [guide 8](08-how-to-build.md) step 14). A high score never raises a capability above its mode. *(Proposed)*
6. **Write each decision down** as a decision definition in the catalog ([guide 8](08-how-to-build.md) step 16), versioned, with its candidates, acceptance policy, fallback and budgets. *(Proposed)*
7. **Calibrate thresholds per product; never invent a score.** Never assume a provider's score is a measured chance of being right. A steward approves each threshold; evaluation results are evidence for that choice, never the choice itself. *(Proposed)*
8. **Every failure has a path**, and retries, time, tokens and graph traversal have limits. *(Proposed)*
9. **Run in shadow before enforcing.** In shadow, a new decision runs beside the existing route and changes nothing. Move to enforcement one decision and one risk class at a time. *(Proposed)*
10. **Use one decision interface that works with any provider.** Each result is *resolved*, *ambiguous*, *unknown* or *error*, and names the provider, the model version and the ontology revision it read. It records ids, versions and outcomes, not the request text. *(Proposed)*
11. **Read generated, read-only views, never the source.** A runtime store or index is built from the published export (below), is read-only, and is queried with the caller's authorization and tenant scope. Which capability a tool realizes comes from the graph; whether the tool is available and who may call it is checked live, never inferred from the graph. *(Proposed)*
12. **Record each runtime choice in an ADR** (provider, store, reasoner, deployment, fallback), linked to the business decision it implements, with a build-or-buy record ([guide 8](08-how-to-build.md) step 22). *(Proposed)* The graph store has no default in these guidelines. The Technical Team's reference recommendation, with its comparison, is kept in the register of recommended components. *(Proposed; The Board, 17 December 2026 (Technical domain map), point 9 of "How do the backend and frontend ontology specifications enter the ontology?"; wording from Architecture & Standards)*

Data handling is not a design choice here. The curated catalog is proprietary ([guide 3](03-knowledge-authority.md#intellectual-capital-established)), so catalog content goes to a hosted AI provider only where Business Support's policy allows it. Three Business Support policies set the rules (The Board, 14 December 2026): [runtime access to a published ontology](../../ontologies/business-support/knowledge-catalog/policies/runtime-access-to-a-published-ontology.md), [data sent to a hosted AI provider](../../ontologies/business-support/knowledge-catalog/policies/data-sent-to-a-hosted-ai-provider.md) and [AI agent log retention](../../ontologies/business-support/knowledge-catalog/policies/ai-agent-log-retention.md). Business Support's security, privacy and retention policies bind the runtime as they are. *(Proposed)*

*Source: The Board's decision of 14 December 2026 on the runtime orchestration proposal (Technical domain map, Decisions from review); evidence: `tech:rag/ontology-driven-ai-orchestration-v2`. Items 4 and 5 extend this guide's Established authorization rule and the mode values in guide 8 step 14.*

*Proposed:* **A matching score is only a proposal.** A runtime that matches records by score attaches a match by itself only above a high threshold and when one candidate alone fits; a tie is never settled automatically. A hard disagreement (a different maker, say) rules a candidate out rather than lowering its score, and "view the review queue" and "decide a match" are separate permissions. *Source: EP-DOM-11, Technical catalog policy [engineering-principles-domain-modelling](../../ontologies/technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), approved as a standard by The Board on 15 December 2026.*

## Language independence (Proposed)

The ontology is the language-independent source. Each language has a binding generated from it, and no language's annotation mechanism is required (Go, for example, has none). The Technical Team validates the generators and publishes reference bindings; a Product Team pins the versions it uses. *(Proposed)*

**Pin one OpenAPI dialect per product:** one that every generator the product uses supports end to end. Choose it from the Technical Team's reference profile and record it, with the generator versions, in the product's binding ADR ([guide 8](08-how-to-build.md) step 22). Don't use a construct until a test shows every generator handles it. *(Proposed)*

**Generate reproducibly.** Pin the generator, its templates and their dependencies with a lockfile. Two clean generations from the same revision must give identical files. *(Proposed)*

Proposed CI controls:

- reject a missing or incomplete operation record, permission entry or error code *(Proposed)*;
- check contract compatibility between the previous and the new revision ([below](#contract-compatibility-between-revisions-proposed)) *(Proposed)*;
- check that generation is reproducible and that no generated file was edited ([Generated and written code are kept apart](#generated-and-written-code-are-kept-apart-proposed)) *(Proposed)*;
- refresh the MCP catalog from the revision, then verify it against the deployed API version *(Proposed)*.

The Technical Team provides the generators and the pipeline tooling; each Product Team runs them in its own pipelines.

*Source: The Board, 17 December 2026 (Technical domain map, "What do the guidelines take from the backend and frontend ontology specifications?", point 2); EP-OPS-13 (one managed version, applied here to generators); evidence: `tech:rag/backend-business-ontology-specification` sections 11 and 12, `tech:rag/frontend-ontology-specification` section 10. This replaces the earlier proposed text, which named Java annotations as the current mechanism.*

## Reference bindings (Proposed)

A **binding** maps a product's approved ontology and contracts to one technology stack: package and project layout, libraries, generated code and the places where hand-written code goes. A binding never changes meaning. The Technical Team publishes two reference bindings, versioned in the register of recommended components: a backend binding (Go, PostgreSQL, contract-first HTTP, a modular monolith) and a frontend binding (Angular, strict TypeScript, Nx). They are a **reference architecture**, not a standard: SilverGraph and the rewrite of Positivity adopt them by their own ADRs, and other products may adopt one, adapt it or use their own, recording the choice in an ADR. *(Proposed)*

1. **The binding follows the approved standards.** Between domains it uses messages, not calls (EP-ARC-05), recorded with the change (EP-ARC-06). Customers are kept apart in the data store itself (EP-ARC-15). Screens meet EP-UX-01 to EP-UX-15. *(Proposed)*
2. **Every library in a binding has a build-or-buy record** ([guide 8](08-how-to-build.md) step 22), with the version pinned and the licence reviewed by Legal. Adding one needs an ADR. *(Proposed)*
3. **What is generated depends on the capability's realization** ([guide 8](08-how-to-build.md) step 22): a binding applies where a capability is built, or to the extension of a bought product that is extended. For a bought product or a provider hand-over, the generated contracts are its acceptance test. *(Proposed)*
4. **A binding version is *trial* until it has been generated and measured on SilverGraph and on one Product Team's pilot,** then *validated*. The register entry shows which mark it carries. *(Proposed)*
5. **Stack names live in the binding record, not in the ontology.** The record holds the binding's version, its stack and, for each operation, the stack-specific names (public interface, package, component), keyed by the operation's `operation_id`. The tool design keeps only what holds for any stack: transport, the extension seam's name and the UI action id. No fact is written in both. *(Proposed)*
6. **Binding links are generated, never authored in the graph.** From the register and the traceability manifest, the pipeline generates a separate named graph per revision (for example `<revision>/bindings`) holding the binding versions, which operations and views each binds and which version supersedes which. It is released with the revision, outside the business, data and UI layers, so a query can ask which capabilities a binding version realizes. *(Proposed)*

*Example.* SilverGraph builds `sg:capability/mentor-capacity-monitoring` (realization `build`). The register entry `sg:binding/go/1.0.0` (trial) holds, keyed by the operation id of `sg:operation/mentor-capacity-monitoring/record-mentor-availability`, the Go interface that serves it. The generated binding graph links that entry to the operation, so one query over the product graph and the binding graph answers "which capabilities does Go binding 1.0.0 realize". Nothing about Go is written in `graph.yaml` or the tool design.

*Source: The Board, 17 December 2026 (Technical domain map, "How do the backend and frontend ontology specifications enter the ontology?", points 1, 3 and 9, and "What do the guidelines take from the backend and frontend ontology specifications?", points 2 and 10); evidence: `tech:rag/backend-business-ontology-specification` section 12, `tech:rag/frontend-ontology-specification` section 10; engineering principles EP-ARC-03, EP-ARC-05, EP-ARC-06, EP-ARC-15, EP-ARC-17. Wording from Architecture & Standards, with AI & Agent Engineering's realization item and binding record (rounds 2 and 3), Experimentation & Innovation's trial mark (round 2, amendment A1) and Knowledge Engineering's named graph (round 3).*

## Contract compatibility between revisions (Proposed)

Every change to an operation, a type it uses, a permission, an error code or an event is classified as compatible or breaking before the revision is published. *(Proposed)*

- A change in the meaning of money, a permission or who owns data is reviewed as breaking even when the schema still matches. *(Proposed)*
- So is a change that widens what an agent may do: widening `ai_agent` (none to with a person, or with a person to unattended), dropping an approval point, or clearing `reveal`. *(Proposed)*
- A breaking change gets a new major version of the contract. The old operation is marked *deprecated* (still served, being replaced) with a date by which it is retired. *(Proposed)*

The major, minor and patch meaning follows Semantic Versioning as a convention, not as a binding requirement. *Deprecated* maps to OKF `deprecated` with `superseded_by` ([guide 8](08-how-to-build.md), status table).

*Source: The Board, 17 December 2026 (Technical domain map, "What do the guidelines take from the backend and frontend ontology specifications?", point 5); this guide's "Use contract validation … to detect incompatible changes" (Established); evidence: `tech:rag/backend-business-ontology-specification` section 13. The agent-widening item is AI & Agent Engineering's (round 2).*

## Publish the ontology as a revision (Proposed)

When a product's runtime reads its ontology (the graph, its RDF export, a graph store or the tool catalog), or a product generates code from it, publish the ontology as a numbered revision through the product's own delivery pipeline:

1. **Resolve what the revision depends on** through the catalog before validating, and refuse a revision whose closure is incomplete. *(Proposed)*
2. **Generate every runtime artifact from the authored sources.** Never edit one by hand. Generated operation and permission facts and the decision definitions are released in the same revision as the rest. *(Proposed)*
3. **Validate the compiler's input model before the shapes.** Parse every authored record into strict typed models that refuse unknown fields and wrong types; then build the RDF and run the shapes. *(Proposed)*
4. **Validate the staged revision.** If the product derives facts, derive them in a separate graph and validate that view too. Check that no identifier (IRI, the web-style address each id gets in the RDF export) in use was removed or changed without a new major version of the export, and that no IRI contains personal data. *(Proposed)*
5. **Make the revision live only when every artifact it needs is ready,** by switching one pointer to it. Queries name the revision they use. *(Proposed)*
6. **A failed publication keeps the previous good revision live.** Rolling back is switching the pointer back. *(Proposed)*
7. **Rebuild after a change.** After a source deletion, a rule change or a mapping change, rebuild derived facts and projections; never serve a stale one for a decision that needs fresh evidence. *(Proposed)*
8. **The revision's manifest names** the ontology revision, the mapping version, the derivation versions, the generator and toolchain versions and, for a UI, the design-system version. It includes the traceability manifest. Generators read only a published revision, never a retrieval answer. *(Proposed)*

A check that crashed or timed out is reported as "could not run", never as findings and never as a pass ([guide 6](06-quality.md)). *(Proposed)*

*Source: The Board's decision of 14 December 2026 on the runtime orchestration proposal (Technical domain map, Decisions from review); evidence: `tech:rag/ontology-driven-ai-orchestration-v2`; this guide's "Keep the MCP catalog in sync" (Established). Items 1, 3 and 8 and the words "or a product generates code from it": The Board, 17 December 2026 (Technical domain map); rules 25 and 26; wording from Knowledge Engineering. The items were renumbered to take them in (old items 1 to 5 are now 2 and 4 to 7).*

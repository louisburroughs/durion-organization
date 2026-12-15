# 5. Contracts and MCP tools

Capture business intent, then make software obligations explicit. **The API contract is the backbone of the MCP tool catalog.**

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

## Document at the point of implementation (Established)

Every API operation, and its request and response objects, must carry comprehensive Swagger/OpenAPI documentation:

- the operation's **purpose** and **when to use it**;
- inputs and outputs, request and response **schemas**;
- **return codes** and **error conditions**;
- a detailed description, **up to eight sentences**, that tells both humans and models the business intent, how to choose this operation over others, and its limitations.

Keep annotations aligned with the actual capability and cross-domain contracts. The capability contract defines the intended obligation; OpenAPI describes its exposed interface.

## Generate the human and machine interfaces (Established)

From the same implementation metadata, generate:

- **Swagger UI**, for people to explore and test the API;
- **`OpenAPI.yaml`**, the machine-readable description.

Maintain **`permissions.yaml`**, listing the permissions each operation requires. Together, `OpenAPI.yaml` and `permissions.yaml` are the inputs for generating the tool catalog and recalibrating the MCP server.

## Keep the MCP catalog in sync (Established)

- Any change to an operation's behavior, contract, schema, permissions or suitability for a task must be reflected in its documentation and permission mapping.
- Regenerate the artifacts and **refresh the MCP catalog automatically** as part of the delivery pipeline.
- Where tools overlap, give clear guidance on which to use, so the model can pick the best one. Metadata improves selection but does not guarantee accuracy.
- **Enforce authorization at execution time.** Filtering the tool list is not a substitute for access control.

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
12. **Record each runtime choice in an ADR** (provider, store, reasoner, deployment, fallback), linked to the business decision it implements, with a build-or-buy record ([guide 8](08-how-to-build.md) step 22). *(Proposed)*

Data handling is not a design choice here. The curated catalog is proprietary ([guide 3](03-knowledge-authority.md#intellectual-capital-established)), so catalog content goes to a hosted AI provider only where Business Support's policy allows it. Three Business Support policies set the rules (The Board, 14 December 2026): [runtime access to a published ontology](../../ontologies/business-support/knowledge-catalog/policies/runtime-access-to-a-published-ontology.md), [data sent to a hosted AI provider](../../ontologies/business-support/knowledge-catalog/policies/data-sent-to-a-hosted-ai-provider.md) and [AI agent log retention](../../ontologies/business-support/knowledge-catalog/policies/ai-agent-log-retention.md). Business Support's security, privacy and retention policies bind the runtime as they are. *(Proposed)*

*Source: The Board's decision of 14 December 2026 on the runtime orchestration proposal (Technical domain map, Decisions from review); evidence: `tech:rag/ontology-driven-ai-orchestration-v2`. Items 4 and 5 extend this guide's Established authorization rule and the mode values in guide 8 step 14.*

*Proposed:* **A matching score is only a proposal.** A runtime that matches records by score attaches a match by itself only above a high threshold and when one candidate alone fits; a tie is never settled automatically. A hard disagreement (a different maker, say) rules a candidate out rather than lowering its score, and "view the review queue" and "decide a match" are separate permissions. *Source: EP-DOM-11, Technical catalog policy [engineering-principles-domain-modelling](../../ontologies/technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), approved as a standard by The Board on 15 December 2026.*

## Language independence (Proposed)

Java annotations are the current mechanism, not a requirement for every technology. Other languages may use native annotations, schema generation or specification-first workflows, as long as they produce equivalent `OpenAPI.yaml` and `permissions.yaml` artifacts. The Technical Team validates portable generators and mappings.

Proposed CI controls:

- reject missing or stale documentation and permission entries;
- verify contract compatibility;
- refresh the catalog against the deployed API version.

The Technical Team provides the generators and the pipeline tooling; each Product Team runs them in its own pipelines.

## Publish the ontology as a revision (Proposed)

When a product's runtime reads its ontology (the graph, its RDF export, a graph store or the tool catalog), publish the ontology as a numbered revision through the product's own delivery pipeline:

1. **Generate every runtime artifact from the authored sources.** Never edit one by hand. Generated operation and permission facts and the decision definitions are released in the same revision as the rest. *(Proposed)*
2. **Validate the staged revision.** If the product derives facts, derive them in a separate graph and validate that view too. Check that no identifier (IRI, the web-style address each id gets in the RDF export) in use was removed or changed without a new major version of the export, and that no IRI contains personal data. *(Proposed)*
3. **Make the revision live only when every artifact it needs is ready,** by switching one pointer to it. Queries name the revision they use. *(Proposed)*
4. **A failed publication keeps the previous good revision live.** Rolling back is switching the pointer back. *(Proposed)*
5. **Rebuild after a change.** After a source deletion, a rule change or a mapping change, rebuild derived facts and projections; never serve a stale one for a decision that needs fresh evidence. *(Proposed)*

A check that crashed or timed out is reported as "could not run", never as findings and never as a pass ([guide 6](06-quality.md)). *(Proposed)*

*Source: The Board's decision of 14 December 2026 on the runtime orchestration proposal (Technical domain map, Decisions from review); evidence: `tech:rag/ontology-driven-ai-orchestration-v2`; this guide's "Keep the MCP catalog in sync" (Established).*

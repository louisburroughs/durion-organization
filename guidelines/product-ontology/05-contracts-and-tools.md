# 5. Contracts and MCP tools

Capture business intent, then make software obligations explicit. **The API contract is the backbone of the MCP tool catalog.**

## Backend contracts (Established)

- **Capability contracts**, normally one per capability, define what a software module must deliver: inputs and outputs, preconditions, guarantees and error behavior.
- **Cross-domain contracts** define what information is exposed and required, the owning domain, permitted interactions and shared semantics.
- APIs and event contracts **realize** these agreements without imposing one domain's internal model on another.
- Link each contract to its capability, its Gherkin scenarios, the catalog rules it enforces, and any relevant ADRs or DDRs.
- Use contract validation to preserve behavior when a module is replaced and to detect incompatible changes.

Business meaning stays authoritative in the catalog. Contracts make that meaning enforceable at software boundaries.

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

## Language independence (Proposed)

Java annotations are the current mechanism, not a requirement for every technology. Other languages may use native annotations, schema generation or specification-first workflows, as long as they produce equivalent `OpenAPI.yaml` and `permissions.yaml` artifacts. The Technical Team validates portable generators and mappings.

Proposed CI controls:

- reject missing or stale documentation and permission entries;
- verify contract compatibility;
- refresh the catalog against the deployed API version.

The Technical Team provides the generators and the pipeline tooling; each Product Team runs them in its own pipelines.

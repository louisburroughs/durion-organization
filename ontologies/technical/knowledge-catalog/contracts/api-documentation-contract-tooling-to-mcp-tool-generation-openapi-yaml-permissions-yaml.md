---
id: tech:catalog/contract/api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml
status: accepted
steward: tech:role/api-contract-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/api-documentation-contract-tooling
  to: tech:subdomain/mcp-tool-generation
  carries: "OpenAPI.yaml, permissions.yaml"
  maps: [ontologies/technical/domain-models/context-map.md]
graph_nodes: [tech:subdomain/api-documentation-contract-tooling, tech:subdomain/mcp-tool-generation]
sources:
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - tech:catalog/capability/openapi-specification-generation
  - tech:catalog/contract/openapi-specification-generation
  - tech:catalog/capability/permissions-file-tooling
  - tech:catalog/contract/permissions-file-tooling
---

# API documentation & contract tooling to MCP tool generation, OpenAPI.yaml and permissions.yaml: cross-domain contract

Promises MCP tool generation releases of the OpenAPI generation tooling and the permissions file tooling, each saying what the file it produces or checks holds, so that the MCP generators can rely on `OpenAPI.yaml` and `permissions.yaml` as their inputs. Both sides are in the Technical Team, in different domains. The products' own files stay with their Product Teams and do not cross this link.

## Context-map link realized

- Technical Team context map, section 1, subdomain connections: "API documentation & contract tooling | MCP tool generation | OpenAPI.yaml, permissions.yaml | OpenAPI and permission files are the inputs to MCP generation" (`ontologies/technical/domain-models/context-map.md`).
- Domain coupling, between domains: "Knowledge Engineering, AI & Agent Engineering, Architecture & Standards → Delivery Practices & Tooling | Customer–supplier". That row runs from AI & Agent Engineering into Delivery Practices & Tooling, while this link runs the other way; no coupling row states the direction of this link (open question 2).

The link is inside one team, so only the Technical map shows it.

## Owner

API documentation & contract tooling (Technical Team, Delivery Practices & Tooling) owns the meaning of what crosses: what the generated `OpenAPI.yaml` holds and what the permissions file tooling checks. MCP tool generation (Technical Team, AI & Agent Engineering) is its customer and owns the generators that read the files (`tech:capability/mcp-tool-catalog-generation`). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capabilities: `tech:capability/openapi-specification-generation`, `tech:capability/permissions-file-tooling`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A release of the OpenAPI generation tooling | The tooling, with what it generates from and what the OpenAPI document holds | no | Once tested in a tools-development sandbox (`tech:catalog/contract/openapi-specification-generation`, precondition 1, guarantee 1) |
| A release of the permissions file tooling | The tooling, with what it checks and the permissions file format it expects | no | Once tested in a tools-development sandbox (`tech:catalog/contract/permissions-file-tooling`, precondition 1, guarantee 1). *Proposed:* Open: the format (open question 1) |
| That no release is available yet | That nothing has been made available | no | On asking |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* The MCP generators' requirements on the OpenAPI document | What the generators need the document to hold | no | Before a release that is to meet them. Open: not recorded (open question 1) |
| *Proposed.* The MCP generators' expected format of the permissions file | What the generators need the file to hold | no | Before a release that is to meet it. Open: not recorded (open question 1) |

The graph records both as the MCP generator maintainer's contribution to the two capabilities ("Requirements of the MCP generators on the generated OpenAPI.yaml"; "Format of permissions.yaml expected by the MCP generators").

## Permitted interactions

Kind of interface: *Proposed:* **customer–supplier** inside the Technical Team. Not an approval gate on any Product Team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| API documentation & contract tooling | Make releases available; say what the files hold and what is checked | Decide any permission a product's operation requires; run a team's pipeline or generation; build or release the MCP generators (OpenAPI specification generation, guarantees 2 and 5; Permissions file tooling, guarantees 2 and 4) |
| MCP tool generation | *Proposed:* Say what its generators need from the files; build its generators on a release | *Proposed:* Change what the generated document holds or what the tooling checks without this subdomain; run a team's pipeline or anything in production (Technical domain map, scope decisions) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* OpenAPI document | Technical (proposed term) | Proposed in this run's notes for the Technical glossary |
| *Proposed.* Permissions file | Technical (proposed term) | Proposed in this run's notes for the Technical glossary |
| MCP tool catalog | Product Team | Defined there; the Technical glossary only refers to it |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A release is asked for before one has been made available | `tech.not-ready.openapi-generation-tooling-not-released`, `tech.not-ready.permissions-file-tooling-not-released` | Waits for, or asks for, a release |
| *Proposed.* A release is to state the permissions file format and the format is not agreed | `tech.undecided.permissions-file-format-not-agreed` | Both sides stop and raise the open question |
| API documentation & contract tooling is asked through this link to decide a product's permissions or run a team's generation | `tech.declined.outside-api-contract-tooling` | The Product Team decides in its own capabilities |

## Links

- Capability contracts on each side: [`openapi-specification-generation.md`](openapi-specification-generation.md), [`permissions-file-tooling.md`](permissions-file-tooling.md). MCP tool generation side: [`mcp-tool-catalog-generation.md`](mcp-tool-catalog-generation.md).
- Specifications: [`../specifications/openapi-specification-generation.feature`](../specifications/openapi-specification-generation.feature), [`../specifications/permissions-file-tooling.feature`](../specifications/permissions-file-tooling.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); guide 5 (`guidelines/product-ontology/05-contracts-and-tools.md`), "Together, OpenAPI.yaml and permissions.yaml are the inputs for generating the tool catalog" (*Established*).
- Decisions: Technical domain map, Delivery Practices & Tooling; AI & Agent Engineering, MCP tool generation; scope decisions "DevOps, CI/CD & reliability" and "Production operations".

## Open questions

1. What the MCP generators require of the OpenAPI document and the permissions file, and how the two subdomains agree it, is not recorded. Needs agreement from `tech-ai-agent-engineering`.
2. The domain-coupling table states no pattern for Delivery Practices & Tooling to AI & Agent Engineering; this contract treats the link as customer–supplier with this subdomain as supplier, *Proposed*.
3. Whether a fault in either tooling is notified to MCP tool generation, or back, is not recorded.

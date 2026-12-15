---
id: tech:catalog/capability/permissions-file-tooling
status: accepted
steward: tech:role/api-contract-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/permissions-file-tooling]
sources:
  - ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling, API documentation & contract tooling; AI & Agent Engineering, MCP tool generation; purpose; scope decisions "DevOps, CI/CD & reliability", "Security, identity & compliance" and "Production operations")
  - ontologies/technical/domain-models/context-map.md (API documentation & contract tooling to MCP tool generation, "OpenAPI.yaml, permissions.yaml"; domain coupling)
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/capability/openapi-specification-generation
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-032)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126)
---

# Permissions file tooling

Provides tooling that keeps `permissions.yaml` alongside the OpenAPI document as input to MCP tool generation.

## Where it sits

API documentation & contract tooling subdomain, Delivery Practices & Tooling domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) The graph relates it to MCP tool generation (AI & Agent Engineering) as the "destination of permissions.yaml as generator input", and the Technical context map carries "OpenAPI.yaml, permissions.yaml" from this subdomain to MCP tool generation. The graph records this capability with `basis: proposal`: the domain map names generation of `OpenAPI.yaml` in this subdomain but not `permissions.yaml`, which it names only as an input of MCP tool generation.

Which permissions an operation requires is decided in the Product Team's own Permissions catalog maintenance (`pt:capability/permissions-catalog-maintenance`, Contracts & MCP tool catalog: "AI can derive required permissions from the contracts; permissions control access, so a role holder approves every change"). This capability provides tooling only; it decides no permission.

## Roles

- Accountable: API contract steward (`tech:role/api-contract-steward`).
- Contributing: MCP generator maintainer (`tech:role/mcp-generator-maintainer`), for the "format of permissions.yaml expected by the MCP generators".
- When a Product Team uses the tooling: its Contract and tool curator and Product engineer (`pt:role/contract-and-tool-curator`, `pt:role/product-engineer`; `pt:journey/existing-product-ontology-build`, stage 19; `pt:journey/agent-tool-exposure-request`, stage 2).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: "Keeping permissions.yaml in step with the OpenAPI document is a scripted generation and consistency check."

## Starts when

- The tooling is to be built or revised: a team starts generating its OpenAPI document (`tech:journey/openapi-generation-onboarding`, stage 2), or the MCP generators' input format changes (`tech:journey/mcp-generator-release`, stage 1; `tech:journey/mcp-catalog-refresh-setup`, stage 1).
- A Product Team uses the tooling on its own files: when it aligns existing API documentation and permissions (`pt:journey/existing-product-ontology-build`, stage 19), defines a new tool's permissions (`pt:journey/agent-tool-exposure-request`, stage 2), or when an agent's or service's access is scoped against the permissions catalog (`bss:journey/agent-and-service-identity-lifecycle`, stage 2).

## Ends when

A release of the permissions file tooling, saying what it checks and what the permissions file must hold for the MCP generators, is available (*Proposed:* "a release of the permissions file tooling"); or, when a team uses it, the team knows where its `permissions.yaml` and its OpenAPI document are out of step and has entries proposed for operations that have none (*Proposed:* "permissions file findings").

## Exceptions

Settled by recorded decisions or *Established* guidelines:

- The Technical Team runs no team's pipeline and nothing in production ([policy](../policies/tools-development-sandboxes-are-non-production.md); Technical domain map, scope decisions; guide 5).
- `permissions.yaml` lists the permissions each operation requires and, with `OpenAPI.yaml`, is an input for generating the tool catalog; any change to an operation's permissions must be reflected in its permission mapping (guide 5, "Generate the human and machine interfaces" and "Keep the MCP catalog in sync", *Established*).
- The tooling decides no permission and approves no change to a team's permissions file: that sits in the team's Permissions catalog maintenance, where a role holder approves every change (Product Team graph, candidate mode).
- Security, identity and compliance policy sits with Business Support (Technical domain map, scope decision "Security, identity & compliance"); the tooling applies no access policy of its own.
- The tooling reaches a Product Team only on the row "pipeline tooling, CI checks", to DevOps (open register 2, Q-126, extending tech2-032; Open questions, 1, closed).

Not settled; each is an open question:

- The format of `permissions.yaml` the MCP generators expect (Open questions, 2).
- What a proposed entry for an operation with no permission holds (Open questions, 3).
- Which capability's check fails an out-of-step file (EP-SEC-06 requires one to; Open questions, 4).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- Product-ontology guide 5, "Generate the human and machine interfaces", "Keep the MCP catalog in sync" and "Enforce authorization at execution time" (*Established*). No catalog entry restates them.
- [Engineering principles: security](../policies/engineering-principles-security.md) (Technical Team, accepted), EP-SEC-06.

## Used by

- `pt:journey/existing-product-ontology-build`, stage 19, "Alignment of existing API documentation and permissions".
- `pt:journey/agent-tool-exposure-request`, stage 2, "Definition of the tool's permissions".
- `bss:journey/agent-and-service-identity-lifecycle`, stage 2, "Scoping of access against the permissions catalog".
- `tech:journey/openapi-generation-onboarding`, stage 2, "Configuration of generation tooling".
- `tech:journey/mcp-generator-release`, stage 1, "Intake of the input contracts".
- `tech:journey/mcp-catalog-refresh-setup`, stage 1, "Check of generator inputs".

## Specification

[`../specifications/permissions-file-tooling.feature`](../specifications/permissions-file-tooling.feature)

## Contract

[`../contracts/permissions-file-tooling.md`](../contracts/permissions-file-tooling.md) (draft). The release crosses to MCP tool generation on [`api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml`](../contracts/api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml.md) (draft).

## Open questions

1. **The route to Product Teams.** *Closed* (open register 2, Q-126, extending tech2-032; confirmed by The Board on 10 December 2026), as for OpenAPI specification generation: a release of the tooling reaches Product Teams only on the row "pipeline tooling, CI checks" (CI/CD practices & pipeline tooling to DevOps, `pt:subdomain/devops`), and DevOps takes it into the team's pipeline; the findings stay with the team; no row is drawn from API documentation & contract tooling to Contracts & MCP tool catalog or to Product engineering. The route to Business Support stays open (open question 6).
2. **The format of `permissions.yaml`.** The graph makes the MCP generator maintainer a contributor for the format the generators expect; no record states the format or how it is agreed between the two subdomains. Needs agreement from `tech-ai-agent-engineering`.
3. **Proposed entries.** The graph's mode reason speaks of "scripted generation"; what a generated entry for an operation without a permission holds (the operation only, or a permission derived from something) is not recorded. Deriving permissions from the contracts is the Product Team's AI-led capability, so the tooling cannot fill the permission in on its own reading of the sources.
4. **Rejection of an out-of-step file.** Whether a team's pipeline rejects a permissions file that does not match the OpenAPI document sits with Documentation and permissions checks (`tech:capability/documentation-and-permissions-checks`, CI/CD practices & pipeline tooling), and EP-SEC-06 (approved) requires the pipeline to fail on such a file. Here the tooling reports and rejects nothing.
5. **Security-policy check of the permission mapping.** The Technical journey map records that no capability checks a generated catalog's permission mapping against Business Support's security policy (`tech:journey/mcp-generator-release`, stage 3, gap), and the Business Support journey map that no security policy specific to agent identities and permissions is described (`bss:journey/agent-and-service-identity-lifecycle`, stage 2, gap). This tooling checks only that the file and the OpenAPI document are in step.
6. **Business Support's use.** In `bss:journey/agent-and-service-identity-lifecycle`, stage 2, Access provisioning scopes access against the permissions catalog with this tooling; no context-map row carries the tooling or a team's permissions file to Identity & access management.
7. **Access capabilities and lexicon.** The journey records that no capability covers access capabilities (job-shaped bundles of permissions) or the generated lexicon that guide 8 proposes (`pt:journey/existing-product-ontology-build`, stage 19, gap). Whether this tooling would assemble them is not recorded.

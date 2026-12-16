---
id: tech:catalog/contract/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators
status: accepted
steward: tech:role/mcp-generator-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/mcp-tool-generation
  to: pt:subdomain/contracts-mcp-tool-catalog
  carries: "MCP generators"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/mcp-tool-generation, pt:subdomain/contracts-mcp-tool-catalog]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/technical/domain-models/journey-map.md, ontologies/product-team/knowledge-graph/graph.yaml, guidelines/product-ontology/README.md, guidelines/product-ontology/05-contracts-and-tools.md, tech:catalog/capability/mcp-tool-catalog-generation, tech:catalog/specification/mcp-tool-catalog-generation, tech:catalog/contract/mcp-tool-catalog-generation, tech:catalog/policy/tools-development-sandboxes-are-non-production, "ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1, 4 and 8; Architecture & Standards 10)", "ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)", tech:catalog/contract/generator-fault-notification, pt:catalog/contract/mcp-catalog-generation, pt:catalog/contract/agent-tool-exposure]
---

# MCP tool generation to Contracts & MCP tool catalog, MCP generators: cross-domain contract

Promises every Product Team released MCP generator versions it runs itself to turn its own `OpenAPI.yaml` and `permissions.yaml` into its own MCP tool catalog, made available once and used because they help; and promises that nothing on this link generates, holds, changes or approves a team's catalog, decides which tools its agent gets, or requires anything of the team.

## Context-map link realized

- Technical Team context map, section 4, Product Teams: "MCP tool generation | MCP generators | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: "Contracts & MCP tool catalog | MCP generators | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses identically and agree on its direction. The Technical map names no Product Team subdomain; the receiving subdomain is taken from the Product Team map, and agrees with the graph ("destination of the generators; ownership of the resulting catalog").

## Owner

MCP tool generation (Technical Team, AI & Agent Engineering) owns the meaning of the generators: what a version reads and what it produces. Contracts & MCP tool catalog (Product Team, Product Ontology) is its customer and owns its contracts, its `permissions.yaml`, its generated catalog and which tools its agent is given. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability written so far: `tech:capability/mcp-tool-catalog-generation`. Whether notices of a faulty generator (Generator fault notification, same subdomain) travel the same row is open ([`generator-fault-notification.md`](generator-fault-notification.md), open question 4).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A released generator version | A generator a team runs to turn its `OpenAPI.yaml` and `permissions.yaml` into its MCP tool catalog | no | Once the MCP generator maintainer has approved its release (`tech:catalog/contract/mcp-tool-catalog-generation`, guarantee 3); MCP tool generation approves the build and the release, and every released version is entered in the one register (open question 2) |
| What the version reads and produces | The input formats it reads and what each generated tool carries: its description from the API documentation and its permission from `permissions.yaml`. An operation that lacks documentation or a `permissions.yaml` entry is left out of the catalog and reported, without stopping the team's delivery (decisions-steward-survey, AI & Agent Engineering 4) | no | With each released version (same contract, guarantees 1 and 2) |

## Required

Nothing. The link is "Out to the team" in the Technical map and "Into the Product Team" in the Product Team map. A team needs no request to take a version, and nothing of its files or its catalog is required on this link (open question 3).

## Permitted interactions

Kind of interface: a service offered once to every team (*Proposed:* an **open host service** under the Technical context map's design principle 2; section 2 names no coupling row for AI & Agent Engineering → Product Teams, open question 4). It is never an approval gate (context-map design rules), and it is not a published constraint: only standards approved by the Management Team's Standards subdomain and Business Support's security and privacy policies bind a team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| MCP tool generation | Make released versions available; say what each reads and produces | Run a generator for a product or in production; generate, hold, change or approve a team's catalog; set or assume a permission; decide which tools a product's agent is given; require a team to use a version; pass on an unreleased version |
| Contracts & MCP tool catalog | Take a version or not; run it in its own pipeline on its own files; decide which tools its agent is given and what each requires | Nothing on this link binds the team; whether using a generator becomes required is a matter for the standards path, not this link |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| MCP tool catalog | Product Team | In the glossary (candidate term) |
| MCP generator | Technical Team | In the glossary (draft) |
| API documentation | Product Team | In the glossary (candidate term) |
| permissions.yaml | Product Team | In the glossary (candidate term) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A team asks for a version and none has been released | `tech.not-found.generator-version-not-found` | Waits for, or asks for, a release |
| A version would be passed to a team before the MCP generator maintainer has approved its release | `tech.not-ready.generator-release-not-approved` | Nothing reaches the team; nothing changes for it |
| The Technical Team is asked through this link to run a generator, generate or change the team's catalog, decide its agent's tools, set a permission or require a version | `tech.declined.outside-mcp-tool-catalog-generation` | Generates and exposes its own catalog (MCP catalog generation, Agent tool exposure, Permissions catalog maintenance) |

## Links

- Capability contracts on each side: [`mcp-tool-catalog-generation.md`](mcp-tool-catalog-generation.md). Product Team: MCP catalog generation (`pt:capability/mcp-catalog-generation`) runs the generator; Agent tool exposure (`pt:capability/agent-tool-exposure`) decides the tools; contracts [`mcp-catalog-generation.md`](../../../product-team/knowledge-catalog/contracts/mcp-catalog-generation.md) and [`agent-tool-exposure.md`](../../../product-team/knowledge-catalog/contracts/agent-tool-exposure.md).
- Specifications: [`../specifications/mcp-tool-catalog-generation.feature`](../specifications/mcp-tool-catalog-generation.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md); guidelines rule 8 and guide 5 (Established).
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); scope decision "Production operations".

## Open questions

1. Needs agreement from `pt-product-ontology`: the Product Team side is stated only as its context map and graph state it.
2. **Release route.** Decided: MCP tool generation, the owning capability, approves the build and the release of a generator version; every released version is entered in the one register in Reusable frameworks & components; only an item the Technical Team agrees is a shared component products embed is released through Component maintenance and release (decisions-steward-survey, AI & Agent Engineering 1 and 8, as amended in review; Architecture & Standards 10). This row is therefore the route a released version takes. `tech.undecided.generator-release-route-not-decided` and `tech.undecided.missing-permission-entry-handling-not-defined` are no longer raised here (open-register-2 CONFIRMATIONS point 16). The graph no longer carries a gap at stage 5 of `tech:journey/mcp-generator-release` (checked 10 December 2026).
3. **What comes back.** The row runs one way; a team that finds a generator wrong starts `tech:journey/generator-fault-correction`, and no row is recorded for the report.
4. **Coupling pattern.** Section 2 of the Technical context map records "open host service" for Knowledge Engineering, Experimentation & Innovation and Delivery Practices & Tooling to Product Teams, not for AI & Agent Engineering; this contract relies on design principle 2.

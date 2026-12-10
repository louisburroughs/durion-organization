---
id: tech:catalog/capability/mcp-tool-catalog-generation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/mcp-tool-catalog-generation]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, MCP tool generation; Delivery Practices & Tooling, CI/CD practices & pipeline tooling and API documentation & contract tooling; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Production operations")
  - ontologies/technical/domain-models/context-map.md (section 1, "API documentation & contract tooling | MCP tool generation | OpenAPI.yaml, permissions.yaml" and "MCP tool generation | CI/CD practices & pipeline tooling | tool-catalog refresh"; section 2, AI & Agent Engineering shared kernel; section 3, Specification bodies; section 4, "MCP tool generation | MCP generators | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Contracts & MCP tool catalog | MCP generators | Into the Product Team")
  - ontologies/technical/domain-models/journey-map.md (Releasing an MCP tool catalog generator; Taking up a change to the MCP specification)
  - ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stages 19 and 20)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, roles and journeys; basis "map"; none agreed)
  - ontologies/product-team/knowledge-graph/graph.yaml (pt:capability/mcp-catalog-generation and pt:capability/agent-tool-exposure, candidates)
  - guidelines/product-ontology/README.md (rule 8, Established)
  - guidelines/product-ontology/05-contracts-and-tools.md (Generate the human and machine interfaces; Keep the MCP catalog in sync; Established. Language independence; Proposed)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/capability/mcp-specification-tracking
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 19)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-052)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-79, tech3-062; mgmt3-035, A2; tech3-025)
---

# MCP tool catalog generation

Provides portable generators that turn OpenAPI and `permissions.yaml` files into a product's MCP tool catalog (graph description). It writes, maintains and releases the generators; it runs them for no product, and it holds, changes and decides nothing in any product's tool catalog.

## Where it sits

Subdomain **MCP tool generation**, in the Technical Team's **AI & Agent Engineering** domain ("Portable generators that turn OpenAPI and `permissions.yaml` into the MCP tool catalog, and validation of generators for other languages"). The subdomain says where the responsibility sits; it does not act.

- **API documentation & contract tooling** (Delivery Practices & Tooling): the source of the inputs. "API documentation & contract tooling | MCP tool generation | OpenAPI.yaml, permissions.yaml | OpenAPI and permission files are the inputs to MCP generation" (Technical context map, section 1; graph: "source of OpenAPI.yaml and permissions.yaml as generator inputs").
- **CI/CD practices & pipeline tooling** (Delivery Practices & Tooling): "MCP tool generation | CI/CD practices & pipeline tooling | tool-catalog refresh". Packaging the generators as a pipeline step is the separate capability *Tool-catalog refresh in pipelines*.
- **Same subdomain:** *MCP specification tracking* proposes generator updates from changes to the MCP specification; *Generator validation for other languages* checks generators written for other languages.
- **Product Teams:** the generators go out on "MCP tool generation | MCP generators | Out to the team" (Technical context map, section 4), received in **Contracts & MCP tool catalog** ("Into the Product Team", Product Team context map; graph: "destination of the generators; ownership of the resulting catalog"). Cross-domain contract: [`mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators.md`](../contracts/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators.md).
- **External party:** Specification bodies OpenAPI · MCP · OKF ("MCP specification | Into the Technical Team"), through an anti-corruption layer (Technical context map, section 3), by way of MCP specification tracking.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** MCP generator maintainer (`tech:role/mcp-generator-maintainer`): "the portable generators that turn OpenAPI and permissions.yaml into the MCP tool catalog".
- **Contributing:** none recorded in the graph.
- **Named in this journey's stage 20** (`pt:journey/existing-product-ontology-build`): Contract and tool curator and Product engineer (Product Team), and the MCP generator maintainer.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "AI writes and maintains the generators and a role holder approves each release; the generators themselves run as code." This entry takes the accountable role, the MCP generator maintainer, as the role holder who approves a release.

## Starts when

- In this journey, stage 20, "Generation of the MCP tool catalog", after stage 19, "Alignment of existing API documentation and permissions" (API documentation, Permissions catalog maintenance, OpenAPI specification generation, Permissions file tooling): the Product Team generates its catalog with MCP catalog generation and decides its agent's tools with Agent tool exposure, using a released generator version.
- In `tech:journey/mcp-generator-release`, stage 2, "Building of the generator": "A need for a new generator, a new generator feature or a revision of the input formats" (trigger).
- In `tech:journey/mcp-specification-change-uptake`, stage 3, "Update and validation of the generators", after MCP specification tracking has assessed a specification change.

## Ends when

The generator version has passed the test of its permission mapping against the approved standard's rules, the MCP generator maintainer has approved its release, it is entered in the one register in Reusable frameworks & components, and it is available to Product Teams on the "MCP generators" link; or the test failed or the maintainer declined it, and it is not released (decisions-steward-survey, AI & Agent Engineering 1, 3 and 8). In this journey the capability's part ends when the team has a released version to run; generating, owning and exposing its catalog are the team's (stage 20).

## Exceptions

Settled by a recorded decision, a domain or context map, the graph (candidate), a guideline or a catalog rule:

- **The inputs are OpenAPI.yaml and permissions.yaml.** "Together, `OpenAPI.yaml` and `permissions.yaml` are the inputs for generating the tool catalog" (guide 5, Established); every API operation carries complete OpenAPI documentation and a `permissions.yaml` entry, and the MCP catalog is regenerated from them automatically (rule 8, Established).
- **No permission is assumed.** A tool's permission comes from `permissions.yaml`; "Filtering the tool list is not a substitute for access control" and authorization is enforced at execution time (guide 5, Established).
- **An incomplete operation is left out and reported.** A generator leaves out an operation that lacks documentation or a `permissions.yaml` entry, names it and marks the catalog incomplete, without stopping the team's delivery (decisions-steward-survey, AI & Agent Engineering 4; Product Team decisions-steward-survey, Product Ontology 8; rule 8 Established, CI rejection under rule 14 stays Proposed).
- **A written generator is not a released one.** No version goes to teams until the owning capability, here through the MCP generator maintainer, has approved its build and its release; a failed validation or packaging withdraws the approval (decisions-steward-survey, AI & Agent Engineering 8; graph mode reason). Every released version is entered in the one register in Reusable frameworks & components, with the teams that adopted it (AI & Agent Engineering 1). Only if the Technical Team agrees that a generator is a shared component products embed is it released through Component maintenance and release instead.
- **The permission mapping is tested before release.** An approved standard sets the permission-mapping rules; each generator version is tested against them before release, and release waits on the test. A mapping that grants more than `permissions.yaml` allows is referred to Business Support's Data Management & Security (decisions-steward-survey, AI & Agent Engineering 3).
- **Built and tested only in the Technical Team's tools-development sandboxes** ([policy](../policies/tools-development-sandboxes-are-non-production.md); `tech:journey/mcp-generator-release`, stage 4).
- **The team runs it and owns the result.** The Technical Team runs nothing in production (Technical domain map, purpose and scope decision "Production operations"); the Product Team generates its own catalog ("Generate the product's MCP tool catalog from its contracts and permissions, using the Technical Team's generators", `pt:capability/mcp-catalog-generation`) and decides which capabilities are exposed as tools to its agent (`pt:capability/agent-tool-exposure`). The catalog is the team's (graph: "ownership of the resulting catalog").
- **It binds no team.** A released version is offered; only standards approved by the Management Team's Standards subdomain bind (Technical domain map, "Demonstrate, don't police").
- **Not here:** packaging the generators as a pipeline step (*Tool-catalog refresh in pipelines*); validating generators written for other languages (*Generator validation for other languages*); tracking the MCP specification (*MCP specification tracking*); generating `OpenAPI.yaml` and keeping `permissions.yaml` (API documentation & contract tooling).

Not settled; each is an open question:

- No standard setting the permission-mapping rules has been approved yet, so no version can pass the test; its proposed content is P-79's six rules (Open questions 2).
- By which rows the register entry and the referral to Business Support travel (Open questions 3).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- Product ontology guidelines, [rule 8](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page) and guide 5, "Generate the human and machine interfaces" and "Keep the MCP catalog in sync" (Established); guide 5, "Language independence" (Proposed). No catalog entry.
- Technical domain map, purpose and scope decision "Production operations". No catalog entry.
- Business Support's security and privacy policies bind the Technical Team's tooling (Technical context map, design principle 2); which of them bears on a permission mapping is not recorded here.
- No law is stated here.

## Used by

- `pt:journey/existing-product-ontology-build`, "Building the ontology of an existing product", stage 20. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/mcp-generator-release` (stage 2; and stage 3, "Check of the permission mapping", once the steward applies Q-119), `tech:journey/mcp-specification-change-uptake` (stage 3), `tech:journey/generator-fault-correction` (stage 5), `tech:journey/agent-control-tooling-release` (stage 3), `pt:journey/agent-tool-exposure-request` (stage 5) and `pt:journey/initial-ontology-establishment` (stage 17).

## Specification

[`../specifications/mcp-tool-catalog-generation.feature`](../specifications/mcp-tool-catalog-generation.feature)

## Contract

[`../contracts/mcp-tool-catalog-generation.md`](../contracts/mcp-tool-catalog-generation.md) (draft). Cross-domain: [`../contracts/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators.md`](../contracts/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators.md) (draft), for the "MCP generators" row.

## Personal data

None is needed. A generator reads the descriptions and permission entries of a product's operations, not the data they handle. Whether an operation touches personal data is the team's to record.

## Open questions

1. **An operation with no permissions entry.** Decided: the generator leaves it out and reports it without stopping delivery (decisions-steward-survey, AI & Agent Engineering 4). To whom the report goes beyond the team running the generator is not recorded.
2. **Security check before release.** Decided: MCP tool generation tests each version against the permission-mapping rules of an approved standard, and release waits on it (decisions-steward-survey, AI & Agent Engineering 3). Decided (second confirmation cycle, 10 December 2026, Q-119 option B; The Board, C-30): the edge `mcp-tool-catalog-generation` `precedes` `security-policy-incorporation` is removed and not redrawn, and no `requires` edge goes to it; the dependency is stated where it binds, in contract precondition 4 and `tech.not-ready.permission-mapping-standard-not-approved` (only Standards approves the standard). Stage 3 of `tech:journey/mcp-generator-release` uses this capability (the test runs there); Security policy incorporation leaves the stage; Business Support's `bss:capability/security-policy-and-standards` stays, supplying only the published security policies, and checks no mapping, approves no generator version and signs off no release (`bss-data-management-security`, round 3). Decided (P-79, third open register, tech3-062; draft): the content the Technical Team proposes for the standard is six rules: a tool exists only for an operation with a permission entry; it carries exactly that permission; an approval the operation needs stays; no agent-callable tool where the entry says "no agent"; the personal-data flag is carried; and any widening is a failed test. Still open: Standards has not approved the standard (the proposal goes through Technical standards); and whether this capability `requires` `mgmt:capability/standards-publication-and-versioning` (mgmt3-035, A2: "no edge" and that edge both have every consent; the record does not say which was chosen; under "no edge", the contract must record which standard version a release was tested against). Decided (tech3-025, The Board to confirm): `tech:role/standards-proposer` leaves stage 3 of `tech:journey/mcp-generator-release`, whose roles become the MCP generator maintainer and `bss:role/security-risk-architect` (contributor); the stage name stays.
3. **Who releases.** Decided: the owning capability approves the build and the release, and every released version is entered in the one register (decisions-steward-survey, AI & Agent Engineering 8 and 1). Still open: the graph's stage 5 of `tech:journey/mcp-generator-release` still uses Component maintenance and release, and no context-map row carries the register entry (the referral to Business Support's Security operations & incident response and the hand-over of `permissions.yaml` and the access capabilities to Identity & access management are decided as rows, open-register tech-052, still to be drawn in both maps). Needs agreement from `tech-architecture-standards`.
4. **How the team's exposure decision reaches the generator.** Agent tool exposure decides which capabilities become tools; whether that decision reaches the generator through `permissions.yaml`, another input or the generated catalog's later filtering is not recorded. Needs agreement from `pt-product-ontology`.
5. **The MCP specification itself is not in the RAG.** What the published specification requires of a tool description is not held as evidence.
6. **Role question, parked:** who holds the MCP generator maintainer role is a role question for the Management domain map's open questions.

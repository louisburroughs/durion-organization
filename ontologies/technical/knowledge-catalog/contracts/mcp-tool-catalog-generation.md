---
id: tech:catalog/contract/mcp-tool-catalog-generation
status: accepted
steward: tech:role/mcp-generator-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/mcp-tool-catalog-generation
graph_nodes: [tech:capability/mcp-tool-catalog-generation]
sources:
  - tech:catalog/capability/mcp-tool-catalog-generation
  - tech:catalog/specification/mcp-tool-catalog-generation
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/mcp-specification-tracking
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/product-team/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 19)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-052)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-79, tech3-062; mgmt3-035, A2; tech3-025)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-052)
  - tech:catalog/contract/mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault
---

# MCP tool catalog generation: capability contract

Promises every Product Team that uses it that a released generator version turns its product's `OpenAPI.yaml` and `permissions.yaml` into its MCP tool catalog without assuming any permission, that a version is released only once the MCP generator maintainer has approved it, and that the team runs the generator and owns the catalog; and promises every team that the Technical Team runs no generator for any product and binds no team. Written for `pt:journey/existing-product-ontology-build`, stage 20. The names "generator version awaiting release" and "released generator version" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The input formats | What an `OpenAPI.yaml` and a `permissions.yaml` hold, as the generator reads them | API documentation & contract tooling (context-map row "OpenAPI.yaml, permissions.yaml"; `tech:journey/mcp-generator-release`, stage 1) | no | always |
| The need for a version | A new generator, a new feature, a revision of the input formats, or a generator update proposed from a change to the MCP specification | `tech:journey/mcp-generator-release` trigger; MCP specification tracking (same subdomain, `tech:catalog/contract/mcp-specification-tracking`) | no | to write a version |
| A ready sandbox | That a tools-development sandbox is set up for testing the version | Tools-development sandboxes (Sandbox provisioning; `tech:journey/mcp-generator-release`, stage 4). *Proposed:* Open: no context-map row from that subdomain to this one | no | to test |
| The permission-mapping rules | The rules an approved standard sets for how a generator maps `permissions.yaml` to tools | Technical standards, once Standards has approved them (decisions-steward-survey, AI & Agent Engineering 3). The content to propose is set by P-79 (third open register, tech3-062): six rules (a tool exists only for an operation with a permission entry; it carries exactly that permission; an approval the operation needs stays; no agent-callable tool where the entry says "no agent"; the personal-data flag is carried; any widening is a failed test). Open: Standards has not approved the standard (entry, open question 2) | no | to release |
| The approval or the decline | The MCP generator maintainer's finding that a tested version may be released, or may not | MCP generator maintainer (`tech:role/mcp-generator-maintainer`) | no | always, before release |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A generator version awaiting release | A version written with AI and tested in a sandbox; it goes nowhere yet | MCP generator maintainer | no |
| The released generator version | The version Product Teams may run to generate their own MCP tool catalog | Contracts & MCP tool catalog (Product Team), by the "MCP generators" row; CI/CD practices & pipeline tooling, by the "tool-catalog refresh" row | no |
| That no version is released | That the release was declined, the permission-mapping test failed, or the approval was withdrawn after a failed validation or packaging | MCP generator maintainer | no |
| The register entry of a released version | The generator version released, for the one register with the teams that adopt it | Reusable frameworks & components (decisions-steward-survey, AI & Agent Engineering 1), on the context-map row "released versions for the one register; adopting teams back" | no |
| The referral of an over-granting mapping | That a version's mapping grants more than `permissions.yaml` allows | Business Support's Security operations & incident response (decisions-steward-survey, AI & Agent Engineering 3; open-register tech-052, widened by tech4-052; context-map row "Referral of a security-relevant generator fault (P-14), an over-granting mapping among them"; cross-domain contract `mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault`). A second hand-over carries `permissions.yaml` and the access capabilities to Identity & access management (same decision; context-map row "`permissions.yaml` and the access capabilities, to Identity & access management") | no |
| The report of operations left out | Which operations the generator left out for lacking documentation or a `permissions.yaml` entry, each named, with the catalog marked incomplete | The Product Team running the generator, in its own pipeline (decisions-steward-survey, AI & Agent Engineering 4; Product Team decisions-steward-survey, Product Ontology 8) | no |

## Preconditions

1. To write a version: the input formats are given by API documentation & contract tooling (context-map row; `tech:journey/mcp-generator-release`, stage 1 before stage 2).
2. To test a version: a tools-development sandbox is ready (sandbox policy; same journey, stage 4).
3. To release: a version exists and has been tested in a tools-development sandbox (specification, first scenario, Given; same journey, stage 4 before stage 5).
4. To release: the version's permission mapping has passed the test against the permission-mapping rules of an approved standard (decisions-steward-survey, AI & Agent Engineering 3; specification, "Release waits on the permission-mapping test against the approved standard"). Open: the standard is not approved yet; its proposed content is P-79 (third open register).

## Guarantees

1. A released version turns a product's `OpenAPI.yaml` and `permissions.yaml` into the product's MCP tool catalog, each tool described from the API documentation and carrying the permission `permissions.yaml` lists for its operation ("A released generator turns a product's OpenAPI.yaml and permissions.yaml into its MCP tool catalog"; guide 5 and rule 8, Established).
2. No tool carries a permission the generator assumed; an operation lacking documentation or a `permissions.yaml` entry is left out of the catalog and reported by name, the catalog is marked incomplete, and the generator does not stop the team's delivery (Product Ontology 8; "No tool is given an assumed permission"; "An operation lacking documentation or a permissions entry is left out and reported without stopping delivery"; guide 5, "Enforce authorization at execution time", Established; decisions-steward-survey, AI & Agent Engineering 4).
3. A version is released to Product Teams only once the MCP generator maintainer has approved it; a declined version is not released ("A generator version reaches Product Teams only once the MCP generator maintainer approves its release"; graph mode reason).
4. The Product Team runs the generator and owns the resulting catalog; the Technical Team runs it for no product and in no production environment, decides nothing about which tools a product's agent is given, and requires no team to use the release ("The team, not the Technical Team, runs the generator and owns the catalog"; Technical domain map, purpose and scope decision; graph relation to Contracts & MCP tool catalog; sandbox policy).
5. A generated catalog is not access control: the product checks authorization when a tool is called ("A generated catalog is not access control"; guide 5, Established).
6. No version is released until its permission mapping has passed the test against the approved standard's rules; a mapping that grants more than `permissions.yaml` allows is not released and is referred to Business Support's Data Management & Security ("Release waits on the permission-mapping test against the approved standard"; "A mapping that grants more than permissions.yaml allows is referred to Business Support"; decisions-steward-survey, AI & Agent Engineering 3).
7. The owning capability approves the build and the release; a failed validation or packaging withdraws the approval, and the version is not offered as released ("A failed validation or packaging withdraws the approval"; decisions-steward-survey, AI & Agent Engineering 8).
8. Every released version is entered in the one register of recommendations and adoptions, with the teams that adopt it ("A released version is entered in the one register"; decisions-steward-survey, AI & Agent Engineering 1).

## Error behaviour

`tech.not-ready.tooling-sandbox-not-ready` exists; the other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A version is to be written and the input formats are not given | `tech.not-ready.generator-input-formats-not-given` | Nothing is written on assumed formats (precondition 1) | Has API documentation & contract tooling give the formats |
| A version is to be tested and no tools-development sandbox is ready | `tech.not-ready.tooling-sandbox-not-ready` | Nothing is tested anywhere else (precondition 2) | Asks the Sandbox steward for a sandbox and tries again |
| A version is to be released before it has been tested in a sandbox | `tech.not-ready.generator-version-not-tested` | It is not released (precondition 3) | Tests it first |
| A version is to be released, or relied on, before the MCP generator maintainer has approved it | `tech.not-ready.generator-release-not-approved` | It goes nowhere (guarantee 3) | Puts the version to the MCP generator maintainer |
| The MCP generator maintainer declines a version | `tech.declined.generator-release-not-accepted` | It is not released; a version released earlier is unchanged (guarantee 3) | Changes the version and proposes it again |
| *Proposed.* A version is to be released, declined or read and none exists | `tech.not-found.generator-version-not-found` | Nothing is changed or returned | Checks which version is meant |
| A version is to be released and no standard setting the permission-mapping rules has been approved | `tech.not-ready.permission-mapping-standard-not-approved` | It is not released; nothing is described as tested on an assumed rule (precondition 4) | Raises the need for the standard with Technical standards; waits |
| A version's permission mapping fails the test against the approved standard | `tech.declined.permission-mapping-test-failed` | It is not released (guarantee 6) | Corrects the generator and tests it again |
| The test finds that a version's mapping grants more than `permissions.yaml` allows | `tech.declined.permission-mapping-grants-beyond-permissions-file` | It is not released, and it is referred to Business Support's Data Management & Security (guarantee 6) | Corrects the generator; Business Support decides whether it is a security incident |
| A validation or packaging of an approved version fails | `tech.withdrawn.generator-approval-withdrawn` | The approval is withdrawn and the version is not offered as released (guarantee 7) | Corrects the version and puts it for approval again |
| The capability is asked to run a generator for a product, generate, hold or change a product's catalog, decide which tools a product's agent gets, set a permission, require a team to use a release, package the refresh into a pipeline or validate a generator in another language | `tech.declined.outside-mcp-tool-catalog-generation` | None of it is done here (guarantee 4) | The team generates and exposes its own catalog (MCP catalog generation, Agent tool exposure, Permissions catalog maintenance); Tool-catalog refresh in pipelines; Generator validation for other languages |

## Rules enforced

- [`tech:catalog/policy/tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md): precondition 2 and guarantee 4.
- Product ontology guidelines, rule 8 and guide 5, "Generate the human and machine interfaces" and "Keep the MCP catalog in sync" (Established): guarantees 1, 2 and 5. No catalog entry.
- Technical domain map, purpose and scope decision "Production operations": guarantee 4. No catalog entry.
- Guarantee 3 rests on the graph's candidate mode and its reason; no rule in a catalog states it.
- Guarantees 6, 7 and 8 rest on the Technical Team's steward-survey decisions (AI & Agent Engineering 3, 8 and 1); no catalog policy states them yet.

## Related capabilities

Edges to other capabilities of `pt:journey/existing-product-ontology-build`, and the one edge to `mgmt:capability/standards-publication-and-versioning` decided by The Board (K-27). Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| MCP tool catalog generation | requires | OpenAPI specification generation (`tech:capability/openapi-specification-generation`) | Precondition 1: the `OpenAPI.yaml` format the generator reads holds only because that tooling produced it (context-map row; stage 19 before stage 20) |
| MCP tool catalog generation | requires | Permissions file tooling (`tech:capability/permissions-file-tooling`) | Precondition 1: the `permissions.yaml` the generator reads is kept by that tooling "as input to MCP tool generation" (its graph description) |
| MCP catalog generation (`pt:capability/mcp-catalog-generation`) | requires | MCP tool catalog generation | The team generates its catalog "using the Technical Team's generators" (its graph description); it needs a released version (guarantee 3). Needs agreement from `pt-product-ontology` |
| MCP tool catalog generation | parallel_with | Agent tool exposure (`pt:capability/agent-tool-exposure`) | Both in stage 20; which tools the agent gets is the team's decision (guarantee 4); how it reaches the generator is open (entry, open question 4) |
| MCP tool catalog generation | requires | Standards publication and versioning (`mgmt:capability/standards-publication-and-versioning`) | Precondition 4: the permission-mapping standard the release is tested against must be published and versioned (mgmt3-035, A2; The Board, K-27) |

## Links

- Capability entry: [`../capabilities/mcp-tool-catalog-generation.md`](../capabilities/mcp-tool-catalog-generation.md)
- Specification: [`../specifications/mcp-tool-catalog-generation.feature`](../specifications/mcp-tool-catalog-generation.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [guidelines, rule 8](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page); [guide 5](../../../../guidelines/product-ontology/05-contracts-and-tools.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); scope decision "Production operations".
- Cross-domain contracts it relies on: [`mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators.md`](mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators.md) (written with this contract).

## Open questions

1. Decided: an operation lacking documentation or a `permissions.yaml` entry is left out and reported without stopping delivery (decisions-steward-survey, AI & Agent Engineering 4).
2. Decided: release waits on a test of the permission mapping against an approved standard (decisions-steward-survey, AI & Agent Engineering 3). Decided (second confirmation cycle, Q-119 option B; The Board, C-30): no edge to Security policy incorporation states this dependency; precondition 4 and `tech.not-ready.permission-mapping-standard-not-approved` state it, and the test runs at stage 3 of `tech:journey/mcp-generator-release`. Decided (P-79, third open register, tech3-062): the six rules the Technical Team proposes for the standard (second input). Open: Standards has not approved it, so the test still cannot run; Decided (mgmt3-035, A2; The Board, K-27, 10 December 2026): this capability `requires` `mgmt:capability/standards-publication-and-versioning` (option B; see Related capabilities) (entry, open question 2).
3. Decided: the owning capability approves build and release, and released versions are entered in the one register (decisions-steward-survey, AI & Agent Engineering 8 and 1). The rows for the register entry and the referral are drawn. Open: the graph's stage 5 of `tech:journey/mcp-generator-release` still uses Component maintenance and release (entry, open question 3).
4. How the team's exposure decision reaches the generator (entry, open question 4).
5. No context-map row from Tools-development sandboxes to MCP tool generation; the third input is partly open.

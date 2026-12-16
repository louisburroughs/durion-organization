---
id: tech:catalog/contract/generator-validation-for-other-languages
status: accepted
steward: tech:role/mcp-generator-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/generator-validation-for-other-languages
graph_nodes: [tech:capability/generator-validation-for-other-languages]
sources:
  - tech:catalog/capability/generator-validation-for-other-languages
  - tech:catalog/specification/generator-validation-for-other-languages
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/mcp-tool-catalog-generation
  - tech:catalog/contract/mcp-specification-tracking
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - guidelines/product-ontology/05-contracts-and-tools.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 4)
---

# Generator validation for other languages: capability contract

Promises the Technical Team, and every team that writes or uses a generator in another language, that such a generator is recorded as equivalent to a reference generator version only after their MCP tool catalogs have been compared from the same inputs, that no AI-written test suite and no unexplained difference decides a finding without the MCP generator maintainer's approval, and that a generator found to differ is not recorded as equivalent; and promises every team that validation runs in no production environment, for no product, and binds no team. Written for `tech:journey/mcp-specification-change-uptake`, stage 3. The names "reference generator version", "reference inputs", "equivalence finding" and "difference report" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The generator in another language | Which generator is to be validated, in which language, and which team wrote it | MCP tool generation (same subdomain); in `tech:journey/generator-language-validation` through stage 1, Product Team innovation intake. After a specification change, every MCP generator in another language is marked not yet validated and comes back here (decisions-steward-survey, AI & Agent Engineering 4) | no | always |
| The reference generator version | A generator version MCP tool catalog generation has released; in this journey, the one updated for the changed specification | MCP tool catalog generation (same subdomain; `tech:catalog/contract/mcp-tool-catalog-generation`, guarantee 3) | no | always |
| The effect assessment | Which generators the specification change affects, and how | MCP specification tracking (same subdomain; `tech:catalog/contract/mcp-specification-tracking`, outputs) | no | in this journey |
| *Proposed.* The reference inputs | A set of `OpenAPI.yaml` and `permissions.yaml` both generators are run on | Open: no agreed set is recorded (entry, open question 3) | no | always |
| *Proposed.* The equivalence criterion | What counts as an equivalent MCP tool catalog | Open: not recorded (entry, open question 3) | no | always |
| A ready sandbox | That a tools-development sandbox is set up for the comparison | *Proposed:* Tools-development sandboxes. Open: no context-map row from that subdomain to this one | no | to compare |
| *Proposed.* The approval of a test suite or of a finding on an unexplained difference | The MCP generator maintainer's approval | MCP generator maintainer (`tech:role/mcp-generator-maintainer`) | no | when a test suite is AI-written; when a difference is unexplained |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The comparison result | The differences, if any, between the two catalogs, and which of them the comparison can explain | MCP generator maintainer | no |
| The equivalence finding | That the generator in another language is, or is not, equivalent to a named reference generator version | Held in MCP tool generation; MCP generator maintainer and Component maintainer (`tech:role/component-maintainer`, stage 4 of this journey). *Proposed:* Open: no context-map row to the Recommendation and adoption register (entry, open question 4) | no |
| *Proposed.* The difference report | The differences found, for the generator's authors | Open: the generator's authors (a Product Team or the Technical Team); no context-map row carries it to a Product Team (entry, open question 4) | no |

## Preconditions

1. The generator in another language to be validated is identified (specification, first scenario, Given; `tech:journey/generator-language-validation`, stage 1 before stage 2).
2. A reference generator version has been released by MCP tool catalog generation (specification, first scenario, Given; `tech:catalog/contract/mcp-tool-catalog-generation`, guarantee 3).
3. *Proposed.* Open. An agreed set of reference inputs and an equivalence criterion exist (gap, `tech:journey/generator-language-validation`, stage 2; entry, open question 3).
4. A tools-development sandbox is ready (sandbox policy; specification, fifth scenario).
5. *Proposed.* A test suite written with AI is approved by the MCP generator maintainer before any finding rests on it (specification, second scenario; graph mode reason).
6. *Proposed.* To record a finding where the comparison found a difference it cannot explain: the MCP generator maintainer has approved that finding (specification, third scenario; graph mode reason).

## Guarantees

1. A generator in another language is recorded as equivalent only to a named reference generator version, and only after both have been run on the same `OpenAPI.yaml` and `permissions.yaml` and their MCP tool catalogs found equivalent ("A generator in another language is recorded as equivalent only after its catalog is compared from the same inputs").
2. *Proposed.* No finding rests on an AI-written test suite the MCP generator maintainer has not approved, and no finding is recorded on a difference the comparison cannot explain until the MCP generator maintainer approves it ("An AI-written test suite is used only once the MCP generator maintainer approves it"; "A difference the comparison cannot explain waits for the MCP generator maintainer").
3. A generator whose catalog differs is not recorded as equivalent, and the differences found are reported to its authors; through what route is open ("A generator whose catalog differs is not recorded as equivalent"; outcome of `tech:journey/generator-language-validation`).
4. Validation runs only in the Technical Team's tools-development sandboxes and for no product; it writes no reference generator, regenerates no catalog, and requires no team to use or to stop using any generator ("Validation runs only in tools-development sandboxes and binds no team"; sandbox policy; Technical domain map, "Demonstrate, don't police" and scope decision "Production operations").
5. After a change to the MCP specification, a generator in another language is marked not yet validated, and is recorded as equivalent again only after a new comparison with the updated reference generator ("A change to the MCP specification marks generators in other languages not yet validated"; decisions-steward-survey, AI & Agent Engineering 4).
6. Only MCP generators in other languages are validated here; OpenAPI or permissions generation for another technology is not ("Only MCP generators in other languages are validated here"; decisions-steward-survey, AI & Agent Engineering 4).

## Error behaviour

`tech.not-ready.tooling-sandbox-not-ready` and `tech.not-ready.generator-release-not-approved` exist; the other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A validation, a finding or a report is asked for a generator in another language that has not been identified | `tech.not-found.other-language-generator-not-found` | Nothing is compared or recorded | Checks which generator is meant, or has it taken in first |
| A comparison is asked for against a reference generator version that has not been released | `tech.not-ready.generator-release-not-approved` | Nothing is compared against it (precondition 2) | Waits for MCP tool catalog generation to release the version |
| *Proposed.* A comparison is to run and no reference inputs are agreed | `tech.undecided.generator-reference-inputs-not-agreed` | No finding is recorded on inputs chosen for the occasion (precondition 3) | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A finding is to be recorded and no criterion says what counts as equivalent | `tech.undecided.generator-equivalence-criterion-not-defined` | No generator is recorded as equivalent on an assumed criterion (precondition 3) | Stops and raises the open question (entry, open question 3) |
| A comparison is to run and no tools-development sandbox is ready | `tech.not-ready.tooling-sandbox-not-ready` | Nothing is run anywhere else (precondition 4) | Asks the Sandbox steward for a sandbox and tries again |
| *Proposed.* A finding is to rest on an AI-written test suite the MCP generator maintainer has not approved | `tech.not-ready.equivalence-test-suite-not-approved` | No finding rests on it (guarantee 2) | Puts the test suite to the MCP generator maintainer |
| *Proposed.* A finding is to be recorded on a difference the comparison cannot explain and the MCP generator maintainer has not approved it | `tech.not-ready.unexplained-difference-not-approved` | No finding is recorded (guarantee 2) | Puts the difference to the MCP generator maintainer |
| The catalogs are not equivalent | `tech.declined.generator-not-equivalent` | The generator is not recorded as equivalent; a finding recorded for an earlier reference version is unchanged (guarantee 3) | Reports the differences to the generator's authors; they change it and offer it again |
| A finding recorded before a specification change is relied on after it | `tech.not-ready.other-language-generator-not-yet-validated` | The generator is marked not yet validated and is not described as equivalent to the updated reference version (guarantee 5) | Has the generator compared again with the updated reference generator |
| *Proposed.* A finding or a difference report is to be passed to the Recommendation and adoption register or to a Product Team, by a link no context-map row carries | `tech.undecided.equivalence-finding-handover-not-agreed` | Nothing crosses on an assumed link; the finding stands in MCP tool generation | Stops and raises the open question (entry, open question 4) |
| The capability is asked to write or release a reference generator, run a generator for a product, regenerate a product's catalog, recommend a generator, tell adopting teams, check a generator's licence, require a team to use a generator, or validate OpenAPI or permissions generation for another technology | `tech.declined.outside-generator-validation-for-other-languages` | None of it is done here (guarantees 4 and 6) | MCP tool catalog generation; the team's own MCP catalog generation; the Recommendation and adoption register; Component adoption support; Vendor and licence assessment; API documentation & contract tooling |

## Rules enforced

- [`tech:catalog/policy/tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md): precondition 4 and guarantee 4.
- Technical domain map, purpose ("Demonstrate, don't police") and scope decision "Production operations": guarantee 4. Recorded; no catalog entry.
- Guide 5, "Language independence" (Proposed), and the operating model ("The Technical Team can validate portable generators and mappings"): the capability's purpose; not a binding rule.
- Guarantee 2 rests on the graph's candidate mode and its reason; no rule in a catalog states it.

## Related capabilities

Edges to other capabilities of `tech:journey/mcp-specification-change-uptake` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Generator validation for other languages | requires | MCP tool catalog generation (`tech:capability/mcp-tool-catalog-generation`) | Precondition 2: the reference generator version compared with exists only because MCP tool catalog generation released it (its contract, guarantee 3); both in stage 3 |
| MCP specification tracking (`tech:capability/mcp-specification-tracking`) | triggers | Generator validation for other languages | A recorded specification change marks every MCP generator in another language not yet validated, which calls for a new comparison (guarantee 5; decisions-steward-survey, AI & Agent Engineering 4). Was `precedes` |
| Generator validation for other languages | precedes | Component adoption support (`tech:capability/component-adoption-support`) | Order only: stage 3, then stage 4. Whether the notice to adopting teams carries the finding is not recorded |
| Generator validation for other languages | precedes | Recommendation and adoption register (`tech:capability/recommendation-and-adoption-register`) | Order only: stage 3, then stage 4. Not `requires` or `triggers`: no context-map row carries a finding to Reusable frameworks & components (entry, open question 4) |

## Links

- Capability entry: [`../capabilities/generator-validation-for-other-languages.md`](../capabilities/generator-validation-for-other-languages.md)
- Specification: [`../specifications/generator-validation-for-other-languages.feature`](../specifications/generator-validation-for-other-languages.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [guide 5](../../../../guidelines/product-ontology/05-contracts-and-tools.md) (Language independence, Proposed)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); scope decision "Production operations".
- Cross-domain contracts it relies on: none. No context-map row carries what it hands outside its domain.

## Open questions

1. Decided: only MCP generators in other languages (decisions-steward-survey, AI & Agent Engineering 4; entry, open question 1).
2. Decided: after a specification change a generator is marked not yet validated (decisions-steward-survey, AI & Agent Engineering 4). What adopting teams are told of the mark is open (entry, open question 2).
3. The reference inputs and the equivalence criterion; precondition 3 is open (entry, open question 3).
4. The routes for a finding and a difference report outside MCP tool generation; the second and third outputs are partly open (entry, open question 4).
5. No context-map row from Tools-development sandboxes to MCP tool generation; the sandbox input is partly open.

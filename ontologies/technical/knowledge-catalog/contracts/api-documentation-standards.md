---
id: tech:catalog/contract/api-documentation-standards
status: accepted
steward: tech:role/api-contract-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/api-documentation-standards
graph_nodes: [tech:capability/api-documentation-standards]
sources:
  - tech:catalog/capability/api-documentation-standards
  - tech:catalog/specification/api-documentation-standards
  - pt:catalog/contract/api-documentation
  - mgmt:catalog/contract/standards-to-product-engineering-approved-standards
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - tech:catalog/policy/engineering-principles-delivery
  - tech:catalog/policy/engineering-principles-architecture
---

# API documentation standards: capability contract

Promises the API contract steward that no revision of the API documentation standards goes further until the steward approves it; promises every Product Team that the standards it documents its API to say whether Standards has approved them or they are advice, that nothing unapproved binds it, and that the Technical Team documents no team's API. Written for `pt:journey/contract-change-implementation`, stage 4. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Gaps in the standards | What teams or generators need from API documentation that the standards do not say | API contract steward and MCP generator maintainer (`tech:journey/api-documentation-standard-revision`, stage 1). Open: no row carries a Product Team's gap report here (open question 2) | no | when a revision is drafted |
| The OpenAPI specification | The specification as its body publishes it, translated at the anti-corruption layer | External party: specification bodies, row "OpenAPI specification" | no | when it changes, or a revision depends on it |
| Guide 5's documentation rule | What every API operation's documentation carries (*Established*) | `guidelines/product-ontology/05-contracts-and-tools.md` | no | always |
| *Proposed.* A drafted revision | A revision of the standards, drafted with AI (graph mode reason) | API documentation & contract tooling, same subdomain | no | when a revision is drafted |
| *Proposed.* The approval or the decline of the revision | The API contract steward's decision on the drafted revision | API contract steward (`tech:role/api-contract-steward`) | no | always, before a revision goes further |
| Which standards are asked for | That a team, or a tooling role, asks what API documentation must meet | *Proposed:* Product engineering or Contracts & MCP tool catalog (Product Team; open route, open question 2); OpenAPI generation, documentation checks (Technical Team roles) | no | when the standards are read |
| Whether Standards has approved them | The approved and published version, if any | Standards (Management Team), through `mgmt:capability/standards-publication-and-versioning` | no | when the standards are read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* A drafted revision, awaiting approval | The draft | API contract steward | no |
| *Proposed.* An approved revision, ready to be proposed for standards approval | The revision the steward approved | Open: Technical standards (graph relation "setting and proposal of the documentation standards"), but no row runs there from this subdomain (open question 1) | no |
| *Proposed.* That a revision does not stand | The draft was declined | API documentation & contract tooling, same subdomain | no |
| The current API documentation standards, with their status | What API documentation must meet, and whether Standards approved it (with the published version) or it is advice | The asking role; Product Team roles by an open route (open question 2) | no |

## Preconditions

1. *Proposed.* A drafted revision exists (scenarios "A revision approved by the API contract steward ..." and "A revision that is not approved goes nowhere", Given).
2. *Proposed.* For a revision to go further: the API contract steward has approved it (scenario "A revision approved by the API contract steward is ready to be proposed for standards approval"; graph owner and mode reason).
3. For the standards to be read: at least one version of them is maintained here (EP-OPS-06, approved as a standard on 15 December 2026; guarantee 4).

## Guarantees

1. *Proposed.* A revision is ready to be proposed for standards approval only once the API contract steward has approved it (scenario "A revision approved by the API contract steward is ready to be proposed for standards approval").
2. *Proposed:* A revision that is declined or not approved goes nowhere, and the standards in force are unchanged; an approved revision also leaves them unchanged until Standards approves it (scenarios "A revision that is not approved goes nowhere" and the first scenario, last line).
3. Nothing in the API documentation standards binds a team until Standards has approved it; until then it is advice (scenario "Standards that Standards has not approved are advice"; Technical domain map, Decisions from review, "Who approves technical standards?"). An approved standard reaches Product engineering through Standards (`mgmt:catalog/contract/standards-to-product-engineering-approved-standards`), not through this capability.
4. When the standards are read, they come with whether Standards has approved them, and which published version, or that they are advice; a draft is never returned as the standards in force (scenario "Standards that Standards has not approved are advice").
5. Teams document their own APIs: the Technical Team documents no team's API and runs nothing in a team's pipeline or in production (scenario "The team documents its own API"; scope decisions "DevOps, CI/CD & reliability" and "Production operations"; guide 5).

It promises nothing about where an approved revision goes next, how the standards or a gap report cross to and from a Product Team, or how long teams have to move to a revised version (open questions 1, 2 and 6). An incomplete description is rejected by the pipeline (EP-OPS-06), by the check in CI/CD practices & pipeline tooling, not by this capability (open question 4).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A revision is asked about, approved or declined and none exists | `tech.not-found.api-documentation-standards-revision-not-found` (new) | Nothing is changed | Has the revision drafted, or checks which one is meant |
| *Proposed.* A revision is to go further before the API contract steward has approved it (precondition 2) | `tech.not-ready.api-documentation-standards-revision-not-approved` (new) | Nothing goes further; the standards in force are unchanged (guarantee 2) | Takes the draft to the API contract steward |
| *Proposed.* The API contract steward declines a revision | `tech.declined.api-documentation-standards-revision-not-accepted` (new) | Nothing goes further; the standards in force are unchanged (guarantee 2) | Redrafts from the gaps, or drops the revision |
| *Proposed.* The standards are asked for and no version is maintained (precondition 3) | `tech.not-found.api-documentation-standards-not-found` (new) | No draft is returned in their place (guarantee 4) | Documents to guide 5 meanwhile; asks for the standards to be drafted |
| The standards, or a revision, are to be treated as binding on a team before Standards has approved them | `tech.declined.unapproved-api-documentation-standards-not-binding` (new) | Nothing binds any team (guarantee 3) | Takes the revision through the standards path; until then it is advice |
| The Technical Team is asked to document a team's API, or to run documentation in a team's pipeline | `tech.declined.teams-document-their-own-apis` (new) | Nothing is documented or run here (guarantee 5) | The team documents its API in its own pipeline (`pt:capability/api-documentation`) |
| *Proposed.* An approved revision is to be passed on and it is needed which subdomain owns the standards' meaning, and so where it goes | `tech.undecided.api-documentation-standards-ownership` (new) | The revision stays approved here; nothing is passed on an assumed route | Stops and raises the open question (open question 1) |
| *Proposed.* The standards are to reach a Product Team as advice, or a team's gap report is to reach this subdomain, by a route no context-map row carries | `tech.undecided.api-documentation-standards-route-to-teams` (new) | Nothing crosses on an assumed row | Stops and raises the open question (open question 2) |
| *Proposed.* The standards are read for a revised version and the version or transition rule matters | `mgmt.undecided.standard-version-and-transition-rules` (existing) | Nothing is assumed about which version a team must meet, or by when | Stops and raises the open question (open question 6) |

## Rules enforced

- [Engineering principles: delivery](../policies/engineering-principles-delivery.md), EP-OPS-06 (the approved API documentation standard this capability keeps current), with EP-OPS-01 to EP-OPS-03; [Engineering principles: architecture](../policies/engineering-principles-architecture.md), EP-ARC-07 (entry, "Rules it depends on"). Also recorded:

- "Only approved standards are binding" (Technical domain map, Decisions from review, "Who approves technical standards?"): guarantees 2, 3 and 4.
- Scope decisions "DevOps, CI/CD & reliability" and "Production operations" (Technical domain map), and guide 5, "each Product Team runs them in its own pipelines": guarantee 5.
- Guide 5, "Document at the point of implementation" (*Established*): an input; the standards add nothing to a team's obligations beyond what Standards approves.
- The capability's candidate mode and owner (graph): preconditions 2, guarantees 1 and 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `pt:journey/contract-change-implementation`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| API documentation standards | parallel_with | API documentation (`pt:capability/api-documentation`) | Both in stage 4; the team's API documentation takes "the documentation standard" from this subdomain as an input (`pt:catalog/contract/api-documentation`, Inputs). Not `requires`: the Product Team contract's preconditions do not depend on it, and unapproved standards bind no team |

Not reported: an edge with Pipeline ontology checks, Automated testing or Release deployment (no source shows anything passing between them and this capability).

## Links

- Capability entry: [`../capabilities/api-documentation-standards.md`](../capabilities/api-documentation-standards.md)
- Specification: [`../specifications/api-documentation-standards.feature`](../specifications/api-documentation-standards.feature)
- Rules: [`engineering-principles-delivery`](../policies/engineering-principles-delivery.md) (EP-OPS-06); [`engineering-principles-architecture`](../policies/engineering-principles-architecture.md) (EP-ARC-07); guide 5 (`guidelines/product-ontology/05-contracts-and-tools.md`).
- Decisions: Technical domain map, Decisions from review, "Who approves technical standards?"; scope decisions "DevOps, CI/CD & reliability" and "Production operations".
- Cross-domain contracts it relies on: [`standards-to-product-engineering-approved-standards`](../../../management/knowledge-catalog/contracts/standards-to-product-engineering-approved-standards.md) (Management Team; carries an approved standard to Product engineering). None written here: the row "API documentation standards" runs from Technical standards into this subdomain, and its owner is open (open question 1).

## Open questions

1. Which subdomain owns the meaning of the API documentation standards, and so where an approved revision goes (entry, open question 1). Needs agreement from `tech-architecture-standards`.
2. No row carries the standards to a Product Team as advice, or a team's gap report into this subdomain (entry, open question 2). Needs agreement from `pt-product-ontology`.
3. *Closed* (engineering principles approved as standards, 15 December 2026): EP-OPS-06 is the approved API documentation standard; this capability keeps it current.
4. *Settled* (EP-OPS-06): the pipeline rejects an incomplete description; which check rejects it is still open (entry, open question 4).
5. Whether the standards restate, add to or hold guide 5's documentation rule (entry, open question 5).
6. Revised versions and how long teams have to move to them (entry, open question 6).
7. Which OpenAPI specification version the standards follow (entry, open question 7).

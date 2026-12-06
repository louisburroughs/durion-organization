---
id: tech:catalog/capability/api-documentation-standards
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/api-documentation-standards]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, description, mode, owner and relations; none agreed)
  - ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling, API documentation & contract tooling; purpose, "Demonstrate, don't police"; scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review, "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (section 1, "Technical standards | API documentation & contract tooling | API documentation standards"; section 2, Delivery Practices & Tooling to Product Teams, open host service; section 3, "Specification bodies OpenAPI · MCP · OKF | API documentation & contract tooling | OpenAPI specification")
  - ontologies/technical/domain-models/journey-map.md (Revising the API documentation standards; Setting up OpenAPI generation for a product)
  - ontologies/product-team/domain-models/journey-map.md (Implementing a contract or tool catalog change, stage 4)
  - ontologies/product-team/domain-models/context-map.md (Technical Team rows)
  - guidelines/product-ontology/05-contracts-and-tools.md
  - pt:catalog/contract/api-documentation
  - mgmt:catalog/contract/standards-to-product-engineering-approved-standards
  - tech:catalog/capability/standards-check-definition
---

# API documentation standards

The Technical Team can maintain the Swagger/OpenAPI documentation standards that say how product APIs are documented (graph description, meaning unchanged). It maintains and proposes; it documents no team's API, and nothing in the standards binds a team until the Management Team's Standards subdomain has approved it.

## Where it sits

Subdomain **API documentation & contract tooling**, in the Technical Team's **Delivery Practices & Tooling** domain ("Swagger/OpenAPI documentation standards, generation of `OpenAPI.yaml`, and contract compatibility checks", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Technical standards** (Architecture & Standards), for the "setting and proposal of the documentation standards", and to the Product Team's **Product engineering**, for the "documentation of the team's APIs to the standards". The Technical context map carries "API documentation standards" from Technical standards *into* this subdomain ("Standards set how APIs are documented") and the "OpenAPI specification" into it from the specification bodies, through the anti-corruption layer. No row runs from this subdomain to Technical standards or to a Product Team subdomain (Open questions 1 and 2).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** API contract steward (`tech:role/api-contract-steward`).
- **Contributing:** none in the graph.
- **Named in journeys:** MCP generator maintainer (`tech:role/mcp-generator-maintainer`, collection of the gaps) and Standards proposer (`tech:role/standards-proposer`, drafting of the revised standard) in `tech:journey/api-documentation-standard-revision`, stages 1 and 2; Contract and tool curator and Product engineer (`pt:role/contract-and-tool-curator`, `pt:role/product-engineer`) in `pt:journey/contract-change-implementation`, stage 4, where the team documents its own API.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI drafts and maintains the standards; a role approves each revision before it is proposed for standards approval." Here: AI drafts a revision; it goes nowhere until the API contract steward approves it; an approved revision is then ready to be proposed for standards approval.

## Starts when

- A gap in the standards is found: teams report gaps, the OpenAPI specification changes, or generators need more from the documents (`tech:journey/api-documentation-standard-revision`, trigger and stage 1).
- A team asks what its API documentation must meet: when it updates its API documentation after a contract change (`pt:journey/contract-change-implementation`, stage 4; `pt:journey/contract-and-tool-release-cycle`, stage 3), or when its API source and documentation are reviewed for OpenAPI generation (`tech:journey/openapi-generation-onboarding`, stage 1).

## Ends when

Either the API contract steward has approved a revision and it is ready to be proposed for standards approval (*Proposed:* "an approved revision of the API documentation standards"), or the steward has declined it and the standards stand as they were; or, when a team asks, it has the current API documentation standards together with whether Standards has approved them or they are advice.

## Exceptions

Settled by a recorded decision, a domain map or an *Established* guideline:

- **Approved standards bind; the rest is advice.** Only standards approved by the Management Team's Standards subdomain bind teams (Technical domain map, Decisions from review, "Who approves technical standards?"; purpose, "Demonstrate, don't police"). An approved revision reaches Product engineering as an approved standard through Standards (`mgmt:catalog/contract/standards-to-product-engineering-approved-standards`), not through this capability.
- **Teams document their own APIs.** The Technical Team provides practices and tooling; Product Teams build, deploy and run their own products and pipelines (scope decisions "DevOps, CI/CD & reliability" and "Production operations"; guide 5, "The Technical Team provides the generators and the pipeline tooling; each Product Team runs them in its own pipelines"). The documenting itself sits in the Product Team's API documentation (`pt:capability/api-documentation`).
- **What every operation's documentation carries is already Established.** Guide 5, "Document at the point of implementation" (purpose, when to use it, inputs and outputs, schemas, return codes, error conditions, a description of up to eight sentences) and "Generate the human and machine interfaces" are current practice. The standards maintained here are not recorded as restating or changing them (Open question 5).

Not settled; each is an open question:

- Which subdomain owns the meaning of the API documentation standards (Open question 1).
- How a team's gap report reaches this subdomain, and how the standards reach a team before they are approved (Open question 2).
- Whether a pipeline check rejects documentation that does not meet the standards (Open question 4).

## Rules it depends on

No catalog policy or invariant governs this capability, and none was written. Recorded, not yet as catalog entries:

- "Only approved standards are binding" (Technical domain map, Decisions from review, "Who approves technical standards?").
- The Technical Team runs nothing in production and no team's pipeline (scope decisions "DevOps, CI/CD & reliability" and "Production operations").
- Guide 5, "Document at the point of implementation" and "Generate the human and machine interfaces" (*Established*); guidelines rules 7 and 8 (*Established*) as the Product Team's API documentation applies them (`pt:catalog/contract/api-documentation`). Guide 5's CI controls and "Language independence" are *Proposed* and appear only as open questions.

## Used by

- `pt:journey/contract-change-implementation`, stage 4, "Update of the API documentation", with API documentation (Product Team). The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `pt:journey/contract-and-tool-release-cycle` (stage 3), `tech:journey/api-documentation-standard-revision` (stage 2, "Drafting of the revised standard") and `tech:journey/openapi-generation-onboarding` (stage 1, "Review of the team's API source and documentation").

## Specification

[`../specifications/api-documentation-standards.feature`](../specifications/api-documentation-standards.feature)

## Contract

[`../contracts/api-documentation-standards.md`](../contracts/api-documentation-standards.md) (draft). No cross-domain contract: the only row that names the API documentation standards runs from Technical standards into this subdomain, and its owner is not settled (Open question 1).

## Personal data

None is needed. The standards say how APIs are documented; a revision and a gap name what is missing from the standards, not a person.

## Open questions

1. **Who owns the meaning of the API documentation standards.** The domain map and the graph place the standards in this subdomain, and the graph owner is the API contract steward; the context map runs "API documentation standards" from Technical standards into this subdomain, and the graph relates the capability to Technical standards for their "setting and proposal". Whether an approved revision from here is proposed through Technical standards (Standards proposal drafting, `tech:capability/standards-proposal-drafting`; `tech:journey/api-documentation-standard-revision`, stage 2 names both) or is the standard Technical standards then passes back, is not recorded. The same question is open from the other side (`tech:catalog/capability/standards-check-definition`, open question 4). Needs agreement from `tech-architecture-standards`.
2. **Route to and from Product Teams.** No row in the Technical or Product Team context map carries API documentation & contract tooling to or from a Product Team subdomain. Approved standards reach Product engineering through Standards; how a team reads standards not yet approved, as advice, and how a team's gap report reaches this subdomain (`tech:journey/api-documentation-standard-revision`, trigger) are not recorded. The Product Team's API documentation contract records the same gap (`pt:catalog/contract/api-documentation`, open question 3). Needs agreement from `pt-product-ontology`.
3. **No approved API documentation standard exists yet** (Product Team glossary, "Approved standard": "No approved standard is written yet"). Until one does, what a team documents to in stage 4 is guide 5 and the standards as advice.
4. **Rejection in the pipeline.** Whether documentation that does not meet the standards is rejected (guide 5, proposed CI control "reject missing or stale documentation"; guidelines rule 14, *Proposed*) is not decided. The check sits in CI/CD practices & pipeline tooling (`tech:capability/documentation-and-permissions-checks`), from a check definition (`tech:catalog/capability/standards-check-definition`).
5. **Relation to guide 5.** Whether the API documentation standards restate guide 5's Established documentation rule, add to it, or are where it is maintained, is not recorded.
6. **Revised versions.** What counts as a new version of the standards and how long teams have to move to it (`mgmt.undecided.standard-version-and-transition-rules`).
7. **Which OpenAPI specification version** the standards follow, and how a change in it reaches them through the anti-corruption layer, is not recorded (shared with `tech:catalog/capability/openapi-specification-generation`, open question 5).

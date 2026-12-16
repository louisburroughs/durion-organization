---
id: tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/ci-cd-practices-pipeline-tooling
  to: pt:subdomain/devops
  carries: "pipeline tooling, CI checks and release practice; the tooling for a mandatory change, as help to meet it; lessons from release incidents back"
  maps:
    - ontologies/technical/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - tech:subdomain/ci-cd-practices-pipeline-tooling
  - pt:subdomain/devops
  - tech:capability/dependency-watch-tooling
  - tech:capability/pipeline-tooling-provision
  - tech:capability/documentation-and-permissions-checks
  - tech:capability/component-inventory-tooling
  - tech:capability/mcp-catalog-refresh
  - tech:capability/ontology-check-integration
  - tech:capability/mandatory-change-tooling
  - tech:capability/release-and-roll-back-practice
  - tech:capability/contract-compatibility-checking
  - tech:capability/openapi-specification-generation
  - tech:capability/permissions-file-tooling
sources:
  - "ontologies/technical/domain-models/context-map.md (Other Durion teams, Product Teams: CI/CD practices & pipeline tooling | pipeline tooling, CI checks and release practice (Q-126); lessons from release incidents back | Two-way; Domain coupling: Delivery Practices & Tooling to Product Teams, open host service)"
  - "ontologies/product-team/domain-models/context-map.md (Other Durion teams, Technical Team: DevOps | pipeline tooling, CI checks and release practice (Q-126); lessons from release incidents back | Two-way)"
  - tech:catalog/contract/documentation-and-permissions-checks
  - tech:catalog/contract/component-inventory-tooling
  - tech:catalog/contract/mcp-catalog-refresh
  - tech:catalog/contract/ontology-check-integration
  - tech:catalog/contract/mandatory-change-tooling
  - tech:catalog/contract/release-and-roll-back-practice
  - tech:catalog/contract/contract-compatibility-checking
  - tech:catalog/contract/openapi-specification-generation
  - tech:catalog/contract/permissions-file-tooling
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-011)
  - "ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling; Scope decisions, \"DevOps, CI/CD & reliability\" and \"Production operations\")"
  - tech:catalog/capability/dependency-watch-tooling
  - tech:catalog/specification/dependency-watch-tooling
  - tech:catalog/contract/dependency-watch-tooling
  - pt:catalog/policy/team-records-the-components-its-product-ships
  - tech:catalog/contract/pipeline-tooling-provision
  - "ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4)"
  - "ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 3)"
  - "ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 8)"
  - "ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 19)"
  - "ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2)"
  - "ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 3)"
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-075)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-074)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-026)
---

# Pipeline tooling and CI checks: cross-domain contract

CI/CD practices & pipeline tooling makes pipeline tooling, CI checks and release practice available to each Product Team's DevOps, which runs them in the pipeline the team operates; lessons from release incidents come back. First written from Dependency watch tooling (`bss:journey/vulnerability-remediation`, stage 1); the third open register (tech3-011, 10 December 2026) carried the widened row label into it and added the subdomain's other tooling, the API documentation & contract tooling released through this row, and the release practice.

## Context-map link realized

- Technical context map, Other Durion teams, Product Teams: "CI/CD practices & pipeline tooling | pipeline tooling, CI checks and release practice (Q-126); lessons from release incidents back (DevOps reaches the practices through this row and the reliability row below) | Two-way" (`ontologies/technical/domain-models/context-map.md`). Widened by the fifth open register (mgmt5-026) with "; the tooling for a mandatory change, as help to meet it": the tools go directly to the Product Teams and Shared services management does not pass them on.
- Product Team context map, Other Durion teams, Technical Team: "DevOps | pipeline tooling, CI checks and release practice (Q-126); lessons from release incidents back (DevOps capacity planning reaches the reliability and observability practices through this row and the SRE row); the tooling for a mandatory change, as help to meet it (fifth open register, mgmt5-026) | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses the same way and both show it two-way (open register, tech-075; open register 2, Q-126, which widened the label). The Technical map names no Product Team subdomain; the Product Team map names DevOps, which this contract uses.

## Owner

CI/CD practices & pipeline tooling subdomain, Delivery Practices & Tooling domain, Technical Team. It owns the meaning of what is exposed: Product Teams run their own pipelines and operations, and the Technical Team provides the practices and the tooling (Technical domain map, Delivery Practices & Tooling). DevOps is its customer on this link. The coupling is an open host service, "Tooling the teams run themselves" (Technical context map, Domain coupling). A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A release of pipeline tooling | Pipeline tooling and the practice it carries out, with its Semantic Versioning version number, released directly by CI/CD practices & pipeline tooling on this row (decision, Delivery Practices & Tooling 4; `tech:catalog/contract/pipeline-tooling-provision`, guarantee 7) | no | Once a Pipeline tooling engineer other than its builder has approved it; it does not wait for validation or packaging |
| The dependency watch tooling | Pipeline tooling that matches the components and versions a product's shipped component inventory lists against advisory, licence and support data, tells the team of each affected component, and drafts upgrades for the team's own decision | no | Once a release of it is made available (capability contract, precondition 1), on the same terms as any release of pipeline tooling (decision, Delivery Practices & Tooling 4) |
| Packaged ontology check steps | The ontology quality checks packaged as pipeline steps; the tools themselves reach Catalog stewardship & change control on the "ontology validation tooling" row (decision, Knowledge Engineering 3) | no | Once a release of them is made available, on the same terms as any release of pipeline tooling |
| The MCP generator as a pipeline step | A generator version released by MCP tool generation after its permission mapping was tested against an approved standard, offered by CI/CD practices & pipeline tooling as a pipeline step (decision, Product Ontology 19). It goes on this row like any pipeline tooling (decision, Delivery Practices & Tooling 4; open register, tech-033). *Proposed:* whether the "MCP generators" row also carries it (`tech:catalog/capability/mcp-catalog-refresh`, open question 2) | no | Once MCP tool generation has released the version |
| A release of the documentation and permissions checks | Checks that report missing or stale documentation and permission entries, each saying what it tests and from which confirmed definition; they change nothing in the team's files and the result stays with the team (`tech:catalog/contract/documentation-and-permissions-checks`, output and guarantee 6; event `tech:event/documentation-and-permissions-checks/checks-available`) | no | Once a release is made available, on the same terms as any release of pipeline tooling |
| The component inventory tooling | Pipeline tooling a Product Team runs itself to list the components and versions each release of its product ships (`tech:catalog/contract/component-inventory-tooling`, output and precondition 1; event `tech:event/component-inventory-tooling/inventory-tooling-available`) | no | Once a release is made available, on the same terms as any release of pipeline tooling |
| An offered catalog refresh step | The step that refreshes the MCP tool catalog, saying which released generator version it runs (`tech:catalog/contract/mcp-catalog-refresh`, guarantee 9; event `tech:event/mcp-catalog-refresh/catalog-refresh-step-offered`) | no | Once a release is made available, on this row like any pipeline tooling (decision, Delivery Practices & Tooling 4; open register, tech-033). *Proposed:* whether the "MCP generators" row also carries it (that contract, open question 2) |
| The tooling for a mandatory change | Approved tooling with which a team may make a declared mandatory change in its own product and show that it is done; its use is optional (`tech:catalog/contract/mandatory-change-tooling`, outputs and guarantee 7; decisions, Delivery Practices & Tooling 4 and 6) | no | Once a Pipeline tooling engineer other than its builder has approved it |
| An offered release and roll-back practice, and its tooling | A practice for planning a release, judging its deployment risk and rolling it back, and the roll-back tooling the team runs in its own pipeline (`tech:catalog/contract/release-and-roll-back-practice`, outputs and guarantee 3; event `tech:event/release-and-roll-back-practice/release-and-roll-back-tooling-available`) | no | *Proposed:* Once the Pipeline tooling engineer has accepted the practice (role *Proposed*); the tooling on the same terms as any release of pipeline tooling |
| A release of the contract compatibility checks | Checks that detect incompatible changes between versions of an API contract, for the team to run in its own pipeline; the results stay with the team (`tech:catalog/contract/contract-compatibility-checking`, precondition 3 and open question 1; open register 2, tech2-032) | no | Once a release is made available; it reaches Product Teams only on this row |
| A release of the OpenAPI generation tooling | Tooling that generates a product's OpenAPI document from its API source; the generated document stays with the team (`tech:catalog/contract/openapi-specification-generation`, guarantee 6; open register 2, Q-126) | no | Once a release is made available; it reaches Product Teams only on this row |
| A release of the permissions file tooling | Tooling that keeps `permissions.yaml` in step with the OpenAPI document; the findings stay with the team (`tech:catalog/contract/permissions-file-tooling`, guarantee 6; open register 2, Q-126) | no | Once a release is made available; it reaches Product Teams only on this row |
| A warning of a fault in a released version of the contract compatibility check | What is affected and what teams can do; advice only, DevOps decides whether to roll back or keep the version (`tech:operation/contract-compatibility-checking/issue-fault-warning`; fourth open register, tech4-055 and tech4-056; *Proposed:* event `tech:event/contract-compatibility-checking/fault-warning-issued`, a Proposal, fifth open register, pt5-030) | no | When the API contract steward finds a fault in a released version; adopters from the one register |

Release practice, not only tooling, travels on this row (open register 2, Q-126). Reliability, recovery, incident and capacity-planning practice travel on the SRE row ("reliability and observability practices & tooling"; decision, Delivery Practices & Tooling 1; open register, tech-074).

Every check or step on this row is an optional input: a team that adopts it fits it to its own choices, and the team's own pipeline enforces it. Once adopted, it becomes one of Delivery pipeline operation's checks in DevOps and a failure returns the change; whether a failed ontology check blocks the team's pipeline is set by the team, and it is a non-conformance only where an approved standard requires the check (decisions, Product Development 3 and 8; Knowledge Engineering 2).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing from DevOps to make the tooling available | The team takes it into its own pipeline by its own choice | no | Never required: adopting is optional; only a Management-approved standard binds (decision, Product Development 3) |
| Lessons from release incidents (the row is two-way, "lessons from release incidents back") | What a team's release or roll-back incident showed, going directly into `tech:capability/release-and-roll-back-practice` as an input, with no Product Team innovation intake (open register, tech-075) | no | When the team chooses to share one; never required |
| DevOps capacity planning, by way of two rows | The route by which DevOps capacity planning reaches the practices: through the SRE row ("reliability and observability practices & tooling", where `tech:capability/capacity-planning-practice` is carried) and through this row for the tooling (open register, tech-074) | no | When the practice or tooling is offered |

The tooling, once run, needs the team's own shipped component inventory (capability contract, precondition 2); that stays inside the Product Team and does not cross this link.

## Permitted interactions

This is a **service** (open host service) from the Technical Team to the Product Teams, never an approval gate in either direction.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| CI/CD practices & pipeline tooling | Make the tooling available; say what it watches and what it does not | Run it for a team; patch, upgrade or run anything in a product or in production; require a team to adopt it or to act on a finding; set whether an adopted check blocks a team's pipeline; read a team's findings (no row carries them back) |
| DevOps (Product Team) | Take the tooling into the team's own pipeline, run it, enforce an adopted check there (a failure returns the change), set whether a failed ontology check blocks its pipeline, and keep what it finds within the team; a security-relevant dependency watch finding goes once to Business Support's Vulnerability tracking (decisions, Product Development 8; Knowledge Engineering 2; Data Management & Security 6) | Ask the Technical Team to run it or to act on a finding in the product |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Shipped component inventory | Product Team (candidate term) | The record the tooling watches; it is the team's own |
| *Proposed.* Live product change | Product Team (proposed name) | A drafted upgrade stands only as one, on the Product engineer's approval |
| *Proposed.* Dependency watch finding | Technical (proposed term) | Proposed in this run's notes |
| *Proposed.* Dependency watch tooling | Technical (draft) | Proposed in this run's notes |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The tooling is asked for before a release of it has been made available | `tech.not-ready.dependency-watch-tooling-not-published` | Waits for it |
| The Technical Team is asked to run the tooling for the team or to patch or upgrade a product | `tech.declined.components-are-provided-not-run` (existing) | Runs the tooling and makes the change itself |
| The tooling is asked to require the team to act on a finding | `tech.declined.dependency-watch-requires-nothing` | Looks to approved standards, Business Support's security and privacy policies, and legal and financial obligations |

## Links

- Capability contracts on each side: Technical: [`dependency-watch-tooling`](dependency-watch-tooling.md), [`pipeline-tooling-provision`](pipeline-tooling-provision.md), [`documentation-and-permissions-checks`](documentation-and-permissions-checks.md), [`component-inventory-tooling`](component-inventory-tooling.md), [`mcp-catalog-refresh`](mcp-catalog-refresh.md), [`ontology-check-integration`](ontology-check-integration.md), [`mandatory-change-tooling`](mandatory-change-tooling.md), [`release-and-roll-back-practice`](release-and-roll-back-practice.md), [`contract-compatibility-checking`](contract-compatibility-checking.md), [`openapi-specification-generation`](openapi-specification-generation.md), [`permissions-file-tooling`](permissions-file-tooling.md). Product Team: [`release-planning-and-rollback`](../../../product-team/knowledge-catalog/contracts/release-planning-and-rollback.md) receives the release practice; the findings are used in [`live-product-maintenance`](../../../product-team/knowledge-catalog/contracts/live-product-maintenance.md) and the inventory comes from [`shipped-component-inventory`](../../../product-team/knowledge-catalog/contracts/shipped-component-inventory.md).
- Specifications: [`../specifications/dependency-watch-tooling.feature`](../specifications/dependency-watch-tooling.feature)
- Rules: [`team-records-the-components-its-product-ships`](../../../product-team/knowledge-catalog/policies/team-records-the-components-its-product-ships.md)
- Decisions: Technical domain map, Scope decisions, "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review, "Who records the third-party and open-source components products ship?".

## Open questions

1. *Closed* (third open register, tech3-011, 10 December 2026): the contract now lists every release the row carries that a capability contract places on it: pipeline tooling, dependency watch tooling, packaged ontology check steps, the MCP generator and catalog refresh steps, documentation and permissions checks, component inventory tooling, mandatory change tooling, the release and roll-back practice and tooling, and the contract compatibility, OpenAPI generation and permissions file tooling. The error rows above still cover the dependency watch tooling only; each capability contract holds its own codes.
2. *Closed* (Product Development 3 and 8): adopting is optional; an adopted check is enforced by the team's own pipeline, and only a Management-approved standard binds.
3. *Closed* (Delivery Practices & Tooling 4): a release is made available directly on this row, versioned with Semantic Versioning, once a Pipeline tooling engineer other than its builder approves it.
4. The graph relates the capability to Product engineering, where upgrades are made; this row reaches DevOps. Passing findings within the team is the Product Team's own arrangement (needs agreement from `pt-product-development`).

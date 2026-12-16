---
id: tech:catalog/contract/automation-agent-tooling-to-ci-cd-practices-pipeline-tooling-automation
status: accepted
steward: tech:role/agent-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/automation-agent-tooling
  to: tech:subdomain/ci-cd-practices-pipeline-tooling
  carries: "automation"
  maps: [ontologies/technical/domain-models/context-map.md]
graph_nodes: [tech:subdomain/automation-agent-tooling, tech:subdomain/ci-cd-practices-pipeline-tooling]
sources:
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/journey-map.md
  - tech:catalog/capability/pipeline-automation
  - tech:catalog/specification/pipeline-automation
  - tech:catalog/contract/pipeline-automation
  - tech:catalog/contract/ontology-check-integration
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
---

# Automation & agent tooling to CI/CD practices & pipeline tooling, automation: cross-domain contract

Promises CI/CD practices & pipeline tooling approved releases of automation, each saying what it runs, for it to host in pipeline tooling and package as pipeline steps that Product Teams run in their own pipelines. Both sides are in the Technical Team, in different domains.

## Context-map link realized

- Technical Team context map, section 1, subdomain connections: "Automation & agent tooling | CI/CD practices & pipeline tooling | automation | Automation runs in the pipelines teams operate" (`ontologies/technical/domain-models/context-map.md`).
- Domain coupling, between domains: "Knowledge Engineering, AI & Agent Engineering, Architecture & Standards → Delivery Practices & Tooling | Customer–supplier | Ontology checks, contracts, MCP generation and standards all end up as pipeline tooling."

The link is inside one team, so only the Technical map shows it.

## Owner

Automation & agent tooling (Technical Team, AI & Agent Engineering) owns the meaning of the automation: what each release runs. CI/CD practices & pipeline tooling (Technical Team, Delivery Practices & Tooling) is its customer and owns how the automation is hosted in pipeline tooling and packaged as pipeline steps (`tech:capability/ontology-check-integration`, precondition 2). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/pipeline-automation`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| An approved release of the automation | Automation meant to run on delivery in the pipelines teams operate, with what it runs; for evaluation, the approved evaluation tooling it runs | no | Once the Agent tooling engineer has approved the release (capability contract, guarantees 1 and 2) |
| That no release is available | That nothing approved has been made available | no | On asking |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as flowing back on this row | The row runs one way | no | Open: whether CI/CD practices & pipeline tooling reports packaging faults or which teams run the steps (open question 2) |

## Permitted interactions

Kind of interface: **customer–supplier** inside the Technical Team (Technical context map, domain coupling). Not an approval gate on any Product Team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Automation & agent tooling | Make an approved release available; say what it runs | Host it in pipeline tooling or package it as pipeline steps; run it in a team's pipeline or on a product; require a team to adopt it; approve or block a team's release (capability contract, guarantees 3 to 5) |
| CI/CD practices & pipeline tooling | Host an approved release in pipeline tooling, package it as pipeline steps and offer them to Product Teams | Change what the automation runs; run it in a team's pipeline or in production (Technical domain map, scope decisions). *Proposed:* Open: whether it may package automation this subdomain has not approved (open question 3) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Pipeline automation | none | Proposed in this run's notes for the Technical glossary |
| Agent evaluation tooling | tech | Technical glossary, draft |
| Tools-development sandbox | tech | Technical glossary, draft |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A release is asked for before one has been approved | `tech.not-ready.pipeline-automation-not-approved` | Waits for, or asks for, an approved release |
| *Proposed.* A release is asked for and none exists | `tech.not-found.pipeline-automation-not-found` | Checks which release is meant |
| Automation is to be packaged and none has been received on this row | `tech.not-ready.pipeline-automation-not-received` (existing) | Asks Automation & agent tooling for it |
| Automation & agent tooling is asked through this link to host or package the automation, run it in a team's pipeline, approve or block a release, or require a team to adopt it | `tech.declined.outside-pipeline-automation` | CI/CD practices & pipeline tooling hosts and packages; the Product Team decides |
| A failing step is to be made to stop, or not stop, a team's pipeline or release by either side of this link | `tech.declined.outside-pipeline-automation` | Nothing is set here: a failed step is a result reported to the Product Team, and the team sets whether a failure stops its own pipeline or release (fifth open register, tech5-061, confirmed by The Board, 11 December 2026) |

## Links

- Capability contracts on each side: [`pipeline-automation.md`](pipeline-automation.md); CI/CD side: [`ontology-check-integration.md`](ontology-check-integration.md).
- Specifications: [`../specifications/pipeline-automation.feature`](../specifications/pipeline-automation.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, purpose; Delivery Practices & Tooling ("Product Teams run their own pipelines and operations. The Technical Team provides the practices and the tooling."); scope decisions "DevOps, CI/CD & reliability" and "Production operations".

## Open questions

1. *Closed* (Delivery Practices & Tooling 4; Knowledge Engineering 3): packaged steps reach the Product Teams' DevOps on the row "pipeline tooling, CI checks and release practice", released directly by CI/CD practices & pipeline tooling (`ontology-check-integration`, guarantees 6 and 8).
2. Whether anything comes back: packaging faults, or which teams run the steps.
3. Whether CI/CD practices & pipeline tooling may package automation that has not been approved here (the Ontology check integration contract has its own approval by the Pipeline tooling engineer; whether that replaces or follows this one is not recorded). Needs agreement from `tech-delivery-practices-tooling`.
4. Whether the tool-catalog refresh travels on this row or only on "MCP tool generation | CI/CD practices & pipeline tooling | tool-catalog refresh".

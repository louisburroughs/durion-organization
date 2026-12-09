---
id: pt:catalog/capability/live-product-maintenance
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/live-product-maintenance]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance other 18)
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/contract/records-disposal
  - bss:catalog/contract/legal-hold-handling
  - tech:catalog/contract/automation-agent-tooling-to-product-engineering-model-change-notice
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-039)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-054)
---

# Live product maintenance

Keeping the released product healthy by fixing defects, applying patches and upgrading its dependencies. It passes the model change notice on inside the team (confirmed, open register, pt-054). It does not dispose of records: the disposal of product records held in production sits in Backup and restore operation (decided, open register, bss-039); the graph still has this capability at stage 5 of `bss:journey/retention-and-disposal-cycle` ("Disposal by each holder") until the graph change in the notes is applied.

This is a candidate capability (`props.status: candidate`, `basis: proposal` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Product engineering**, in the Product Team's **Product Development** domain (`pt:subdomain/product-engineering`): "Building, coding and testing the product to the approved catalog and contracts, using the team's chosen architectures, frameworks and approved standards" (domain map).

The graph relates the capability to:

- **DevOps** (same domain): "deployment of the fixes and upgrades". Context-map row "Product engineering | DevOps | releases".
- **Security operations & incident response** (Business Support Team): "notice to the team of which vulnerabilities to fix". No context-map row carries this notice into Product engineering; the only Business Support row on incidents lands in SRE ("SRE | incident handling | Two-way").
- **Reusable frameworks & components** (Technical Team): "source of new releases of shared components". Rows "Product engineering | packaged reusable assets" and "frameworks, standard billing integration", into the Product Team.
- **Automation & agent tooling** (Technical Team): "notice to the team when an AI model the product depends on changes or is ending". Row "Product engineering | Notice when an AI model provider changes a model or ends support", carried by `tech:catalog/contract/automation-agent-tooling-to-product-engineering-model-change-notice`. Product engineering passes the notice on to Purchasing & outside services and to SRE inside the team (Finance other 18).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Product engineer (`pt:role/product-engineer`).
- **Contributing:** Delivery engineer (`pt:role/delivery-engineer`): deployment of fixes, patches and dependency upgrades. Site reliability engineer (`pt:role/site-reliability-engineer`): defect and vulnerability signals from the running product.
- **Named on stage 5 of the retention journey:** Site reliability engineer (Product Team), among the holders' roles.

## How it is done

Candidate, from the graph: **mode** AI-led and human-approved, with deterministic as the secondary mode; **provider** in-house. Reason given: "Dependency updates are raised automatically and AI drafts defect fixes; a role approves each change to the live product."

## Starts when

- A defect is reported or found (`pt:journey/defect-resolution`, stages 2 and 4), a vulnerability is reported (`pt:journey/vulnerability-remediation`, stages 2 and 3), a component release, advisory or withdrawal calls for an upgrade (`pt:journey/component-and-dependency-upkeep`, stage 4), or an AI model the product uses changes or ends (`pt:journey/ai-model-change`, stages 1 and 2).

## Ends when

- A drafted change to the live product has been approved and passed to DevOps as a release, or declined.

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Disposal of product records is in Backup and restore operation.** It disposes of product records held in production, including backups, to the retention schedule and after a fresh check for legal holds; disposal of a closed customer's data stays in Customer environment closure (open register, bss-039; [retention schedule and legal holds reach everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)).
- **Model change notice.** This capability passes it to Purchasing & outside services and SRE (open register, pt-054).
- **Deployment is not done here.** Fixes and upgrades are deployed in DevOps (graph edge; context-map row "releases").

Not settled; each is an open question:

- How the team learns the schedule and the holds is now Backup and restore operation's open question.

## Rules it depends on

- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (`bss`, application policy).
- Approval of each change to the live product rests on the graph's candidate mode and its reason, not on a catalog rule.
- Approved standards are constraints the team accepts as they are (context-map design principle 3); none is written.

## Used by

| Journey | Stage |
| --- | --- |
| `bss:journey/retention-and-disposal-cycle` | 5, Disposal by each holder |
| `pt:journey/defect-resolution` | 2 and 4 |
| `pt:journey/product-incident` | 8 |
| `pt:journey/security-incident-product-side` | 5 |
| `pt:journey/vulnerability-remediation` | 2 and 3 |
| `pt:journey/component-and-dependency-upkeep` | 4 |
| `pt:journey/ai-model-change` | 1 and 2 |
| `pt:journey/ai-agent-misbehaviour` | 5 |
| `pt:journey/mandatory-change-implementation` | 4 |
| `pt:journey/product-cover-handover` | 4 |

Other teams' journeys (from their graphs; not examined for this draft): `bss:journey/security-testing-cycle` (4), `bss:journey/vulnerability-remediation` (4), `bss:journey/privacy-request-handling` (5), `bss:journey/legal-hold` (4), `bss:journey/data-quality-issue` (4), `mgmt:journey/standard-non-conformance` (3), `tech:journey/model-change-notice` (6), `tech:journey/agent-tooling-fault-correction` (6), `tech:journey/component-inventory-and-dependency-watch` (4), `tech:journey/adopter-fault-notification` (6).

## Specification

[`../specifications/live-product-maintenance.feature`](../specifications/live-product-maintenance.feature)

## Contract

[`../contracts/live-product-maintenance.md`](../contracts/live-product-maintenance.md) (draft)

## Open questions

1. **Which Product Team capability disposes of records a product holds.** *Decided* (open register, bss-039; confirmed 9 December 2026): Backup and restore operation. Nothing is disposed of here. Stage 5 of `bss:journey/retention-and-disposal-cycle` still names this capability and Production AI agent oversight in the graph; the graph change is in the notes. Whether Production AI agent oversight's own disposal stays is not decided.
2. (Moved to Backup and restore operation: how the schedule and holds reach the team.)
3. (Moved to Backup and restore operation: evidence of disposal.)
4. (Moved to Backup and restore operation: no retention period is published.)
5. **Vulnerability notice.** The graph has Security operations & incident response give notice of which vulnerabilities to fix; no context-map row carries it into Product engineering. Needs agreement from `bss-data-management-security`.
6. **Defect triage.** No capability covers triage and prioritization against planned work (journey gap, `pt:journey/defect-resolution`, stage 2).
7. (Moved to Backup and restore operation: outside law on how customer data must be deleted.)
8. **Model change notice.** *Confirmed* (open register, pt-054): this capability passes it; "provisional" is dropped.

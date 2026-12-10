---
id: pt:catalog/capability/release-planning-and-rollback
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/release-planning-and-rollback]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/release-deployment
  - pt:catalog/contract/incident-response
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - tech:catalog/contract/incident-practice-guidance
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 14)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-017)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-036)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-25)
---

# Release planning and rollback

Planning each release, weighing its deployment risk, preparing the way back and telling those affected what is changing. In the journey *Handling a product incident* (`pt:journey/product-incident`) it is where a release can be taken back to the prepared way back while the incident is handled and resolved (stage 4, "Handling and resolution").

This is a candidate capability (`props.status: candidate`, `basis: proposal` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **DevOps**, in the Product Team's **Product Development** domain (`pt:subdomain/devops`): "Deploying and running the product in production, including its pipelines and embedded billing integration" (domain map).

The graph relates the capability to:

- **Project management** (Product Team, Management domain): "source of the planned work a release carries". No context-map row links Project management with DevOps; the row "Project management | Product engineering | planned work" lands in Product engineering.
- **Customer support** (Product Team, Customer Experience domain): "destination of notice of what a release changes". No context-map row links DevOps with Customer support.
- **CI/CD practices & pipeline tooling** (Technical Team): "source of release and roll-back practices". The row "DevOps | pipeline tooling, CI checks | Into the Product Team" (`tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`) carries tooling and checks; whether practices travel on it is not stated.

Within the domain (shared kernel "Release, environment, incident"): releases come from Product engineering (row "Product engineering | DevOps | releases"); deployment is Release deployment's, in the same subdomain; operational signals go to SRE (row "DevOps | SRE | operational signals"), where Incident response handles incidents.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Delivery engineer (`pt:role/delivery-engineer`).
- **Contributing:** Product engineer (`pt:role/product-engineer`): "Content and risk assessment of each release". Site reliability engineer (`pt:role/site-reliability-engineer`): "Roll-back readiness and post-release health checks". Support specialist (`pt:role/support-specialist`): "Receipt of notice of release changes for customer support".
- **Named on stage 4 of the journey:** Incident coordinator, Site reliability engineer, Product engineer, Delivery engineer.

## How it is done

Candidate, from the graph: **mode** AI-led and human-approved; **provider** in-house. Reason given: "AI can draft the plan, risk assessment, rollback steps and notices; a role accepts the deployment risk for each release." *Proposed:* the Delivery engineer, the accountable role, is the role that accepts the deployment risk.

## Starts when

- A set of changes is ready to go to customers (`pt:journey/production-release`, trigger and stage 1; `pt:journey/feature-delivery`, stage 7).
- A release fails after deployment (`pt:journey/production-release`, stage 6, "Roll-back when the release fails").
- In this journey: a product incident is being handled (stage 4), and returning production to the way back prepared for a release is one way to restore service. When a roll-back is chosen over a fix is not recorded.

## Ends when

- A release plan, with its deployment risk accepted and its way back prepared, is ready for Release deployment, and Customer support has been told what the release changes; or the plan is declined.
- On a roll-back: production runs the version the way back leads to, the Site reliability engineer has checked production health, and those affected know what changed (`pt:journey/production-release`, outcome).

## Exceptions

Settled by a recorded decision or a catalog source:

- **Deployment is not done here.** An approved release is deployed in Release deployment, which does not roll a failed release back (`pt:catalog/contract/release-deployment`, guarantee 5, and its error `pt.undecided.failed-deployment-state`: "roll-back is Release planning and rollback's").
- **The team handles its own incident.** Below the level of a declared emergency, the product incident is handled in the team, coordinated by the Incident coordinator; a person commands a serious incident and decides its trade-offs (`pt:catalog/contract/incident-response`, guarantees 1 and 5; Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?"). A roll-back during an incident is part of that handling; referral to the Management Team is not done here.
- **Practices are offers.** The Technical Team's release and roll-back practices are adopted by the team on demonstrated value; the Technical Team runs nothing in production (Product Team context map, design principle 2; `tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`, Permitted interactions; `tech:catalog/contract/incident-practice-guidance`).
- **A roll-back during a product incident** is decided by the Incident coordinator and carried out by the Delivery engineer (decided 7 December 2026, Product Development 1).
- **The pre-release report is weighed, not blocking.** Catalog stewardship & change control gathers its findings into one report for the release; the team weighs it, and only an approved standard can make a check blocking (Product Ontology 10 and 11).
- **A roll-back is reported to Catalog stewardship & change control.** Help content reverts with the release, and the catalog reverts only if the meaning is withdrawn (Product Ontology 14).
- **Periodic delivery risk is an input to the team's risk report** (open register, pt-029; open register 2, pt2-017 and pt2-036, decided 10 December 2026): this capability, where deployment risk is weighed, sends the periodic delivery risk to Project management for `pt:capability/team-risk-reporting`, on the Delivery engineer's approval, on a new row "DevOps -> Project management" and by the edge `precedes` `pt:capability/team-risk-reporting` ("An input to the team's risk report."). An event keeps its own route. What the report holds is Enterprise risk's policy content.

Not settled; each is an open question:

- How the team agrees a release carrying higher risk, consensus or a delegated call (gap, `pt:journey/production-release`, stage 1).
- Notice of a release to customers themselves (gap, `pt:journey/production-release`, stage 3); only notice to Customer support has a source.
- What state production is in after a failed deployment, before a roll-back (`pt.undecided.failed-deployment-state`).

## Rules it depends on

- No catalog rule entry. Acceptance of the deployment risk rests on the graph's candidate mode and its reason; the split with Release deployment rests on its contract; the incident authority rests on `pt:catalog/contract/incident-response` and the Decisions from review.
- [Cross-team emergencies are declared in Enterprise risk](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md) (`mgmt`): an incident that crosses teams is referred, not handled here alone.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/product-incident` | 4, Handling and resolution |
| `pt:journey/production-release` | 1, Planning of the release and its risk; 3, Notice of the change to support and customers; 6, Roll-back when the release fails; 7, Periodic delivery-risk input to the team's risk report (with the Delivery engineer and the Work coordinator, who receives it for Team risk reporting; The Board, 10 December 2026, C-25; the graph edge is for the Product Team steward) |
| `pt:journey/feature-delivery` | 7, Release of the feature |
| `pt:journey/help-content-update` | 1 |
| `pt:journey/release-education-readiness` | 1 |
| `pt:journey/product-launch` | 4 |
| `pt:journey/pre-release-ontology-check` | 6 |

Other teams' journeys (from their graphs; not examined for this draft): `tech:journey/release-and-rollback-practice-adoption` (4), `tech:journey/product-technology-transfer-support` (3).

## Specification

[`../specifications/release-planning-and-rollback.feature`](../specifications/release-planning-and-rollback.feature)

## Contract

[`../contracts/release-planning-and-rollback.md`](../contracts/release-planning-and-rollback.md) (draft)

## Open questions

1. **Who decides a roll-back during a product incident.** The Incident coordinator commands a serious incident and decides its trade-offs (`pt:catalog/contract/incident-response`, guarantee 5); the Delivery engineer owns this capability and accepts the deployment risk. Settled on 7 December 2026 (Product Development 1): the Incident coordinator decides the roll-back and the Delivery engineer carries it out.
2. **Who approves a release and how a higher-risk release is agreed** (gap, `pt:journey/production-release`, stage 1; `pt:catalog/contract/release-deployment`, open question 1). Whether accepting the deployment risk here is the approval for deployment Release deployment needs is not recorded.
3. **Notice to customers themselves** of what a release changes: no capability covers it (gap, `pt:journey/production-release`, stage 3).
4. **No context-map row** carries notice of a release from DevOps to Customer support, or planned work from Project management to DevOps; the graph shows both.
5. **Release and roll-back practices:** whether they reach DevOps on the row "pipeline tooling, CI checks" or by another route.
6. **When a roll-back is chosen over a fix** during an incident, and what is done about data written by the release being rolled back: no source.

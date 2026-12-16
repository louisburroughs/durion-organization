---
id: tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling
status: accepted
steward: tech:role/observability-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/reliability-observability-practices
  to: pt:subdomain/sre
  carries: "reliability and observability practices & tooling"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/reliability-observability-practices, pt:subdomain/sre]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/product-team/domain-models/domain-map.md, tech:catalog/capability/observability-pattern-adoption, tech:catalog/specification/observability-pattern-adoption, tech:catalog/contract/observability-pattern-adoption, tech:catalog/policy/tools-development-sandboxes-are-non-production, pt:catalog/contract/reliability-monitoring, tech:catalog/contract/reliability-practice-guidance, tech:catalog/contract/incident-practice-guidance, tech:catalog/contract/backup-and-recovery-practice, tech:catalog/contract/capacity-planning-practice, "ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-074)", tech:catalog/contract/monitoring-tooling-provision, "ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-061)"]
---

# Reliability & observability practices to SRE, reliability and observability practices and tooling: cross-domain contract

Promises every Product Team's SRE and DevOps that a reliability or observability practice it takes from the Technical Team was accepted before it was offered, binds the team to nothing, and leaves setting up and running monitoring, recovery, incident handling and capacity in the product to the team. The row was renamed from "observability practices & tooling" and now carries recovery, incident and capacity-planning practice from Reliability & observability practices, besides observability practice; backup and recovery *requirements* still travel the standards path (decision, Delivery Practices & Tooling 1). The row also carries tooling: all observability and monitoring tooling is supplied by Monitoring tooling provision, and Observability pattern adoption offers practices only, pointing to a released version where a practice needs tooling (fourth open register, tech4-061).

## Context-map link realized

- Technical Team context map, section 4, Product Teams: "Reliability & observability practices | reliability and observability practices & tooling (recovery, incident and capacity-planning practice); lessons from incidents back; the Product Team's end is SRE only, and DevOps capacity planning reaches the practices through the SRE row and the "pipeline tooling, CI checks" row | Two-way" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: "SRE | reliability and observability practices & tooling (recovery, incident and capacity-planning practice); lessons from incidents back | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

Both rows carry the label decided in Delivery Practices & Tooling 1. The ends are decided (open register, tech-074, Option B, 9 December 2026): the Technical end is `tech:subdomain/reliability-observability-practices`; the Product Team end is `pt:subdomain/sre` only, and the row is made two-way. DevOps has no end of this row and uses the "pipeline tooling, CI checks" row. The route by which DevOps capacity planning reaches the practices is through this row (SRE, where `tech:capability/capacity-planning-practice` is carried) and through the "pipeline tooling, CI checks" row (`tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`, Required table).

## Owner

Reliability & observability practices (Technical Team, Delivery Practices & Tooling) owns the meaning of the reliability and observability practices and tooling it offers. SRE (Product Team, Product Development) is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capabilities: `tech:capability/observability-pattern-adoption` (observability practices); `tech:capability/reliability-practice-guidance` (reliability practice, including runbooks); `tech:capability/incident-practice-guidance` (incident practice); `tech:capability/backup-and-recovery-practice` (recovery practice); `tech:capability/capacity-planning-practice` (capacity-planning practice) (decision, Delivery Practices & Tooling 1). The tooling half sits with `tech:capability/monitoring-tooling-provision`, which supplies all observability and monitoring tooling (fourth open register, tech4-061); agent-trail tooling sits with `tech:capability/agent-action-observability`. On the Product Team side the capability that uses what is offered is `pt:capability/reliability-monitoring` (SRE), whose contract lists "Reliability and observability practices and tooling" among its inputs; Recovery exercising takes recovery practice, and Post-incident review sends lessons back.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| An offered observability practice | A practice Product Teams can use to observe their running products, drafted from a reference architecture's observability pattern | no | *Proposed:* Once the Observability tooling engineer has approved it (capability contract, guarantees 1 and 3) |
| An offered reliability, incident, recovery or capacity-planning practice | A practice from Reliability practice guidance, Incident practice guidance, Backup and recovery practice or Capacity planning practice, which a team may use for the product it operates | no | *Proposed:* Once accepted, as each capability contract states |
| *Proposed.* That no practice is offered yet | That nothing has been offered | no | On asking |
| An offered version of the monitoring tooling | Monitoring and observability tooling teams install and operate themselves, from Monitoring tooling provision; an observability practice that needs tooling points to such a version (fourth open register, tech4-061) | no | *Proposed:* Once the Observability tooling engineer has approved the version (`tech:catalog/contract/monitoring-tooling-provision`, guarantees 1, 3 and 11) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Lessons from post-incident reviews | The row is two-way (open register, tech-074; decision Delivery Practices & Tooling 3): a team may send a lesson from a post-incident review back, as a direct input to Incident practice guidance | no | When the team chooses to share one. Nothing else is recorded as flowing back; *Proposed:* open: whether a team reports a monitoring need, which practices it has taken up, or a fault (open question 3). The Technical Team's one register of what it has recommended and who adopted it sits in Reusable frameworks & components (Technical domain map, Decisions from review), which is another capability's |

## Permitted interactions

Kind of interface: a **service** the Technical Team publishes once for every Product Team (Technical context map, domain coupling, "Delivery Practices & Tooling → Product Teams | Open host service | Tooling the teams run themselves"). It is never an approval gate: a Product Team uses a practice by its own choice, and the Technical Team approves nothing in a product. Only a standard approved in Standards binds a team (Technical domain map, purpose and Decisions from review, "Who approves technical standards?").

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Reliability & observability practices | Offer a practice *Proposed:* once it is approved; say which practices are offered | Install, operate or monitor anything in a product; set a product's reliability targets; handle an incident (capability contract, guarantee 4); require a team to use a practice (guarantee 5); set backup and recovery requirements on this row, which travel the standards path (decision, Delivery Practices & Tooling 1) |
| SRE, Product Teams (DevOps reads the practices through SRE and the "pipeline tooling, CI checks" row) | Take an offered practice and use it in its own product by its own choice; ask which practices are offered; send lessons from post-incident reviews back (this row is two-way, decision Delivery Practices & Tooling 3; open register, tech-074) | *Proposed:* Open: whether it may change a practice it takes, and whether anything else it reports comes back on this row (open question 3) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Observability practice | Technical Team | Proposed term; in this run's notes |
| *Proposed.* Observability pattern | Technical Team | Proposed term; in this run's notes |
| *Proposed.* Operational signals | Product Team | In the Product Team glossary (candidate term). A practice says how a team observes its product; the signals themselves stay in the product |
| *Proposed.* Reliability measurement | Product Team | In the Product Team glossary (proposed name); made in Reliability monitoring, never here |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* Offered practices are asked for and none has been offered | `tech.not-found.no-observability-practice-offered` | Waits for, or asks for, a practice; its own monitoring is unaffected |
| The Technical Team is asked through this link to install, operate or monitor in a product, set targets or handle an incident | `tech.declined.observability-is-provided-not-run` | The Product Team's SRE does it |
| The Technical Team is asked to require a team to use a practice | `tech.declined.observability-practice-is-not-a-requirement` | A requirement comes only from a standard approved in Standards |
| *Proposed.* It is needed which personal data a practice may tell a team to capture | `tech.undecided.telemetry-personal-data-handling` | Either side stops and raises the open question |

## Links

- Capability contracts on each side: [`observability-pattern-adoption.md`](observability-pattern-adoption.md), [`reliability-practice-guidance.md`](reliability-practice-guidance.md), [`incident-practice-guidance.md`](incident-practice-guidance.md), [`backup-and-recovery-practice.md`](backup-and-recovery-practice.md), [`capacity-planning-practice.md`](capacity-planning-practice.md), [`monitoring-tooling-provision.md`](monitoring-tooling-provision.md); Product Team: [`reliability-monitoring`](../../../product-team/knowledge-catalog/contracts/reliability-monitoring.md).
- Specifications: [`../specifications/observability-pattern-adoption.feature`](../specifications/observability-pattern-adoption.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Product Team context map, section 4 ("The Technical Team runs nothing for the team").

## Open questions

1. *Closed* (fourth open register, tech4-061, 11 December 2026): the tooling half of the row is Monitoring tooling provision's (Exposed table); `tech.undecided.observability-tooling-split` is retired, with no replacement.
5. *Closed* (open register, tech-074, Option B): the decision named "SRE and DevOps"; the row has one Product Team end, SRE, and is two-way; DevOps has no end of it and reads it through SRE, and uses the "pipeline tooling, CI checks" row. Context-map rename and two-way marking are the cartographer's.
2. The row ends in SRE; the Product Team's contract of Reliability monitoring names the Product engineer as contributing "instrumentation of the product code" in Product engineering, where no row brings observability practices.
3. Whether anything comes back: a team's monitoring need (which triggers `tech:journey/monitoring-tooling-lifecycle`), which practices a team has taken up, or a fault it has found.
4. *Closed*: agreed by `pt-product-development`; the Product Team side is stated in its contracts of Reliability monitoring, Recovery exercising and Post-incident review.

---
id: tech:catalog/capability/reliability-practice-guidance
status: accepted
steward: tech:role/reliability-practice-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/reliability-practice-guidance]
sources:
  - ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling; Reliability & observability practices; purpose "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (domain coupling "Delivery Practices & Tooling → Product Teams", open host service; Product Teams, "Reliability & observability practices | observability practices & tooling | Out to the team")
  - ontologies/technical/domain-models/journey-map.md (Improving practice from reliability incidents, stage 4; Adopting reliability practice, stages 1 to 3)
  - ontologies/product-team/domain-models/context-map.md (section 4, "The Technical Team runs nothing for the team"; Technical Team, "SRE | observability practices & tooling | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Reviewing the product's reliability, stage 2)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, roles and relations)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/capability/incident-practice-guidance
  - tech:catalog/contract/monitoring-tooling-provision
  - tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling
  - pt:catalog/contract/on-call-and-operating-procedures
  - pt:catalog/contract/reliability-monitoring
  - pt:catalog/contract/post-incident-review
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 3)
---

# Reliability practice guidance

Defines and demonstrates reliability practices, including service-level targets and operating procedures (runbooks), that Product Teams apply to the products they operate (graph description, unchanged in meaning). It offers practices; it sets no product's targets, writes or approves no product's runbook and runs nothing, and what it offers binds no team.

## Where it sits

Subdomain **Reliability & observability practices** (`tech:subdomain/reliability-observability-practices`), in the Technical Team's **Delivery Practices & Tooling** domain. The domain map gives the subdomain "Reliability practices and monitoring tooling that teams operate themselves". The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **SRE** (Product Team, `pt:subdomain/sre`), "application of the practices to the team's product". The row from this subdomain to SRE is "reliability and observability practices & tooling" and carries the subdomain's reliability practice; its Product Team end is SRE only, and DevOps reaches the practice through SRE and the "pipeline tooling, CI checks" row (decision, Delivery Practices & Tooling 1; open register, tech-074).

The runbook practice sits here. Incident practice guidance points to it, and stage 2 of `pt:journey/on-call-arrangement` (runbooks) uses this capability (decision, Delivery Practices & Tooling 2).

The interface to Product Teams is an **open host service**: "Tooling the teams run themselves" (Technical context map, domain coupling).

## Roles

- **Accountable:** Reliability practice engineer (`tech:role/reliability-practice-engineer`).
- **Contributing:** Observability tooling engineer (`tech:role/observability-tooling-engineer`): "Measurement tooling behind the service-level targets".
- **Named on the journeys that use it:** Reliability practice engineer (`tech:journey/incident-practice-learning`, stage 4, with the Observability tooling engineer; `tech:journey/reliability-practice-adoption`, stage 2; `pt:journey/reliability-review`, stage 2, with the Product Team's Site reliability engineer).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Choosing service-level targets and procedures to recommend, and demonstrating them to teams, needs a person's judgement and credibility; AI drafts." *Proposed:* so an AI agent may draft a practice, and a person holding the Reliability practice engineer role decides whether it is offered.

## Starts when

- A Product Team's post-incident review points to a gap in shared reliability practice, and the lesson has been taken in (`tech:journey/incident-practice-learning`, trigger, stage 3 "Intake of the lesson" and stage 4 "Revision of practice or tooling"). The lesson comes in directly to Incident practice guidance as an input, in the same subdomain; Product Team innovation intake is not on this route (decision, Delivery Practices & Tooling 3).
- A Product Team writes or keeps up its runbooks (`pt:journey/on-call-arrangement`, stage 2; decision, Delivery Practices & Tooling 2).
- A Product Team prepares a product for production or asks for help with its reliability (`tech:journey/reliability-practice-adoption`, trigger, stages 1 and 2).
- A Product Team sets its own reliability targets and looks for the practices on offer (`pt:journey/reliability-review`, stage 2).

## Ends when

A drafted reliability practice has been accepted by the Reliability practice engineer and is offered to every Product Team; or it has been declined and is offered to no team. Setting a product's own reliability targets and writing, approving and working from its runbooks is the Product Team's work, in On-call and operating procedures and Reliability monitoring (`pt:capability/on-call-and-operating-procedures`, `pt:capability/reliability-monitoring`, SRE; `tech:journey/reliability-practice-adoption`, stage 3).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Provided, not run.** The Technical Team runs nothing in production; Product Teams build, deploy and run their own products (Technical domain map, purpose and scope decisions "DevOps, CI/CD & reliability" and "Production operations"; [policy](../policies/tools-development-sandboxes-are-non-production.md), point 1). "The Technical Team runs nothing for the team" (Product Team context map, section 4). The team sets its own targets and procedures and operates them itself (`tech:journey/reliability-practice-adoption`, stage 3 and outcome).
- **Offered, not required.** "Demonstrate, don't police ... Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose; Decisions from review, "Who approves technical standards?"). An offered practice binds no team.
- **A drafted practice is not an offered one.** A person decides whether what AI drafts is offered (graph mode and reason; candidate).
- **Runbook practice sits here**, not in Incident practice guidance, which points to it (decision, Delivery Practices & Tooling 2).
- **Route to the Product Teams.** Reliability practice reaches SRE on the row "reliability and observability practices & tooling", and DevOps through SRE (decision, Delivery Practices & Tooling 1; open register, tech-074).
- **Lessons from incidents** come in through Incident practice guidance as a direct input, not through Product Team innovation intake (decision, Delivery Practices & Tooling 3).

Not settled; each is an open question:

- How a team's own targets relate to the service levels it has promised customers (open question 4).
- What is checked before a practice is offered, and the Observability tooling engineer's part (open question 5).

## Rules it depends on

- [The tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1: the Technical Team runs nothing in production.
- Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules: "Demonstrate, don't police" and "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose; Decisions from review).
- [Engineering principles: delivery](../policies/engineering-principles-delivery.md) (Technical Team, accepted), EP-OPS-03, EP-OPS-11 and EP-OPS-12.
- No law is stated here. The RAG holds no source on any legal duty about a product's availability or its runbooks; a practice offered here states none.

## Used by

| Journey | Stage |
| --- | --- |
| `tech:journey/incident-practice-learning`, Improving practice from reliability incidents | 4, Revision of practice or tooling |
| `tech:journey/reliability-practice-adoption`, Adopting reliability practice | 2, Guidance on targets and runbooks |
| `pt:journey/reliability-review`, Reviewing the product's reliability | 2, Setting of the team's own reliability targets |
| `pt:journey/on-call-arrangement`, Arranging on-call cover and runbooks | 2, Writing and upkeep of runbooks (decision, Delivery Practices & Tooling 2) |

The specification and contract are written for the first; the others were read for triggers.

## Specification

[`../specifications/reliability-practice-guidance.feature`](../specifications/reliability-practice-guidance.feature)

## Contract

[`../contracts/reliability-practice-guidance.md`](../contracts/reliability-practice-guidance.md) (draft). Reliability practice reaches the Product Teams on the row the cross-domain contract [`reliability-observability-practices-to-sre-observability-practices-tooling.md`](../contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md) realizes, renamed "reliability and observability practices & tooling" (decision, Delivery Practices & Tooling 1).

## Personal data

None is held here. The capability offers practices and runs nothing, so no customer's, user's or member's data passes through anything the Technical Team operates. A lesson a Product Team might share from a post-incident review could name people; no route brings such lessons here yet (open question 3).

## Open questions

1. *Closed* (Delivery Practices & Tooling 2): the runbook practice sits here; Incident practice guidance points to it.
2. *Closed* (Delivery Practices & Tooling 1): the row to SRE is "reliability and observability practices & tooling", drawn in both maps; DevOps reads it through SRE (tech-074).
3. *Closed* (Delivery Practices & Tooling 3): a lesson goes directly into Incident practice guidance as an input. The Product Team's side of that message (`pt.undecided.incident-lessons-to-technical-team-not-agreed`) and its context-map row are still to be added.
4. **Targets and customer commitments.** "Who sets a product's service-level targets in relation to customer commitments is not stated" (`tech:journey/reliability-practice-adoption`, stage 2, gap); "How the team agrees its own reliability targets is not decided" (`pt:journey/reliability-review`, stage 2, gap). A practice offered here says nothing about either until it is decided.
5. **What is checked before a practice is offered**, and whether the Observability tooling engineer's view of the measurement tooling is needed first.
6. **Hand-over to adoption.** Stage 5 offers the revision through Adoption documentation and Adoption support (Packaging & dissemination); no context-map row carries a practice from this subdomain there.
7. **Withdrawing a superseded practice** is not covered by any operation or capability.
8. **Role question, parked:** who holds the Reliability practice engineer role is a role question for the Management domain map's open questions.

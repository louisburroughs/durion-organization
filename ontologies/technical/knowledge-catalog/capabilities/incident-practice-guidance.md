---
id: tech:catalog/capability/incident-practice-guidance
status: accepted
steward: tech:role/reliability-practice-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/incident-practice-guidance]
sources:
  - ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling; Reliability & observability practices; purpose "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (domain coupling "Delivery Practices & Tooling → Product Teams", open host service; Product Teams, "Reliability & observability practices | observability practices & tooling | Out to the team")
  - ontologies/technical/domain-models/journey-map.md (Improving practice from reliability incidents, stages 3 and 4)
  - ontologies/product-team/domain-models/context-map.md (section 4, "The Technical Team runs nothing for the team"; Technical Team, "SRE | observability practices & tooling | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Handling a product incident, stage 4; Arranging on-call cover and runbooks, stage 2)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, roles and relations)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - pt:catalog/capability/incident-response
  - pt:catalog/contract/incident-response
  - pt:catalog/contract/post-incident-review
  - pt:catalog/contract/on-call-and-operating-procedures
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-076)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-074)
---

# Incident practice guidance

Offers incident handling and post-incident review practices for the reliability incidents Product Teams manage themselves (graph description, unchanged in meaning). It offers practices; it handles, commands and reviews no incident in any product, and what it offers binds no team.

## Where it sits

Subdomain **Reliability & observability practices** (`tech:subdomain/reliability-observability-practices`), in the Technical Team's **Delivery Practices & Tooling** domain. The domain map gives the subdomain "Reliability practices and monitoring tooling that teams operate themselves". The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to three subdomains in other teams:

- **SRE** (Product Team), "handling of the product's incidents". The row from this subdomain to SRE becomes "reliability and observability practices & tooling" and carries incident practice (decision, Delivery Practices & Tooling 1; needs agreement from `pt-product-development`); its Product Team end is SRE only and it is two-way (open register, tech-074), so a lesson comes back on it.
- **Security operations & incident response** (Business Support Team), "security incident response". *Decided* (open register, tech-076, 9 December 2026): a row from Reliability & observability practices to Security operations & incident response carries the security-event format as a published constraint from Business Support (its content owned by Security policy & risk and Security operations), and a practice, offered here, naming where a security cause passes to Security operations. Technical tooling forwards no security event at run time; each holder's own observability forwards them. The Technical Team never decides whether a cause is a security incident; triage stays in Security operations & incident response. The cartographer draws the row in both maps.
- **Data governance & stewardship** (Business Support Team), "lead for Business Support's help when customer data is lost or corrupted without a security breach". No context-map row links it to this subdomain (open question 5).

The interface to Product Teams is an **open host service**: "Tooling the teams run themselves" (Technical context map, domain coupling).

## Roles

- **Accountable:** Reliability practice engineer (`tech:role/reliability-practice-engineer`): "Responsibility for the reliability practices (service-level targets, runbooks, incident handling and post-incident review) that Product Teams apply to the products they operate."
- **Contributing:** Observability tooling engineer (`tech:role/observability-tooling-engineer`): "Detection and diagnostic tooling used in incident handling".
- **Named on the journeys that use it:** in `pt:journey/product-incident`, stage 4, Incident coordinator, Site reliability engineer, Product engineer, Delivery engineer and the Reliability practice engineer. In `pt:journey/on-call-arrangement`, stage 2, Site reliability engineer, Incident coordinator and Delivery engineer.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Incident handling and post-incident review practice rests on trust between people and experience; AI helps draft and summarise." *Proposed:* so an AI agent may draft or summarise a practice, and a person holding the Reliability practice engineer role decides whether it is offered.

## Starts when

- A Product Team handles a product incident and looks for the incident handling practices on offer (`pt:journey/product-incident`, stage 4, "Handling and resolution"). Whether this capability does anything during one team's live incident, beyond what it already offers, is not recorded (open question 1).
- A Product Team completes a post-incident review that points to a gap in shared practice or tooling, and its lesson comes in to this capability directly as an input (`tech:journey/incident-practice-learning`, trigger and stages 3 and 4; decision, Delivery Practices & Tooling 3). Product Team innovation intake (Experimentation & Innovation) is not on this route. The same applies to a lesson from an incident involving an AI agent (`tech:journey/agent-incident-learning`, stage 2).

Runbooks are not written or kept up here: the runbook practice sits in Reliability practice guidance, and this capability points to it (decision, Delivery Practices & Tooling 2).

## Ends when

A drafted incident practice has been accepted by the Reliability practice engineer and is offered to every Product Team; or it has been declined and is offered to no team. Handling, commanding and reviewing an incident in a product is the Product Team's work, in Incident response and Post-incident review (`pt:capability/incident-response`, `pt:capability/post-incident-review`, SRE).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Provided, not run.** The Technical Team runs nothing in production; Product Teams build, deploy and run their own products (Technical domain map, purpose and scope decisions "DevOps, CI/CD & reliability" and "Production operations"; [policy](../policies/tools-development-sandboxes-are-non-production.md), point 1). "The Technical Team runs nothing for the team" (Product Team context map, section 4). So it handles, commands and reviews no incident, and decides nothing in one.
- **Offered, not required.** "Demonstrate, don't police ... Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose; Decisions from review, "Who approves technical standards?"). An offered practice binds no team.
- **A drafted practice is not an offered one.** A person decides whether what AI drafts is offered (graph mode and reason; candidate).
- **Security incidents.** Where security is involved, a product incident is handled jointly with Business Support's Security operations & incident response ([policy](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md), point 1). An incident practice offered here does not change that. A practice names where a security cause passes to Security operations & incident response; it does not decide whether a cause is a security incident (open register, tech-076).
- **Runbooks** sit in Reliability practice guidance; this capability points to them (decision, Delivery Practices & Tooling 2).
- **Route to the Product Teams.** Incident practice reaches SRE on the row "reliability and observability practices & tooling"; DevOps reads it through SRE (decision, Delivery Practices & Tooling 1; open register, tech-074).
- **Lessons from incidents** come in here directly as an input, not through Product Team innovation intake (decision, Delivery Practices & Tooling 3).

Not settled; each is an open question:

- What the capability does during one team's live incident (open question 1).
- Whether incident classification is a practice offered here (open question 2).
- How far practices reach into security incidents and customer data loss, and with whose agreement (open question 5).

## Rules it depends on

- [The tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1: the Technical Team runs nothing in production.
- [Security incidents are coordinated below the level of a declared emergency](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md) (Business Support Team, draft), point 1.
- Business Support's security and privacy policies are a constraint the Technical Team accepts as it is (repository context-map rule; Technical context map, Business Support, "Technical standards | security policies | Into the Technical Team").
- [Engineering principles: delivery](../policies/engineering-principles-delivery.md) (Technical Team, accepted), EP-OPS-10: temporary log elevation, its record and its review belong in the incident practice guidance.
- [Engineering principles: security](../policies/engineering-principles-security.md) (Technical Team, accepted), EP-SEC-14.
- No law is stated here. The RAG holds no source on duties to notify anyone of an incident (see the notes' evidence needed); a practice offered here states none.

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules: "Demonstrate, don't police" and "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose).

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/product-incident`, Handling a product incident | 4, Handling and resolution |
| `pt:journey/production-environment-establishment`, Establishing the product's production environment | 6, Readiness of on-call and the go-live readiness check |
| `tech:journey/agent-incident-learning` | 2, Sharing of the findings with the Technical Team |
| `tech:journey/incident-practice-learning`, Improving practice from reliability incidents | 3, Intake of the lesson; 4, Revision of practice or tooling |

The specification and contract are written for the first; the others were read for triggers.

## Specification

[`../specifications/incident-practice-guidance.feature`](../specifications/incident-practice-guidance.feature)

## Contract

[`../contracts/incident-practice-guidance.md`](../contracts/incident-practice-guidance.md) (draft). Incident practice reaches the Product Teams on the row the cross-domain contract [`reliability-observability-practices-to-sre-observability-practices-tooling.md`](../contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md) realizes, renamed "reliability and observability practices & tooling" (decision, Delivery Practices & Tooling 1).

## Personal data

None is held here. The capability offers practices and runs nothing, so no customer's, user's or member's data passes through anything the Technical Team operates. Lessons a Product Team might share from a post-incident review could name people; what an incident record holds about people is open on the Product Team side (`pt.undecided.personal-data-in-incident-record`), and no route brings such lessons here yet (open question 4).

## Open questions

1. **For the steward: what this capability does in stage 4 of a live incident.** `pt:journey/product-incident` puts it in stage 4, "Handling and resolution", with the Reliability practice engineer beside the Product Team roles (round 4b). Since the Technical Team runs nothing in production, either the team only consults practices already offered (and the capability could sit in `pt:journey/on-call-arrangement` instead of a live stage), or a Technical Team role helps during the incident without acting in the product. The answer would change stage 4 (its capabilities and roles).
2. **For the steward: incident classification.** How an incident is classified (security, data loss, AI agent, cross-team) is not defined (gap, `pt:journey/product-incident`, stage 3). Whether a classification is offered here as a practice, or set by each Product Team, or by a standard, is not recorded. The answer would change stage 3 (whether this capability is used there).
3. *Closed* (Delivery Practices & Tooling 1): incident practice travels on the row renamed "reliability and observability practices & tooling". Still needs agreement from `pt-product-development`.
4. *Closed* (Delivery Practices & Tooling 3): a lesson comes in here directly as an input. The Product Team's side (`pt:catalog/contract/post-incident-review`, open question 2) and the context-map row for the message are still to be added.
5. **Security incidents and customer data loss.** The graph relates the capability to Security operations & incident response and to Data governance & stewardship, a row with Security operations & incident response is drawn (open register, tech-076); none with Data governance & stewardship. Whether practices offered here cover those incidents, and on what agreement, is not recorded. Needs agreement from `bss-data-management-security`.
6. *Closed* (Delivery Practices & Tooling 2): runbook practice sits in Reliability practice guidance; this capability points to it, and on-call stage 2 uses Reliability practice guidance.
7. **What is checked before a practice is offered**, and whether the Observability tooling engineer's view is needed first.
8. **Withdrawing a superseded practice** is not covered by any operation or capability.
9. **Role question, parked:** who holds the Reliability practice engineer role is a role question for the Management domain map's open questions.

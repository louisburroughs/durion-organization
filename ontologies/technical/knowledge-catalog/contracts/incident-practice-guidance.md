---
id: tech:catalog/contract/incident-practice-guidance
status: accepted
steward: tech:role/reliability-practice-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/incident-practice-guidance
graph_nodes: [tech:capability/incident-practice-guidance]
sources:
  - tech:catalog/capability/incident-practice-guidance
  - tech:catalog/specification/incident-practice-guidance
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - pt:catalog/contract/incident-response
  - pt:catalog/contract/post-incident-review
  - pt:catalog/contract/on-call-and-operating-procedures
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-076)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-074)
  - tech:catalog/policy/engineering-principles-delivery
  - tech:catalog/policy/engineering-principles-security
---

# Incident practice guidance: capability contract

Promises every Product Team that an incident handling or post-incident review practice offered by the Technical Team was accepted by the Reliability practice engineer before it was offered; and promises that the Technical Team handles, commands and reviews no incident in a product, and that an offered practice binds no team. Written for `pt:journey/product-incident`, stage 4 ("Handling and resolution"). The grouping of inputs and outputs and the name "incident practice" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A drafted incident practice | An incident handling or post-incident review practice, *Proposed:* drafted or summarised with AI | Reliability & observability practices, same subdomain (graph mode reason) | no | always |
| *Proposed.* Detection and diagnostic tooling view | What tooling the practice relies on to detect and diagnose | Observability tooling engineer (`tech:role/observability-tooling-engineer`; graph, contributing role) | no | Open: whether it is needed before a practice is accepted (open question 7) |
| *Proposed.* The acceptance or the decline of the practice | The Reliability practice engineer's decision on the drafted practice | Reliability practice engineer (`tech:role/reliability-practice-engineer`) | no | always, before a practice is offered |
| A lesson from a team's post-incident review | What an incident showed about shared practice or tooling | SRE, Product Teams, directly as an input to this capability; not through Product Team innovation intake (decision, Delivery Practices & Tooling 3; `pt:catalog/contract/post-incident-review`, Outputs). The message travels on the existing row "reliability and observability practices & tooling", made two-way (open register, tech-074) | Open | when a team shares a lesson; sharing stays the team's choice |
| The security-event format | The format in which a security event is reported, a published constraint from Business Support (its content is owned by Security policy & risk and Security operations & incident response) (open register, tech-076) | Security operations & incident response (Business Support), on the row from Reliability & observability practices | no | always, when a practice names where a security cause passes on |
| That the offered practices are asked for | A Product Team looks for the practices on offer | SRE, Product Teams | no | when a team asks |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The drafted practice, awaiting acceptance | The draft | Reliability practice engineer | no |
| An offered incident practice | A practice for handling incidents or reviewing them without blame, which a Product Team may use in its own product | Product Teams' SRE, on the row "reliability and observability practices & tooling" (decision, Delivery Practices & Tooling 1; DevOps reads it through SRE, open register tech-074); read in On-call and operating procedures (`pt:catalog/contract/on-call-and-operating-procedures`, Inputs, "Incident and reliability practices") and available to Incident response | no |
| A lesson that concerns a reliability practice or runbooks | The lesson, passed on within the subdomain | Reliability practice guidance (`tech:capability/reliability-practice-guidance`), which holds the runbook practice (decisions, Delivery Practices & Tooling 2 and 3) | Open |
| A pointer to the runbook practice | Where the runbook practice is offered | Product Teams, with the offered incident practices (decision, Delivery Practices & Tooling 2) | no |
| *Proposed.* That a practice is offered to no team | That the draft was declined or is not accepted | Whoever drafted or asked for it | no |

## Preconditions

1. A drafted incident practice exists (specification, first and second scenarios, Given).
2. *Proposed.* For a practice to be offered: the Reliability practice engineer has accepted it (scenario "An incident practice is offered only once the Reliability practice engineer has accepted it"; rests on the capability's candidate mode).
3. *Proposed.* For offered practices to be listed: at least one practice has been offered (guarantee 3).

## Guarantees

1. *Proposed.* A practice is offered only once the Reliability practice engineer has accepted it (scenario "An incident practice is offered only once the Reliability practice engineer has accepted it").
2. *Proposed.* A drafted practice that is not accepted, or is declined, is offered to no team, and the practices already offered are unchanged (scenario "A drafted practice that is not accepted, or is declined, is offered to no team").
3. An accepted practice is offered to every Product Team, as a service published once (first scenario; Technical context map, domain coupling, open host service), on the row "reliability and observability practices & tooling" to SRE (decision, Delivery Practices & Tooling 1; DevOps reads it through SRE, open register tech-074).
4. Provided, not run: the Technical Team handles, commands and reviews no incident in a product and decides nothing in one (scenario "A Product Team handles its own incident with the practices it chooses"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1; Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Product Team context map, section 4).
5. An offered practice binds no team: a team uses it by its own choice, and only a standard approved in Standards binds (scenario "An offered practice binds no team"; Technical domain map, purpose and Decisions from review, "Who approves technical standards?").
6. An offered practice does not change the joint handling of a security incident with Security operations & incident response (scenario "An offered practice does not change how security incidents are handled"; `bss:catalog/policy/security-incidents-coordinated-below-declared-emergency`, point 1).
7. A lesson a Product Team shares from its post-incident review is taken in here directly as an input, not through Product Team innovation intake; a lesson about a reliability practice or runbooks is passed to Reliability practice guidance (scenario "A lesson from a team's post-incident review comes in directly"; decision, Delivery Practices & Tooling 3).
8. No runbook practice is offered here; the offered incident practices point to the runbook practice in Reliability practice guidance (scenario "Runbook practice is pointed to, not offered here"; decision, Delivery Practices & Tooling 2).

9. An offered practice names where a security cause passes to Security operations & incident response, using the security-event format Business Support publishes as a constraint; whether a cause is a security incident is decided only in Security operations & incident response on triage, never by the Technical Team; Technical tooling forwards no security event at run time, and each holder's own observability forwards them (open register, tech-076, reworded Option A; Data Management & Security 1; needs agreement from `bss-data-management-security`).

It promises nothing about help during one team's live incident, about how incidents are classified, about what is checked before acceptance, or about practices for customer data loss (open questions 1, 2, 5 and 7).

## Error behaviour

All `tech.` codes are new and are proposed in this run's notes; the `pt.` codes exist. No scenario covers the `not-found` and `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A practice is to be offered, or is asked for as offered, and the Reliability practice engineer has not accepted it (precondition 2) | `tech.not-ready.incident-practice-not-accepted` | The practice is offered to no team (guarantee 2) | Takes the draft to the Reliability practice engineer |
| *Proposed.* The Reliability practice engineer declines a drafted practice | `tech.declined.incident-practice-not-accepted` | The practice is offered to no team; practices already offered are unchanged (guarantee 2) | Changes the draft and proposes it again |
| *Proposed.* A drafted practice is asked about, accepted or declined and none exists (precondition 1) | `tech.not-found.incident-practice-draft-not-found` | Nothing is changed | Has the practice drafted |
| *Proposed.* Offered practices are asked for and none has been offered (precondition 3) | `tech.not-found.no-incident-practice-offered` | Nothing is returned as offered; a draft is not returned in its place | Waits for, or asks for, a practice; the team's own incident handling is unaffected |
| The capability is asked to handle, command or review an incident in a product, or to decide anything in one | `tech.declined.incidents-are-handled-by-the-product-team` | None of it is done here (guarantee 4) | The Product Team's Incident coordinator and SRE do it (Incident response; Post-incident review) |
| The capability is asked to require a team to use a practice, or to treat one as binding | `tech.declined.incident-practice-is-not-a-requirement` | No team is required to use it (guarantee 5) | A requirement on every team comes only from a standard approved in Standards, proposed through Technical standards |
| *Proposed.* It is needed what this capability does during one team's live incident beyond offering its practices | `tech.undecided.incident-practice-help-during-an-incident` | The offered practices stay available; nothing is done in the product (guarantee 4) | Stops and raises the open question (open question 1) |
| *Proposed.* A practice would say how an incident is classified (security, data loss, AI agent, cross-team) | `pt.undecided.incident-classification` (existing) | No classification is offered on an assumption | Stops and raises the open question (open question 2) |
| *Proposed.* A practice would cover security incidents or customer data lost without a breach, and it is not recorded on what agreement with Business Support | `tech.undecided.incident-practice-security-and-data-loss-scope` | Nothing is offered for those incidents on an assumption; guarantee 6 holds | Stops and raises the open question (open question 5) |

## Rules enforced

- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): guarantee 4 and `tech.declined.incidents-are-handled-by-the-product-team`.
- [bss:catalog/policy/security-incidents-coordinated-below-declared-emergency](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md) (point 1): guarantee 6.
- "Demonstrate, don't police" and "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose; no catalog rule entry): guarantee 5 and `tech.declined.incident-practice-is-not-a-requirement`.
- [tech:catalog/policy/engineering-principles-delivery](../policies/engineering-principles-delivery.md) (EP-OPS-10): which term it enforces is open.
- [tech:catalog/policy/engineering-principles-security](../policies/engineering-principles-security.md) (EP-SEC-14): which term it enforces is open.
- The capability's candidate mode (graph: "AI helps draft and summarise"): precondition 2, guarantees 1 and 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `pt:journey/product-incident`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Incident practice guidance | parallel_with | Incident response (`pt:capability/incident-response`) | Both in stage 4. Incident response's contract lists no input from this capability, and a team uses a practice by choice (guarantee 5), so no `requires` is shown |

In `tech:journey/incident-practice-learning`, proposed from the decisions: Post-incident review (`pt:capability/post-incident-review`) `triggers` Incident practice guidance when a team shares a lesson (stage 1 to stage 3), and Incident practice guidance `precedes` Reliability practice guidance (stage 3 before stage 4), in place of Product Team innovation intake (decision, Delivery Practices & Tooling 3).

Not reported: an edge with Release planning and rollback (stage 4) or Post-incident review (stage 7) of `pt:journey/product-incident`: no source shows this capability giving them anything or taking anything from them.

## Links

- Capability entry: [`../capabilities/incident-practice-guidance.md`](../capabilities/incident-practice-guidance.md)
- Specification: [`../specifications/incident-practice-guidance.feature`](../specifications/incident-practice-guidance.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`security-incidents-coordinated-below-declared-emergency`](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md)
- Decisions: Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review, "Who approves technical standards?"
- Cross-domain contracts it relies on: [`reliability-observability-practices-to-sre-observability-practices-tooling.md`](reliability-observability-practices-to-sre-observability-practices-tooling.md), the row renamed "reliability and observability practices & tooling" (decision, Delivery Practices & Tooling 1). On the Product Team side: [`incident-response`](../../../product-team/knowledge-catalog/contracts/incident-response.md), [`post-incident-review`](../../../product-team/knowledge-catalog/contracts/post-incident-review.md), [`on-call-and-operating-procedures`](../../../product-team/knowledge-catalog/contracts/on-call-and-operating-procedures.md).

## Open questions

1. What this capability does during one team's live incident (entry, open question 1; for the steward).
2. Whether incident classification is offered here as a practice (entry, open question 2; for the steward).
3. *Closed* (Delivery Practices & Tooling 1): the row renamed "reliability and observability practices & tooling". Still needs agreement from `pt-product-development`.
4. *Closed* (Delivery Practices & Tooling 3; row fixed by open register tech-074): lessons come in here directly, on the existing row, made two-way.
5. How far practices reach into security incidents and customer data loss (entry, open question 5). Needs agreement from `bss-data-management-security`.
6. *Closed* (Delivery Practices & Tooling 2): runbook practice sits in Reliability practice guidance.
7. What is checked before acceptance, and the Observability tooling engineer's part (entry, open question 7).
8. Withdrawing a superseded practice (entry, open question 8).

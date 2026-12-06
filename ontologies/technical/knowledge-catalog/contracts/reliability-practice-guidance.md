---
id: tech:catalog/contract/reliability-practice-guidance
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/reliability-practice-guidance
graph_nodes: [tech:capability/reliability-practice-guidance]
sources:
  - tech:catalog/capability/reliability-practice-guidance
  - tech:catalog/specification/reliability-practice-guidance
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/incident-practice-guidance
  - tech:catalog/contract/monitoring-tooling-provision
  - tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling
  - pt:catalog/contract/on-call-and-operating-procedures
  - pt:catalog/contract/reliability-monitoring
  - pt:catalog/contract/post-incident-review
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
---

# Reliability practice guidance: capability contract

Promises every Product Team that a reliability practice (on service-level targets or runbooks) offered by the Technical Team was accepted by the Reliability practice engineer before it was offered; and promises that the Technical Team sets no product's targets, approves no product's runbook and runs nothing, and that an offered practice binds no team. Written for `tech:journey/incident-practice-learning`, stage 4 ("Revision of practice or tooling"). The grouping of inputs and outputs and the name "reliability practice" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A drafted reliability practice | A practice on service-level targets or runbooks, new or revised, drafted with AI | Reliability & observability practices, same subdomain (graph mode reason) | no | always |
| Measurement tooling view | What measurement tooling the service-level targets rely on | Observability tooling engineer (`tech:role/observability-tooling-engineer`; graph, contributing role) | no | Open: whether it is needed before a practice is accepted (entry, open question 5) |
| The acceptance or the decline of the practice | The Reliability practice engineer's decision on the drafted practice | Reliability practice engineer (`tech:role/reliability-practice-engineer`) | no | always, before a practice is offered |
| A lesson pointing to a gap in reliability practice | What a team's incident showed about shared reliability practice | Open: no context-map row from SRE, nor from Product Team innovation intake to this subdomain (entry, open question 3; `pt:catalog/contract/post-incident-review`) | Open | Open |
| That the offered practices are asked for | A Product Team looks for the practices on offer | SRE, Product Teams | no | when a team asks |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted practice, awaiting acceptance | The draft | Reliability practice engineer | no |
| An offered reliability practice | A practice on service-level targets or runbooks that a Product Team may use for the product it operates | Product Teams. Open: by which route (entry, open question 2); read in On-call and operating procedures (`pt:catalog/contract/on-call-and-operating-procedures`, Inputs, "Incident and reliability practices") | no |
| That a practice is offered to no team | That the draft was declined or is not accepted | Whoever drafted or asked for it | no |

## Preconditions

1. A drafted reliability practice exists (specification, first and second scenarios, Given).
2. For a practice to be offered: the Reliability practice engineer has accepted it (scenario "A reliability practice is offered only once the Reliability practice engineer has accepted it"; rests on the capability's candidate mode).
3. For offered practices to be listed: at least one practice has been offered (guarantee 3).

## Guarantees

1. A practice is offered only once the Reliability practice engineer has accepted it (scenario "A reliability practice is offered only once the Reliability practice engineer has accepted it").
2. A drafted practice that is not accepted, or is declined, is offered to no team, and the practices already offered are unchanged (scenario "A drafted practice that is not accepted, or is declined, is offered to no team").
3. An accepted practice is offered to every Product Team, as a service published once (first scenario; Technical context map, domain coupling, open host service). The route is open (entry, open question 2).
4. Provided, not run: the Technical Team sets no product's reliability targets, writes or approves no product's runbook and runs nothing in a product; the Product Team sets its targets and procedures and operates them itself (scenario "A Product Team sets its own targets and runbooks with the practices it chooses"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1; Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; `tech:journey/reliability-practice-adoption`, stage 3 and outcome; Product Team context map, section 4).
5. An offered practice binds no team: a team uses it by its own choice, and only a standard approved in Standards binds (scenario "An offered practice binds no team"; Technical domain map, purpose and Decisions from review, "Who approves technical standards?").

It promises nothing about which capability's practice covers runbooks, about how lessons come in, about how a team's targets relate to service levels promised to customers, or about what is checked before acceptance (entry, open questions 1, 3, 4 and 5).

## Error behaviour

All `tech.` codes are new and are proposed in this run's notes; the `pt.` code exists. No scenario covers the `not-found` and `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A practice is to be offered, or is asked for as offered, and the Reliability practice engineer has not accepted it (precondition 2) | `tech.not-ready.reliability-practice-not-accepted` | The practice is offered to no team (guarantee 2) | Takes the draft to the Reliability practice engineer |
| The Reliability practice engineer declines a drafted practice | `tech.declined.reliability-practice-not-accepted` | The practice is offered to no team; practices already offered are unchanged (guarantee 2) | Changes the draft and proposes it again |
| A drafted practice is asked about, accepted or declined and none exists (precondition 1) | `tech.not-found.reliability-practice-draft-not-found` | Nothing is changed | Has the practice drafted |
| Offered practices are asked for and none has been offered (precondition 3) | `tech.not-found.no-reliability-practice-offered` | Nothing is returned as offered; a draft is not returned in its place | Waits for, or asks for, a practice; the team's own targets and runbooks are unaffected |
| The capability is asked to set a product's reliability targets, write or approve its runbooks, or run anything in it | `tech.declined.reliability-targets-and-runbooks-are-the-product-teams` | None of it is done here (guarantee 4) | The Product Team's Site reliability engineer does it (On-call and operating procedures; Reliability monitoring) |
| The capability is asked to require a team to use a practice, or to treat one as binding | `tech.declined.reliability-practice-is-not-a-requirement` | No team is required to use it (guarantee 5) | A requirement on every team comes only from a standard approved in Standards, proposed through Technical standards |
| A practice is to be offered to SRE and it is not recorded which context-map row carries reliability practices | `tech.undecided.reliability-practice-route-to-sre` | The practice stays accepted and unoffered on any unrecorded route | Stops and raises the open question (entry, open question 2) |
| A runbook practice is to be drafted or revised and it is not recorded whether it belongs here or in Incident practice guidance | `tech.undecided.runbook-practice-line-with-incident-practice` | Nothing is drafted on an assumed line | Stops and raises the open question (entry, open question 1) |
| A lesson from a team's post-incident review is to come in and no context-map row carries it | `pt.undecided.incident-lessons-to-technical-team-not-agreed` (existing) | Nothing is taken in on an unrecorded link | Stops and raises the open question (entry, open question 3) |
| A practice would say how a team's own targets relate to the service levels it has promised customers | `tech.undecided.reliability-targets-and-customer-commitments` | Nothing is said on it on an assumption | Stops and raises the open question (entry, open question 4) |
| A practice is to be accepted and it is not recorded what it is checked against, or whether the Observability tooling engineer's view is needed first | `tech.undecided.reliability-practice-checks-before-acceptance` | Nothing is treated as checked by assumption | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): guarantee 4 and `tech.declined.reliability-targets-and-runbooks-are-the-product-teams`.
- "Demonstrate, don't police" and "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose; no catalog rule entry): guarantee 5 and `tech.declined.reliability-practice-is-not-a-requirement`.
- The capability's candidate mode (graph: "a person's judgement and credibility; AI drafts"): precondition 2, guarantees 1 and 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `tech:journey/incident-practice-learning`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Reliability practice guidance | parallel_with | Incident practice guidance (`tech:capability/incident-practice-guidance`) | Both in stage 4, same subdomain; neither contract names an input from the other, and the line on runbooks is open (entry, open question 1) |
| Reliability practice guidance | parallel_with | Monitoring tooling provision (`tech:capability/monitoring-tooling-provision`) | Both in stage 4. Monitoring tooling provision lists "Alerting needs derived from the service-level targets" from the Reliability practice engineer with its need Open, so no `requires` is shown |
| Product Team innovation intake (`tech:capability/product-team-innovation-intake`) | precedes | Reliability practice guidance | Stage 3 before stage 4. Not `requires`: no row carries a lesson from intake to this subdomain (entry, open question 3) |
| Reliability practice guidance | precedes | Adoption documentation (`tech:capability/adoption-documentation`) | Stage 4 before stage 5. Not `requires`: Adoption documentation's contract names no input from this capability and no row carries a practice there (entry, open question 6) |

Not reported: edges with Incident response, Post-incident review (stage 1) and Security incident response (stage 2): no source shows this capability taking anything from them on a recorded link (entry, open question 3). Adoption support (stage 5): its contract names no input from this capability.

## Links

- Capability entry: [`../capabilities/reliability-practice-guidance.md`](../capabilities/reliability-practice-guidance.md)
- Specification: [`../specifications/reliability-practice-guidance.feature`](../specifications/reliability-practice-guidance.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review, "Who approves technical standards?"
- Cross-domain contracts it relies on: none. The existing [`reliability-observability-practices-to-sre-observability-practices-tooling.md`](reliability-observability-practices-to-sre-observability-practices-tooling.md) carries "observability practices & tooling"; whether it also carries reliability practices is open (entry, open question 2). On the Product Team side: [`on-call-and-operating-procedures`](../../../product-team/knowledge-catalog/contracts/on-call-and-operating-procedures.md), [`reliability-monitoring`](../../../product-team/knowledge-catalog/contracts/reliability-monitoring.md), [`post-incident-review`](../../../product-team/knowledge-catalog/contracts/post-incident-review.md). Same subdomain: [`incident-practice-guidance`](incident-practice-guidance.md), [`monitoring-tooling-provision`](monitoring-tooling-provision.md).

## Open questions

1. The line with Incident practice guidance on runbooks (entry, open question 1; for the steward).
2. Which context-map row carries reliability practices to SRE (entry, open question 2). Needs agreement from `pt-product-development`.
3. How lessons from a team's post-incident review come in (entry, open question 3).
4. How a team's own targets relate to service levels promised to customers (entry, open question 4).
5. What is checked before acceptance, and the Observability tooling engineer's part (entry, open question 5).
6. The hand-over to Adoption documentation and Adoption support (entry, open question 6).
7. Withdrawing a superseded practice (entry, open question 7).

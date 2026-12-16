---
id: bss:catalog/contract/security-monitoring
status: accepted
steward: bss:role/security-incident-responder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/security-monitoring
graph_nodes: [bss:capability/security-monitoring]
sources:
  - bss:catalog/capability/security-monitoring
  - bss:catalog/specification/security-monitoring
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - bss:catalog/contract/security-incident-response
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 20)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI Agent Engineering 6)
---

# Security monitoring: capability contract

Promises the Security incident responder, and through Security incident response the teams, that Durion's systems and accounts are watched against the security policies, that only events needing action raise an alert, and that every triage outcome stays open to a person's review; monitoring decides no incident and sets no policy. Written for one journey: *Responding to a security incident* (`bss:journey/security-incident-response`, stage 1). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Security events | The agreed security events from Durion's products, corporate systems and AI agent activity | Each holder's own observability: Product Teams for their products and agents, Workplace technology & support for corporate systems and corporate agents; the Technical Team's trail tooling records the agent trail (decided, Data Management & Security 1). Agent activity comes from a Product Team's SRE, and the Technical Team's Agent action observability can export observed agent activity (Product Development 5; Delivery Practices & Tooling 7); Business Support decides which agent activity reaches monitoring, and only agreed events do (Product Ontology 20; AI Agent Engineering 6). The rows that carry them are drawn: "Agreed security events and agent activity, forwarded from the team's SRE through its observability" (Product Teams) and "Agreed security events from corporate systems, from Workplace technology & support" (Management Team). Which events are agreed is open (open question 1) | Open: yes where events tie activity to a person's account (open question 4) | always |
| The published security policies | The policies monitored against | Security policy & risk (graph relation; context-map row "security policies", same domain). None is written | no | always |
| *Proposed.* The monitoring limits | The detection rules and the limits AI triage applies | Security incident responder (mode reason) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The security alert | That an event needs action, with what is known of it | Security incident responder; out of working hours, through Out-of-hours security response (same subdomain) | Open: yes where it names an account or a person |
| *Proposed.* The triage outcomes | Each event triaged, and whether it raised an alert | Held in Security operations & incident response, for the Security incident responder's review | Open (as the events) |

## Preconditions

1. *Proposed.* The monitoring limits are set by the Security incident responder (mode reason; scenario "A security event that needs action raises an alert for the Security incident responder", Given).
2. To raise an alert: an event needs action under those limits (same scenario, When).
3. *Proposed.* To review triage outcomes: they are recorded (scenario "An event that needs no action raises no alert and stays open to review").

## Guarantees

1. A security event that needs action raises an alert for the Security incident responder; whether it is a security incident is decided in Security incident response ("A security event that needs action raises an alert for the Security incident responder").
2. *Proposed.* An event that needs no action raises no alert, and its triage outcome is kept for the Security incident responder's review afterwards ("An event that needs no action raises no alert and stays open to review"; mode reason).
3. An alert outside working hours is received through Out-of-hours security response ("An alert outside working hours is received through Out-of-hours security response"; graph description of `bss:capability/out-of-hours-security-response`).
4. Systems and accounts are watched against the policies set in Security policy & risk; monitoring sets and changes no policy ("Monitoring enforces the security policies and sets none"; graph relation).
5. Products, corporate systems and AI agent activity are watched only through the agreed security events their holders forward; each holder keeps running its own system ("Products, corporate systems and AI agent activity are watched from the events their holders send"; Data Management & Security 1).
6. An alert starts triage in Security incident response; incident response starts only once triage confirms ("An alert starts triage, not incident response"; Data Management & Security 5).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* It must be decided whether an event needs action, and no classification or severity rating exists | `bss.undecided.security-incident-classification` | The event is kept among the triage outcomes; it is not dropped as "no action" by an assumed rule | Raises the open question; the Security incident responder reviews the event |
| *Proposed.* Facts about a person are to be collected or kept by monitoring and no privacy requirement says what is allowed | `bss.undecided.personal-data-in-security-monitoring` | Nothing more is collected or kept than the event needs as far as known | Stops and raises the open question (entry, open question 4) |
| *Proposed.* An alert or triage outcome asked for does not exist | `bss.not-found.no-security-alert-recorded` | Nothing is changed | Checks which alert is meant |

## Rules enforced

- `bss:catalog/policy/security-incidents-coordinated-below-declared-emergency`: monitoring raises alerts below any emergency; it declares nothing (guarantee 1).
- The graph's mode (AI-autonomous, candidate): guarantee 2 (outcomes reviewed after the fact).

## Related capabilities

Edges to capabilities of `bss:journey/security-incident-response` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Security monitoring | triggers | Security incident response (`bss:capability/security-incident-response`) | An alert starts it: its general trigger is "A security alert is raised by monitoring" (`bss:catalog/capability/security-incident-response`, Starts when); stage 1 to stage 2 |
| Security monitoring | triggers | Out-of-hours security response (`bss:capability/out-of-hours-security-response`) | Outside working hours an alert is received there (guarantee 3; its graph description "receive a security alert") |

Not reported as edges: Reliability monitoring and Incident intake and reporting (Product Team) share stage 1, but no source shows either using this capability's output or feeding it.

## Links

- Capability entry: [`../capabilities/security-monitoring.md`](../capabilities/security-monitoring.md)
- Specification: [`../specifications/security-monitoring.feature`](../specifications/security-monitoring.feature)
- Rules: [`../policies/security-incidents-coordinated-below-declared-emergency.md`](../policies/security-incidents-coordinated-below-declared-emergency.md)
- Decisions: Business Support domain map, Scope decisions, "Data management & security": "In scope, all of it."
- Decisions: Business Support decisions from the steward survey, Data Management & Security 1 (what is watched and how events arrive) and 5 (an alert starts triage).
- Cross-domain contracts it relies on: none yet. The rows from the Product Teams' SRE and from Workplace technology & support that carry agreed security events are drawn in the Business Support context map; no cross-domain contract is written for them (open question 1).

## Open questions

1. Which security events each holder sends (entry, open question 1). What is watched is decided (Data Management & Security 1) and the rows that carry the events are drawn, so `bss.undecided.security-monitoring-scope` is no longer raised (confirmed 10 December 2026 under The Board's point 16); only agreed events are collected (guarantee 5).
2. What "needs action" means (entry, open question 2).
3. Whether monitoring is bought from security vendors (entry, open question 3).
4. Personal data in monitoring (entry, open question 4).
5. How limits are tuned (entry, open question 5).
6. Legal limits or duties on monitoring, US and Canada: no source in the RAG (entry, open question 6).

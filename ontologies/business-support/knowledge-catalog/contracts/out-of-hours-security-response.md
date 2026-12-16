---
id: bss:catalog/contract/out-of-hours-security-response
status: accepted
steward: bss:role/security-incident-responder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/out-of-hours-security-response
graph_nodes: [bss:capability/out-of-hours-security-response]
sources:
  - bss:catalog/capability/out-of-hours-security-response
  - bss:catalog/specification/out-of-hours-security-response
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - bss:catalog/policy/emergency-access-not-held-in-identity-access-management
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling
  - bss:catalog/contract/security-incident-response
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 5)
---

# Out-of-hours security response: capability contract

Promises the teams, and a Product Team's SRE in particular, that a security alert or report outside working hours is received and a person who can start the incident response is brought in; that the response is started by that person, not by AI alone; that an incident in a product brings in the team; and that no break-glass access is held or used here. Written for one journey: *Responding to a security incident* (`bss:journey/security-incident-response`, stage 1). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The security alert | That an event needs action, with what is known of it | Security monitoring (same subdomain) | Open: yes where it names an account or a person | when monitoring raised it |
| The report of a suspected security incident | That something suggests a security incident, as the reporter sees it | A Product Team's SRE (row "incident handling"); a customer's report out of hours comes straight here (Data Management & Security 5; which Product Team capability passes it on, and its row, are open); otherwise Open: a person or a vendor (journey trigger; no row) | Open | when a report is made |
| The decision to start the response | That the reachable Security incident responder starts the incident response | Security incident responder | no | before the response starts |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The start of the incident response | That the response has started, with the alert or report it rests on | Security incident response (same subdomain), as the incident record | Open (as the input) |
| The product's team reached | That the Product Team's SRE is brought in for an incident in its product | Product Team, SRE (cross-domain contract, "Coordination of a security incident affecting the product") | no |
| *Proposed.* A request for corporate accounts or break-glass access | That the incident needs action on corporate accounts or emergency access | Open: Workplace technology & support (graph relation; no row, open question 3) | Open |
| An unanswered alert or report escalated | That no role on call answered | The Management Team's emergency route, through the row "Emergency referrals to the Management Team" (Data Management & Security 5) | Open (as the input) |

## Preconditions

1. It is outside working hours, and a security alert has been raised or a suspected incident reported (scenario "A security alert or report outside working hours reaches a person who can start the response", Given and When). What working hours are is Open.
2. To start the response: a reachable Security incident responder has decided to start it (scenario "AI receives and triages out of hours; a person starts the response").
3. To bring in a Product Team: the alert or report concerns that team's product (scenario "An incident in a product brings in the Product Team's SRE", Given).

## Guarantees

1. An alert or report outside working hours is received, and a reachable Security incident responder is brought in ("A security alert or report outside working hours reaches a person who can start the response"; graph description).
2. The incident response is started by that person; *Proposed:* AI receives and triages but does not start it alone ("AI receives and triages out of hours; a person starts the response"; graph mode reason).
3. For an incident in a product, the Product Team's SRE is reached and the incident is handled jointly ("An incident in a product brings in the Product Team's SRE"; graph relation; cross-domain contract).
4. Break-glass access is sought from Workplace technology & support; none is held or used here ("Break-glass access is reached, not held"; `bss:catalog/policy/emergency-access-not-held-in-identity-access-management`; `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`, point 5).
5. No emergency is declared here; an incident that crosses teams or cannot wait for consensus is referred through Security incident escalation (`bss:catalog/policy/security-incidents-coordinated-below-declared-emergency`). No scenario of its own; it holds as for Security incident response.
6. Out of hours, an on-call rotation of roles answers; if no role on call answers, the alert or report escalates to the Management Team's emergency route ("An on-call rotation of roles answers out of hours"; "Nobody answers out of hours"; Data Management & Security 5).
7. A customer report out of hours is received here, not through the team's SRE, and starts triage; incident response starts only once triage confirms ("A customer report out of hours comes straight here"; Data Management & Security 5).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* It must be known what working hours are, who is reachable, how and how fast, or what happens when nobody answers | `bss.undecided.out-of-hours-reachability` (new) | The alert or report is kept as received; nobody is taken to have answered by assumption | Stops and raises the open question (entry, open questions 1 and 2) |
| *Proposed.* The response is to be started by AI alone | `bss.not-permitted.out-of-hours-response-started-only-by-a-person` (new) | No response is started (guarantee 2) | Brings in the reachable Security incident responder |
| *Proposed.* It must be decided whether what arrived is a security incident, and no criteria exist | `bss.undecided.security-incident-classification` (existing) | It is handled as a suspected incident | Raises the open question; the responder judges |
| *Proposed.* Corporate accounts or break-glass access are to be reached and no route to Workplace technology & support is agreed | `bss.undecided.out-of-hours-corporate-systems-route` (new) | Nothing is sent over an assumed link | Stops and raises the open question (entry, open question 3) |
| Break-glass access is asked of Security operations & incident response | `bss.declined.break-glass-access-not-held-in-security-operations` (new) | No emergency access is granted or used here (guarantee 4) | Seeks it from Workplace technology & support (Management Team) |
| The incident is to be declared or led here as an emergency | `bss.declined.own-cross-team-emergency-not-led-by-team` (existing) | Nothing is declared (guarantee 5) | Refers it through Security incident escalation |
| *Proposed.* The alert to act on does not exist | `bss.not-found.no-security-alert-recorded` (new, also Security monitoring) | Nothing is changed | Checks which alert is meant |

## Rules enforced

- `bss:catalog/policy/security-incidents-coordinated-below-declared-emergency`: guarantee 5 and the `declined` emergency error.
- `bss:catalog/policy/emergency-access-not-held-in-identity-access-management` and `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk` (point 5): guarantee 4 and its error.
- *Proposed.* The graph's mode (AI-assisted, candidate): guarantee 2 and its error.

## Related capabilities

Edges to capabilities of `bss:journey/security-incident-response` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Out-of-hours security response | triggers | Security incident response (`bss:capability/security-incident-response`) | It exists to "start the incident response" (graph description); stage 1 to stage 2 |
| Security monitoring (`bss:capability/security-monitoring`) | triggers | Out-of-hours security response | Outside working hours an alert is received here (graph description "receive a security alert"; reported in the Security monitoring contract) |

Not reported as edges: Reliability monitoring and Incident intake and reporting (Product Team) share stage 1; a customer's report out of hours comes straight here (Data Management & Security 5); which Product Team capability passes it on, and its row, are open (Product Team's Incident intake and reporting contract, open question 7).

## Links

- Capability entry: [`../capabilities/out-of-hours-security-response.md`](../capabilities/out-of-hours-security-response.md)
- Specification: [`../specifications/out-of-hours-security-response.feature`](../specifications/out-of-hours-security-response.feature)
- Rules: [`../policies/security-incidents-coordinated-below-declared-emergency.md`](../policies/security-incidents-coordinated-below-declared-emergency.md), [`../policies/emergency-access-not-held-in-identity-access-management.md`](../policies/emergency-access-not-held-in-identity-access-management.md), [`../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md`](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md)
- Decisions: Business Support domain map, Decisions from review, "Does Business Support lead emergencies that cross teams?" and "Does Identity & access management hold emergency (break-glass) access?"
- Cross-domain contracts it relies on: [`security-operations-incident-response-to-sre-incident-handling`](security-operations-incident-response-to-sre-incident-handling.md), whose Exposed table leaves "how fast, and out of hours" open for this capability. No row with Workplace technology & support.

## Open questions

1. Working hours, how the role on call is reached and how fast (entry, open question 1). That a rotation of roles answers is decided (Data Management & Security 5); which role holds it is answered (The Board, 10 December 2026, R-08): the Security incident responder, in turn, with the Access administrator contributing.
2. How long to wait before an unanswered alert escalates; that it escalates to the Management Team's emergency route is decided (entry, open question 2).
3. The route to Workplace technology & support for corporate accounts and break-glass access (entry, open question 3).
4. What the Product Team's on-call members are given to reach this capability (entry, open question 4).
5. Customer reports out of hours: decided that they come straight here; which Product Team capability passes them on, and the row, are open (entry, open question 5).
6. The Technical Team has no row (entry, open question 6).
7. Working-time and on-call rules for the people on duty, US states (not listed) and Canadian provinces: no source in the RAG (entry, open question 7).

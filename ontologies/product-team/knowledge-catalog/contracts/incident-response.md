---
id: pt:catalog/contract/incident-response
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/incident-response
graph_nodes: [pt:capability/incident-response]
sources:
  - pt:catalog/capability/incident-response
  - pt:catalog/specification/incident-response
  - pt:catalog/contract/on-call-and-operating-procedures
  - pt:catalog/contract/reliability-monitoring
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - bss:catalog/policy/emergency-access-not-held-in-identity-access-management
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling
  - mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination
  - mgmt:catalog/contract/emergency-declaration-and-coordination
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 2)
---

# Incident response: capability contract

Promises the Product Team, its customers and the teams it works with that the product's own incidents are handled in the team until service is restored, jointly with Business Support's security operations where security is involved, and that an incident that crosses teams or cannot wait for consensus is passed on for referral by a person and never declared an emergency by the team. Written for `mgmt:journey/cross-team-emergency`, stage 1 ("Referral of the incident"); the capability's Product Team journeys were read for inputs and triggers. The capability sits in **SRE** (`pt:subdomain/sre`). It is a draft of a candidate capability; all roles named are candidates, and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A detection | That the product is failing or degraded | Reliability monitoring, SRE (same subdomain; `pt:catalog/contract/reliability-monitoring`, guarantee 4) | no | when monitoring detects |
| A reported incident | That a customer reports a problem with the product | Customer support (row "Customer support \| SRE \| reported incidents") | Open: may identify the reporting customer; held in Customer support | when a customer reports |
| Operational signals | How the product is running | DevOps (row "DevOps \| SRE \| operational signals"; same domain) | no | while the incident is handled |
| The approved runbooks | The steps for handling an incident | On-call and operating procedures, SRE (`pt:catalog/contract/on-call-and-operating-procedures`, guarantee 3) | no | when a runbook fix is applied |
| Security operations' coordination and decisions | The Security incident responder's coordination, and the containment and recovery decisions | Security operations & incident response, Business Support Team (cross-domain contract, Exposed) | no | when security is involved |
| What comes back from a referral | The declaration, or the decision not to declare, and any binding decisions that bind the team; binding decisions reach the Incident coordinator and prevail (Product Development 1) | Enterprise risk, Management Team, through Consensus decisions & escalation (Management cross-domain contract, Exposed) | Open | after a referral |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The handled incident | What happened, what was done and that service is restored | SRE; Post-incident review (same subdomain) | Open: whether the record names people (open question 4) |
| The report of a suspected security incident, and the product's incident facts | That something suggests a security incident; what is affected and what the team has done | Security operations & incident response, Business Support Team (cross-domain contract, Required) | Open (as that contract) |
| The incident passed on for referral | That the incident crosses teams or cannot wait for consensus, and what is known of it | Consensus decisions & escalation, Product Team (graph edge). Open: no context-map row from SRE (open question 2) | Open |
| Fixes needed during the incident | Code changes the incident calls for | Product engineering (row "SRE \| Product engineering \| fixes, sandbox environments") | no |
| A confirmed security report, carried into triage | That a reported security incident is confirmed and in triage; it starts Security incident response | Security incident response, Security operations & incident response, Business Support Team (Product Development 2; row "SRE \| incident handling \| Two-way") | Open (as the cross-domain contract) |
| A roll-back decision | That the Incident coordinator has decided to roll back a release during the incident | Delivery engineer, through Release planning and rollback, DevOps (same domain; Product Development 1) | no |
| Incident status for customers | What customers should be told about the incident | Customer support. Open: no context-map row from SRE (open question 3) | no |
| A containment step taken at once | That the Incident coordinator contained a suspected security incident (possibly taking the product offline) and what was kept as evidence | Security operations & incident response, Business Support Team, in the same step (guarantee 9; row "SRE \| incident handling \| Two-way") | Open (as the cross-domain contract) |

## Preconditions

1. To handle an incident: a failing or degraded product has been detected in Reliability monitoring or reported through Customer support (scenario "The team handles its own product incident until service is restored"; `pt:journey/product-incident`, trigger).
2. Before a fix is applied from a runbook: the runbook has been approved by the Site reliability engineer (scenario "A person commands a serious incident and AI applies only approved runbook fixes"; made true by `pt:capability/on-call-and-operating-procedures`, guarantee 3).

## Guarantees

1. Below the level of a declared emergency, the team handles its own product incident, coordinated by the Incident coordinator, until service is restored, and the handled incident is available for Post-incident review (scenario "The team handles its own product incident until service is restored"; Decisions from review, "What is reserved to the Management Team in an emergency?").
2. Where security is involved, the incident is reported to and handled jointly with Security operations & incident response; the team carries out containment and recovery in its own product (who decides them is guarantee 9) and decides no notification duty (scenario "A security incident in the product is handled jointly with security operations"; `bss:catalog/policy/security-incidents-coordinated-below-declared-emergency`, point 1; cross-domain contract, Permitted interactions).
3. An incident that crosses teams or cannot wait for consensus is passed on for referral to the Management Team through Consensus decisions & escalation, on the row "SRE | Consensus decisions & escalation" (third open register, pt3-047 `incident-referral-handover-not-agreed`, 10 December 2026; the receiving operations are `hand-over-referral` and `propose-referral` in Emergency referral and response), and the team keeps handling its product incident (scenario "An incident that crosses teams or cannot wait for consensus is passed on for referral"; `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`, point 3).
4. A referred incident that is not declared an emergency stays with the team below that level (scenario "A referred incident that is not declared an emergency stays with the team"; `mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 3).
5. A person commands a serious incident, decides its trade-offs and passes it on for referral; an AI agent applies only fixes from approved runbooks (scenario "A person commands a serious incident and AI applies only approved runbook fixes"; graph mode reason).
6. It never declares an emergency, makes a binding emergency decision, approves an outside message, holds or uses break-glass access, or decides a notification duty (capability entry, Exceptions; Management policy, points 1, 4 and 5; `bss:catalog/policy/emergency-access-not-held-in-identity-access-management`; scenarios "A security incident in the product is handled jointly with security operations" and "An incident that crosses teams or cannot wait for consensus is passed on for referral", in part).
7. A confirmed report of a security incident is carried into triage and starts Security incident response in Business Support (scenario "A confirmed report of a security incident is carried into triage and starts Security incident response"; Product Development 2).
8. During a product incident, a roll-back is decided by the Incident coordinator and carried out by the Delivery engineer; a declared emergency's binding decisions reach the Incident coordinator through Consensus decisions & escalation and prevail over the team's own handling (scenarios "The Incident coordinator decides a roll-back during an incident and the Delivery engineer carries it out" and "A declared emergency's binding decisions reach the Incident coordinator and prevail"; Product Development 1). Once the closure of the emergency is received, they no longer prevail; only irreversible outside commitments and the emergency records outlast it (scenario "Binding decisions stop prevailing once the emergency is closed"; third open register, pt3-037 and P-23, 10 December 2026).
9. **Containment of a suspected security incident.** The team's Incident coordinator may contain a suspected security incident at once, including taking the product offline, to stop harm, and tells Security operations in the same step; it keeps the evidence (logs are not wiped). The team does not wait for Security operations before acting to stop harm that is happening now. Once Security operations takes part, containment and recovery decisions, including bringing the product back online, are the Security incident responder's and are carried out jointly with the team in its product. A team that disagrees uses Security incident escalation, and the decision stands in the meantime (scenarios "The team contains a suspected security incident at once and tells security operations in the same step" and "Once security operations takes part, containment and recovery are its decisions, carried out jointly"; third open register, conflict A5 / pt3-047 `containment-decision-side`, option (a), confirmed by The Board, 10 December 2026; *draft*).

It promises nothing about how an incident is classified or rated, how fast it is answered or resolved, or what the team does while a declaration is awaited.

## Error behaviour

Codes are proposed in the notes for the team's `contracts/errors.md`, except those marked existing. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An incident is looked for and none is recorded | `pt.not-found.product-incident-not-found` | Nothing is changed | Check which incident is meant, or record the detection or report |
| A runbook fix is to be applied and only an unapproved draft exists (precondition 2) | `pt.not-ready.runbook-not-approved` (existing) | Nothing is applied from the draft | Take the draft to the Site reliability engineer, or have a person handle the step |
| An AI agent is to command a serious incident, decide a trade-off or pass an incident on for referral | `pt.not-permitted.incident-command-only-by-a-person` | Nothing is decided or passed on (guarantee 5) | Bring it to the Incident coordinator |
| The team is asked to declare an emergency, make a binding emergency decision, approve an outside message, use break-glass access or decide a notification duty | `pt.not-permitted.reserved-emergency-authority-not-held-in-team` | None of it is done here (guarantee 6) | Pass the incident on for referral; outside messages go to Brand & corporate communications, notification duties to Business Support, break-glass access to Workplace technology & support |
| A referred incident is not declared an emergency | `mgmt.declined.incident-not-declared-an-emergency` (existing) | The incident stays with the team (guarantee 4) | Keep handling it below that level |
| It must be known how an incident is classified (security, data loss, AI agent, cross-team) | `pt.undecided.incident-classification` | The incident is handled as a product incident; it is not routed on an assumed class | Stop and raise the open question (entry, open question 1) |
| It must be known whether what the team sees is a security incident | `bss.undecided.security-incident-classification` (existing) | It is handled with Security operations as a suspected incident | Raise the open question (cross-domain contract) |
| It must be known whether the incident crosses teams or cannot wait for consensus | `mgmt.undecided.emergency-declaration-criteria` (existing) | Nothing is passed on on an assumed criterion; the team keeps handling the incident | Stop and raise the open question (entry, open question 2) |
| Incident status is to go from SRE to Customer support and no context-map row carries it | `pt.undecided.incident-status-handover-not-agreed` | Nothing passes on an unrecorded link | Stop and raise the open question (entry, open question 5) |
| Facts about a person are to be recorded with the incident | `pt.undecided.personal-data-in-incident-record` | Open | Stop and raise the open question (entry, open question 6) |
| The cloud or technology provider the product runs on is unavailable | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` (existing) | No fix is recorded as in effect | Keep handling the incident; try again |

## Rules enforced

- `bss:catalog/policy/security-incidents-coordinated-below-declared-emergency`: guarantee 2 (point 1).
- `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`: guarantees 3, 4 and 6 (points 1, 3 and 5) and the `not-permitted` error on reserved authority.
- `mgmt:catalog/policy/outside-communications-in-the-corporations-name`: guarantee 6 (point 3).
- `bss:catalog/policy/emergency-access-not-held-in-identity-access-management`: guarantee 6.
- Preconditions 1 and 2 and guarantee 5 rest on the graph's candidate mode and on `pt:catalog/contract/on-call-and-operating-procedures`, not on a catalog rule.

## Related capabilities

Edges within `mgmt:journey/cross-team-emergency` only. The edge from Post-incident review is in [its contract](post-incident-review.md).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/incident-response` | triggers (proposal, not decided) | `pt:capability/emergency-referral-and-response` | No decision records this edge; the graph has the two `parallel_with` (Product Team domain map, "What is reserved to the Management Team in an emergency?") and Emergency referral and response `triggers` this capability (Product Development 1). Passing on an incident that crosses teams or cannot wait for consensus starts the referral (graph description; `pt:journey/emergency-referral`, "Comes from: Incident response"; both stage 1) |
| `pt:capability/incident-response` | precedes | `mgmt:capability/emergency-declaration-and-coordination` | Stage 1 before stage 2. Mere order: the declaration's precondition is the referral, which Emergency referral and response makes |
| `pt:capability/incident-response` | triggers | `bss:capability/security-incident-response` | Outside this journey: a confirmed report goes into triage and starts Security incident response (guarantee 7; decisions-steward-survey, Product Development 2) |

Not reported: an edge with `bss:capability/security-incident-escalation` (stage 1). Both lead to a referral, but no source shows either using the other's output.

## Links

- Capability entry: [`../capabilities/incident-response.md`](../capabilities/incident-response.md)
- Specification: [`../specifications/incident-response.feature`](../specifications/incident-response.feature)
- Rules: [`security-incidents-coordinated-below-declared-emergency`](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md), [`cross-team-emergencies-declared-in-enterprise-risk`](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md), [`outside-communications-in-the-corporations-name`](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md), [`emergency-access-not-held-in-identity-access-management`](../../../business-support/knowledge-catalog/policies/emergency-access-not-held-in-identity-access-management.md)
- Decisions: Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?"; the three rows on customer data lost or corrupted without a security breach.
- Cross-domain contracts it relies on: [`security-operations-incident-response-to-sre-incident-handling`](../../../business-support/knowledge-catalog/contracts/security-operations-incident-response-to-sre-incident-handling.md) (Business Support owns it); [`enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination`](../../../management/knowledge-catalog/contracts/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination.md) (Management owns it; the team's side is Consensus decisions & escalation).

## Open questions

Question 1 is for the steward; the rest are parked.

1. **Classification of incidents** is not defined; it decides which journey an incident leaves into.
2. **The row from SRE to Consensus decisions & escalation.** Settled (third open register, pt3-047, 10 December 2026, with `pt-management`'s consent in round 3): the row is drawn and `pt.undecided.incident-referral-handover-not-agreed` retires. If the cartographer has not drawn the row in this apply, the code stays until it is.
3. **No context-map row** carries incident status from SRE to Customer support.
4. **What the incident record holds about people.**
5. **Containment authority** in a security incident. Settled (third open register, conflict A5, option (a), confirmed by The Board, 10 December 2026): guarantee 9. `pt.undecided.containment-decision-side` is retired. Business Support's cross-domain contract (open question 2) is for `bss-data-management-security` to bring into line.
6. **Guarantee 6 has no scenario of its own.**

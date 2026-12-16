---
id: bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling
status: accepted
steward: bss:role/security-incident-responder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/security-operations-incident-response
  to: pt:subdomain/sre
  carries: incident handling
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/security-operations-incident-response, pt:subdomain/sre]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/product-team/knowledge-graph/graph.yaml, bss:catalog/capability/security-incident-response, bss:catalog/specification/security-incident-response, bss:catalog/policy/security-incidents-coordinated-below-declared-emergency, ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 5), ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 2), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (conflict A5, R3-2 (a))]
---

# Security operations & incident response to SRE, incident handling: cross-domain contract

Promises a Product Team's SRE that a security incident affecting its product is handled jointly with Business Support's Security operations & incident response, as a service the team uses, below the level of a declared emergency. It is not an approval gate: the Product Team keeps its product.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Security operations & incident response | incident handling | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "SRE | incident handling | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

Each map names only its own subdomain; read together they link Security operations & incident response and SRE. The graph agrees: `bss:capability/security-incident-response` relates to `pt:subdomain/sre`, "joint handling of product incidents". The Product Team's catalog records that this row "exposes Business Support's service, so its contract is Business Support's to write" (`ontologies/product-team/knowledge-catalog/contracts/on-call-and-operating-procedures.md`, Links).

## Owner

Security operations & incident response (Business Support Team, Data Management & Security) owns the meaning of the security incident handling it offers. SRE (Product Team, Product Development) is its customer and owns its product and the product's own incident handling. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Coordination of a security incident affecting the product | The Security incident responder's coordination of containment, investigation and recovery with the team | no | Once triage confirms a security incident (Data Management & Security 5). *Proposed:* Open: how fast |
| The containment and recovery decisions | What the Security incident responder decided, for the team to carry out in its product jointly | no | As each is made |
| The shared incident record | What is known, decided and done | Open: yes where it names people affected or accounts compromised (open question 3) | While the incident is handled |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The report of a suspected security incident in or affecting the product | That something suggests a security incident, as the team sees it | Open | As soon as the team suspects one. Through SRE's Incident response into triage (Product Development 2; Data Management & Security 5). Open: the criteria (open question 1) |
| The product's incident facts | What is affected in the product and what the team has done | Open | While the incident is handled |
| The team's part in containment and recovery | The steps the team carries out in its own product | no | When agreed |

## Permitted interactions

A **service** the Product Team uses, carried by agreed messages both ways. It is not a routine approval gate; it carries Business Support's security policies, which a team accepts as they are, with help to meet them (`CLAUDE.md`, context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Security operations & incident response (Security incident responder) | Coordinate the handling; decide containment and recovery steps; hand breach notification triggers to Privacy & data protection; refer an incident that crosses teams or cannot wait for consensus to the Management Team through Security incident escalation | Run the product or change it without the team; decide notification duties; declare or lead an emergency; choose the team's course with a vendor |
| SRE (Site reliability engineer); the team's Incident coordinator | Report a suspected security incident; handle its product's incidents; contain a suspected security incident at once, including taking the product offline, to stop harm that is happening now, telling Security operations in the same step and keeping the evidence (A5, below); carry out containment and recovery in its product jointly once Security operations takes part | Wipe logs or other evidence; wait for Security operations before stopping harm that is happening now; once Security operations takes part, make containment or recovery decisions alone, including bringing the product back online |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Security incident | Business Support | How an event becomes one is not defined (open question 1) |
| *Proposed.* Incident | Open | Product Development shared kernel ("Release, environment, incident", Product Team context map); not in the Product Team glossary as far as checked |
| Breach notification triggers | Business Support | Context-map wording |
| Declared emergency | Management | Management glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* It must be decided whether what the team reports is a security incident, and no criteria exist | `bss.undecided.security-incident-classification` | Keeps handling it with Security operations as a suspected incident; the question is raised |
| The incident is asked to be declared or led as an emergency | `bss.declined.own-cross-team-emergency-not-led-by-team` | Takes it to the Management Team through the referral |
| An incident record asked for does not exist | `bss.not-found.no-security-incident-recorded` | Reports the incident |

## Links

- Capability contracts on each side: [`security-incident-response.md`](security-incident-response.md). Product Team side: [`incident-response`](../../../product-team/knowledge-catalog/contracts/incident-response.md); the joint review is in [`post-incident-review`](../../../product-team/knowledge-catalog/contracts/post-incident-review.md).
- Specifications: [`../specifications/security-incident-response.feature`](../specifications/security-incident-response.feature)
- Rules: [`../policies/security-incidents-coordinated-below-declared-emergency.md`](../policies/security-incidents-coordinated-below-declared-emergency.md)
- Decisions: Business Support domain map, Decisions from review, "Does Business Support lead emergencies that cross teams?"; Management domain map, the emergency decisions; Business Support decisions from the steward survey, Data Management & Security 5; Product Team decisions from the steward survey, Product Development 2; third open register, conflict A5 (R3-2 option (a)).

## Open questions

1. The route is settled: a suspected security incident is reported through SRE's Incident response into triage (Product Development 2; Data Management & Security 5). Open: how an event is classified as one and rated (gap in `bss:journey/security-incident-response`, stage 2). Needs agreement from `pt-product-development`.
2. Settled (third open register, conflict A5, R3-2 option (a), confirmed by The Board on 10 December 2026; agreed by `pt-product-development` and this domain): "The team's Incident coordinator may contain a suspected security incident at once, including taking the product offline, to stop harm, and tells Security operations in the same step; it keeps the evidence (logs are not wiped). The team does not wait for Security operations before acting to stop harm that is happening now. Once Security operations takes part, containment and recovery decisions, including bringing the product back online, are the Security incident responder's and are carried out jointly with the team in its product. A team that disagrees uses Security incident escalation, and the decision stands in the meantime." Still open: what the team may do out of hours beyond this.
3. What the shared incident record holds about people, who on each side may read it, and how long it is kept.
4. The row names the SRE subdomain only. In `bss:journey/vendor-failure-advice` the report comes from the team's purchasing side through Service request intake; whether that report is carried by this row is not recorded.
5. The Technical Team and the Management Team's corporate systems have no matching row with Security operations & incident response.

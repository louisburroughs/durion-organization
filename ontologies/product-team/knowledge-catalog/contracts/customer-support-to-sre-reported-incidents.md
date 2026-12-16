---
id: pt:catalog/contract/customer-support-to-sre-reported-incidents
status: accepted
steward: pt:role/support-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/customer-support
  to: pt:subdomain/sre
  carries: reported incidents
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/customer-support, pt:subdomain/sre, pt:capability/incident-intake-and-reporting]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/incident-intake-and-reporting
  - pt:catalog/specification/incident-intake-and-reporting
  - pt:catalog/contract/incident-intake-and-reporting
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling
---

# Customer support to SRE, reported incidents: cross-domain contract

Promises SRE (Product Team, Product Development domain) that a reported incident it receives from Customer support (Customer Experience domain) is one a person in Customer support has confirmed, and that Customer support has neither classified nor handled it. The link is inside one team but between two of its domains, so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Customer support | SRE | reported incidents | Support is often first to hear of a problem" (`ontologies/product-team/domain-models/context-map.md`).

The graph gives the same link as the capability's relation to SRE: "destination of reported incidents and their handling" (`pt:capability/incident-intake-and-reporting` relates_to `pt:subdomain/sre`). No between-domains row names the coupling of Customer Experience and Product Development; inside Product Development "incident" is part of the shared kernel ("Release, environment, incident").

## Owner

Customer support (Product Team, Customer Experience) owns the meaning of the reported incident: what customers reported and that a person confirmed it points to an incident. SRE is its customer and owns the incident itself, its classification and its handling. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The reported incident | That customer reports point to a product incident, with what customers reported and when, *Proposed:* confirmed by the Support specialist | *Proposed:* Open: yes where it names the customers who reported or the people a report describes (open question 2) | *Proposed:* Once the Support specialist has confirmed it (`pt:catalog/contract/incident-intake-and-reporting`, guarantees 1 and 2) |
| *Proposed.* Further reports on the same incident | That more customers report the same problem | Open, as above | Open: whether they are passed on as they arrive (open question 3) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as needed from SRE on this row | Open: whether SRE sends back the incident's status and the affected customers for Customer support to tell them (the graph's "status updates to support during a live incident"; open question 1) | Open | Open |

## Permitted interactions

Kind of interface: an agreed message between two domains of one team. It is not an approval gate: SRE does not ask Customer support's leave to handle an incident, and a reported incident is not an instruction to SRE.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Customer support (Support specialist) | Pass on reported incidents *Proposed:* it has confirmed; keep affected customers informed *Proposed:* with notices it has approved | Classify a reported incident as a security incident, rate it, or handle or resolve it; decide whether a breach is notified; *Proposed:* pass on a reported incident nobody has confirmed |
| SRE (Incident coordinator, Site reliability engineer) | Classify and handle the incident in Incident response; engage Security operations & incident response (Business Support) where security is involved (domain map, SRE row; Business Support's incident handling contract) | *Proposed:* Open: whether SRE tells customers directly, or only through Customer support (open question 4) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Reported incident | pt | In the Product Team glossary (context-map wording) |
| Customer support request | pt | Already in the Product Team glossary |
| Security incident | bss | In the Business Support glossary; how an event becomes one is not defined |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A reported incident is passed on before the Support specialist has confirmed it | `pt.not-ready.incident-report-not-confirmed` | SRE receives nothing as a reported incident; its own detection (Reliability monitoring) is unaffected |
| Customer support is asked to classify or handle the incident | `pt.not-permitted.incident-handling-sits-in-sre` | SRE classifies and handles it in Incident response |
| *Proposed.* SRE asks for a reported incident that is not held | `pt.not-found.reported-incident-not-found` | Checks which incident is meant |
| *Proposed.* Status or affected customers are to come back from SRE and nothing carries them | `pt.undecided.incident-updates-from-sre-not-agreed` | Stops and raises the open question |

## Links

- Capability contracts on each side: Customer support: [`incident-intake-and-reporting.md`](incident-intake-and-reporting.md). SRE: [`incident-response.md`](incident-response.md).
- Specifications: [`../specifications/incident-intake-and-reporting.feature`](../specifications/incident-intake-and-reporting.feature)
- Rules: [`security-incidents-coordinated-below-declared-emergency`](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md) (Business Support Team, draft), point 1.
- Decisions: Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?" (the team keeps handling its own product incidents below that level).

## Open questions

1. Whether anything comes back from SRE (the incident's status, which customers are affected, its closure). The row is one-way; the graph and `pt:journey/incident-customer-communication` (stages 2, 3 and 5) show both directions. Needs agreement from `pt-product-development`.
2. What a reported incident holds about the customers who reported it, who in SRE may read it, and for how long it is kept.
3. Whether further reports on an incident already passed on are passed as they arrive or summarised.
4. Whether SRE may tell customers directly. Needs agreement from `pt-product-development`.
5. Whether a customer's report of a suspected security incident also goes, or goes instead, to Security operations & incident response; no row links Customer support with it.

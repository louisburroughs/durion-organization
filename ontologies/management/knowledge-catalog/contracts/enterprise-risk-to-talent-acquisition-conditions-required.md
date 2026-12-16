---
id: mgmt:catalog/contract/enterprise-risk-to-talent-acquisition-conditions-required
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/enterprise-risk
  to: mgmt:subdomain/talent-acquisition
  carries: "Conditions insurers and the risk position require"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/enterprise-risk
  - mgmt:subdomain/talent-acquisition
  - mgmt:capability/conditions-of-employment-publication
  - mgmt:capability/insurance-programme-management
  - mgmt:capability/risk-assessment-and-treatment
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Enterprise risk to Talent acquisition; section 2, Risk & Compliance to all domains; external parties, Insurers)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "How do insurers' requirements reach the published conditions of employment?"; open question 8)
  - mgmt:catalog/capability/conditions-of-employment-publication
  - mgmt:catalog/specification/conditions-of-employment-publication
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - ontologies/management/knowledge-graph/graph.yaml (candidate capabilities and roles; none agreed)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-031)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-06)
  - mgmt:catalog/contract/insurance-programme-management
  - mgmt:catalog/contract/risk-assessment-and-treatment
---

# Conditions insurers and the risk position require: cross-domain contract

Each condition of employment that an insurer or the corporation's risk position requires is made known from Enterprise risk to Talent acquisition, with its source, so that it can be kept and published with the other conditions of employment. It promises nothing about any one hire.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Enterprise risk | Talent acquisition | Conditions insurers and the risk position require | Published conditions of employment draw on what insurers and risk require |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. It was added by the decision of 4 December 2026 (Management domain map, Decisions from review, "How do insurers' requirements reach the published conditions of employment?"). The same map has insurers connect to Enterprise risk only ("Coverage, claims, risk surveys", two-way), never to Human Resources.

## Owner

Enterprise risk subdomain, Risk & Compliance domain, Management Team. It owns the meaning of what an insurer or the risk position requires. Talent acquisition (Human Resources domain) is its customer, and owns the published conditions of employment themselves (capability entry, "Where it sits"). A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capabilities in Enterprise risk (decided: second confirmation cycle, Q-031 and C-06 item 4, 10 December 2026): insurers' conditions come from `mgmt:capability/insurance-programme-management`, through the command `mgmt:operation/insurance-programme-management/hand-over-condition-required`; conditions the risk position requires come from `mgmt:capability/risk-assessment-and-treatment`, through `mgmt:operation/risk-assessment-and-treatment/record-agreed-treatment` when the agreed treatment is a condition of employment. Both emit the one event `mgmt:event/conditions-of-employment-publication/condition-required-by-insurer-or-risk-position` (its id is kept), which `mgmt:operation/conditions-of-employment-publication/propose-condition` consumes. No capability is added.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A condition an insurer requires of the people the corporation employs | A requirement and its source (the kind of cover it comes from) | no | When an insurer calls for it or changes it (capability entry, "Starts when") |
| A condition the risk position requires | A requirement and its source in the risk position | no | When the risk position calls for it or changes it (capability entry, "Starts when") |
| *Proposed.* Notice that such a condition is changed or no longer required | A change to a requirement already handed over | no | Open (open question 3) |

The conditions themselves are not defined (decision "Does new-hire intake approve the hire a team has selected?": "still to be defined"). This contract lists none.

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as needed from Talent acquisition | Open (open question 4) | no | Open |

No fact about a candidate, a selected person or a hire crosses this link in either direction. People risk reaches Enterprise risk only in aggregate, on a different link (Organizational well-being to Enterprise risk, "no individual data").

## Permitted interactions

Kind of interface: an agreed, published message between two domains of one team (context map, "The rule"; section 2, Risk & Compliance to all domains: "Open host service, published language"). It is not an approval gate on any hire.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Enterprise risk | Pass a condition an insurer or the risk position requires, with its source | Publish a condition of employment itself, or to a Product Team: the conditions are kept and published in Talent acquisition (decision of 4 December 2026) |
| Enterprise risk | | Test, approve or decline a hire: the approval sits in new-hire intake, against published conditions only (`mgmt:catalog/policy/hire-approval-on-published-conditions`) |
| Talent acquisition | Keep each condition received with its source and publish it with the hiring procedures (specification, "The published conditions reach the teams with the hiring procedures") | Deal with an insurer directly: insurers connect to Enterprise risk (context map, external parties) |
| Talent acquisition | | Treat a requirement as a ground for declining a hire before it is published (specification, "Only a published condition can be tested at intake") |
| Either side | | Use this link for conditions the law requires: Compliance supplies those (link "Compliance to Talent acquisition, Employment rules") |

Whether Talent acquisition may reword, question or decline to publish a condition it receives is Open (open question 5).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Published conditions of employment | Management | A requirement handed over on this link is not one of these until Talent acquisition publishes it |
| Hire approval | Management | Named only to say this link is not part of it |
| Risk position | none | Used in the context-map row and the decision; in no glossary (open question 2) |
| Source (of a condition) | none | The capability entry keeps each condition "with its source"; not a glossary term (open question 2) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A condition arrives without its source | `mgmt.not-ready.condition-source-missing` | Talent acquisition does not publish it and returns it to Enterprise risk for the source; no hire is tested against it meanwhile |
| *Proposed.* A condition is asked for and nothing defines one (the list is still to be defined) | `mgmt.undecided.conditions-not-defined` | Stop and raise an open question; no hire is declined on an undefined condition |

## Links

- Capability contracts on each side: Talent acquisition: [`conditions-of-employment-publication`](conditions-of-employment-publication.md). Enterprise risk: [`insurance-programme-management`](insurance-programme-management.md) (guarantee 7) and [`risk-assessment-and-treatment`](risk-assessment-and-treatment.md) (open question 1).
- Specifications: [`../specifications/conditions-of-employment-publication.feature`](../specifications/conditions-of-employment-publication.feature)
- Capability entry: [`../capabilities/conditions-of-employment-publication.md`](../capabilities/conditions-of-employment-publication.md)
- Rules: [`../policies/hire-approval-on-published-conditions.md`](../policies/hire-approval-on-published-conditions.md), [`../policies/hiring-within-corporate-procedures.md`](../policies/hiring-within-corporate-procedures.md)
- Decisions: Management domain map, Decisions from review, "How do insurers' requirements reach the published conditions of employment?" and "Does new-hire intake approve the hire a team has selected?" (4 December 2026).

## Open questions

1. *Decided (second confirmation cycle, Q-031 and C-06 item 4, 10 December 2026):* two emitters, no capability added: insurers' conditions from `mgmt:capability/insurance-programme-management` (`hand-over-condition-required`, caller the Enterprise risk officer, error `mgmt.not-ready.condition-source-missing`); risk-position conditions from `mgmt:capability/risk-assessment-and-treatment` (`record-agreed-treatment`, when the agreed treatment is a condition of employment). The graph edges of both capabilities to Talent acquisition are for the steward.
2. "Risk position" and "source" of a condition are in no glossary. Parked (Management domain map).
3. How a changed or withdrawn requirement is handed over, and what it means for a hire between selection and approval, is not settled (capability entry, Exceptions).
4. Whether Enterprise risk needs anything back, for example confirmation to an insurer that a condition is published and applied, in aggregate only. Nothing records it. Parked.
5. Whether Talent acquisition may question or decline to publish a condition received, and which role approves it (capability entry, open question 9). Parked with the role questions (Management domain map, open question 7).
6. A requirement that is both an insurer's and the law's runs into the parked point on the obligations register and the conditions (Management domain map, open question 8, first item). Not re-raised here.
7. No insurer's requirement and no jurisdiction is in the RAG: which conditions an insurer may lawfully require differs by US state, and in Canada by province. Nothing here states one.

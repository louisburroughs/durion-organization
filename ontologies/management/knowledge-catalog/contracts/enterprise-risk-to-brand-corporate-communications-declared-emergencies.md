---
id: mgmt:catalog/contract/enterprise-risk-to-brand-corporate-communications-declared-emergencies
status: accepted
steward: mgmt:role/continuity-and-emergency-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/enterprise-risk
  to: mgmt:subdomain/brand-corporate-communications
  carries: "Declared emergencies"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/enterprise-risk
  - mgmt:subdomain/brand-corporate-communications
  - mgmt:capability/emergency-declaration-and-coordination
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Enterprise risk to Brand & corporate communications)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Which Management subdomain declares and coordinates an emergency?", "Who coordinates and approves what Durion says outside during a declared emergency?")
  - mgmt:catalog/contract/emergency-declaration-and-coordination
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/contract/corporate-communications
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-047)
---

# Declared emergencies: cross-domain contract

Promises Brand & corporate communications that it is told when an emergency is declared in Enterprise risk, so that it can coordinate and approve what Durion says outside during it. It carries the fact of the declaration, not the messages.

## Context-map link realized

| From | To | What crosses | Why |
| --- | --- | --- | --- |
| Enterprise risk | Brand & corporate communications | Declared emergencies | Communications coordinates what Durion says outside during a declared emergency |

Shown in [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md), section 1. Both subdomains are in the Management Team (Risk & Compliance to Strategy & Governance), so only one map shows it.

## Owner

Enterprise risk subdomain, Risk & Compliance domain, Management Team. It owns the declaration. Brand & corporate communications is its customer and owns what is said outside. A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| That an emergency is declared | The declaration, its scope as known and that it is coordinated from Enterprise risk | no | When the emergency is declared and recorded (capability contract, guarantee 2) |
| The closure of the emergency | That the emergency is no longer declared, closed in Enterprise risk (`mgmt:capability/emergency-declaration-and-coordination`, guarantee 9; operation `record-emergency-closure`) | no | When the emergency is closed in Enterprise risk (steward survey Risk & Compliance 1) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as needed from Brand & corporate communications on this link | Open: whether what was said outside comes back for the record of the emergency (open question 2) | no | Open |

## Permitted interactions

Kind of interface: an agreed message between two domains of the Management Team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Enterprise risk | Tell Brand & corporate communications that an emergency is declared, and of its scope as known | Approve or release what Durion says outside (capability contract, guarantee 5) |
| Brand & corporate communications | Coordinate and approve what Durion says outside during the declared emergency, for every outside audience | *Proposed:* Treat a message as an emergency message when no emergency is declared (`mgmt.not-ready.emergency-not-declared`) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Declared emergency | Management | Draft; the entry asks for agreement from `mgmt-risk-compliance`, which this contract gives as a proposal |
| Approved outside message | Management | Draft |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* An emergency message is asked for and no emergency is declared | `mgmt.not-ready.emergency-not-declared` (existing) | Waits for the declaration |
| Something is asked of an emergency that is not recorded | `mgmt.not-found.declared-emergency-not-found` (new, this run) | Checks which emergency is meant |
| An outside message is to be approved in Enterprise risk | `mgmt.not-permitted.outside-message-not-approved-in-enterprise-risk` (new, this run) | Approves it in Brand & corporate communications |
| *Proposed.* Something is asked of an emergency after it is closed | `mgmt.not-ready.emergency-not-declared` (existing) | Treats the emergency as no longer declared; an emergency message waits for a new declaration |

## Links

- Capability contracts on each side: Enterprise risk: [`emergency-declaration-and-coordination`](emergency-declaration-and-coordination.md). Brand & corporate communications: [`corporate-communications`](corporate-communications.md), whose input "That an emergency is declared" this contract carries.
- Specifications: [`../specifications/emergency-declaration-and-coordination.feature`](../specifications/emergency-declaration-and-coordination.feature)
- Rules: [`../policies/cross-team-emergencies-declared-in-enterprise-risk.md`](../policies/cross-team-emergencies-declared-in-enterprise-risk.md), [`../policies/outside-communications-in-the-corporations-name.md`](../policies/outside-communications-in-the-corporations-name.md)
- Decisions: Management domain map, Decisions from review, "Which Management subdomain declares and coordinates an emergency?" and "Who coordinates and approves what Durion says outside during a declared emergency?".

## Open questions

1. *Decided (steward survey Risk & Compliance 1; carried through 9 December 2026, open register mgmt-047):* the emergency is closed in Enterprise risk, and the closure is made known to Brand & corporate communications over this row; the undecided code for closure is no longer raised by this contract. Closed.
2. Whether a record of what was said outside comes back to Enterprise risk for the emergency's record (the journey *Communicating during a declared emergency* keeps it in Corporate records keeping, stage 6).

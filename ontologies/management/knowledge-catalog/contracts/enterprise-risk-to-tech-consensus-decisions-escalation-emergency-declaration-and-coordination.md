---
id: mgmt:catalog/contract/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination
status: accepted
steward: mgmt:role/continuity-and-emergency-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/enterprise-risk
  to: tech:subdomain/consensus-decisions-escalation
  carries: "Emergency referrals in; emergency declaration and coordination out"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/technical/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/enterprise-risk
  - tech:subdomain/consensus-decisions-escalation
  - mgmt:capability/emergency-declaration-and-coordination
sources:
  - ontologies/management/domain-models/context-map.md (section 3, Technical Team and Enterprise risk)
  - ontologies/technical/domain-models/context-map.md (Management Team, Consensus decisions & escalation row)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?")
  - mgmt:catalog/contract/emergency-declaration-and-coordination
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 1)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-046)
---

# Emergency declaration and coordination for the Technical Team: cross-domain contract

Promises the Technical Team that, when it refers a matter that crosses teams or cannot wait for consensus, the Management Team's declaration, or its decision not to declare, and the binding decisions of a declared emergency come back to it from Enterprise risk.

## Context-map link realized

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Technical Team | Enterprise risk | Emergency referrals in; emergency declaration and coordination out | Two-way |

Shown in [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 3) and in [`ontologies/technical/domain-models/context-map.md`](../../../technical/domain-models/context-map.md), which names the team's subdomain: "Consensus decisions & escalation | Emergency referrals to the Management Team; its emergency declaration and coordination back | Two-way". The two maps word the same flow from each side.

## Owner

Enterprise risk subdomain, Risk & Compliance domain, Management Team, for what goes out: the declaration and coordination. The referral is the Technical Team's and is listed under Required. A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The declaration | That the referred matter is declared an emergency, coordinated from Enterprise risk | no | When it is declared and recorded (capability contract, guarantee 2) |
| The decision not to declare | That the matter stays with the team | no | When a person decides not to declare (guarantee 3) |
| Binding decisions that bind the team | What was decided and that it binds the team | *Proposed:* Open | When recorded (guarantee 6) |
| The closure | The Continuity and emergency coordinator closes the emergency in Enterprise risk (`mgmt:operation/emergency-declaration-and-coordination/record-emergency-closure`; Management contract guarantee 9) and tells the team over this row: the binding decisions stop binding and the matter is the team's again. Until the closure arrives the emergency stays declared for the team; no code stands in for it (steward survey Risk & Compliance 1; second open register, mgmt2-046, as worded for Product Teams in pt2-011) | no | When Enterprise risk closes the emergency |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The emergency referral | That a matter crosses teams or cannot wait for consensus, and what is known of it | *Proposed:* Open: may concern people; held by the team | Before any declaration (capability contract, precondition 1) |

## Permitted interactions

Kind of interface: a service, with the Management Team acting as a reserved authority on a recorded decision (Management domain map, Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?"). The Technical Team runs nothing in production; it refers only incidents in its own tooling (steward survey Risk & Compliance 2).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Enterprise risk | Declare, or not declare, an emergency on a referral; coordinate the response; record the binding decisions, which the CEO or the CTO takes by the emergency's domain (`mgmt:role/chief-executive-officer`, `mgmt:role/chief-technology-officer`) | Treat the Technical Team as running anything in production |
| The Technical Team (Consensus decisions & escalation) | Refer a matter | Declare an emergency itself |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Declared emergency | Management | Draft; not in the Technical Team glossary |
| Emergency referral | Business Support | Draft; not in the Management or Technical Team glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A declaration is asked for with no referral | `mgmt.not-ready.emergency-referral-not-received` (new, this run) | Refers the matter |
| The referred matter is not declared an emergency | `mgmt.declined.incident-not-declared-an-emergency` (new, this run) | The matter stays with the team |
| *Proposed.* Whether the matter crosses teams or cannot wait for consensus must be decided | `mgmt.undecided.emergency-declaration-criteria` (new, this run) | Raises the open question |

## Links

- Capability contracts on each side: Enterprise risk: [`emergency-declaration-and-coordination`](emergency-declaration-and-coordination.md). Technical Team: [`emergency-referral-and-response`](../../../technical/knowledge-catalog/contracts/emergency-referral-and-response.md).
- Specifications: [`../specifications/emergency-declaration-and-coordination.feature`](../specifications/emergency-declaration-and-coordination.feature)
- Rules: [`../policies/cross-team-emergencies-declared-in-enterprise-risk.md`](../policies/cross-team-emergencies-declared-in-enterprise-risk.md)
- Decisions: Management domain map, Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?".

## Open questions

1. *Settled (steward survey Risk & Compliance 2):* the Technical Team refers only incidents in its own tooling; any member holding the incident role may refer, without waiting for the team's consensus. The Consensus facilitator (`tech:role/consensus-facilitator`) is accountable for the referral (accepted entry; gap, *Declaring and coordinating an emergency*, stage 1).
2. The criteria for a referral and for a declaration (capability contract, open question 2).

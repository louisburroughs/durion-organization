---
id: mgmt:catalog/contract/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination
status: accepted
steward: mgmt:role/continuity-and-emergency-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/enterprise-risk
  to: bss:subdomain/security-operations-incident-response
  carries: "Emergency referrals in; emergency declaration and coordination out"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/enterprise-risk
  - bss:subdomain/security-operations-incident-response
  - mgmt:capability/emergency-declaration-and-coordination
sources:
  - ontologies/management/domain-models/context-map.md (section 3, Business Support Team and Enterprise risk)
  - ontologies/business-support/domain-models/context-map.md (Management Team, Security operations & incident response row)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?")
  - mgmt:catalog/contract/emergency-declaration-and-coordination
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 2)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-046)
---

# Emergency declaration and coordination for Business Support's security operations: cross-domain contract

Promises Business Support's Security operations & incident response that, when it refers a security incident that crosses teams or cannot wait for consensus, the Management Team's declaration, or its decision not to declare, and the binding decisions of a declared emergency come back to it from Enterprise risk. Security incidents below that level stay Business Support's.

## Context-map link realized

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Business Support Team | Enterprise risk | Emergency referrals in (an unanswered security alert escalated among them); emergency declaration and coordination out | Two-way |

Shown in [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 3) and in [`ontologies/business-support/domain-models/context-map.md`](../../../business-support/domain-models/context-map.md), which names the subdomain: "Security operations & incident response | Emergency referrals to the Management Team, including an unanswered alert escalated by the emergency route to Enterprise risk; its emergency declaration and coordination back | Two-way" (Data Management & Security 5). The two maps word the same flow from each side. In Business Support's graph the referral sits in Security incident escalation (`bss:catalog/policy/security-incidents-coordinated-below-declared-emergency`, point 3).

## Owner

Enterprise risk subdomain, Risk & Compliance domain, Management Team, for what goes out: the declaration and coordination. The referral is Business Support's and is listed under Required. A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The declaration | That the referred incident is declared an emergency, coordinated from Enterprise risk | no | When it is declared and recorded (capability contract, guarantee 2) |
| The decision not to declare | That the incident stays with Security operations & incident response below the level of a declared emergency | no | When a person decides not to declare (guarantee 3) |
| Binding decisions that bind Business Support | What was decided and that it binds the team | *Proposed:* Open | When recorded (guarantee 6) |
| The closure | The emergency is closed in Enterprise risk (`mgmt:operation/emergency-declaration-and-coordination/record-emergency-closure`; Management contract guarantee 9) and Security operations & incident response is told over this row: the binding decisions stop binding and the matter is Business Support's again. Until the closure arrives the emergency stays declared; no code stands in for it (steward survey Risk & Compliance 1; second open register, mgmt2-046, as worded for Product Teams in pt2-011) | no | When the emergency is closed in Enterprise risk |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The emergency referral | That a security incident crosses teams or cannot wait for consensus, and what is known of it | *Proposed:* Open: may concern people affected; held in Security operations & incident response | Before any declaration (capability contract, precondition 1). It is received before any notification assessment by the Privacy officer, and does not wait for it; a second referral for the same situation joins the case the first opened (steward survey Risk & Compliance 2) |

## Permitted interactions

Kind of interface: a service, with the Management Team acting as a reserved authority on a recorded decision (Management domain map, Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?"). Business Support's security policy still binds every team, the Management Team included.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Enterprise risk | Declare, or not declare, an emergency on a referral; coordinate the response; record the binding decisions the CEO or the CTO takes, by the emergency's domain, and make them known to Business Support | Take over the handling of security incidents below that level; decide a breach notification (Business Support's Privacy & data protection) |
| Security operations & incident response (Business Support) | Refer an incident; keep running the security response under the coordination | Declare or lead an emergency that crosses teams (`bss.declined.own-cross-team-emergency-not-led-by-team`) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Declared emergency | Management | Draft; Business Support's glossary refers to it |
| Emergency referral | Business Support | Draft |
| Security incident | Business Support | Draft |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A declaration is asked for with no referral | `mgmt.not-ready.emergency-referral-not-received` (new, this run) | Refers the incident |
| The referred incident is not declared an emergency | `mgmt.declined.incident-not-declared-an-emergency` (new, this run) | Keeps handling the incident below that level |
| *Proposed.* Whether the incident crosses teams or cannot wait for consensus must be decided | `mgmt.undecided.emergency-declaration-criteria` (new, this run); on Business Support's side `bss.undecided.security-incident-escalation-criteria` (existing) | Raises the open question; keeps handling the incident |

## Links

- Capability contracts on each side: Enterprise risk: [`emergency-declaration-and-coordination`](emergency-declaration-and-coordination.md). Business Support: [`security-incident-response`](../../../business-support/knowledge-catalog/contracts/security-incident-response.md); [`security-incident-escalation`](../../../business-support/knowledge-catalog/contracts/security-incident-escalation.md), which makes the referral.
- Specifications: [`../specifications/emergency-declaration-and-coordination.feature`](../specifications/emergency-declaration-and-coordination.feature)
- Rules: [`../policies/cross-team-emergencies-declared-in-enterprise-risk.md`](../policies/cross-team-emergencies-declared-in-enterprise-risk.md), [`../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md`](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md)
- Decisions: Management domain map, Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?"; Business Support domain map, Decisions from review, "Does Business Support lead emergencies that cross teams?".

## Open questions

1. The criteria for a referral and for a declaration; the two teams' undecided codes name the same gap.
2. How the response below that level and the coordinated response fit together once declared (who runs which part).
3. A non-security matter Business Support refers from Consensus decisions & escalation has no context-map row (Business Support's `escalation-to-management-team` contract names the gap).

---
id: mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination
status: accepted
steward: mgmt:role/continuity-and-emergency-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/enterprise-risk
  to: pt:subdomain/consensus-decisions-escalation
  carries: "Emergency referrals in; emergency declaration and coordination out"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/enterprise-risk
  - pt:subdomain/consensus-decisions-escalation
  - mgmt:capability/emergency-declaration-and-coordination
sources:
  - ontologies/management/domain-models/context-map.md (section 3, Product Teams and Enterprise risk)
  - ontologies/product-team/domain-models/context-map.md (section 4, Management Team, Consensus decisions & escalation row)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?")
  - mgmt:catalog/contract/emergency-declaration-and-coordination
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 1)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-011)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-037; P-23)
---

# Emergency declaration and coordination for Product Teams: cross-domain contract

Promises a Product Team that refers an incident that crosses teams or cannot wait for consensus that the Management Team's declaration, or its decision not to declare, and the binding decisions of a declared emergency come back to it from Enterprise risk. The team's own product incidents below that level stay the team's.

## Context-map link realized

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Product Teams | Enterprise risk | Emergency referrals in; emergency declaration and coordination out; the notice that the emergency is closed (open register 3, pt3-037) | Two-way |

Shown in [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 3) and in [`ontologies/product-team/domain-models/context-map.md`](../../../product-team/domain-models/context-map.md), which names the team's subdomain: "Consensus decisions & escalation | Emergency referrals to the Management Team; its emergency declaration and coordination back; the notice that the emergency is closed (open register 3, pt3-037) | Two-way". The two maps word the same flow from each side. The Management graph relates the capability to the Product Team's SRE subdomain instead ("handling of product incidents below that level; referral of those that cross it"); see open question 1.

## Owner

Enterprise risk subdomain, Risk & Compliance domain, Management Team, for what goes out: the declaration and coordination. The referral is the Product Team's and is listed under Required. A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The declaration | That the referred incident is declared an emergency, coordinated from Enterprise risk | no | When it is declared and recorded (capability contract, guarantee 2) |
| The decision not to declare | That the incident stays with the team below the level of a declared emergency | no | When a person decides not to declare (guarantee 3) |
| Binding decisions that bind the team | What was decided and that it binds the team | *Proposed:* Open | When recorded (guarantee 6) |
| The closure | The emergency is closed in Enterprise risk (`mgmt:operation/emergency-declaration-and-coordination/record-emergency-closure`; Management contract guarantee 9) and the team is told over the row Product Teams – Enterprise risk (emergency declaration and coordination out): the binding decisions stop binding and the matter is the team's again. Until the closure arrives the emergency stays declared for the team; no code stands in for it (second open register, pt2-011). Sent as the event `mgmt:event/emergency-declaration-and-coordination/emergency-closed-for-product-team`, consumed by `pt:operation/emergency-referral-and-response/record-management-answer` (whose output to `pt:role/incident-coordinator` states that binding decisions stop prevailing once the closure is received) and by `pt:operation/incident-intake-and-reporting/issue-emergency-message` (third open register, pt3-037). Only an irreversible outside commitment made under a binding decision, and the emergency's records, outlast the closure (third open register, P-23; capability contract guarantee 13) | no | When the emergency is closed in Enterprise risk (steward survey Risk & Compliance 1) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The emergency referral | That an incident crosses teams or cannot wait for consensus, and what is known of it | *Proposed:* Open: may concern people; held by the team | Before any declaration (capability contract, precondition 1) |

## Permitted interactions

Kind of interface: a service, with the Management Team acting as a reserved authority on a recorded decision (Management domain map, Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?"). It is not a routine approval gate: below the level of a declared emergency the team handles its product incidents without the Management Team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Enterprise risk | Declare, or not declare, an emergency on a referral; coordinate the response; record the binding decisions the CEO or the CTO takes, by the emergency's domain, and make them known to the team | Take over the team's handling of incidents below that level; approve the team's outside messages (Brand & corporate communications does, in a declared emergency) |
| The Product Team (Consensus decisions & escalation) | Refer an incident; keep handling its product incidents below that level | Declare an emergency itself. *Proposed:* Open: what it does while waiting for a declaration (open question 3) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Declared emergency | Management | Draft; not in the Product Team glossary |
| Emergency referral | Business Support | Draft; not in the Management or Product Team glossary |
| Binding emergency decision | none | Proposed in this run's notes for the Management glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A declaration is asked for with no referral | `mgmt.not-ready.emergency-referral-not-received` (new, this run) | Refers the incident |
| The referred incident is not declared an emergency | `mgmt.declined.incident-not-declared-an-emergency` (new, this run) | Keeps handling the incident below that level |
| *Proposed.* Whether the incident crosses teams or cannot wait for consensus must be decided | `mgmt.undecided.emergency-declaration-criteria` (new, this run) | Raises the open question; keeps handling the incident |
| *Proposed.* A binding decision would reach, during the emergency, into what the team decides for itself | `mgmt.undecided.emergency-binding-decision-scope` (existing; narrowed by the third open register) | Raises the open question |
| A binding decision is offered as binding on the team after closure, and it is not an irreversible outside commitment | `mgmt.not-permitted.emergency-decision-beyond-closure` (new, third open register apply notes) | Treats the matter as its own again; the measure, if wanted, goes through the normal route |

## Links

- Capability contracts on each side: Enterprise risk: [`emergency-declaration-and-coordination`](emergency-declaration-and-coordination.md). Product Team: [`emergency-referral-and-response`](../../../product-team/knowledge-catalog/contracts/emergency-referral-and-response.md).
- Specifications: [`../specifications/emergency-declaration-and-coordination.feature`](../specifications/emergency-declaration-and-coordination.feature)
- Rules: [`../policies/cross-team-emergencies-declared-in-enterprise-risk.md`](../policies/cross-team-emergencies-declared-in-enterprise-risk.md)
- Decisions: Management domain map, Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?" and "Which Management subdomain declares and coordinates an emergency?".

## Open questions

1. *Decided (steward survey Risk & Compliance 2; third open register, pt3-047):* the referral goes through the team's Consensus decisions & escalation, by a member holding the incident role, without waiting for the team's consensus; SRE passes an incident needing a decision to Consensus decisions & escalation, which refers it. The Management graph's `relates_to` edge to SRE (handling incidents below that level) is unchanged.
2. The criteria for a referral and for a declaration (capability contract, open question 2).
3. What the team does between referral and declaration. *Decided (steward survey Risk & Compliance 1; second open register, pt2-011):* the team learns the emergency is closed from Enterprise risk's closure over this row (Exposed, "The closure").
4. What a binding decision may require of the team during the emergency, and how it sits with the team's consensus (capability contract, open question 4). *Decided (third open register, P-23):* after closure only irreversible outside commitments and the records outlast it.

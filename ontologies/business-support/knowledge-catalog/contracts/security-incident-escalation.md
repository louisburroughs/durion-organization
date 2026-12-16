---
id: bss:catalog/contract/security-incident-escalation
status: accepted
steward: bss:role/security-incident-responder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/security-incident-escalation
graph_nodes: [bss:capability/security-incident-escalation]
sources:
  - bss:catalog/capability/security-incident-escalation
  - bss:catalog/specification/security-incident-escalation
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/contract/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination
  - mgmt:catalog/contract/emergency-declaration-and-coordination
  - bss:catalog/contract/security-incident-response
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 2)
---

# Security incident escalation: capability contract

Promises the Management Team's Enterprise risk that a security incident which crosses teams or cannot wait for consensus is referred to it by a person, with what is known; and promises the teams that Business Support then declares and leads nothing, keeps the security response going under the Management Team's coordination if an emergency is declared, and keeps handling the incident below that level if it is not. Written for one journey: *Declaring and coordinating an emergency* (`mgmt:journey/cross-team-emergency`, stage 1). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The incident record | What is known, decided and done in the security incident | Security operations & incident response (Security incident response, same subdomain) | Open: yes where it names people affected or accounts compromised; held in Security operations & incident response | always |
| A product incident with a security cause | That a product incident has a security cause and may cross teams | Product Team, SRE (graph relation; context-map row "incident handling") | Open | when the incident is a product's |
| The notification assessment | The Privacy officer's assessment of whether notification duties may apply | Privacy & data protection, Privacy officer (graph contribution; same domain) | Open | when available; the referral does not wait for it (Management steward survey, Risk & Compliance 2) |
| The decision to refer | That the Security incident responder judges the incident crosses teams or cannot wait for consensus | Security incident responder | no | before a referral |
| The declaration, or the decision not to declare | That the referred incident is, or is not, a declared emergency | Enterprise risk (cross-domain contract, Exposed) | no | after a referral |
| Binding decisions that bind Business Support | What the Management Team decided and that it binds Business Support | Enterprise risk (cross-domain contract, Exposed) | Open | during a declared emergency |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The emergency referral | That a security incident crosses teams or cannot wait for consensus, and what is known of it | Enterprise risk (cross-domain contract, Required) | Open: may concern people affected; held in Security operations & incident response |
| *Proposed.* The record of the referral and of what came back | The referral, the declaration or decision not to declare, and the binding decisions received | Held in Security operations & incident response | Open (as the referral) |

## Preconditions

1. A security incident is recorded in Security operations & incident response, or raised with it by a Product Team's SRE (scenario "An incident that crosses teams or cannot wait for consensus is referred to the Management Team", Given; `bss:catalog/contract/security-incident-response`).
2. To refer: the Security incident responder has judged that the incident crosses teams or cannot wait for consensus (scenario "The referral is the Security incident responder's judgement").
3. *Proposed.* To record what came back: the incident has been referred (scenario "A referral the Management Team does not declare stays with Security operations", Given).
4. To run the security response under coordination: the Management Team has declared the referred incident an emergency and the declaration has been received (scenario "Under a declared emergency the security response goes on under the Management Team's coordination", Given).
5. *Proposed.* To read a referral: it is recorded (*Proposed* shape).

## Guarantees

1. An incident that crosses teams or cannot wait for consensus is referred to Enterprise risk with what is known of it; Business Support declares no emergency ("An incident that crosses teams or cannot wait for consensus is referred to the Management Team"; policy, points 2 and 3).
2. *Proposed.* Every referral is decided by the Security incident responder; AI may flag an incident but makes no referral ("The referral is the Security incident responder's judgement"; graph mode reason).
3. A referral that is not declared leaves the incident with Security operations & incident response below the level of a declared emergency ("A referral the Management Team does not declare stays with Security operations"; cross-domain contract, Exposed).
4. Under a declared emergency the security response runs under Enterprise risk's coordination and binding decisions; Business Support leads no part of the emergency ("Under a declared emergency the security response goes on under the Management Team's coordination"; policy, point 2).
5. No outside message is approved here ("Under a declared emergency ...", last line; `mgmt:catalog/policy/outside-communications-in-the-corporations-name`, point 3).
6. No notification duty is decided here; the Privacy officer's assessment informs the escalation ("The notification assessment informs the escalation without being decided in it"; graph contribution; context-map row "breach notification triggers").
7. Security operations & incident response may refer a security case to Enterprise risk directly, without waiting for the Privacy officer's notification assessment; the first referral opens the case and a second joins it ("A security referral does not wait for the notification assessment"; Management steward survey, Risk & Compliance 2).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* It must be decided whether an incident crosses teams or cannot wait for consensus, and no criteria are set | `bss.undecided.security-incident-escalation-criteria` | The response goes on below emergency level; the responder may still refer on judgement | Stops and raises the open question (entry, open question 1) |
| Business Support is asked to declare or lead the emergency | `bss.declined.own-cross-team-emergency-not-led-by-team` | Nothing is declared or led (guarantees 1 and 4) | Refers the incident to Enterprise risk |
| *Proposed.* A referral is to be made by AI alone, with no person deciding | `bss.not-permitted.emergency-referral-only-by-a-person` | No referral is made (guarantee 2) | Brings the flagged incident to the Security incident responder |
| The incident to be referred is not recorded | `bss.not-found.no-security-incident-recorded` | Nothing is referred | Records the incident in Security incident response, or checks which is meant |
| *Proposed.* A declaration or binding decision is to be recorded for an incident never referred, or a referral asked for does not exist | `bss.not-found.no-emergency-referral-recorded` | Nothing is recorded | Checks which referral is meant |
| The security response is to run under coordination and no declaration has been received | `bss.not-ready.no-emergency-declaration-received` | The incident is handled below that level (guarantee 3) | Waits for the Management Team's decision |
| *Proposed.* It must be known which part of the security response is run where under a declared emergency | `bss.undecided.security-response-under-declared-emergency` | The response goes on as before the declaration; nothing is handed over by assumption | Stops and raises the open question (entry, open question 2) |
| An outside message is to be approved here | `bss.not-permitted.outside-message-not-approved-in-security-operations` | Nothing is approved (guarantee 5) | Takes it to Brand & corporate communications through the coordination |

On the Management Team's side, `mgmt.declined.incident-not-declared-an-emergency` is raised by Enterprise risk (Management Team's `errors.md`); here it is received as a fact, not raised. Enterprise risk closes the emergency (steward survey Risk & Compliance 1; open register mgmt-099).

## Rules enforced

- `bss:catalog/policy/security-incidents-coordinated-below-declared-emergency`: guarantees 1, 3 and 4 and the `declined` error.
- `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`: guarantees 3 and 4 (points 1 to 3), from the Management Team's side.
- `mgmt:catalog/policy/outside-communications-in-the-corporations-name`, point 3: guarantee 5 and its error.
- The graph's mode (AI-assisted, candidate): guarantee 2 and its error.

## Related capabilities

Edges to capabilities of `mgmt:journey/cross-team-emergency` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Security incident escalation | triggers | Emergency declaration and coordination (`mgmt:capability/emergency-declaration-and-coordination`) | The referral makes that contract's precondition 1 true (an incident has been referred); context-map row, two-way; stage 1 to stage 2. Not `requires`: referrals also come from the Product Teams and the Technical Team |

Not reported as edges: Emergency referral and response (Product Team, Technical Team) and Incident response (Product Team) share stage 1, but no source says whether they run alongside this one or replace it for a product incident (entry, open question 3). Breach notification (stage 4) informs the escalation through the Privacy officer's assessment, but the referral does not wait for it.

## Links

- Capability entry: [`../capabilities/security-incident-escalation.md`](../capabilities/security-incident-escalation.md)
- Specification: [`../specifications/security-incident-escalation.feature`](../specifications/security-incident-escalation.feature)
- Rules: [`../policies/security-incidents-coordinated-below-declared-emergency.md`](../policies/security-incidents-coordinated-below-declared-emergency.md), [`../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md`](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md), [`../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md`](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md)
- Decisions: Business Support domain map, Decisions from review, "Does Business Support lead emergencies that cross teams?"; Management domain map, Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?" and "Which Management subdomain declares and coordinates an emergency?"
- Cross-domain contracts it relies on: [`enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination`](../../../management/knowledge-catalog/contracts/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination.md) (Management Team; carries the referral and what comes back); [`security-operations-incident-response-to-sre-incident-handling`](security-operations-incident-response-to-sre-incident-handling.md) (product incidents with a security cause).

## Open questions

1. The escalation criteria (entry, open question 1). Decided (Management steward survey, Risk & Compliance 2): the referral does not wait for the notification assessment.
2. Who runs which part of the security response under a declared emergency (entry, open question 2).
3. Whether the Product Team, Business Support or both refer a product security incident that grows (entry, open question 3).
4. What the referral and its record hold about people, and who may read them (entry, open question 4).
5. Which binding decisions reach Business Support (entry, open question 5).
6. Any legal reporting time for a security incident other than breach notification, US and Canada: no source in the RAG (entry, open question 6).

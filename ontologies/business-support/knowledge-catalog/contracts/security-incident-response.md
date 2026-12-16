---
id: bss:catalog/contract/security-incident-response
status: accepted
steward: bss:role/security-incident-responder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/security-incident-response
graph_nodes: [bss:capability/security-incident-response]
sources:
  - bss:catalog/capability/security-incident-response
  - bss:catalog/specification/security-incident-response
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/emergency-access-not-held-in-identity-access-management
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 2)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (conflict A5, R3-2 (a))
---

# Security incident response: capability contract

Promises the affected team, and the Product Team's SRE in particular, that a security incident below the level of a declared emergency is contained and recovered under the Security incident responder's coordination, jointly with the team; that facts which may trigger notification duties are handed to Privacy & data protection; and that the team's course with its vendor stays the team's. Written for one journey: *Advising a team when a vendor fails to deliver* (`bss:journey/vendor-failure-advice`, stage 2).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The report of the incident | That a team's vendor has suffered a security or data incident affecting the product, as the team reports it | The affected Product Team: SRE (context-map row "incident handling", two-way). In this journey the report is taken at stage 1 through Service request intake; no row carries it on from there (open question 1) | Open: no, unless the report names people affected | always |
| *Proposed.* The vendor's account of its incident | What the vendor says happened and what it touched | Open: through the team, which holds the vendor relationship; no row links the vendor to this subdomain (open question 2) | Open: may name people affected | when the vendor gives one |
| The product's incident facts | What the Product Team sees in its product: what is affected, what has been done | Product Team, SRE (`pt:role/site-reliability-engineer`) | Open | always, for a product incident |
| The containment and recovery decision | What the Security incident responder decided to contain and recover | Security incident responder | no | before containment or recovery is recorded |
| The published security policies | The policies operations enforce | Security policy & risk (context-map row "security policies", same domain). None is written | no | always |
| The trigger from Incident response in SRE | A confirmed report that SRE carries into triage, which triggers Security incident response (Product Team steward survey, Product Development 2) | Product Team, SRE (Incident response) | Open, as for the report | for a product incident SRE has confirmed |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The incident record | What was reported, what is known, what was decided and done, and by whom (by role) | Held in Security operations & incident response; shared with the affected Product Team's SRE | Open: yes where it names people affected or accounts compromised; held in Security operations & incident response (open question 6) |
| Joint containment and recovery with the team | The steps agreed with the Product Team for its product | Product Team, SRE (cross-domain contract) | no |
| Breach notification triggers | The incident's facts and scope where personal data is, or may be, involved | Privacy & data protection, Privacy officer (context-map row, same domain) | yes where the scope names the kinds of personal data and the people affected; held in Privacy & data protection once received |
| A request to revoke compromised access | Which access is compromised and is to be revoked | Identity & access management, Access administrator (graph contribution; same domain) | yes where it names a person's access |
| Triage's confirmation of an incident involving an AI agent | That the halted agent's identity is to be suspended | Identity & access management (Identity lifecycle management; same domain) (Data Management & Security 3) | no |
| Agreement to restore an AI agent | That the owning team may restore the agent | The owning team; Identity & access management | no |
| Hardening confirmation | While the incident is open, that a hardening closes the cause before it is released (Product Team steward survey, Product Development 2) | Product Team, Product engineering | no |
| Summary of the incident's outcome | The incident's outcome, without the incident record itself (Business Support steward survey, Procurement Advisory 10). Carried by the context-map rows drawn in open register pt-082 | Vendor management advice (Procurement Advisory), for stages 3 to 6 of `bss:journey/vendor-failure-advice` | no |

## Preconditions

1. An incident has been reported by, or for, the affected team (entry, Starts when; scenario "A product incident at a vendor is contained and recovered jointly with the Product Team", Given).
2. For a product incident: the Product Team's SRE takes part in handling it (cross-domain contract; same scenario).
3. To record containment or recovery: the Security incident responder has decided it (scenario "The containment and recovery decisions are the Security incident responder's").
4. To hand on breach notification triggers: the incident involves, or may involve, personal data, and its facts and scope are known (scenario "Facts that may trigger notification duties are handed to Privacy & data protection", Given).
5. *Proposed.* To read an incident record: the incident is recorded (*Proposed* shape).
6. To handle an incident (guarantees 1 to 5): triage has confirmed it (Data Management & Security 5; scenario "An alert, a customer report or an exploited vulnerability starts triage, not incident response").

## Guarantees

1. Containment and recovery of a product incident are coordinated by the Security incident responder jointly with the Product Team's SRE; the Product Team keeps its product ("A product incident at a vendor is contained and recovered jointly with the Product Team").
2. Every containment and recovery decision is made by the Security incident responder and shown in the incident record; AI only helps investigate and document ("The containment and recovery decisions are the Security incident responder's"; graph mode reason).
3. Where personal data is or may be involved, the facts and scope are handed to Privacy & data protection as breach notification triggers; no notification duty is decided here ("Facts that may trigger notification duties are handed to Privacy & data protection").
4. An incident that crosses teams or cannot wait for consensus is referred to the Management Team; Security operations & incident response does not declare or lead the emergency ("An incident that crosses teams or cannot wait for consensus is not led here"; `bss:catalog/policy/security-incidents-coordinated-below-declared-emergency`). The referral itself sits in Security incident escalation.
5. Compromised access is revoked only in Identity & access management, under the access policy; no break-glass access is granted from here (entry, Exceptions; `bss:catalog/policy/access-follows-access-policy`, `bss:catalog/policy/emergency-access-not-held-in-identity-access-management`).
6. The team's course with its vendor (remedy, claim, replacement or exit) stays the team's; this capability chooses none ("The team's course with its vendor stays the team's"; `bss:catalog/policy/procurement-advice-is-advisory`).
7. An alert, a customer report or an exploited vulnerability starts triage; incident response starts only once triage confirms. A customer report reaches triage through the team's SRE in working hours and straight through Out-of-hours security response otherwise (the three scenarios on triage and customer reports; Data Management & Security 5).
8. Once triage confirms an incident involving an AI agent already stopped by its owning team's halt control, Identity & access management is asked to suspend the agent's identity, and the owning team restores the agent only once the Security incident responder agrees; corporate agents are treated the same ("An AI agent involved in a confirmed incident is suspended after its team has halted it"; Data Management & Security 3).
9. For a product incident, SRE's Incident response carries a confirmed report into triage and triggers this capability; while the incident is open, Security operations confirms to Product engineering that a hardening closes the cause before it is released ("A hardening is confirmed to close the cause before release"; Product Team steward survey, Product Development 2).
10. A summary of the incident's outcome passes to Vendor management advice for stages 3 to 6 of vendor failure advice; the incident record itself does not ("Vendor failure advice receives a summary, not the incident record"; Business Support steward survey, Procurement Advisory 10).
11. A Product Team's Incident coordinator may contain a suspected security incident at once, including taking the product offline, to stop harm that is happening now, and tells Security operations in the same step, keeping the evidence (logs are not wiped); the team does not wait for Security operations. Once Security operations takes part, containment and recovery decisions, including bringing the product back online, are the Security incident responder's (guarantee 2), carried out jointly with the team; a team that disagrees uses Security incident escalation and the decision stands meanwhile (third open register, conflict A5, R3-2 option (a), confirmed by The Board on 10 December 2026) ("A Product Team contains a suspected security incident at once and tells Security operations"; "Once Security operations takes part, bringing the product back online is the responder's decision"; scenarios added in the fourth open register, bss4-033).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* It must be decided whether a reported event is a security incident, or how severe it is, and no criteria exist | `bss.undecided.security-incident-classification` | The report is recorded; it is not closed as "no incident" by assumption | Stops and raises the open question (open question 3); the responder handles it as a suspected incident meanwhile |
| An incident is asked to be declared or led as an emergency that crosses teams | `bss.declined.own-cross-team-emergency-not-led-by-team` (existing) | Nothing is declared here (guarantee 4) | Refers it to the Management Team through Security incident escalation |
| *Proposed.* It must be decided whether an incident crosses teams or cannot wait for consensus, and no criteria are set | `bss.undecided.security-incident-escalation-criteria` | The response goes on below emergency level; nothing is declared | Stops and raises the open question (open question 4) |
| *Proposed.* The vendor's account, or the report from Service request intake, is to reach Security operations & incident response and no hand-over is defined | `bss.undecided.vendor-incident-report-route` | What has arrived is recorded; nothing is reported as received by assumption | Asks the affected team for the facts directly; raises the open question (open questions 1 and 2) |
| *Proposed.* Outside incident responders are needed and no engagement route exists | `bss.undecided.outside-incident-responder-engagement` | No outside responder is engaged by assumption | Stops and raises the open question (open question 5) |
| An incident record asked for does not exist | `bss.not-found.no-security-incident-recorded` | Nothing is changed | Checks which incident is meant, or reports it |
| The capability is asked to choose the team's course with its vendor | `bss.declined.vendor-course-stays-with-team` | No course is chosen (guarantee 6) | The team decides, with advice from Legal and Procurement Advisory |

## Rules enforced

- `bss:catalog/policy/security-incidents-coordinated-below-declared-emergency`: guarantee 4 and its errors.
- `bss:catalog/policy/access-follows-access-policy` and `bss:catalog/policy/emergency-access-not-held-in-identity-access-management`: guarantee 5.
- `bss:catalog/policy/procurement-advice-is-advisory`: guarantee 6 and its error.
- The graph's mode (AI-assisted, candidate): guarantee 2.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Security incident response | triggers | Breach notification (`bss:capability/breach-notification`) | Context-map row "Security operations & incident response | Privacy & data protection | breach notification triggers | A breach may trigger notification duties"; graph edge "destination of breach notification triggers". Both at stage 2 |
| Service request intake (`bss:capability/service-request-intake`) | precedes | Security incident response | Stage 1 comes before stage 2. Mere order: no precondition here rests on intake, and no row carries the report on from it (open question 1) |
| Security incident response | precedes | Contract obligation advice (`bss:capability/contract-obligation-advice`) | Stage 2 before stage 3. Mere order; stage 2 applies only when the failure is a security or data incident |
| Security incident response | triggers | Identity lifecycle management (`bss:capability/identity-lifecycle-management`) | Guarantee 8: triage's confirmation of an incident involving an AI agent starts the suspension of its identity (Data Management & Security 3) |
| Security incident response | precedes | Renewal and exit advice (`bss:capability/renewal-and-exit-advice`) | Journey `bss:journey/vendor-failure-advice`, stage 2 before stage 4: a summary of the incident's outcome passes on, without the incident record (Procurement Advisory 10). A conditional input, not a precondition |
| Security incident response | precedes | Vendor dependency advice (`bss:capability/vendor-dependency-advice`) | As above (Procurement Advisory 10) |
| Security incident response | precedes | Sourcing options advice (`bss:capability/sourcing-options-advice`) | As above (Procurement Advisory 10) |
| Security incident response | precedes | Team vendor management (`pt:capability/team-vendor-management`) | Journey `bss:journey/vendor-failure-advice`, stage 2 before the team's decision at stage 6 (Procurement Advisory 10) |

## Links

- Capability entry: [`../capabilities/security-incident-response.md`](../capabilities/security-incident-response.md)
- Specification: [`../specifications/security-incident-response.feature`](../specifications/security-incident-response.feature)
- Rules: [`../policies/security-incidents-coordinated-below-declared-emergency.md`](../policies/security-incidents-coordinated-below-declared-emergency.md), [`../policies/access-follows-access-policy.md`](../policies/access-follows-access-policy.md), [`../policies/emergency-access-not-held-in-identity-access-management.md`](../policies/emergency-access-not-held-in-identity-access-management.md), [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md)
- Decisions: Business Support domain map, Decisions from review, "Does Business Support lead emergencies that cross teams?"; Management domain map, Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?" and "Which Management subdomain declares and coordinates an emergency?"
- Cross-domain contracts it relies on: [`security-operations-incident-response-to-sre-incident-handling.md`](security-operations-incident-response-to-sre-incident-handling.md) (written in this run). The row to Privacy & data protection links two subdomains of one domain. The emergency-referral row with the Management Team is carried by Security incident escalation, under `mgmt:catalog/contract/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination`.

## Open questions

1. How the report taken at Service request intake reaches Security operations & incident response (entry, open question 1).
2. How the vendor's account of its incident arrives (entry, open question 2).
3. How an event is classified as a security incident and rated for severity (entry, open question 3). That triage confirms before response starts is decided (Data Management & Security 5).
4. The escalation criteria (entry, open question 4).
5. How outside incident responders are engaged (entry, open question 5).
6. What the incident record holds, who may read it, how long it is kept, and whether it names people (entry, open question 8).
7. Evidence preservation and its link to a legal hold (entry, open question 6).
8. The counterpart when the vendor serves the corporation rather than a Product Team (entry, open question 7).
9. What the law requires after a security incident at a vendor, in the US (federal and the states involved) and in Canada: no source in the RAG (entry, open question 9).

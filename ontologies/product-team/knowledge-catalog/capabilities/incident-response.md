---
id: pt:catalog/capability/incident-response
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/incident-response]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - bss:catalog/policy/emergency-access-not-held-in-identity-access-management
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling
  - mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination
  - pt:catalog/contract/on-call-and-operating-procedures
  - pt:catalog/contract/reliability-monitoring
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 2)
---

# Incident response

Detecting, handling and resolving the product's own incidents, working with security operations where security is involved, and passing on for referral an incident that crosses teams or cannot wait for consensus (graph description).

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **SRE**, in the Product Team's **Product Development** domain (`pt:subdomain/sre`). The domain map gives SRE "keeping the product reliable, and handling incidents with Business Support's security operations where security is involved". (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to four other subdomains:

- **Security operations & incident response** (Business Support Team): joint handling of security incidents. Carried by the context-map row "SRE | incident handling | Two-way" and its cross-domain contract, which Business Support owns ([`security-operations-incident-response-to-sre-incident-handling`](../../../business-support/knowledge-catalog/contracts/security-operations-incident-response-to-sre-incident-handling.md)).
- **Customer support** (Product Team, Customer Experience): reports of incidents from customers. Carried by the row "Customer support | SRE | reported incidents".
- **Consensus decisions & escalation** (Product Team, Management domain): referral of the incident to the Management Team as an emergency. No context-map row carries an incident from SRE to Consensus decisions & escalation (open question 3).
- **Enterprise risk** (Management Team): declaration and coordination of an emergency that crosses teams or cannot wait for consensus. The context maps carry the referral between Enterprise risk and Consensus decisions & escalation, not SRE (open question 3).

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Incident coordinator (`pt:role/incident-coordinator`), "held in rotation without authority over members". During a product incident the Incident coordinator decides a roll-back and the Delivery engineer carries it out (decided 7 December 2026, Product Development 1).
- **Contributing:** Site reliability engineer (technical diagnosis and resolution of the incident); Support specialist (customer-facing communication during the incident); Product engineer (code fixes during the incident).
- **Named on journey stages, without a graph edge to the capability:** Delivery engineer (`pt:journey/product-incident`, stage 4; `pt:journey/production-release`, stage 6); Team governance liaison (`pt:journey/emergency-referral`, stage 1); Security incident responder, Business Support Team (`pt:journey/security-incident-product-side`, stage 1; `mgmt:journey/cross-team-emergency`, stage 1).

## How it is done

Candidate, from the graph:

- **Mode:** AI-assisted, with AI-autonomous as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "AI detects, diagnoses and applies runbook fixes, but a person must command serious incidents, decide trade-offs and refer them onward."

## Starts when

Drawn from the triggers and stages of the journeys that use the capability (candidates):

- Monitoring, a customer report or a member detects that the product is failing or degraded (`pt:journey/product-incident`, trigger; the detection comes from Reliability monitoring, the report from Customer support).
- A release fails and is rolled back (`pt:journey/production-release`, stage 6).
- Security monitoring, a product incident or a report shows that the product's security may be compromised (`pt:journey/security-incident-product-side`, trigger).
- Customer data is found lost or corrupted and it must be confirmed that no breach is involved (`pt:journey/customer-data-loss`, stage 2).
- The product's AI agent misbehaves (`pt:journey/ai-agent-misbehaviour`, stage 3), a catalog error surfaces as an incident (`pt:journey/catalog-error-correction`, stage 4), or the product runs under cover (`pt:journey/product-cover-handover`, stage 4).

## Ends when

- The incident is resolved, service is restored and the handled incident is available for [Post-incident review](post-incident-review.md) (`pt:journey/product-incident`, outcome and stage 7).
- Or the incident has been passed on for referral; the team's own handling of the product incident then continues under whatever comes back (`pt:journey/emergency-referral`, outcome: "the team's own incident handling continues").

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Security involved.** The incident is handled jointly with Business Support's Security operations & incident response, below the level of a declared emergency (domain map, SRE row; [security incidents are coordinated below the level of a declared emergency](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md), point 1). Incident response carries a confirmed report into triage and triggers Security incident response in Business Support (decided 7 December 2026, Product Development 2; needs agreement from `bss-data-management-security`).
- **Roll-back during an incident.** The Incident coordinator decides it; the Delivery engineer carries it out through Release planning and rollback (Product Development 1).
- **Binding decisions of a declared emergency** reach the Incident coordinator through Consensus decisions & escalation and prevail over the team's own incident handling (Product Development 1; needs agreement from `pt-management`), until the closure of the emergency is received; after that only irreversible outside commitments and the emergency records outlast it (third open register, pt3-037 and P-23, 10 December 2026).
- **Containment of a suspected security incident.** The Incident coordinator may contain it at once, including taking the product offline, to stop harm, and tells Security operations in the same step, keeping the evidence (logs are not wiped); the team does not wait for Security operations before acting to stop harm happening now. Once Security operations takes part, containment and recovery decisions, including bringing the product back online, are the Security incident responder's, carried out jointly with the team in its product; a team that disagrees uses Security incident escalation and the decision stands meanwhile (third open register, conflict A5, option (a), confirmed by The Board, 10 December 2026).
- **Crosses teams or cannot wait for consensus.** The team does not declare an emergency. Declaring and coordinating it, and the binding decisions, are reserved to the Management Team, in Enterprise risk; the team keeps handling its own product incidents below that level (Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?"; [emergencies that cross teams are declared and coordinated in Enterprise risk](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md), points 1 to 3). Here the incident is passed on for referral; the referral itself sits in Consensus decisions & escalation (`pt:capability/emergency-referral-and-response`; graph edge).
- **Not declared.** A referral the Management Team does not declare an emergency leaves the incident with the team, below that level (`mgmt:catalog/contract/emergency-declaration-and-coordination`, guarantee 3).
- **Outside messages in a declared emergency** are approved in Brand & corporate communications; the team still delivers messages to its own customers (same decision; [communications in the corporation's name](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md), point 3).
- **Break-glass access** is not held in the team; it is held in the Management Team's Workplace technology & support (same decision; [emergency access is not held in Identity & access management](../../../business-support/knowledge-catalog/policies/emergency-access-not-held-in-identity-access-management.md); Management policy, point 5).
- **Customer data lost without a breach** is the Product Team's, with Business Support, and handled in Customer data loss handling (Decisions from review, three rows).

Not settled; each is an open question:

- How an incident is classified (security, data loss, AI agent, cross-team) is not defined (gap, `pt:journey/product-incident`, stage 3).
- The criteria for "crosses teams or cannot wait for consensus" are not set (Management policy, open question 1).
- What the team does while it waits for a declaration (Management cross-domain contract, open question 3).
- No product-side capability preserves incident evidence (gap, `pt:journey/security-incident-product-side`, stage 4).

## Rules it depends on

- [Security incidents are coordinated in Business Support below the level of a declared emergency](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md) (`bss`, application policy, draft).
- [Emergencies that cross teams are declared and coordinated in Enterprise risk](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md) (`mgmt`, application policy, draft).
- [Communications in the corporation's name](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md) (`mgmt`, draft), point 3.
- [Emergency access is not held in Identity & access management](../../../business-support/knowledge-catalog/policies/emergency-access-not-held-in-identity-access-management.md) (`bss`, draft).
- [The team owns and oversees its own AI agent](../policies/team-owns-and-oversees-its-own-ai-agent.md) (`pt`, draft): an incident caused by the product's AI agent is the team's own.

That an AI agent applies only fixes from approved runbooks rests on the graph's mode reason and on [On-call and operating procedures](../contracts/on-call-and-operating-procedures.md), guarantee 3; it is not a catalog rule.

## Used by

| Journey | Stage |
| --- | --- |
| `mgmt:journey/cross-team-emergency`, Declaring and coordinating an emergency | 1, Referral of the incident |
| `pt:journey/product-incident`, Handling a product incident | 3, Classification of the incident; 4, Handling and resolution |
| `pt:journey/emergency-referral`, Referring an emergency and carrying out the binding decisions | 1, Recognition that the situation exceeds the team's authority |
| `pt:journey/security-incident-product-side`, Handling a security incident in the product | 1, Detection and joint engagement with security operations; 2, Containment in production |
| `pt:journey/customer-data-loss`, Handling customer data loss without a breach | 2, Confirmation that no security breach is involved |
| `pt:journey/production-release` | 6, Roll-back when the release fails |
| `pt:journey/incident-customer-communication` | 1, Passing of customer reports to SRE |
| `pt:journey/ai-agent-misbehaviour` | 3, Handling as a product incident |
| `pt:journey/product-cover-handover` | 4, Running of the product under cover |
| `pt:journey/catalog-error-correction` | 4, Handling of any product incident |

Other teams' journeys (from their graphs; not examined for this draft): `mgmt:journey/emergency-communications` (1), `bss:journey/security-incident-response` (3), `bss:journey/non-breach-customer-data-loss` (1), `tech:journey/agent-incident-learning` (1), `tech:journey/incident-practice-learning` (1).

## Specification

[`../specifications/incident-response.feature`](../specifications/incident-response.feature)

## Contract

[`../contracts/incident-response.md`](../contracts/incident-response.md) (draft)

## Open questions

1. **Classification of incidents** (security, data loss, AI agent, cross-team) is not defined. For the steward: it decides which journey an incident leaves into, so it would change the stages of `pt:journey/product-incident`.
2. **The criteria for passing an incident on for referral** ("crosses teams or cannot wait for consensus") are not set; they are the same undefined criteria as the declaration's.
3. **Which Product Team subdomain refers.** The context maps carry the referral from Consensus decisions & escalation; the graph relates both this capability and Enterprise risk's emergency capability to SRE; and no context-map row carries an incident from SRE to Consensus decisions & escalation (Management cross-domain contract, open question 1). Needs agreement from `pt-management`. Product Development 1 (7 December 2026) settles the return path: a declared emergency's binding decisions reach the Incident coordinator through Consensus decisions & escalation. The row from SRE is settled (third open register, pt3-047 `incident-referral-handover-not-agreed`, 10 December 2026, with `pt-management`'s consent): it is drawn and the code retires.
4. **Containment.** Settled (third open register, conflict A5, option (a), confirmed by The Board, 10 December 2026): see Exceptions. It changes the outcome of stage 2 of `pt:journey/security-incident-product-side`; whether that stage's gap is removed is for the steward. `pt.undecided.containment-decision-side` is retired.
5. **Customer-facing communication** during an incident: the Support specialist contributes (graph), but no context-map row carries incident status from SRE to Customer support; only reports flow the other way.
6. **What the incident record holds about people** (customers who reported, members on call, people affected) is not recorded; the flags have not been reviewed by Data Management & Security.
7. **Preservation of incident evidence** on the product side has no capability.

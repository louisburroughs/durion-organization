---
id: bss:catalog/capability/security-incident-escalation
status: accepted
steward: bss:role/security-incident-responder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/security-incident-escalation]
sources:
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security; Decisions from review, "Does Business Support lead emergencies that cross teams?")
  - ontologies/management/domain-models/domain-map.md (Decisions from review, who declares and coordinates an emergency, and in which subdomain)
  - ontologies/business-support/domain-models/context-map.md (section 4, Management Team row "Emergency referrals to the Management Team; its emergency declaration and coordination back"; Product Teams row "incident handling")
  - ontologies/management/domain-models/journey-map.md (Declaring and coordinating an emergency, stage 1)
  - ontologies/business-support/domain-models/journey-map.md (Responding to a security incident, stage 4)
  - ontologies/product-team/domain-models/journey-map.md (Handling a security incident in the product, stage 3)
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/contract/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination
  - bss:catalog/capability/security-incident-response
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 2)
---

# Security incident escalation

Recognises when a security incident crosses teams or cannot wait for consensus, hands it over for declaration and coordination in the Management Team's Enterprise risk, and keeps running the security response under that coordination (graph description, candidate).

This entry is written for one journey: *Declaring and coordinating an emergency* (`mgmt:journey/cross-team-emergency`, stage 1, "Referral of the incident"). The other journeys that use it are listed under Used by.

## Where it sits

Security operations & incident response subdomain, Data Management & Security domain, Business Support Team: "Monitoring products, corporate systems and AI agent activity, and handling security incidents ... Incidents below a declared emergency are coordinated here" (Business Support domain map). A subdomain says where the responsibility lives; it does not act.

Business Support does not lead emergencies that cross teams: the Management Team declares and coordinates them and makes the binding decisions, in Enterprise risk; Business Support keeps coordinating security incidents below that level ([policy](../policies/security-incidents-coordinated-below-declared-emergency.md)). This capability is the referral across that line, and the security response that goes on under the Management Team's coordination once an emergency is declared (policy, point 3).

The graph relates it to Enterprise risk ("declaration and coordination of the emergency; the binding decisions"), to the Product Team's SRE ("escalation of product incidents with a security cause"), to Privacy & data protection ("source of the notification assessment that informs the escalation") and to Brand & corporate communications ("coordination and approval of outside messages once an emergency is declared").

## Roles

- Accountable: Security incident responder (`bss:role/security-incident-responder`).
- Contributing: Privacy officer (`bss:role/privacy-officer`), "Notification assessment that informs the escalation".
- On the other side of the referral: the Continuity and emergency coordinator (`mgmt:role/continuity-and-emergency-coordinator`), at stage 2 of the journey.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-assisted. Provider: in-house. Reason: "AI can flag incidents meeting escalation criteria, but handing over to Enterprise risk is an accountable judgement by a person."

## Starts when

A security incident handled in Security operations & incident response, or a product incident with a security cause raised with it by a Product Team's SRE, crosses teams or cannot wait for consensus (journey trigger: "Business Support security operations ... refers an incident that crosses teams or cannot wait for consensus"; graph relation to SRE).

## Ends when

- The Management Team decides not to declare: the incident stays with Security operations & incident response below that level ([cross-domain contract](../../../management/knowledge-catalog/contracts/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination.md), Exposed).
- The Management Team declares an emergency: the security response goes on under its coordination until the emergency is closed and returned to the teams. Enterprise risk closes the emergency (Management domain map, Decisions from review, steward survey Risk & Compliance 1; open register mgmt-099).

## Exceptions

Settled by a recorded source:

- **Business Support declares nothing and leads no emergency.** It refers; the Management Team declares, coordinates and makes the binding decisions ([policy](../policies/security-incidents-coordinated-below-declared-emergency.md), points 2 and 3).
- **The referral is a person's judgement.** AI may flag an incident; the Security incident responder decides to refer (graph mode reason, candidate).
- **What is said outside is not approved here.** During a declared emergency it is coordinated and approved in Brand & corporate communications ([Management policy](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md), point 3; graph relation).
- **Notification duties are not decided here.** The Privacy officer's notification assessment informs the escalation (graph contribution); the notification decision sits in Breach notification, in Privacy & data protection (context-map row "breach notification triggers").
- **The referral does not wait for the notification assessment** (Management steward survey, Risk & Compliance 2): Security operations & incident response may refer a security case to Enterprise risk directly; the first referral opens the case and a second joins it.

Not settled; each is an open question:

- The criteria for "crosses teams or cannot wait for consensus".
- How the security response and the Management Team's coordination fit together once declared.

## Rules it depends on

- [Security incidents are coordinated in Business Support below the level of a declared emergency](../policies/security-incidents-coordinated-below-declared-emergency.md) (Business Support Team, draft).
- [Emergencies that cross teams are declared and coordinated in Enterprise risk](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md) (Management Team, draft).
- [Communications in the corporation's name](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md) (Management Team, draft), point 3.

## Used by

- `mgmt:journey/cross-team-emergency`, stage 1, "Referral of the incident", beside Emergency referral and response (Product Team and Technical Team) and Incident response (Product Team).
- Also, per the graphs and not covered beyond the description: `bss:journey/security-incident-response` (4), `pt:journey/security-incident-product-side` (3).

## Specification

[`../specifications/security-incident-escalation.feature`](../specifications/security-incident-escalation.feature)

## Contract

[`../contracts/security-incident-escalation.md`](../contracts/security-incident-escalation.md) (draft). The cross-domain contract for the referral row is the Management Team's: [`enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination`](../../../management/knowledge-catalog/contracts/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination.md).

## Open questions

1. **Escalation criteria.** What makes a security incident one that crosses teams or cannot wait for consensus is not set (gap in `bss:journey/security-incident-response`, stage 4; `mgmt:journey/cross-team-emergency`, stage 2). Until it is, AI can flag nothing by rule and every referral is the responder's judgement alone.
2. **The response under coordination.** Who runs which part of the security response once an emergency is declared, and what Security operations reports to the coordination, is not recorded (cross-domain contract, open question 2). The graph puts "keeps running the security response" here, while containment and recovery sit in Security incident response; whether the two are one piece of work during a declared emergency is not stated.
3. **Product security incidents that grow.** When a product incident with a security cause crosses teams, the Product Team's Consensus decisions & escalation and Business Support's Security operations & incident response each have a referral row to Enterprise risk. Whether one, the other or both refer is not recorded (`pt:journey/security-incident-product-side`, stage 3, lists both).
4. **What the referral holds about people**, and who in the Management Team may read it (cross-domain contract, Required: "Open").
5. **Binding decisions.** Which binding decisions reach Business Support, and how they sit with a team's own decisions, is not recorded (Management policy, open questions).
6. **Legal timing.** Whether any law sets a time by which a security incident must be reported to an authority, other than breach notification, in the US (federal; the states involved, which are not listed) or in Canada: no source in the RAG.

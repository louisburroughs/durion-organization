---
id: bss:catalog/capability/security-incident-response
status: accepted
steward: bss:role/security-incident-responder
version: 1.0.1
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries); corrected in approval round 5c (B3)"
graph_nodes: [bss:capability/security-incident-response]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Security operations & incident response; Decisions from review, emergencies that cross teams)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, who declares and coordinates an emergency)
  - ontologies/business-support/domain-models/context-map.md (section 1, breach notification triggers; section 3, Security vendors & incident responders; section 4, Product Teams "incident handling" and Management Team emergency referrals)
  - ontologies/product-team/domain-models/context-map.md (SRE, incident handling)
  - ontologies/business-support/domain-models/journey-map.md (Advising a team when a vendor fails to deliver, stage 2; Responding to a security incident)
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/emergency-access-not-held-in-identity-access-management
  - bss:catalog/policy/procurement-advice-is-advisory
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (A5 / pt3-047)
---

# Security incident response

Coordinates containment, investigation and recovery of a security incident with the affected team and outside responders (graph description, candidate).

This entry is written for one journey: *Advising a team when a vendor fails to deliver* (`bss:journey/vendor-failure-advice`, stage 2, "Escalation of a security or data incident at the vendor"). The stage applies "only if the failure is a security or data incident" (journey gap). What the capability does in the other journeys that use it, above all *Responding to a security incident* (`bss:journey/security-incident-response`), is covered only as far as the graph's description reaches.

## Where it sits

Security operations & incident response subdomain, Data Management & Security domain, Business Support Team: "Monitoring products, corporate systems and AI agent activity, and handling security incidents ... Incidents below a declared emergency are coordinated here" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

It sits below the level of a declared emergency: Business Support "keeps coordinating security incidents below that level"; an emergency that crosses teams or cannot wait for consensus is declared and coordinated in the Management Team's Enterprise risk ([policy](../policies/security-incidents-coordinated-below-declared-emergency.md)). The referral sits in Security incident escalation (`bss:capability/security-incident-escalation`, same subdomain).

The graph relates the capability to the Product Team's SRE, "joint handling of product incidents" (context-map rows "incident handling", two-way, in both teams' maps), and to Privacy & data protection, "destination of breach notification triggers" (context-map row inside the domain).

## Roles

- Accountable: Security incident responder (`bss:role/security-incident-responder`), "coordinating the handling of security incidents with the Product Team that runs the affected product".
- Contributing: Privacy officer (`bss:role/privacy-officer`), "Breach-notification assessment during the incident"; Access administrator (`bss:role/access-administrator`), "Emergency revocation of compromised access".
- On the Product Team's side: the Site reliability engineer (`pt:role/site-reliability-engineer`), whose responsibility includes "its incident handling with Business Support's security operations".
- In this journey: the Team purchasing coordinator (`pt:role/team-purchasing-coordinator`) reports the vendor failure at stage 1.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-assisted. Provider: in-house. Reason: "Containment and recovery decisions under uncertainty need an accountable person coordinating teams and responders; AI helps investigate and document."

## Starts when

- In general: "A security alert is raised by monitoring, or a person, team, customer or vendor reports a suspected security incident" (trigger of `bss:journey/security-incident-response`, candidate). Decided 7 December 2026 (Data Management & Security 5): any alert, customer report or vulnerability found exploited starts **triage** in Security operations & incident response; incident response itself starts only once triage confirms an incident. A customer report comes through the team's SRE in working hours, and straight to Out-of-hours security response otherwise.
- In this journey: a team has reported that its vendor has failed (stage 1), and the failure is, or may be, a security or data incident at the vendor that affects the product (journey trigger: "suffered an incident affecting the product"; stage 2 gap).

## Ends when

- In general: "The incident is contained and recovered, notification duties are handed on, and the lessons are fed back" (outcome of `bss:journey/security-incident-response`, candidate). Lessons are fed back in Post-incident review, not here.
- In this journey: the incident at the vendor is contained and recovered as far as it affects Durion, with the affected team, and the breach notification triggers have been handed to Privacy & data protection where personal data is or may be involved. The team's remedies against the vendor are then advised on at stages 3 to 5.

## Exceptions

Settled by a recorded source:

- **A declared emergency is not led here.** An incident that crosses teams or cannot wait for consensus is referred to the Management Team, which declares and coordinates it and makes the binding decisions ([policy](../policies/security-incidents-coordinated-below-declared-emergency.md)).
- **Product incidents are handled jointly with the Product Team's SRE** (graph; context-map rows "incident handling", two-way). The Product Team keeps its product.
- **Notification duties are not decided here.** The facts and scope that may trigger them are handed to Privacy & data protection, where Breach notification sits (context-map row "breach notification triggers"; domain map, Privacy & data protection).
- **Compromised access is revoked in Identity & access management** under the access policy ([policy](../policies/access-follows-access-policy.md); graph contribution of the Access administrator). Emergency (break-glass) access is not held there ([policy](../policies/emergency-access-not-held-in-identity-access-management.md)).
- **The team's course with its vendor stays the team's.** The team manages its own vendors ([policy](../policies/procurement-advice-is-advisory.md)); contract advice, remedies and any claim are stages 3 to 6 of the journey, not this capability.
- **The containment and recovery decisions are a person's**: the Security incident responder's, with AI helping to investigate and document (graph mode reason, candidate).
- **Triage comes first** (Data Management & Security 5): an alert, a customer report or an exploited vulnerability is triaged; a suspected incident is not handled as an incident until triage confirms it.
- **An AI agent in an incident** (Data Management & Security 3): the owning team's halt control stops the agent first; once triage confirms an incident involving it, Identity & access management suspends its identity; the owning team restores the agent once the Security incident responder agrees. Corporate agents are treated the same.
- **SRE hands over a confirmed report** (Product Team steward survey, Product Development 2): Incident response in SRE carries a confirmed report into triage and triggers this capability; while the incident is open, Security operations confirms to Product engineering that a hardening closes the cause before it is released.
- **Vendor failure advice gets a summary only** (Business Support steward survey, Procurement Advisory 10): a summary of the incident's outcome passes to stages 3 to 6 of vendor failure advice, without the incident record itself. The context-map rows that carry it are drawn (open register pt-082).
- **A team may contain a suspected incident at once** (Product Team steward survey, A5 / pt3-047, R3-2, option (a)): the team's Incident coordinator may contain it straight away, including taking the product offline, to stop harm that is happening now, and tells Security operations in the same step; the evidence is kept and no log is wiped. Once Security operations takes part, containment and recovery decisions, including bringing the product back online, are the Security incident responder's and are carried out jointly with the team in its product. A team that disagrees uses Security incident escalation, and the decision stands in the meantime.

Not settled; each is an open question:

- How an event is classified as a security incident and rated for severity.
- How the vendor's account of its incident reaches Security operations & incident response.
- How outside incident responders are engaged.
- How evidence preservation links to a legal hold (that the evidence is kept is settled by A5).

## Rules it depends on

- [Security incidents are coordinated in Business Support below the level of a declared emergency](../policies/security-incidents-coordinated-below-declared-emergency.md) (Business Support Team, draft; written in this run from the two domain maps' decisions).
- [Access follows access policy](../policies/access-follows-access-policy.md) (Business Support Team, draft).
- [Emergency access is not held in Identity & access management](../policies/emergency-access-not-held-in-identity-access-management.md) (Business Support Team, draft).
- [Procurement advice is advisory: the team buys](../policies/procurement-advice-is-advisory.md) (Business Support Team, draft).
- Security policies set in Security policy & risk: "Operations enforce the policies" (context-map row; [Security policies are published once, for every team](../policies/security-policies-published-once-for-every-team.md)).

## Used by

- `bss:journey/vendor-failure-advice`, stage 2, "Escalation of a security or data incident at the vendor", beside Breach notification (`bss:capability/breach-notification`).
- Also, per the graphs and not covered by this entry: `bss:journey/security-incident-response` (2, 3, 5, 6), `bss:journey/non-breach-customer-data-loss` (2), `bss:journey/vulnerability-remediation` (5), `mgmt:journey/workplace-support-request` (3), `mgmt:journey/lost-or-stolen-device` (3), `mgmt:journey/emergency-communications` (1), `pt:journey/security-incident-product-side` (2), `pt:journey/customer-data-loss` (2), `tech:journey/generator-fault-correction` (2), `tech:journey/agent-tooling-fault-correction` (2), `tech:journey/component-fault-advisory` (6), `tech:journey/incident-practice-learning` (2).

## Specification

[`../specifications/security-incident-response.feature`](../specifications/security-incident-response.feature)

## Contract

[`../contracts/security-incident-response.md`](../contracts/security-incident-response.md) (draft). Cross-domain contract for the row with the Product Team's SRE: [`../contracts/security-operations-incident-response-to-sre-incident-handling.md`](../contracts/security-operations-incident-response-to-sre-incident-handling.md) (draft, written in this run).

## Open questions

1. **How the report reaches Security operations & incident response in this journey.** Stage 1 takes the report through Service request intake (Service Management); no context-map row carries it from there to Security operations & incident response. The row with Product Teams ("incident handling", two-way) names the SRE subdomain, not the Team purchasing coordinator's Purchasing & outside services.
2. **How the vendor's account of its incident arrives.** The failing vendor is the team's vendor; it is not the "Security vendors & incident responders" external party, and no row links it to this subdomain. As far as the sources show, its account comes through the team.
3. **How an event is classified as a security incident and rated** (gap in `bss:journey/security-incident-response`, stage 2). That triage confirms an incident before response starts is decided (Data Management & Security 5); the criteria triage applies are not. Until they are, whether a vendor's failure is a security incident cannot be decided by a rule.
4. **The escalation criteria** for an incident that crosses teams or cannot wait for consensus are not set (same journey, stage 4).
5. **Outside incident responders**: an external-party row exists ("Security vendors & incident responders", "monitoring, incident response", two-way), but "no engagement route exists" (same journey, stage 6 gap), nor a buying route within Business Support's limits.
6. **Evidence preservation** and its link to a legal hold are not described (same journey, stage 6 gap).
7. **Corporate systems.** Where the vendor serves the corporation rather than a Product Team, the counterpart is Workplace technology & support (same journey, stage 3 gap); no context-map row carries an incident hand-over between it and this subdomain (also raised in `mgmt:catalog/capability/workplace-user-support`, open question 4).
8. **What the incident record holds**, who may read it and how long it is kept; whether it names people (for example the people whose accounts were compromised).
9. **What the law requires** of Durion after a security incident at a vendor, in the US (federal and the states involved) or in Canada: no source in the RAG. Notification duties are Breach notification's; other duties are not recorded.

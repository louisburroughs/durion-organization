---
id: pt:catalog/capability/incident-intake-and-reporting
status: accepted
steward: pt:role/support-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/incident-intake-and-reporting]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer support; SRE; Decisions from review, "What is reserved to the Management Team in an emergency?", "Who owns customer data that is lost or corrupted inside a product without a security breach?")
  - ontologies/product-team/domain-models/context-map.md (section 1, "Customer support | SRE | reported incidents"; section 3, Customers, "support requests"; section 4, Management Team, Customer support row on approved outside messages)
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md (Responding to a security incident)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - mgmt:catalog/contract/brand-corporate-communications-to-customer-support-emergency-messages
  - bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling
  - pt:catalog/contract/support-request-handling
  - pt:catalog/contract/reliability-monitoring
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-24, C-30)
---

# Incident intake and reporting

Recognizing when customer reports point to a product incident, passing it to SRE and keeping affected customers informed, including when their data is lost or corrupted without a security breach and, in a declared emergency, by delivering the Management-approved messages to the team's own customers. (Graph description; candidate capability, `props.basis: map`.)

## Where it sits

Customer support subdomain, Customer Experience domain, Product Team ("Answering customers and guiding resolution", domain map). (A subdomain says where the responsibility lives; it does not act.) The incident itself is classified and handled in SRE (Product Development), which the graph names as the "destination of reported incidents and their handling"; the hand-over is the context-map row "Customer support | SRE | reported incidents" ("Support is often first to hear of a problem"). Where security is involved the incident is handled in SRE together with Business Support's Security operations & incident response (domain map, SRE row; [incident handling contract](../../../business-support/knowledge-catalog/contracts/security-operations-incident-response-to-sre-incident-handling.md)). In a declared emergency the outside message is approved in Brand & corporate communications (Management Team) and delivered by the team (graph edge; [outside communications rule](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md), points 3 and 4).

## Roles

- Accountable: Support specialist (`pt:role/support-specialist`).
- Contributing: Incident coordinator (`pt:role/incident-coordinator`): "Status updates to support during a live incident"; Customer success partner (`pt:role/customer-success-partner`): "Direct contact with affected accounts during and after an incident".
- In the journeys, the Site reliability engineer (`pt:role/site-reliability-engineer`) and the Team governance liaison (`pt:role/team-governance-liaison`) act in the capabilities this one hands to or works beside.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: AI can spot incident patterns and draft customer notices, but a person should confirm the incident and approve what affected customers are told.

## Starts when

Customer reports point to a possible product incident (`pt:journey/product-incident`, stage 1; `pt:journey/support-request-resolution`, stage 3), or SRE declares an incident that affects customers (`pt:journey/incident-customer-communication`, trigger). In *Responding to a security incident* (`bss:journey/security-incident-response`) it is used at stage 1, "Detection or report of a security event": a customer's report through a support channel is one of the ways a suspected security incident first reaches Durion (journey trigger: "a person, team, customer or vendor reports a suspected security incident").

## Ends when

The reported incident has been passed to SRE (stage 1 of the security incident journey; `pt:journey/incident-customer-communication`, stage 1), and, where the capability keeps customers informed, affected customers have been told what happened, what was done and what it means for them, and the incident is closed on the customer side (`pt:journey/incident-customer-communication`, outcome).

## Exceptions

Settled by a recorded rule or decision:

- Whether a reported incident is a security incident is not decided here. Security incidents are coordinated in Security operations & incident response with the team's SRE, below the level of a declared emergency ([security incident rule](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md), point 1; domain map, SRE row).
- Whether Durion notifies anyone of a breach is not decided in Customer support; that decision is the Privacy officer's in Breach notification ([Support request handling contract](../contracts/support-request-handling.md), guarantee 4, which rests on `bss:catalog/contract/breach-notification`, guarantee 2).
- In a declared emergency, the message delivered to the team's customers as the emergency message is the one Brand & corporate communications approved; delivery stays the team's and is held in this capability alone, not in Support request handling (The Board's answer C-24, 10 December 2026) ([outside communications rule](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md), points 3 and 4; [emergency messages contract](../../../management/knowledge-catalog/contracts/brand-corporate-communications-to-customer-support-emergency-messages.md)). Outside a declared emergency the team's messages to its own customers are its own.
- Customer data lost or corrupted without a security breach is the Product Team's, with Business Support; affected customers are kept informed here (domain map, Decisions from review; graph description; `pt:journey/customer-data-loss`, stage 5).
- Declaring and coordinating an emergency is reserved to the Management Team; the team keeps handling its own product incidents below that level (domain map, Decisions from review, "What is reserved to the Management Team in an emergency?"). The referral sits in Emergency referral and response, not here.

Not settled; each is an open question:

- What makes customer reports "point to" a product incident (no criteria recorded).
- Whether a report that suggests a security cause goes to SRE first or straight to Security operations & incident response.
- How status updates and the list of affected customers reach Customer support from SRE.
- (Settled, open register pt-056, carried through by open register 2, confirmation 16: a breach notice reaches customers through Customer breach notice delivery in Customer success & accounts, not through this capability.)

## Rules it depends on

- [Communications in the corporation's name sit in Brand & corporate communications](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md) (Management Team, draft), points 3 and 4.
- [Emergencies that cross teams are declared and coordinated in Enterprise risk](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md) (Management Team, draft), points 3 and 4.
- [Security incidents are coordinated in Business Support below the level of a declared emergency](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md) (Business Support Team, draft), point 1.
- That a person confirms an incident before it is passed on, and approves each notice before customers receive it, rests on the graph's candidate mode and its reason only; no rule in a catalog states it.

## Used by

- `bss:journey/security-incident-response` (*Responding to a security incident*), stage 1, "Detection or report of a security event".
- `pt:journey/incident-customer-communication` (*Keeping customers informed during a product incident*), stages 1 to 5.
- `pt:journey/product-incident` (*Handling a product incident*), stages 1 and 5.
- `pt:journey/support-request-resolution`, stage 3; `pt:journey/defect-resolution`, stage 1; `pt:journey/production-release`, stage 3; `pt:journey/customer-data-loss`, stage 5; `pt:journey/ai-agent-misbehaviour`, stage 3; `pt:journey/wrong-answer-correction`, stage 5; `pt:journey/catalog-error-correction`, stage 1.
- `pt:journey/emergency-referral`, stage 4 (The Board, D-01, 10 December 2026).
- `mgmt:journey/emergency-communications`, stage 5, "Delivery to customers and other audiences".
- `tech:journey/adopter-fault-notification`, stage 1, "Report of the fault".

## Specification

[`../specifications/incident-intake-and-reporting.feature`](../specifications/incident-intake-and-reporting.feature)

## Contract

[`../contracts/incident-intake-and-reporting.md`](../contracts/incident-intake-and-reporting.md) (draft). The hand-over to SRE has its own cross-domain contract: [`../contracts/customer-support-to-sre-reported-incidents.md`](../contracts/customer-support-to-sre-reported-incidents.md) (draft).

## Open questions

1. **Route of a suspected security incident reported by a customer.** No context-map row links Customer support with Security operations & incident response. Read from the maps, the report goes to SRE ("reported incidents") and SRE engages Security operations ("incident handling"); the security incident journey names the Support specialist at stage 1 beside the Security incident responder but shows no route.
2. **Recognition criteria.** What makes customer reports point to a product incident, and how they are told apart from ordinary support requests (*Proposed:* they stay ordinary requests in Support request handling until a person confirms). Classification of the incident is SRE's (`pt:journey/product-incident`, stage 3, with its own gap).
3. **Status updates and affected customers.** The graph gives the Incident coordinator "status updates to support during a live incident", and `pt:journey/incident-customer-communication` stage 2 identifies affected customers with Customer data loss handling (SRE), but no context-map row carries anything from SRE to Customer support.
4. **Who delivers the emergency message.** Settled (The Board's answer C-24, second confirmation cycle, 10 December 2026; open register 2, Q-141): this capability alone delivers the Management-approved message in a declared emergency, from Emergency communications coordination (`mgmt:event/emergency-communications-coordination/emergency-message-approved`); Support request handling no longer delivers it.
5. **Breach notices to customers.** Settled (open register pt-056; steward survey, Data Management & Security 7): customers are told of a breach by Customer breach notice delivery in Customer success & accounts, on a row from Privacy & data protection. Stage 6 of `pt:journey/security-incident-product-side` no longer uses this capability: it uses Breach notification and Customer breach notice delivery (The Board's answer C-30, item 1, 10 December 2026; open register 2, Q-137), applied in the graph by the Product Team steward.
6. **What the Customer success partner does directly** with affected accounts, and whether that is part of this capability or of Customer success & accounts.
7. **Out of hours.** How a customer's report reaches SRE when nobody is on duty in Customer support; on-call sits in SRE.
8. **What is kept** about a reported incident and customer notices, who may read it and for how long (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything` names no period).
9. **Whether any law requires notice to customers** of a product incident or a non-breach data loss (US federal and the customers' states, which are not listed; then Canada, federal and provincial). Nothing in the RAG; no legal point is stated here.
10. **Faults in Technical Team assets** (`tech:journey/adopter-fault-notification`, stage 1): whether a Product Team's report of a fault in a Technical Team asset is carried by this capability, whose description covers customer reports only.

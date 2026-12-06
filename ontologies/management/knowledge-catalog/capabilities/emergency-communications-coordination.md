---
id: mgmt:catalog/capability/emergency-communications-coordination
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/emergency-communications-coordination]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Brand & corporate communications; Decisions from review, "Who coordinates and approves what Durion says outside during a declared emergency?", "Which Management subdomain declares and coordinates an emergency?")
  - ontologies/product-team/domain-models/domain-map.md (Decisions from review, "What is reserved to the Management Team in an emergency?")
  - ontologies/business-support/domain-models/domain-map.md (Decisions from review, "Does Business Support lead emergencies that cross teams?")
  - ontologies/management/domain-models/context-map.md (section 1, Enterprise risk to Brand & corporate communications; section 3, External parties and Other Durion teams)
  - ontologies/business-support/domain-models/journey-map.md (Notifying a personal data breach)
  - ontologies/management/domain-models/journey-map.md (Communicating during a declared emergency; Declaring and coordinating an emergency)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - bss:catalog/capability/breach-notification
---

# Emergency communications coordination

Coordinates and approves what Durion says to every outside audience during a declared emergency, leaving Product Teams to deliver messages to their own customers.

It coordinates and approves messages. It does not declare the emergency, decide whether a breach must be notified, deal with regulators, or deliver to a Product Team's customers in the team's place.

**Scope of this draft.** Written for the journey *Notifying a personal data breach* (`bss:journey/personal-data-breach-notification`, stage 4, "Preparation and approval of notices to authorities and individuals"). There it applies only when the breach is part of a declared emergency: who approves an outside notice outside a declared emergency is not decided (gap at that stage). The other journeys that use it are listed under Used by and are not described further.

## Where it sits

Brand & corporate communications subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Decided: "Who coordinates and approves what Durion says outside during a declared emergency? Brand & corporate communications, for every outside audience. Product Teams still deliver messages to their own customers." (Management domain map, Decisions from review). The emergency itself is declared and coordinated in Enterprise risk (same table, "Which Management subdomain declares and coordinates an emergency?"), and the context map carries "Declared emergencies" from Enterprise risk to Brand & corporate communications.

Graph relations (candidates): Governance ("the disclosure policy messages must pass"); Compliance ("dealings with regulators; check of messages against obligations"); Business Support's Privacy & data protection ("preparation of breach notices"); Business Support's Security operations & incident response ("source of the facts of a security incident"); the Product Team's Customer Experience domain ("delivery of approved messages to the product's own customers"); Enterprise risk ("declaration and coordination of the emergency in which the messages are approved").

The candidate capability [Corporate communications](corporate-communications.md), in the same subdomain, also states the approval of the outside message in a declared emergency (its guarantee 5). Which of the two carries it is not recorded (open question 6).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Brand and communications steward (`mgmt:role/brand-communications-steward`).
- Contributing: Chief executive officer (`mgmt:role/chief-executive-officer`; "Approval of emergency messages and spokesperson duty"); Governance rules steward (`mgmt:role/governance-rules-steward`; "Check of messages against the disclosure policy").
- In this journey's stage 4, from other teams and domains: the Privacy officer (`bss:role/privacy-officer`) and the Compliance officer (`mgmt:role/compliance-officer`).

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "In an emergency, facts are uncertain and stakes high, so a person coordinates and approves; AI drafts and tracks messages."

## Starts when

Enterprise risk has declared an emergency (trigger of `mgmt:journey/emergency-communications`; context-map row "Declared emergencies"). In this journey: the breach is part of a declared emergency and notices to authorities and individuals are being prepared (stage 4).

## Ends when

Approved messages have reached every outside audience that needed them, and the record of what was said is kept for the review (outcome of `mgmt:journey/emergency-communications`, candidate). In this journey, the notices approved here go on to delivery (stage 5); who delivers a notice to an authority is open (open question 2).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **No declared emergency.** Nothing is coordinated or approved here; a Product Team's own customer messages stay the team's ([policy](../policies/outside-communications-in-the-corporations-name.md), point 3; [cross-domain contract](../contracts/brand-corporate-communications-to-customer-support-emergency-messages.md)).
- **Not approved, or not through the disclosure gate.** A message does not leave the company ([disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md), point 2; policy point 5; graph mode reason for the approval).
- **The team still delivers.** A Product Team delivers the approved message to its own customers (policy, point 4).
- **The duty to notify is not decided here.** Whether a breach triggers notification is the Privacy officer's decision in Business Support's Breach notification ([entry](../../../business-support/knowledge-catalog/capabilities/breach-notification.md), Exceptions).

Not settled; each is an open question:

- The breach is not part of a declared emergency: who approves the notice is not decided (gap at stage 4 of this journey).
- A notice to an authority: whether it is an outside message approved here, or a dealing with regulators that sits in Compliance.
- The approver withholds a message, or a message released turns out to be wrong.
- A Product Team needs to adapt the approved message for its customers.

## Rules it depends on

- [Communications in the corporation's name sit in Brand & corporate communications](../policies/outside-communications-in-the-corporations-name.md) (Management Team, draft), points 3 to 5.
- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft).
- [Security incidents are coordinated in Business Support below the level of a declared emergency](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md) (Business Support Team, draft): when an incident becomes a declared emergency.
- [Compliance leads every government inquiry or audit](../policies/compliance-leads-every-government-inquiry.md) (Management Team, draft): the follow-up of authority questions (stage 6).
- No external constraint is linked. The RAG holds no source on breach notification duties in any jurisdiction (US federal or state, Canadian federal or provincial), so nothing here states what a notice must say, to whom, or by when.

## Used by

- `bss:journey/personal-data-breach-notification`, stage 4, "Preparation and approval of notices to authorities and individuals".
- Also, in the graphs, not taken through phase 5: `mgmt:journey/emergency-communications` (stages 2 and 4), `mgmt:journey/cross-team-emergency` (4), `bss:journey/security-incident-response` (4), `pt:journey/incident-customer-communication` (4), `pt:journey/emergency-referral` (4), `tech:journey/emergency-referral-and-response` (2).

## Specification

[`../specifications/emergency-communications-coordination.feature`](../specifications/emergency-communications-coordination.feature)

## Contract

[`../contracts/emergency-communications-coordination.md`](../contracts/emergency-communications-coordination.md) (draft)

## Personal data

The messages approved here are wording for an audience. A notice to affected individuals goes to named people, whose identities and contact details are held in Business Support's Privacy & data protection; they are not needed to approve the wording. Whether an emergency message may name a person is not recorded (as [Corporate communications](corporate-communications.md), open question 6). Nothing personal is stored in this repository.

## Open questions

1. **Outside a declared emergency.** Who approves a breach notice when the breach is not part of a declared emergency (gap at stage 4 of `bss:journey/personal-data-breach-notification`; `bss.undecided.breach-notice-approval-and-delivery`). For the steward: it decides whether this capability is used at stage 4 of the journey in that case.
2. **Notices to authorities.** Whether a breach notice to an authority, in a declared emergency, is an outside message approved here; or a dealing with regulators, which the graph relates to Compliance; or a notification from Privacy & data protection on the Business Support context map's "Data protection authorities" row. For the steward: it changes the specification's outcome.
3. Who approves: the Brand and communications steward or the Chief executive officer (both named at stage 4 of `mgmt:journey/emergency-communications`; graph). A role question; none is agreed.
4. **No row brings the inputs.** The facts of a security incident and the prepared breach notices reach Brand & corporate communications on no context-map row (the only row in is "Declared emergencies" from Enterprise risk); the messages go to Compliance's check and come back on no row; and no external-party row names the public, the press or authorities for Brand & corporate communications.
5. How the two halves of the disclosure gate combine, and in which order with the approval (the emergency journey puts the check, stage 3, before the approval, stage 4).
6. **Overlap with Corporate communications.** That capability's contract also guarantees the approved outside message in a declared emergency and emits it to Customer support. Whether emergency messages move here, or both stand, is not recorded.
7. Whether a Product Team may adapt the approved message for its own customers (`mgmt.undecided.emergency-message-adaptation`).
8. How a released emergency message is corrected or withdrawn as facts change; what the record kept for the review holds, who reads it and how long it is kept; no capability names the post-emergency review on the Management side (gap at stage 6 of `mgmt:journey/emergency-communications`).
9. Outside evidence: no source in the RAG covers breach notice content, timing or recipients in any jurisdiction. Business Support's Breach notification lists the same need.

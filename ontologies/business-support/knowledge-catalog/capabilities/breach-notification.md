---
id: bss:catalog/capability/breach-notification
status: accepted
steward: bss:role/privacy-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/breach-notification]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Privacy & data protection)
  - ontologies/business-support/domain-models/context-map.md (section 1, breach notification triggers and legal requirements; section 3, Data protection authorities; section 4, Management Team, privacy obligations)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, outside communications during a declared emergency; who leads a government inquiry)
  - ontologies/business-support/domain-models/journey-map.md (Advising a team when a vendor fails to deliver, stage 2; Notifying a personal data breach)
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/policy/compliance-leads-every-government-inquiry
  - bss:catalog/capability/security-incident-response
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-056)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-082)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-001)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-019)
---

# Breach notification

Decides whether a security incident triggers notification duties and prepares the notices to authorities and affected people (graph description, candidate).

This entry is written for one journey: *Advising a team when a vendor fails to deliver* (`bss:journey/vendor-failure-advice`, stage 2, "Escalation of a security or data incident at the vendor"). There a security or data incident at a team's vendor is assessed for notification duties once Security incident response has handed on its facts and scope. The delivery of notices, and the full path in *Notifying a personal data breach* (`bss:journey/personal-data-breach-notification`), are covered only as far as the sources reach; most of that path is open.

This entry states no law. No source in the RAG covers breach notification duties in any jurisdiction (see Evidence).

## Where it sits

Privacy & data protection subdomain, Data Management & Security domain, Business Support Team: "Privacy requirements, data protection impact checks and breach notification" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to Security operations & incident response, "source of breach notification triggers"; to Regulatory & compliance advisory, "advice on legal duties"; to the Management Team's Compliance, "destination of privacy obligations"; and to the Management Team's Brand & corporate communications, "coordination and approval of outside messages when the breach is part of a declared emergency".

## Roles

- Accountable: Privacy officer (`bss:role/privacy-officer`).
- Contributing: Security incident responder (`bss:role/security-incident-responder`), "Incident facts and scope that trigger the notification assessment".
- Regulatory advisor (`bss:role/regulatory-advisor`): named with Breach notification at stage 2 of `bss:journey/personal-data-breach-notification`, through Legal constraint explanation.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-assisted. Provider: **third-party**. Reason: "Whether notice duties apply across jurisdictions needs outside legal expertise; a Durion role works closely with it and carries the decision." So the outside expertise assesses, and the Privacy officer decides.

Which outside service this is, and how it is engaged, is not recorded: the context map links External law firms to the Legal domain's subdomains only, not to Privacy & data protection (open question 2).

## Starts when

- In general: "A security incident is found to involve, or possibly involve, personal data" (trigger of `bss:journey/personal-data-breach-notification`, candidate), carried by the context-map row "Security operations & incident response | Privacy & data protection | breach notification triggers".
- In this journey: Security incident response has handed on the facts and scope of a security or data incident at a team's vendor that involves, or may involve, personal data (stage 2).

## Ends when

- "Every notification duty is assessed and met, or the decision not to notify is recorded with its reasons" (outcome of `bss:journey/personal-data-breach-notification`, candidate).
- In this journey: the Privacy officer's decision, with its reasons, is recorded; where notices are needed they are approved in Privacy & data protection and delivered, to authorities on the Data protection authorities row; and the decision has reached the affected team's Customer success & accounts, which tells its customers (Data Management & Security 7).

## Exceptions

Settled by a recorded source:

- **The decision is the Privacy officer's.** The outside expertise assesses whether notice duties apply; a Durion role "carries the decision" (graph mode reason, candidate).
- **It starts from the incident's facts.** It does not investigate or contain the incident; Security incident response hands on the triggers (context-map row; graph).
- **A decision not to notify is recorded with its reasons** (journey outcome, candidate).
- **Decisions and notices sit in Privacy & data protection** (decided 7 December 2026, Business Support decisions from the steward survey, Data Management & Security 7). The decision is taken on the scope known at the time and revisited as the scope fills; it does not wait for a complete inventory.
- **Notices to authorities go on the Data protection authorities row** (context-map external-party row "Data protection authorities | Privacy & data protection | notifications, inquiries"), from Privacy & data protection (Data Management & Security 7).
- **Later inquiries from an authority are led from Compliance** (Management Team), with Privacy & data protection supplying the facts (Data Management & Security 7; [Management policy](../../../management/knowledge-catalog/policies/compliance-leads-every-government-inquiry.md)).
- **In a declared emergency, Brand & corporate communications approves only public messages** (Data Management & Security 7). Notices to authorities and to affected people stay with Privacy & data protection. This narrows, for a breach, the reading of the [Management policy](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md), point 3, "every outside audience".
- **Customers are told by their team.** A new context-map row carries the decision to the affected Product Team's Customer success & accounts, which tells its customers (Data Management & Security 7). **Decided 9 December 2026 (open register pt-056):** the receiving Product Team capability is the new candidate `pt:capability/customer-breach-notice-delivery` in Customer success & accounts (AI-led and human-approved), which delivers the approved notice only through the Customer success partner and Customer support, adds no wording of its own and `requires` the new row from Privacy & data protection; service credits after a breach are decided in `pt:capability/service-credit-and-refund-decisions` within the team pricing limit.
- **The delivery capability requires this one** (decided 10 December 2026, open register-2 pt2-001): `pt:capability/customer-breach-notice-delivery` `requires` `bss:capability/breach-notification` (Product Team graph); the older Business Support edge Breach notification `precedes` `pt:capability/support-request-handling` is retired.
- **The breach record shows that customers were told** (decided 10 December 2026, open register-2 pt2-019): Customer success & accounts delivers the approved notice in writing to each affected customer's notice contact, keeps the record of delivery, retries a failed delivery on the account's other recorded contact and reports a failure to Privacy & data protection, and returns "notice delivered" for each customer to Privacy & data protection for the breach record. The record of delivery falls under the retention schedule and legal holds by the existing policy. Who tells individuals under a business customer's contract is not answered (it waits on the law; open question 3).
- **For a breach at a team's vendor**, the team that holds the vendor contract supplies the facts (Procurement Advisory 9, answered with Data Management & Security 7).
- **Vendor failure advice gets a summary only** (Procurement Advisory 10): a summary of the notification decision passes to stages 3 to 6 of vendor failure advice, without the incident record. **Decided 9 December 2026 (open register pt-082):** the summary of an incident's outcome and the notification decision, without the incident record, is a conditional input to `pt:capability/team-vendor-management`, never a precondition; a context-map row runs from Security operations & incident response and Privacy & data protection to Purchasing & outside services (the Product Team), drawn by the cartographer.

Not settled; each is an open question:

- Which jurisdictions' duties apply: the US states (and possibly Canadian provinces) whose residents' data Durion holds are not recorded (gap in `bss:journey/personal-data-breach-notification`, stage 2).
- Who notifies when Durion holds data for a business customer, or when the breach is at Durion's vendor: the contracts decide, and no standard term is recorded (same journey, stage 3 gap).
- Whether a breach notice passes the Management Team's disclosure gate.

## Rules it depends on

- [Privacy requirements are published once, for every team](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft). No requirement on breaches is written.
- [Security incidents are coordinated in Business Support below the level of a declared emergency](../policies/security-incidents-coordinated-below-declared-emergency.md) (Business Support Team, draft; written in this run).
- [Communications in the corporation's name sit in Brand & corporate communications](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md) (Management Team, draft), point 3.
- [What leaves the company passes the disclosure gate](../../../management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft): whether a breach notice is "anything leaving the company" in its sense is not recorded (that policy's own open question).
- [Compliance leads every government inquiry or audit](../../../management/knowledge-catalog/policies/compliance-leads-every-government-inquiry.md) (Management Team, draft): its open question asks how it fits a privacy inquiry and the Data protection authorities row.

## Used by

- `bss:journey/vendor-failure-advice`, stage 2, "Escalation of a security or data incident at the vendor", beside Security incident response (`bss:capability/security-incident-response`).
- Also, per the graphs and not covered by this entry: `bss:journey/personal-data-breach-notification` (2 to 5), `bss:journey/security-incident-response` (5), `bss:journey/non-breach-customer-data-loss` (4), `mgmt:journey/cross-team-emergency` (4), `mgmt:journey/lost-or-stolen-device` (3), `mgmt:journey/emergency-communications` (2), `pt:journey/security-incident-product-side` (6).

## Specification

[`../specifications/breach-notification.feature`](../specifications/breach-notification.feature)

## Contract

[`../contracts/breach-notification.md`](../contracts/breach-notification.md) (draft)

## Evidence

Nothing in the Business Support or Management RAG covers breach notification duties. This entry states no law. Needed, as evidence and not stated here: the US federal and state rules on notifying authorities and affected people after a breach of personal data (which depend on the states where the affected people live, not recorded), and in Canada the federal rules for reporting a breach of security safeguards and any provincial rules; and, for a breach at a vendor, what law and contract require of the vendor and of Durion. The RAG holds one Office of the Privacy Commissioner of Canada page on retention and disposal (`ontologies/business-support/rag/manifest.yaml`), which does not cover breach reporting.

## Open questions

1. **Which jurisdictions apply.** The US states (and Canadian provinces) of the people whose data is involved are not recorded, so the duties that apply cannot be listed.
2. **The outside expertise.** The graph makes the capability third-party, but no context-map row links an outside expert to Privacy & data protection. Whether it is the Legal domain's third-party expert service reached through Regulatory & compliance advisory (row "legal requirements"; graph "advice on legal duties"), or a separate engagement, is not recorded.
3. **Who notifies for a breach at a vendor.** The vendor, Durion, or Durion's business customer, depending on the contracts; no standard term is recorded. In this journey the team holds the vendor contract.
4. **Who delivers notices to authorities.** Decided (Data Management & Security 7): notices go from Privacy & data protection on the Data protection authorities row; later inquiries are led from Compliance with Privacy & data protection supplying facts. Still open: whether the Management Team's disclosure gate applies to a breach notice, and Regulator relationship management's part at the delivery stage of the breach journey (needs agreement from `mgmt-risk-compliance`).
5. **What reaches the outside expertise about people.** The assessment may need the kinds and numbers of people affected and where they live; whether any person's identity may go to the outside service is not decided (same point as `bss.undecided.personal-data-to-legal-expert-service`).
6. **What the record of the decision holds**, who may read it and how long it is kept.
7. **How privacy obligations pass to Compliance** (context-map row "privacy obligations", two-way; graph "destination of privacy obligations"): later inquiries are led from Compliance (Data Management & Security 7), but whether every breach decision is reported to Compliance when made is not recorded.
8. **The row to the Product Team's Customer success & accounts** is drawn (Business Support context map, Product Teams, Privacy & data protection row; open register 2, pt2-019); how the team tells its customers is the team's.

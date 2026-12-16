---
id: bss:catalog/contract/breach-notification
status: accepted
steward: bss:role/privacy-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/breach-notification
graph_nodes: [bss:capability/breach-notification]
sources:
  - bss:catalog/capability/breach-notification
  - bss:catalog/specification/breach-notification
  - bss:catalog/capability/security-incident-response
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/policy/compliance-leads-every-government-inquiry
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 10)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-001)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-019)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-056)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-082)
---

# Breach notification: capability contract

Promises Security operations & incident response, and through it the affected team, that the facts of a security incident involving personal data are assessed for notification duties with outside legal expertise; that the Privacy officer decides on the scope known and revisits the decision as the scope fills, and records it with its reasons; that notices are approved in Privacy & data protection and go to authorities on the Data protection authorities row; that the affected team's Customer success & accounts receives the decision and tells its customers; and that in a declared emergency no public message leaves without Brand & corporate communications' approval. Written for one journey: *Advising a team when a vendor fails to deliver* (`bss:journey/vendor-failure-advice`, stage 2), with the decision of 7 December 2026 (Data Management & Security 7). It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Breach notification triggers | The incident's facts and scope where personal data is, or may be, involved | Security operations & incident response, Security incident responder (context-map row, same domain) | yes where the scope names the kinds of personal data and the people affected; held in Privacy & data protection once received | always |
| *Proposed.* The personal data involved | Which kinds of personal data, whose, and under which jurisdictions | Privacy & data protection (Personal data inventory, same subdomain). Open: the US states and Canadian provinces are not recorded (open question 1) | no (kinds and jurisdictions, not values) | always |
| *Proposed.* The outside assessment | Whether notice duties apply, by jurisdiction, and to whom | Third-party outside legal expertise (graph provider). Open: which service, and by which route (open question 2) | Open (open question 6) | always |
| The Privacy officer's decision | Whether Durion notifies, and the reasons | Privacy officer | no | always |
| *Proposed.* The terms of the contracts involved | Who notifies under the vendor's contract and any customer contract | Open: the team holds its vendor contracts; Contract obligation advice (Legal) is used at stage 3 of the breach journey (open question 3) | no | when a vendor or a customer is involved |
| The facts of a breach at a team's vendor | What the vendor reported and what it touched | The team that holds the vendor contract (Procurement Advisory 9, answered with Data Management & Security 7) | Open | when the breach is at a team's vendor |
| The emergency status | That the Management Team has declared an emergency the breach is part of | Enterprise risk (Management Team), through Security incident escalation | no | when there is one |
| Notice delivered, per customer | For each customer told: "notice delivered", or a failed delivery after a retry on the account's other recorded contact | The affected Product Team's Customer success & accounts, `pt:capability/customer-breach-notice-delivery` (open register-2 pt2-019, decided 10 December 2026) | no (the customer, not an affected person; the record of delivery itself stays in Customer success & accounts) | when customers of a product were to be told |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The question put to the outside expertise | The incident's facts and scope as needed for the assessment | External party: third-party outside legal expertise. Open (open question 2) | Open (open question 6) |
| The recorded decision | Notify or not, with the reasons and the outside assessment it rests on | Held in Privacy & data protection; Security incident responder informed | no, unless the reasons name a person (open question 7) |
| The approved notices | Notices to authorities and to affected people, approved in Privacy & data protection | Privacy officer (Data Management & Security 7) | yes where a notice is addressed to an affected person |
| The notice to an authority | The approved notice | External party: Data protection authorities, on the row "Data protection authorities | Privacy & data protection | notifications, inquiries", through an anti-corruption layer (Data Management & Security 7) | Open: as the notice |
| The decision for the affected team | That customers of its product are to be told, and what of the breach they are told | The affected Product Team's Customer success & accounts (`pt:subdomain/customer-success-accounts`), on the row "Privacy & data protection | The breach decision for customers, to Customer success & accounts" in the Business Support context map (Data Management & Security 7; open register 2, pt2-019) | Open |
| A public message for approval | What Durion says in public about a breach that is part of a declared emergency | Brand & corporate communications (Management Team), for approval (Data Management & Security 7) | no |
| The facts for an authority's later inquiry | What Privacy & data protection knows of the breach and the notice | Compliance (Management Team), which leads the inquiry (Data Management & Security 7; `mgmt:catalog/policy/compliance-leads-every-government-inquiry`) | Open |
| Summary of the notification decision | The notification decision, without the incident record (Business Support steward survey, Procurement Advisory 10). The row to the team is drawn (open register pt-082); whether a row to Vendor management advice exists is open | Vendor management advice (Procurement Advisory), for stages 3 to 6 of `bss:journey/vendor-failure-advice`; and the team's Purchasing & outside services (`pt:capability/team-vendor-management`), as a conditional input, never a precondition (open register pt-082) | no |

## Preconditions

1. Breach notification triggers have been handed on by Security operations & incident response (scenario "The assessment starts from the triggers Security incident response hands on"; context-map row).
2. To decide: *Proposed:* the outside assessment has been received (scenario "Outside expertise assesses and the Privacy officer decides"). The decision is taken on the scope known at the time; a complete inventory is not a precondition (scenario "The decision is taken on the known scope and revisited as the scope fills").
3. To prepare notices: the Privacy officer has decided that Durion notifies (scenario "Notices are approved in Privacy & data protection and go to authorities on the Data protection authorities row", Given).
4. For a public message in a declared emergency: Brand & corporate communications approves it before it leaves (scenario "In a declared emergency only public messages are approved in Brand & corporate communications").
5. To deliver a notice to an authority or to affected people: it has been approved in Privacy & data protection (scenario "Notices are approved in Privacy & data protection and go to authorities on the Data protection authorities row").

## Guarantees

1. Whether the incident triggers notification duties is assessed from the facts Security incident response handed on; the incident is not investigated or contained here ("The assessment starts from the triggers Security incident response hands on").
2. *Proposed.* The Privacy officer decides; the outside assessment alone is never the decision ("Outside expertise assesses and the Privacy officer decides"; graph mode reason).
3. A decision not to notify is recorded with its reasons ("A decision not to notify is recorded with its reasons"; journey outcome).
4. In a declared emergency, public messages are coordinated and approved in Brand & corporate communications, and no public message leaves without that approval; notices to authorities and affected people stay with Privacy & data protection ("In a declared emergency only public messages are approved in Brand & corporate communications"; "In a declared emergency notices to authorities and affected people stay with Privacy & data protection"; Data Management & Security 7; `mgmt:catalog/policy/outside-communications-in-the-corporations-name`, point 3, read for a breach as the decision narrows it).
5. *Proposed.* No law is stated or applied by assumption: where the jurisdictions or the duty are not known, the question is raised rather than a duty assumed absent (entry, Evidence; *Proposed* shape).
6. Notices are approved in Privacy & data protection, and a notice to an authority goes from Privacy & data protection on the Data protection authorities row ("Notices are approved in Privacy & data protection and go to authorities on the Data protection authorities row"; Data Management & Security 7).
7. The decision is taken on the scope known and revisited, and recorded again, as the scope fills ("The decision is taken on the known scope and revisited as the scope fills").
8. A later inquiry from an authority is led from Compliance, and Privacy & data protection supplies the facts ("A later inquiry from an authority is led from Compliance"; `mgmt:catalog/policy/compliance-leads-every-government-inquiry`).
9. Where customers of a product are to be told, the decision reaches the Product Team's Customer success & accounts, which tells its customers; Privacy & data protection does not tell a team's customers itself ("The affected team tells its customers").
10. For a breach at a team's vendor, the facts come from the team that holds the vendor contract ("For a breach at a team's vendor, the team supplies the facts").
11. For a breach at a team's vendor, a summary of the notification decision passes to Vendor management advice for stages 3 to 6 of vendor failure advice; the incident record does not ("Vendor failure advice receives the notification decision in summary"; Business Support steward survey, Procurement Advisory 10).
12. Where customers of a product were told, the breach record shows, for each customer, "notice delivered" or a failed delivery, as returned by the team's Customer success & accounts; notification is recorded as completed only from those returns ("The breach record shows each customer's notice delivered or failed"; open register-2 pt2-019, decided 10 December 2026). Who tells individuals under a business customer's contract is not settled (open question 3).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An assessment is asked for and no triggers have been handed on | `bss.not-ready.breach-notification-triggers-not-received` | Nothing is assessed | Security incident response hands on the facts and scope |
| *Proposed.* The jurisdictions of the people affected are not recorded | `bss.undecided.breach-notification-jurisdictions` | No duty is assumed to apply or not to apply (guarantee 5) | Stops and raises the open question (open question 1) |
| *Proposed.* The outside expertise does not deliver its assessment | `bss.provider-unavailable.breach-expert-assessment-not-delivered` | No decision is recorded as resting on it | Open: no rule says what follows; raise it |
| *Proposed.* The outside expertise's route is not defined, or what may go to it about people is not decided | `bss.undecided.breach-expert-service-route` | Nothing about a person goes out by assumption | Stops and raises the open question (open questions 2 and 6) |
| Notices are to be prepared and no decision to notify is recorded | `bss.not-ready.notification-decision-not-recorded` | No notice is prepared | Waits for the Privacy officer's decision |
| *Proposed.* It is not decided who notifies under the vendor's or a customer's contract | `bss.undecided.notifying-party-under-contract` | No notice is prepared for a party that may not be Durion's to notify | Stops and raises the open question (open question 3) |
| A public message is to leave during a declared emergency without Brand & corporate communications' approval | `bss.not-permitted.outside-notice-in-declared-emergency-not-approved` | The public message does not leave (guarantee 4); notices to authorities and affected people are not held by this rule | Takes it to Brand & corporate communications |
| A notice is to be delivered and has not been approved in Privacy & data protection | `bss.not-ready.breach-notice-not-approved` (*new*) | Nothing is delivered (guarantee 6) | The Privacy officer approves it, then it is delivered |
| *Proposed.* A recorded decision asked for does not exist | `bss.not-found.no-notification-decision-recorded` | Nothing is changed | Checks which incident is meant |

## Rules enforced

- `mgmt:catalog/policy/outside-communications-in-the-corporations-name`, point 3: guarantee 4 and its error, for public messages only (Data Management & Security 7).
- `bss:catalog/policy/security-incidents-coordinated-below-declared-emergency`: whether an emergency is declared is the Management Team's, not this capability's (input "The emergency status").
- `mgmt:catalog/policy/compliance-leads-every-government-inquiry`: guarantee 8 (later inquiries).
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: not applied here; whether it governs a breach notice is open (open question 5).
- *Proposed.* The graph's mode and provider (AI-assisted, third-party, candidate): guarantee 2.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Security incident response (`bss:capability/security-incident-response`) | triggers | Breach notification | Precondition 1 holds only because Security incident response handed on the triggers (context-map row "breach notification triggers"). The graph carries this one edge, not a second `requires` the other way (contract-table review G1-005) |
| Breach notification | precedes | Contract obligation advice (`bss:capability/contract-obligation-advice`) | Stage 2 before stage 3. Mere order; who notifies under a contract (open question 3) is not shown to rest on that stage's advice in this journey |
| Customer breach notice delivery (`pt:capability/customer-breach-notice-delivery`, Product Team) | requires | Breach notification | Delivery rests on the notice approved in Privacy & data protection (precondition 5; open register-2 pt2-001, decided 10 December 2026, drawn in the Product Team graph). It replaces the older Business Support edge Breach notification `precedes` `pt:capability/support-request-handling`, which is retired |
| Breach notification | precedes | Renewal and exit advice (`bss:capability/renewal-and-exit-advice`) | Journey `bss:journey/vendor-failure-advice`, stage 2 before stage 4: a summary of the notification decision passes on, without the incident record (Procurement Advisory 10). A conditional input, not a precondition |
| Breach notification | precedes | Vendor dependency advice (`bss:capability/vendor-dependency-advice`) | As above (Procurement Advisory 10) |
| Breach notification | precedes | Sourcing options advice (`bss:capability/sourcing-options-advice`) | As above (Procurement Advisory 10) |
| Breach notification | precedes | Team vendor management (`pt:capability/team-vendor-management`) | Journey `bss:journey/vendor-failure-advice`, stage 2 before the team's decision at stage 6 (Procurement Advisory 10) |

## Links

- Capability entry: [`../capabilities/breach-notification.md`](../capabilities/breach-notification.md)
- Specification: [`../specifications/breach-notification.feature`](../specifications/breach-notification.feature)
- Rules: [`../policies/security-incidents-coordinated-below-declared-emergency.md`](../policies/security-incidents-coordinated-below-declared-emergency.md), [`../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md`](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md), [`../../../management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md`](../../../management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md), [`../../../management/knowledge-catalog/policies/compliance-leads-every-government-inquiry.md`](../../../management/knowledge-catalog/policies/compliance-leads-every-government-inquiry.md)
- Decisions: Management domain map, Decisions from review, "Who coordinates and approves what Durion says outside during a declared emergency?"; Business Support domain map, Decisions from review, "Does Business Support lead emergencies that cross teams?"; Business Support decisions from the steward survey, Data Management & Security 7 (7 December 2026)
- Cross-domain contracts it relies on: none written. The row "Regulatory & compliance advisory → Privacy & data protection, legal requirements" has a contract (`bss:catalog/contract/regulatory-compliance-advisory-to-privacy-data-protection-legal-requirements`), but it carries standing legal requirements, not an assessment of one incident. No contract exists for the "privacy obligations" row with Compliance or for the Data protection authorities row.

## Open questions

1. Which US states and Canadian provinces apply (entry, open question 1).
2. Which outside expertise assesses, and by which route (entry, open question 2).
3. Who notifies for a breach at a vendor, or for data held for a business customer (entry, open question 3).
4. Decided (Data Management & Security 7): notices are approved in Privacy & data protection (entry, open question 4).
5. Decided (Data Management & Security 7): notices go from Privacy & data protection on the Data protection authorities row, and later inquiries are led from Compliance. Still open: whether the disclosure gate applies to a breach notice (entry, open question 5). Needs agreement from `mgmt-risk-compliance`.
6. What may go to the outside expertise about people (entry, open question 6).
7. What the record of the decision holds, who may read it, how long it is kept (entry, open question 7).
8. What the law requires, in the US (federal and the states involved) and in Canada: no source in the RAG (entry, Evidence).
9. The row that carries the decision to the Product Team's Customer success & accounts is decided (Data Management & Security 7) and now drawn in the Business Support context map (open register 2, pt2-019), so `bss.undecided.breach-decision-to-team-handover-message` is no longer raised (confirmed 10 December 2026 under The Board's point 16). Still open: no cross-domain contract is written for the row (entry, open question 9). Needs agreement from `pt-customer-experience`.

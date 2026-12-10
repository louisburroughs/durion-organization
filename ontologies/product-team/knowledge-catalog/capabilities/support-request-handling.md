---
id: pt:catalog/capability/support-request-handling
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/support-request-handling]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer support; Decisions from review, "What is reserved to the Management Team in an emergency?")
  - ontologies/product-team/domain-models/context-map.md (section 1, rows "reported incidents", "questions & complaints", "grounded answers"; section 2, Customer Experience shared kernel; section 3, Customers and Customer support; section 4, Management Team, Customer support rows)
  - ontologies/product-team/domain-models/journey-map.md (Resolving a customer support request; Referring an emergency and carrying out the binding decisions, stage 4)
  - ontologies/business-support/domain-models/journey-map.md (Notifying a personal data breach, stage 3)
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/knowledge-graph/graph.yaml
  - pt:catalog/contract/catalog-stewardship-change-control-to-customer-support-grounded-answers
  - mgmt:catalog/contract/brand-corporate-communications-to-customer-support-emergency-messages
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-24)
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - bss:catalog/capability/breach-notification
  - bss:catalog/contract/breach-notification
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-056)
  - ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-092)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-023)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-019)
---

# Support request handling

Receiving, triaging and answering customer support requests through to a recorded resolution. (Graph description; candidate capability, `props.basis: map`.)

This entry is written for one journey: *Notifying a personal data breach* (`bss:journey/personal-data-breach-notification`, stage 3, "Notification of customers whose data it is"). The capability's other journeys were read for its general shape. By the steward survey (Data Management & Security 7) customers are told of a breach through Customer success & accounts, not Customer support, so Customer support gives no breach notice at that stage; the Business Support graph now uses `pt:capability/customer-breach-notice-delivery` there (open question 1).

## Where it sits

Customer support subdomain, Customer Experience domain, Product Team: "Answering customers and guiding resolution, using the product ontology to interpret questions" (domain map). (A subdomain says where the responsibility lives; it does not act.) Customer support shares one model of customer, account, request and feedback with the rest of Customer Experience (context map, section 2, "Customer Experience | Shared kernel").

Customers reach it over the row "Customers | Customer support | support requests | Two-way" (context map, section 3), through an anti-corruption layer. It answers from the approved catalog over the row "Catalog stewardship & change control | Customer support | grounded answers" (published language). It passes "reported incidents" to SRE and "questions & complaints" to Customer feedback & discovery (section 1). The Management Team's row "Approved outside messages in a declared emergency, which the team delivers to its own customers" (section 4) lands in Customer support but is received by Incident intake and reporting, not here (The Board's answer C-24).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Support specialist (`pt:role/support-specialist`).
- Contributing: Education content author (`pt:role/education-content-author`): "Reusable answers and help content for common requests".
- At stage 3 of *Notifying a personal data breach* the journey map names the Customer success partner (`pt:role/customer-success-partner`) as the Product Team's role, beside the Privacy officer and Contract counsel (Business Support); it does not name the Support specialist (open question 1).

## How it is done

Candidate, from the graph. Mode: AI-autonomous, with AI-assisted as secondary. Provider: in-house. Reason: "AI can triage and answer most requests within set limits; a person takes escalated, disputed or sensitive cases." The set limits, and what makes a case escalated, disputed or sensitive, are set by the team's agreed support service design, which is an input to request handling; until the first design is agreed, a person handles every request (Decisions from review, steward survey, Customer Experience 6). The limits themselves are the team's to agree and are not recorded here.

## Starts when

- In general: a customer raises a support request through a support channel (trigger of `pt:journey/support-request-resolution`, candidate).
- Customer success & accounts opens a support case for the customer, with the customer's agreement, marked as raised by Customer success & accounts (Customer Experience 4; *Recovering an at-risk account*, stage 3).
- In this journey: at stage 3 the customers whose data it is are told, through Customer success & accounts, on the decision Privacy & data protection carries there on a new row (Data Management & Security 7); nothing reaches Customer support for delivery.
- Catalog stewardship & change control sends a correction notice on "grounded answers": the customers given a wrong answer from the corrected entry are to be told (Product Ontology 13; *Correcting a wrong answer*).

## Ends when

- The request is resolved and the resolution recorded (outcome of `pt:journey/support-request-resolution`, candidate), with its questions and complaints available to Customer feedback & discovery.
- In this journey: Customer support's part ends with guarantee 4 of the contract: it gives no breach notice and decides nothing on notification.

## Exceptions

Settled by a recorded source:

- **Answers come from the approved catalog.** Customer support answers from the published language and treats nothing unapproved as a rule of the product ([grounded answers contract](../contracts/catalog-stewardship-change-control-to-customer-support-grounded-answers.md)).
- **A person takes escalated, disputed or sensitive cases** (graph mode reason). What makes a case so, and what AI may answer on its own, is set by the agreed support service design; until it is agreed, a person handles every request (Customer Experience 6).
- **The design is made against the service levels promised to each customer**, kept in the contract register in Sales & customer contracts, which Customer support reads on the context-map row Sales & customer contracts to Customer support, kept with `pt-go-to-market`'s agreement (Customer Experience 6; open register pt-092; open register 2, pt2-023).
- **A complaint is a support request marked as a complaint.** It is recorded through the same intake, not in a separate capability; Support performance measurement reports complaints separately, with the remedy chosen or the dispute referral, and Customer feedback & discovery turns them into needs (Customer Experience 5).
- **Whether a breach is notified is not decided here, and no breach notice goes out from here.** The Privacy officer decides in Breach notification, Privacy & data protection (Business Support), on outside legal expertise ([`bss:catalog/contract/breach-notification`](../../../business-support/knowledge-catalog/contracts/breach-notification.md), guarantee 2). Notices are approved there, and the decision travels on a new row to Customer success & accounts, which tells its customers (steward survey, Data Management & Security 7).
- **A customer's security report.** In hours it goes to SRE as a reported incident; out of hours it goes straight to Security operations & incident response (Business Support), where triage decides whether incident response starts (Data Management & Security 5).
- **Customers given a wrong answer are told.** When Catalog stewardship & change control sends a correction notice on "grounded answers", Support request handling tells the customers who were given an answer from the corrected entry (Product Ontology 13).
- **The emergency message is not delivered here.** What Durion says outside in a declared emergency is approved in Brand & corporate communications and the team delivers it to its own customers ([Management policy](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md), points 3 and 4; Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?"), through Incident intake and reporting alone, not through Support request handling (The Board's answer C-24, second confirmation cycle, 10 December 2026; open register 2, Q-141).
- **A possible product incident goes to SRE** as a reported incident (context-map row; *Resolving a customer support request*, stage 3, through Incident intake and reporting).

Not settled; each is an open question:

- (Settled, open register pt-056: `pt:capability/customer-breach-notice-delivery` tells customers of a breach; stage 3 of the breach journey now uses it in the Business Support graph, and the older edge from Breach notification to this capability is retired, open register 2, pt2-001.)
- A support request that concerns an individual's personal data: the journey map says no Product Team capability yet routes it to Business Support's privacy request handling.
- (Settled, Management steward survey, Strategy & Governance 10, carried through by open register 2, confirmation 16: in an emergency the approved outside message governs; the team does not adapt or add to it as the emergency message. `mgmt.undecided.emergency-message-adaptation` is no longer raised here.)

## Rules it depends on

- [Communications in the corporation's name sit in Brand & corporate communications](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md) (Management Team, draft), points 3 and 4.
- [Privacy requirements are published once, for every team](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): accepted as given; no requirement for support requests or breach notices is written.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): support records are records the team keeps itself; no period is recorded.
- That AI answers without a person approving each answer rests on the graph's candidate mode only; no catalog rule states it.

Jurisdiction: support requests and breach notices carry personal data of customer contacts and, in a breach, of affected individuals. Which law governs telling customers and individuals of a breach (US federal law and the law of the US states involved, which are not listed; then Canada, federal and provincial) is not stated here: the RAG holds no source for it (see the Business Support breach notification entry, Evidence).

## Used by

- `bss:journey/personal-data-breach-notification` (*Notifying a personal data breach*), stage 3, "Notification of customers whose data it is", beside Breach notification and Contract obligation advice. This entry is written for it.
- Also, per the graphs and not covered in depth: `pt:journey/support-request-resolution` (stages 1, 4, 5), `pt:journey/customer-complaint-resolution` (1, 5), `pt:journey/service-credit-or-refund` (1), `pt:journey/at-risk-account-recovery` (3), `pt:journey/wrong-answer-correction` (2, 4), `pt:journey/emergency-referral` (4), `pt:journey/defect-resolution` (1, 6), `bss:journey/non-breach-customer-data-loss` (6), `bss:journey/privacy-request-handling` (1).

## Specification

[`../specifications/support-request-handling.feature`](../specifications/support-request-handling.feature)

## Contract

[`../contracts/support-request-handling.md`](../contracts/support-request-handling.md) (draft). Cross-domain contracts it relies on: [grounded answers](../contracts/catalog-stewardship-change-control-to-customer-support-grounded-answers.md) (Product Team). The Management Team's [approved outside messages in a declared emergency](../../../management/knowledge-catalog/contracts/brand-corporate-communications-to-customer-support-emergency-messages.md) is received by Incident intake and reporting, not here (The Board's answer C-24).

## Open questions

1. **Which capability tells customers of a breach.** Settled (steward survey, Data Management & Security 7; open register, pt-056): `pt:capability/customer-breach-notice-delivery` in Customer success & accounts delivers the approved notice only through the Customer success partner and Customer support, and `triggers` this capability for customers' replies. Customer support delivers the notice as asked but writes no wording of its own; the same text is posted to the customer's open support channel so that replies reach this capability (open register 2, pt2-019). The older edge `bss:capability/breach-notification` `precedes` this capability is retired (open register 2, pt2-001). Stage 3 of `bss:journey/personal-data-breach-notification` now uses the new capability in the Business Support graph.
2. **Route from Privacy & data protection.** Settled (Data Management & Security 7): a new row carries the decision to Customer success & accounts.
3. **Who notifies the individuals** when Durion serves a business customer is still open; who approves a notice is settled (Privacy & data protection; in a declared emergency Brand & corporate communications approves only public messages). Neither is a question for Customer support any longer.
4. **The set limits for AI.** Settled as to where they are set (steward survey, Customer Experience 6): in the agreed support service design, and until it is agreed a person handles every request. The limits a team agrees, and whether a breach-related request is a sensitive case, are not recorded.
5. **Requests about an individual's personal data.** No Product Team capability routes them to Business Support's privacy request handling (Product Team journey map, *Resolving a customer support request*, "Leads to"); no context-map row carries them.
6. **What is kept about a support request**, who may read it and for how long; whether a recorded resolution may name a person.
7. **Whether the team may adapt an approved emergency message.** Settled (Management steward survey, Strategy & Governance 10; open register 2, confirmation 16): it may not. Since The Board's answer C-24 (10 December 2026) the message is no longer delivered through this capability at all: Incident intake and reporting delivers it. `pt:journey/emergency-referral` stage 4 still names this capability for the delivery in the graph; changing it is for the Product Team steward (see `apply-2/pt-customer-experience.md`).

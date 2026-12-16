---
id: pt:catalog/contract/support-request-handling
status: accepted
steward: pt:role/support-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/support-request-handling
graph_nodes: [pt:capability/support-request-handling]
sources:
  - pt:catalog/capability/support-request-handling
  - pt:catalog/specification/support-request-handling
  - pt:catalog/contract/catalog-stewardship-change-control-to-customer-support-grounded-answers
  - mgmt:catalog/contract/brand-corporate-communications-to-customer-support-emergency-messages
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - bss:catalog/contract/breach-notification
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/support-service-design
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-056)
  - ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-092)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-023)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-001)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-019)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 10)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-24)
---

# Support request handling: capability contract

Promises a customer that its support request is triaged and answered, or guided to a resolution, from the product's approved catalog, that a person takes escalated, disputed or sensitive cases, and that the resolution is recorded; and promises Privacy & data protection (Business Support) and Brand & corporate communications (Management Team) that it neither decides whether a breach is notified nor delivers any message as the emergency message (Incident intake and reporting alone does; The Board's answer C-24, 10 December 2026). Written for `bss:journey/personal-data-breach-notification`, stage 3; the capability's other journeys were read for inputs. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The support request | A customer's question or problem, and who raised it for the customer | External party: customers, through a support channel (context map, section 3, "support requests", two-way, through an anti-corruption layer) | yes (the customer contact; the request may describe a person); held in Customer support | always |
| A support case raised for the customer | A case Customer success & accounts opens for the customer with its agreement, marked as raised by Customer success & accounts | Customer success & accounts, Customer success partner (same domain; steward survey, Customer Experience 4) | yes (the customer contact) | when Customer success & accounts raises one |
| The agreed support service design | The AI answering limits and what makes a case escalated, disputed or sensitive, designed against the service levels promised to each customer | Support service design (same subdomain; Customer Experience 6) | no | always, to let AI answer; until one is agreed, a person handles every request |
| The service levels promised to the customer | What the customer's contract promises | Sales & customer contracts (contract register), read on the context-map row Sales & customer contracts to Customer support, kept with `pt-go-to-market`'s agreement (Customer Experience 6; open register pt-092; open register 2, pt2-023) | *Proposed:* Open: yes where the customer is a person | for the design; *Proposed:* Open for single requests |
| The published language | The approved catalog, as the product's language | Catalog stewardship & change control ([grounded answers contract](catalog-stewardship-change-control-to-customer-support-grounded-answers.md)) | no | always, to answer |
| Reusable answers and help content | Answers and help content for common requests | Education content author (graph, contributing role) | no | when there are any |
| The correction notice | That a catalog entry was corrected, and which answers given from it were wrong | Catalog stewardship & change control, on the row "grounded answers" (steward survey, Product Ontology 13) | no | to tell customers given a wrong answer |

Not an input: the breach notification decision and any notice for customers. They sit in Privacy & data protection (Business Support) and travel on a new row to Customer success & accounts, which tells its customers (steward survey, Data Management & Security 7); they do not reach Customer support for delivery. The copy of the approved notice posted to a customer's open support channel is part of Customer breach notice delivery, so that customers' replies reach this capability (open register 2, pt2-019); the replies are support requests.

Not an input either: the approved outside message in a declared emergency. Incident intake and reporting, in the same subdomain, alone delivers it (The Board's answer C-24, second confirmation cycle, 10 December 2026; open register 2, Q-141).

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The answer or guided resolution | What the customer is told, from the published language | External party: customers | yes (addressed to the customer contact) |
| The recorded resolution | How the request was resolved; for a complaint, the remedy chosen or the dispute referral | Held in Customer support; Support specialist; Support performance measurement reads it (same subdomain) | *Proposed:* yes where it names the customer contact (open question 6) |
| The complaint mark | That a request is a complaint | Held in Customer support with the request; Support performance measurement and Customer feedback & discovery (Customer Experience 5) | no |
| A case taken by a person | An escalated, disputed or sensitive case, with what is known of it | Support specialist | yes |
| Questions and complaints | What customers asked and complained of | Customer feedback & discovery (context map, section 1, "questions & complaints"; same domain) | *Proposed:* Open (as in `pt:catalog/contract/feedback-collection-and-consolidation`, open question 3) |
| A customer's security report | A customer's report of a possible security incident | In hours: SRE, as a reported incident (context-map row "reported incidents"). Out of hours: Security operations & incident response, Business Support (steward survey, Data Management & Security 5) | yes (the customer contact) |
| Notice to customers given a wrong answer | That an answer they were given rested on an entry since corrected, and what the corrected answer is | External party: customers (steward survey, Product Ontology 13) | yes (addressed to the customer contact) |

## Preconditions

1. A support request has reached Customer support from a customer through a support channel, or Customer success & accounts has opened a case for the customer with its agreement (scenarios "A customer's support request is answered from the approved catalog and its resolution recorded" and "A support case is raised for the customer from Customer success & accounts, with its agreement"; context-map row "support requests"; steward survey, Customer Experience 4).
2. To answer: the published language is available from Catalog stewardship & change control (same scenario; grounded answers contract).
3. None for an emergency message: no emergency message is delivered through this capability. In a declared emergency the approved outside message is delivered by Incident intake and reporting (The Board's answer C-24, 10 December 2026; open register 2, Q-141).
4. To tell customers given a wrong answer: Catalog stewardship & change control has sent the correction notice on "grounded answers" (scenario "Customers given a wrong answer are told from the correction notice"; steward survey, Product Ontology 13).
5. For AI to answer a request on its own: the team has agreed a support service design, and the request is within the answering limits it sets (scenarios "Request handling follows the agreed support service design" and "Until a support service design is agreed, a person handles every request"; Customer Experience 6).

## Guarantees

1. Each support request is triaged and answered, or the customer guided to a resolution, and the resolution is recorded ("A customer's support request is answered from the approved catalog and its resolution recorded"; graph description).
2. An answer rests on the published language; nothing unapproved is given to a customer as a rule of the product (same scenario; grounded answers contract, permitted interactions).
3. AI triages and answers within the limits the agreed support service design sets, without a person approving each answer; a person, the Support specialist, takes the cases the design makes escalated, disputed or sensitive; until a design is agreed, a person handles every request ("A person takes an escalated, disputed or sensitive case"; "Request handling follows the agreed support service design"; "Until a support service design is agreed, a person handles every request"; graph mode and mode reason, candidate; steward survey, Customer Experience 6). The limits a team agrees are not recorded here.
4. Whether Durion notifies anyone of a breach is never decided in Customer support, and no breach notice is given to a customer through this capability: the decision and notices sit in Privacy & data protection and reach customers through Customer success & accounts ("Whether a breach is notified is not decided in Customer support"; `bss:catalog/contract/breach-notification`, guarantee 2; steward survey, Data Management & Security 7).
5. No message is delivered through this capability as the emergency message: in a declared emergency the approved outside message reaches the team's customers through Incident intake and reporting alone, and a request handled here meanwhile is answered as any other ("In a declared emergency the approved outside message is not delivered through support request handling"; The Board's answer C-24, 10 December 2026; open register 2, Q-141; `mgmt:catalog/policy/outside-communications-in-the-corporations-name`, points 3 and 4).
6. Questions and complaints raised in support requests are passed to Customer feedback & discovery ("Questions and complaints from support requests reach Customer feedback & discovery"; context-map row).
7. A complaint is recorded as a support request marked as a complaint, through the same intake, and the remedy chosen or the dispute referral is recorded with its resolution ("A complaint is recorded as a support request marked as a complaint"; Customer Experience 5).
8. A case Customer success & accounts opens for the customer is recorded as the customer's request, marked as raised by Customer success & accounts, and handled as any other ("A support case is raised for the customer from Customer success & accounts, with its agreement"; Customer Experience 4).
9. A customer's report of a possible security incident goes in hours to SRE as a reported incident, and out of hours straight to Security operations & incident response; triage there decides whether incident response starts ("A customer's security report out of hours goes straight to Security operations & incident response"; steward survey, Data Management & Security 5).
10. Customers given an answer that rested on an entry since corrected are told, from the correction notice Catalog stewardship & change control sends on "grounded answers" ("Customers given a wrong answer are told from the correction notice"; steward survey, Product Ontology 13).

It promises nothing about how long a support record is kept (open question 6).

## Error behaviour

`pt.not-found.support-request-not-found`, `pt.not-permitted.breach-notification-decision-sits-in-privacy` and `pt.undecided.privacy-request-routing-from-support` are new with this contract and proposed in the notes. `pt.undecided.breach-notice-route-to-customers`, `bss.not-ready.notification-decision-not-recorded` and `bss.undecided.notifying-party-under-contract` are no longer used here: breach notices reach customers through Customer success & accounts (steward survey, Data Management & Security 7). The others exist (Product Team, Business Support and Management error vocabularies). `pt.not-ready.support-service-design-not-agreed` (defined for Support service design) carries the steward survey decision (Customer Experience 6) here and replaces `pt.undecided.support-case-limits-for-ai` in this contract; its meaning in errors.md should name Support request handling too. `mgmt.undecided.emergency-message-adaptation` is no longer used here (open register 2, confirmation 16). `mgmt.not-ready.emergency-not-declared` and `mgmt.not-ready.communication-not-approved` are no longer raised here either: no emergency message is delivered through this capability (The Board's answer C-24, second confirmation cycle, 10 December 2026); both stay in Incident intake and reporting, which delivers it. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A support request or its resolution is looked for and nothing is held | `pt.not-found.support-request-not-found` | Nothing is returned | Checks which request is meant |
| The answer needs a term or rule the published language does not hold | `pt.not-found.published-language-entry-not-found` | No answer rests on unapproved material as a rule (guarantee 2) | The case goes to the Support specialist; a recurring gap goes to Catalog stewardship & change control on the row "Customer support → Catalog stewardship & change control" (Product Ontology 11; open register 4, pt4-062) |
| Customer support is asked to decide whether a breach is to be notified, or to give a breach notice to a customer | `pt.not-permitted.breach-notification-decision-sits-in-privacy` | Nothing is decided or given here (guarantee 4) | Takes it to Breach notification, Privacy & data protection (Business Support), whose decision reaches the customer through Customer success & accounts |
| AI is to answer a request and the team has agreed no support service design, or the request is outside the limits it sets (precondition 5) | `pt.not-ready.support-service-design-not-agreed` | The request is not answered by AI alone (guarantee 3) | The Support specialist takes it |
| *Proposed.* A support request concerns an individual's personal data (for example, asks what is held about a person) | `pt.undecided.privacy-request-routing-from-support` | It is not answered as an ordinary request on an assumed rule | Stops and raises the open question (open question 5) |

## Rules enforced

- `mgmt:catalog/policy/outside-communications-in-the-corporations-name`, points 3 and 4: guarantee 5 (the emergency message is delivered only through Incident intake and reporting, which enforces the rule; The Board's answer C-24).
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: named for the personal-data rows; no requirement for support requests or breach notices is published.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: the recorded resolution is a record the team keeps itself; no period is recorded (open question 6).
- Guarantee 4 rests on Business Support's breach notification contract (guarantee 2), not on a catalog rule of this team.
- Guarantee 3 rests on the graph's candidate mode and on the steward survey decision that the agreed support service design governs request handling (Customer Experience 6); guarantees 7 and 8 rest on Customer Experience 5 and 4; guarantee 9 on Data Management & Security 5; guarantee 10 on Product Ontology 13; guarantee 4's route to customers on Data Management & Security 7.

## Related capabilities

Edges to capabilities of `bss:journey/personal-data-breach-notification` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Customer breach notice delivery (`pt:capability/customer-breach-notice-delivery`) | triggers | Support request handling | Customers' replies to the approved notice (open register, pt-056) |

The older edge Breach notification (`bss:capability/breach-notification`) `precedes` Support request handling (basis "stage 2 before stage 3") is retired: customers are told through Customer success & accounts, and Customer breach notice delivery `requires` Breach notification instead (open register 2, pt2-001).

Not reported: an edge with Contract obligation advice (`bss:capability/contract-obligation-advice`), also at stage 3; who notifies under the customer's contract no longer concerns Customer support. No edge with Emergency communications coordination (`mgmt:capability/emergency-communications-coordination`) in this journey: Support request handling is not used at stage 4 here.

## Links

- Capability entry: [`../capabilities/support-request-handling.md`](../capabilities/support-request-handling.md)
- Specification: [`../specifications/support-request-handling.feature`](../specifications/support-request-handling.feature)
- Rules: [`outside-communications-in-the-corporations-name`](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md), [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md), [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?"
- Cross-domain contracts it relies on: [`catalog-stewardship-change-control-to-customer-support-grounded-answers`](catalog-stewardship-change-control-to-customer-support-grounded-answers.md). The Management Team's [`brand-corporate-communications-to-customer-support-emergency-messages`](../../../management/knowledge-catalog/contracts/brand-corporate-communications-to-customer-support-emergency-messages.md) is no longer relied on here: Incident intake and reporting receives the approved emergency message (The Board's answer C-24). None carries a breach notice: by the steward survey (Data Management & Security 7) that row runs from Privacy & data protection to Customer success & accounts. The rows "reported incidents" (to SRE, [`customer-support-to-sre-reported-incidents`](customer-support-to-sre-reported-incidents.md)) and "questions & complaints" are not used in this journey.

## Open questions

1. Settled (steward survey, Data Management & Security 7; open register, pt-056): customers are told of a breach through Customer success & accounts, by `pt:capability/customer-breach-notice-delivery`, which delivers the approved notice only through the Customer success partner and Customer support and `triggers` this capability for customers' replies; the older edge from Breach notification to this capability is retired (open register 2, pt2-001). Stage 3 of the breach journey now uses the new capability in the Business Support graph.
2. Settled (Data Management & Security 7): a new row carries the decision from Privacy & data protection to Customer success & accounts; it does not reach Customer support.
3. Partly settled (Data Management & Security 7): notices are approved in Privacy & data protection, and in a declared emergency Brand & corporate communications approves only public messages. Who tells the individuals when Durion serves a business customer is still open, and no longer a question for Customer support.
4. Settled as to where (steward survey, Customer Experience 6): the agreed support service design sets the AI limits and what makes a case escalated, disputed or sensitive; until it is agreed, a person handles every request. The limits a team agrees are not recorded.
5. How a request about an individual's personal data reaches Business Support's privacy request handling; no capability or row carries it.
6. What is kept about a support request, who may read it and for how long. What the law requires (US federal and the states involved, not listed; Canada federal and provincial) has no source in the RAG.
7. Settled (Management steward survey, Strategy & Governance 10; open register 2, confirmation 16): in an emergency the approved outside message governs; the team does not adapt or add to it as the emergency message. Since The Board's answer C-24 (10 December 2026; open register 2, Q-141), the message is delivered by Incident intake and reporting, not by this capability.

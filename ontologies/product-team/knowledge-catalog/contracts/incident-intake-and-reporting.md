---
id: pt:catalog/contract/incident-intake-and-reporting
status: accepted
steward: pt:role/support-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/incident-intake-and-reporting
graph_nodes: [pt:capability/incident-intake-and-reporting]
sources:
  - pt:catalog/capability/incident-intake-and-reporting
  - pt:catalog/specification/incident-intake-and-reporting
  - pt:catalog/contract/customer-support-to-sre-reported-incidents
  - pt:catalog/contract/support-request-handling
  - mgmt:catalog/contract/brand-corporate-communications-to-customer-support-emergency-messages
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
  - bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling
  - bss:catalog/contract/breach-notification
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/customer-breach-notice-delivery
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-056)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 10)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 15 and 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-24, C-30)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-137, Q-141)
  - mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-037)
---

# Incident intake and reporting: capability contract

Promises SRE that customer reports pointing to a product incident reach it as reported incidents once a person in Customer support has confirmed them; promises affected customers that what they are told about an incident has been approved by a person; and promises Security operations & incident response (Business Support), Privacy & data protection (Business Support) and Brand & corporate communications (Management Team) that Customer support neither classifies a security incident, nor decides whether a breach is notified, nor passes off an unapproved message as the emergency message. Written for `bss:journey/security-incident-response`, stage 1; the capability's other journeys were read for inputs and outputs. It states no law. The grouping of inputs and outputs and the names "reported incident" and "customer incident notice" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Customer support requests that point to a possible incident | What customers reported, and who raised each report for the customer | Customer support, from customers through a support channel (context map, section 3, "support requests", through an anti-corruption layer); Support request handling, same subdomain | yes (the customer contact; a report may describe a person); held in Customer support | always |
| *Proposed.* The Support specialist's confirmation | That the reports point to an incident to be passed to SRE | Support specialist | no | always, to pass a reported incident on |
| *Proposed.* Status of the incident | What SRE knows and has done, for customers to be told | Incident coordinator (graph edge "Status updates to support during a live incident"). Open: no context-map row carries it from SRE (open question 3) | Open | Open |
| Which customers are affected | The customers an incident or a data loss affects | SRE, Customer data loss handling (`pt:journey/incident-customer-communication`, stage 2). *Proposed:* Open: no context-map row (open question 3) | yes; held in SRE | to notify affected customers |
| *Proposed.* The Support specialist's approval of a notice | That a customer incident notice may go out as drafted | Support specialist | no | always, before a notice goes out |
| The approved outside message | What Durion says outside about a declared emergency, approved for the team's customers | Brand & corporate communications (Management Team), from Emergency communications coordination only ([emergency messages contract](../../../management/knowledge-catalog/contracts/brand-corporate-communications-to-customer-support-emergency-messages.md); The Board's answer C-24) | no | in a declared emergency |
| The closure of the declared emergency | That the emergency the Management Team declared is closed | Enterprise risk (Management Team), event `mgmt:event/emergency-declaration-and-coordination/emergency-closed-for-product-team`, emitted by `record-emergency-closure` on the existing declared-emergencies contract for the Product Team (open register 3, pt3-037). Open: no context-map row carries it to Customer support (open question 9) | no | to stop delivering emergency messages |

Not an input: the breach notification decision and any notice for customers. They reach the Product Team's customers through Customer breach notice delivery (`pt:capability/customer-breach-notice-delivery`) in Customer success & accounts, which delivers the approved notice only through the Customer success partner and Customer support (open register, pt-056); they are not given through this capability.

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The reported incident | That customer reports point to a product incident, with what customers reported and when, confirmed by the Support specialist | SRE ([reported incidents contract](customer-support-to-sre-reported-incidents.md)) | *Proposed:* Open: yes where it names the customers who reported (that contract, open question 2) |
| A customer incident notice | What affected customers are told while the incident runs and when it is closed: what happened, what was done and what it means for them | External party: customers | yes (addressed to the customer contact) |
| The approved outside message, delivered | The approved message, as delivered to the team's customers | External party: customers | no |
| *Proposed.* The record of reports and notices | Which reports were passed on, and which notices went to which customers | Held in Customer support; Support specialist | yes |

## Preconditions

1. Customer support requests that point to a possible incident have reached Customer support (scenario "Customer reports that point to a product incident are passed to SRE once a person confirms them"; made true by `pt:capability/support-request-handling`, guarantee 1, and the context-map row "support requests").
2. *Proposed.* To pass a reported incident to SRE: the Support specialist has confirmed it (same scenario; graph mode and mode reason, candidate).
3. To send a customer incident notice: *Proposed:* the Support specialist has approved it, and it is known which customers are affected (scenarios "Affected customers are told only what a person has approved" and "Customers whose data is lost or corrupted without a security breach are kept informed"). How the affected customers and the incident's status reach Customer support is Open (open question 3).
4. To deliver an emergency message: the Management Team has declared an emergency, its closure has not been received, and Brand & corporate communications has approved the message (scenario "In a declared emergency the team delivers the Management-approved message to its own customers"; Management cross-domain contract; open register 3, pt3-037).
5. None for a breach notice: no breach notice is given through this capability. Customers are told of a breach by Customer breach notice delivery in Customer success & accounts, on the Privacy officer's recorded decision (open register, pt-056; `bss:catalog/contract/breach-notification`, guarantee 2).

## Guarantees

1. A reported incident *Proposed:* the Support specialist has confirmed is passed to SRE, where the incident is classified and handled ("Customer reports that point to a product incident are passed to SRE once a person confirms them"; context-map row "reported incidents"; graph edge to SRE, "destination of reported incidents and their handling").
2. *Proposed.* Nothing is passed to SRE as a reported incident before the Support specialist has confirmed it (same scenario).
3. Customer support does not classify a reported incident as a security incident, rate its severity, or handle or resolve the incident; that sits in SRE, with Security operations & incident response where security is involved ("Whether a reported incident is a security incident is not decided in Customer support"; `bss:catalog/policy/security-incidents-coordinated-below-declared-emergency`, point 1; `pt:journey/product-incident`, stage 3).
4. Whether Durion notifies anyone of a breach is never decided here, and no breach notice is given to a customer through this capability: the decision sits in Privacy & data protection and the approved notice reaches customers through Customer breach notice delivery in Customer success & accounts (same scenario; `bss:catalog/contract/breach-notification`, guarantee 2; open register, pt-056).
5. *Proposed.* No customer incident notice reaches a customer before the Support specialist has approved it; an approved notice reaches the affected customers ("Affected customers are told only what a person has approved").
6. Where customer data is lost or corrupted without a security breach, the affected customers are told what happened, what was done and what it means for them ("Customers whose data is lost or corrupted without a security breach are kept informed"; domain map, Decisions from review).
7. In a declared emergency, the message delivered to the team's customers as the emergency message is the one Brand & corporate communications approved, unchanged: the approved message governs, and the team does not adapt or add to it as the emergency message; the delivery is the team's ("In a declared emergency the team delivers the Management-approved message to its own customers"; `mgmt:catalog/policy/outside-communications-in-the-corporations-name`, points 3 and 4; Management steward survey, Strategy & Governance 10).
8. Once the closure of the declared emergency has been received from Enterprise risk, nothing more is delivered to the team's customers as the emergency message; messages to them go back to the customer incident notices of guarantee 5 ("Once the emergency is closed the team stops delivering emergency messages"; open register 3, pt3-037).

It promises nothing about how soon a report is passed on, what makes reports point to an incident, out-of-hours reports, how often customers are updated, or what is kept and for how long (open questions 2, 7 and 8).

## Error behaviour

`pt.not-ready.incident-report-not-confirmed`, `pt.not-ready.customer-incident-notice-not-approved`, `pt.not-permitted.incident-handling-sits-in-sre`, `pt.not-found.reported-incident-not-found`, `pt.undecided.incident-recognition-criteria` and `pt.undecided.incident-updates-from-sre-not-agreed` are new with this contract and proposed in the notes. The others exist (Product Team, Business Support and Management error vocabularies). No scenario covers the `undecided` rows; they stop and raise the open question. Retired from this contract on 10 December 2026 (open register 2, confirmations 15 and 16): `pt.undecided.breach-notice-route-to-customers` (the route is decided: Customer breach notice delivery in Customer success & accounts, open register pt-056; a request to give a breach notice here now gives `pt.not-permitted.breach-notification-decision-sits-in-privacy`, as in Support request handling), and with it `bss.not-ready.notification-decision-not-recorded`, which no longer applies because no breach notice is given here; and `mgmt.undecided.emergency-message-adaptation` (in an emergency the approved outside message governs, Management steward survey, Strategy & Governance 10: a changed or added-to text is not the approved message and gives `mgmt.not-ready.communication-not-approved`).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A reported incident is to be passed to SRE and the Support specialist has not confirmed it | `pt.not-ready.incident-report-not-confirmed` | Nothing is passed to SRE as a reported incident (guarantee 2) | The Support specialist confirms or declines it; the reports stay ordinary support requests meanwhile |
| *Proposed.* A customer incident notice is to go out and the Support specialist has not approved it | `pt.not-ready.customer-incident-notice-not-approved` | No notice reaches a customer (guarantee 5) | The Support specialist approves or declines the draft |
| Customer support is asked to classify a reported incident, rate it, or handle or resolve it | `pt.not-permitted.incident-handling-sits-in-sre` | Nothing is classified or handled here (guarantee 3) | Takes it to Incident response in SRE; where security is involved, SRE engages Security operations & incident response |
| Customer support is asked to decide whether a breach is to be notified, or to give a breach notice to a customer | `pt.not-permitted.breach-notification-decision-sits-in-privacy` | Nothing is decided or given here (guarantee 4) | Takes the decision to Breach notification, Privacy & data protection (Business Support); the approved notice is delivered by Customer breach notice delivery in Customer success & accounts |
| A message is to be delivered as an emergency message and no emergency is declared, including once the closure has been received (guarantee 8) | `mgmt.not-ready.emergency-not-declared` | The team's own customer messages stay the team's | Handles it as an ordinary customer incident notice |
| A message is to be delivered as the emergency message and Brand & corporate communications has not approved it, including a text the team has changed or added to | `mgmt.not-ready.communication-not-approved` | It is not delivered as the emergency message; the approved message governs (guarantee 7; Strategy & Governance 10) | Waits for the approved message, or asks Brand & corporate communications to approve the change |
| *Proposed.* It must be decided whether customer reports point to an incident and no criteria are recorded | `pt.undecided.incident-recognition-criteria` | The reports are not closed as "no incident" by an AI on an assumed criterion | The Support specialist decides the case and raises the open question (open question 2) |
| *Proposed.* Status of the incident or the list of affected customers is to reach Customer support from SRE and no agreed message carries it | `pt.undecided.incident-updates-from-sre-not-agreed` | No notice names affected customers or states status on an assumed hand-over | Stops and raises the open question (open question 3) |
| *Proposed.* A reported incident or a notice is looked for and nothing is held | `pt.not-found.reported-incident-not-found` | Nothing is returned | Checks which incident is meant |

## Rules enforced

- `bss:catalog/policy/security-incidents-coordinated-below-declared-emergency`, point 1: guarantee 3 and `pt.not-permitted.incident-handling-sits-in-sre`.
- `mgmt:catalog/policy/outside-communications-in-the-corporations-name`, points 3 and 4: precondition 4, guarantee 7 and its errors.
- `mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk`, point 3: the team keeps handling its own product incidents below a declared emergency; this capability declares and refers nothing.
- Guarantees 2 and 5 rest on the graph's candidate mode and its reason only. Guarantee 4 rests on Business Support's breach notification contract, not on a catalog rule of this team.

## Related capabilities

Edges to capabilities of `bss:journey/security-incident-response` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/incident-intake-and-reporting` | triggers | `pt:capability/incident-response` | A confirmed reported incident starts incident handling in SRE (context-map row "reported incidents"; *Handling a product incident* "Comes from: Incident intake and reporting"; graph edge to SRE) |
| `pt:capability/incident-intake-and-reporting` | parallel_with | `pt:capability/reliability-monitoring` | Both in stage 1, two ways an incident first shows; no source shows either using the other's output |
| `pt:capability/incident-intake-and-reporting` | parallel_with | `bss:capability/security-monitoring` | Both in stage 1; no source shows either using the other's output |
| `pt:capability/incident-intake-and-reporting` | precedes | `bss:capability/security-incident-response` | Stage 1 before stage 2. Mere order: no context-map row links Customer support with Security operations & incident response; the report reaches it through SRE (open question 1), so not `triggers` |

Not reported: an edge with Out-of-hours security response (`bss:capability/out-of-hours-security-response`), also at stage 1: whether a customer's report out of hours reaches it is open (open question 7). No edge with Emergency communications coordination: this capability is not used at stage 4 of this journey.

## Links

- Capability entry: [`../capabilities/incident-intake-and-reporting.md`](../capabilities/incident-intake-and-reporting.md)
- Specification: [`../specifications/incident-intake-and-reporting.feature`](../specifications/incident-intake-and-reporting.feature)
- Rules: [`security-incidents-coordinated-below-declared-emergency`](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md), [`outside-communications-in-the-corporations-name`](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md), [`cross-team-emergencies-declared-in-enterprise-risk`](../../../management/knowledge-catalog/policies/cross-team-emergencies-declared-in-enterprise-risk.md)
- Decisions: Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?" and "Who owns customer data that is lost or corrupted inside a product without a security breach?"
- Cross-domain contracts it relies on: [`customer-support-to-sre-reported-incidents`](customer-support-to-sre-reported-incidents.md) (written with this contract); [`brand-corporate-communications-to-customer-support-emergency-messages`](../../../management/knowledge-catalog/contracts/brand-corporate-communications-to-customer-support-emergency-messages.md) (Management Team). The Business Support row "incident handling" ([`security-operations-incident-response-to-sre-incident-handling`](../../../business-support/knowledge-catalog/contracts/security-operations-incident-response-to-sre-incident-handling.md)) is SRE's, not Customer support's.

## Open questions

1. Whether a customer's report of a suspected security incident goes to SRE first or straight to Security operations & incident response. Settled for out of hours (Data Management & Security 5): the report goes straight to Security operations & incident response; in hours it goes to SRE.
2. What makes customer reports point to an incident, and how they are told apart from ordinary support requests.
3. No context-map row carries the incident's status or the list of affected customers from SRE to Customer support, though the graph and the journey map show both.
4. Settled (The Board's answer C-24, second confirmation cycle, 10 December 2026; open register 2, Q-141): this capability alone delivers the approved emergency message, from the one emitter `mgmt:event/emergency-communications-coordination/emergency-message-approved` (Emergency communications coordination, Brand & corporate communications); Support request handling no longer delivers it, and Corporate communications no longer emits it.
5. Settled (open register, pt-056; steward survey, Data Management & Security 7): customers are told of a breach through Customer success & accounts, by Customer breach notice delivery, on a row from Privacy & data protection; nothing of it passes through this capability. Who tells individuals under a business customer's contract and the law that governs it stay open there (open register 2, pt2-020).
6. What the Customer success partner does directly with affected accounts, and whether that is part of this capability.
7. Settled (steward survey, Data Management & Security 5): out of hours a customer's security report goes straight to Security operations & incident response, not to SRE.
8. What is kept about reported incidents and notices, who may read it and for how long. What the law requires (US federal and the states involved, not listed; Canada federal and provincial) has no source in the RAG.
9. The closure event (open register 3, pt3-037) is emitted on the declared-emergencies contract whose Product Team receiver is Consensus decisions & escalation; no context-map row runs from Enterprise risk to Customer support. Whether that contract names Customer support as a second reader, or a row is drawn, is for `mgmt-risk-compliance` and the cartographer.

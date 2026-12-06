---
id: mgmt:catalog/contract/emergency-communications-coordination
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/emergency-communications-coordination
graph_nodes: [mgmt:capability/emergency-communications-coordination]
sources:
  - mgmt:catalog/capability/emergency-communications-coordination
  - mgmt:catalog/specification/emergency-communications-coordination
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/contract/brand-corporate-communications-to-customer-support-emergency-messages
  - bss:catalog/contract/breach-notification
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
---

# Emergency communications coordination: capability contract

Promises every outside audience, and the corporation, that during a declared emergency what Durion says outside was coordinated and approved by a role holder and passed the disclosure gate before it left; promises a Product Team that it still delivers the approved message to its own customers and that nothing is approved for it outside a declared emergency. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That an emergency is declared | A fact about the emergency | Enterprise risk (context-map row "Declared emergencies") | no | always |
| The facts of the emergency | What happened, as far as known. In this journey: the facts and scope of a security incident involving personal data | Enterprise risk; Security operations & incident response (Business Support; graph, "source of the facts"). Open: no row from Business Support (entry, open question 4) | no (facts about an incident, not about named people) | always |
| A prepared breach notice | The wording of a notice to an authority or to affected individuals, prepared after the Privacy officer's decision to notify | Privacy & data protection (Business Support; graph, "preparation of breach notices"). Open: no row | no (the wording; the recipients stay in Privacy & data protection) | when a breach is part of the emergency |
| The Privacy officer's decision to notify | That notification duties apply and notices are to go out | Breach notification (Business Support; its contract) | no | before a breach notice is approved |
| That the message has passed the disclosure gate | The outcome of the check against the disclosure policy (Governance) and against obligations (Compliance) | Governance; Compliance (`mgmt:capability/outbound-disclosure-compliance-check`). Open: no row to Compliance; how the halves combine | no | before release |
| The approval, or the decision to withhold | A role holder's decision. Open: who approves (entry, open question 3) | Brand and communications steward; Chief executive officer (graph; candidates) | no | before release |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted messages per audience | Drafts prepared with AI help; never a release | The approving role holder; the disclosure gate | no |
| The approved outside message | What Durion says outside about the emergency, for one audience | Customer support (Product Team), on the row "Approved outside messages in a declared emergency"; other outside audiences (external parties; Open: which, and which channel) | no |
| The approved breach notice | The approved wording of a notice | Privacy & data protection (Business Support), for delivery. Open: no row; who delivers to an authority (entry, open question 2) | no |
| The withholding with reasons | That a message is not released, and why | The role or subdomain that brought it | no |
| The record of what was said | Which message went to which audience, approved by which role, and when | Brand & corporate communications, for the review of the emergency | no |

## Preconditions

1. Enterprise risk has declared an emergency ("In a declared emergency, what Durion says outside is coordinated and approved for every audience"; policy, point 3).
2. For release: the message has passed the disclosure gate ("A message that is not approved, or has not passed the disclosure gate, does not leave"; policy, point 5; disclosure gate policy, point 2).
3. For release: a role holder has approved the message (same scenario; graph mode reason, candidate).
4. For a breach notice: the Privacy officer has recorded a decision to notify ("Approving a breach notice does not decide whether to notify"; Breach notification contract, precondition 3, Proposed order).

## Guarantees

1. In a declared emergency, what Durion says to every outside audience is coordinated and approved in Brand & corporate communications ("In a declared emergency, what Durion says outside is coordinated and approved for every audience").
2. A record of what was said, and to which audience, is kept for the review of the emergency (same scenario; outcome of `mgmt:journey/emergency-communications`, candidate).
3. No message leaves the company unless a role holder has approved it and it has passed the disclosure gate; AI drafts and tracks, and approves nothing ("A message that is not approved, or has not passed the disclosure gate, does not leave").
4. The Product Team delivers the approved message to its own customers; nothing is delivered to them in the team's place ("The Product Team delivers the approved message to its own customers"; policy, point 4).
5. Outside a declared emergency nothing is approved here, and a team's own customer messages stay the team's ("Outside a declared emergency nothing is approved here").
6. Whether to notify a breach is not decided here: it stays the Privacy officer's decision ("Approving a breach notice does not decide whether to notify").
7. The emergency is not declared or closed here, and no dealing with a regulator is conducted here (Enterprise risk declares; the graph relates dealings with regulators to Compliance). No scenario.

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md). `mgmt.not-ready.emergency-not-declared`, `mgmt.not-ready.communication-not-approved`, `mgmt.not-ready.communication-not-cleared-at-disclosure-gate`, `mgmt.declined.communication-withheld`, `mgmt.undecided.communication-approver-by-kind`, `mgmt.undecided.communication-correction-or-withdrawal` and `mgmt.undecided.emergency-message-adaptation` exist; `bss.undecided.breach-notice-approval-and-delivery` and `bss.not-ready.notification-decision-not-recorded` are Business Support's; the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An emergency message is asked for and no emergency is declared | `mgmt.not-ready.emergency-not-declared` | Nothing is approved here (guarantee 5) | Waits for Enterprise risk's declaration; a team's own messages stay the team's |
| A breach notice is brought for approval and the breach is not part of a declared emergency | `bss.undecided.breach-notice-approval-and-delivery` | Nothing is approved here | Stops and raises the open question (entry, open question 1) |
| Release is asked for and no role holder has approved the message | `mgmt.not-ready.communication-not-approved` | Nothing leaves the company (guarantee 3) | Takes the draft to approval |
| Release is asked for and the message has not passed the disclosure gate | `mgmt.not-ready.communication-not-cleared-at-disclosure-gate` | Nothing leaves the company (guarantee 3) | Takes it through the gate |
| The approving role holder withholds the message | `mgmt.declined.communication-withheld` | The message is withheld with reasons | Changes the draft and proposes it again, or drops it |
| No rule says who approves an emergency message | `mgmt.undecided.communication-approver-by-kind` | Nothing is released | Stops and raises the open question (entry, open question 3) |
| A breach notice is brought for approval and the Privacy officer has recorded no decision to notify | `bss.not-ready.notification-decision-not-recorded` | No notice is approved as a notification (guarantee 6) | Waits for the Privacy officer's decision in Breach notification |
| Whether to notify a breach is asked of this capability | `mgmt.not-permitted.notification-duty-decided-in-communications` | Nothing is decided (guarantee 6) | Takes it to Breach notification (Business Support) |
| A notice to an authority is brought, and nothing settles whether it is approved here or is a dealing with regulators in Compliance | `mgmt.undecided.authority-notice-in-emergency` | Nothing is approved for an authority | Stops and raises the open question (entry, open question 2) |
| The facts of the emergency or a prepared notice are to come from another domain on no agreed message | `mgmt.undecided.emergency-message-inputs-link-not-agreed` | Nothing is drafted on facts received on an unrecorded link | Stops and raises the open question (entry, open question 4) |
| A message is to be delivered to a Product Team's customers in the team's place | `mgmt.not-permitted.emergency-delivery-in-team-place` | Nothing is delivered to the team's customers here (guarantee 4) | Passes the approved message to the team |
| A Product Team needs to adapt the approved message | `mgmt.undecided.emergency-message-adaptation` | The approved message stands as approved | Stops and raises the open question (entry, open question 7) |
| A released message is to be corrected or withdrawn as facts change | `mgmt.undecided.communication-correction-or-withdrawal` | The message stays as released | Stops and raises the open question (entry, open question 8) |
| The record of what was said is asked for and none is kept for the emergency | `mgmt.not-found.emergency-message-record-not-found` | Nothing is returned as said | Checks whether any message was approved |

## Rules enforced

- `mgmt:catalog/policy/outside-communications-in-the-corporations-name`: preconditions 1 to 3, guarantees 1, 4 and 5, the `not-permitted.emergency-delivery-in-team-place` error.
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: precondition 2 and guarantee 3.
- Guarantee 3's approval and precondition 3 rest on the graph's mode reason (candidate).
- Precondition 4 and guarantee 6 rest on Business Support's Breach notification entry and contract (the decision is the Privacy officer's).
- No external constraint is enforced: no law on breach notices is in the RAG.

## Related capabilities

Edges to capabilities of `bss:journey/personal-data-breach-notification` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Emergency communications coordination | requires | Outbound disclosure compliance check (`mgmt:capability/outbound-disclosure-compliance-check`) | Precondition 2: a message leaves only once it has passed the disclosure gate, whose Compliance half is that check (both at stage 4) |
| Breach notification (`bss:capability/breach-notification`) | precedes | Emergency communications coordination | Notices are prepared after the Privacy officer's decision (stages 2 to 4) and approved here when the breach is part of a declared emergency. Not `requires`: the approval also covers messages that are not breach notices |
| Emergency communications coordination | precedes | Regulator relationship management (`mgmt:capability/regulator-relationship-management`) | Stage 4 before stage 5, "Delivery of notices and record of what was sent". Order only: who delivers to an authority is open |

No edge to Support request handling (`pt:capability/support-request-handling`, stage 3): no source links them in this journey.

## Links

- Capability entry: [`../capabilities/emergency-communications-coordination.md`](../capabilities/emergency-communications-coordination.md)
- Specification: [`../specifications/emergency-communications-coordination.feature`](../specifications/emergency-communications-coordination.feature)
- Rules: [`../policies/outside-communications-in-the-corporations-name.md`](../policies/outside-communications-in-the-corporations-name.md), [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md)
- Decisions: Management domain map, Decisions from review, "Who coordinates and approves what Durion says outside during a declared emergency?"; Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?"
- Cross-domain contracts it relies on: [`brand-corporate-communications-to-customer-support-emergency-messages`](brand-corporate-communications-to-customer-support-emergency-messages.md) (written with Corporate communications as its source capability; entry, open question 6). The row "Enterprise risk to Brand & corporate communications, Declared emergencies" is owned on the Enterprise risk side and has no contract yet. No row carries the facts from Security operations & incident response, the notices from Privacy & data protection, or the messages to and from Compliance's check.

## Open questions

1. Outside a declared emergency, and for notices to authorities (entry, open questions 1 and 2).
2. Who approves, and how the two halves of the disclosure gate combine (entry, open questions 3 and 5).
3. No row brings the inputs or carries the approved notice back (entry, open question 4).
4. The overlap with Corporate communications, which states guarantee 4's outcome too (entry, open question 6).
5. Guarantee 7 has no scenario.
6. Needs agreement from `bss-data-management-security` (breach notices and the decision to notify), `mgmt-risk-compliance` (declaration, the obligations check, dealings with regulators) and `pt-customer-experience` (delivery to the team's customers).

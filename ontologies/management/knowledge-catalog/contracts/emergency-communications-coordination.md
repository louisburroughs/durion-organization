---
id: mgmt:catalog/contract/emergency-communications-coordination
status: accepted
steward: mgmt:role/brand-communications-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 7)
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-048)
---

# Emergency communications coordination: capability contract

Promises every outside audience, and the corporation, that during a declared emergency what Durion says outside was coordinated and approved by a role holder and passed the disclosure gate before it left; promises a Product Team that it still delivers the approved message to its own customers and that nothing is approved for it outside a declared emergency. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That an emergency is declared | A fact about the emergency | Enterprise risk (context-map row "Declared emergencies") | no | always |
| *Proposed.* The facts of the emergency | What happened, as far as known. In this journey: the facts and scope of a security incident involving personal data | Enterprise risk; Security operations & incident response (Business Support; graph, "source of the facts"). Open: no row from Business Support (entry, open question 4) | no (facts about an incident, not about named people) | always |
| That the message has passed the disclosure gate | The outcome of the check against the disclosure policy (Governance) and against obligations (Compliance) | Governance (`mgmt:capability/disclosure-policy`), whose one decision takes Compliance's check (`mgmt:capability/outbound-disclosure-compliance-check`) as an input (Strategy & Governance 10). Open: no row to Compliance | no | before release |
| The approval, or the decision to withhold | A role holder's decision. *Proposed:* Open: who approves (entry, open question 3) | *Proposed:* Brand and communications steward; Chief executive officer (graph) | no | before release |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted messages per audience | Drafts prepared with AI help; never a release | The approving role holder; the disclosure gate | no |
| The approved outside message | What Durion says outside about the emergency, for one audience | Customer support (Product Team), on the row "Approved outside messages in a declared emergency"; other outside audiences (external parties; Open: which, and which channel) | no |
| *Proposed.* The withholding with reasons | That a message is not released, and why | The role or subdomain that brought it | no |
| The record of what was said | Which message went to which audience, *Proposed:* approved by which role, and when | Brand & corporate communications, for the review of the emergency | no |

## Preconditions

1. Enterprise risk has declared an emergency ("In a declared emergency, what Durion says outside is coordinated and approved for every audience"; policy, point 3).
2. For release: the message has passed the disclosure gate ("A message that is not approved, or has not passed the disclosure gate, does not leave"; policy, point 5; disclosure gate policy, point 2).
3. For release: a role holder has approved the message (same scenario).
4. The message is a public message. A breach notice is approved in Privacy & data protection (Business Support), not here (Data Management & Security 7).

## Guarantees

1. In a declared emergency, what Durion says to every outside audience is coordinated and approved in Brand & corporate communications ("In a declared emergency, what Durion says outside is coordinated and approved for every audience").
2. A record of what was said, and to which audience, is kept for the review of the emergency (same scenario; outcome of `mgmt:journey/emergency-communications`).
3. No message leaves the company unless a role holder has approved it and it has passed the disclosure gate; *Proposed:* AI drafts and tracks, and approves nothing ("A message that is not approved, or has not passed the disclosure gate, does not leave").
4. The Product Team delivers the approved message to its own customers; nothing is delivered to them in the team's place ("The Product Team delivers the approved message to its own customers"; policy, point 4).
5. Outside a declared emergency nothing is approved here, and a team's own customer messages stay the team's ("Outside a declared emergency nothing is approved here").
6. Whether to notify a breach, and the approval of a breach notice to an authority or to individuals, are not here: both sit in Privacy & data protection, and a notice to an authority goes on the Data protection authorities row. Only public messages are approved here (Data Management & Security 7).
7. The emergency is not declared or closed here, and no dealing with a regulator is conducted here (Enterprise risk declares; the graph relates dealings with regulators to Compliance) (entry, description).
8. In a declared emergency the approved outside message governs: a Product Team delivers it as approved, and a change or addition is a new message that leaves only once approved here and cleared at the disclosure gate ("The approved outside message governs in an emergency"; Strategy & Governance 10; Confirmation 16 of the second open register).

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md). `mgmt.not-ready.emergency-not-declared`, `mgmt.not-ready.communication-not-approved`, `mgmt.not-ready.communication-not-cleared-at-disclosure-gate`, `mgmt.declined.communication-withheld`, `mgmt.undecided.communication-approver-by-kind`, and `mgmt.undecided.communication-correction-or-withdrawal` exist; the others are new with this contract. `mgmt.undecided.emergency-message-adaptation` is no longer raised: in an emergency the approved outside message governs (Strategy & Governance 10; guarantee 8), and it is retired under Confirmation 16 of the second open register (10 December 2026). Data Management & Security 7 settled where breach notices are approved (Privacy & data protection), so the undecided codes about breach-notice approval and delivery, the notification decision and the authority notice in an emergency are not used here and are not cited (open register mgmt-048; retiring them is for the owning team's vocabulary under the rule of mgmt-099).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An emergency message is asked for and no emergency is declared | `mgmt.not-ready.emergency-not-declared` | Nothing is approved here (guarantee 5) | Waits for Enterprise risk's declaration; a team's own messages stay the team's |
| Release is asked for and no role holder has approved the message | `mgmt.not-ready.communication-not-approved` | Nothing leaves the company (guarantee 3) | Takes the draft to approval |
| Release is asked for and the message has not passed the disclosure gate | `mgmt.not-ready.communication-not-cleared-at-disclosure-gate` | Nothing leaves the company (guarantee 3) | Takes it through the gate |
| *Proposed.* The approving role holder withholds the message | `mgmt.declined.communication-withheld` | The message is withheld with reasons | Changes the draft and proposes it again, or drops it |
| *Proposed.* No rule says who approves an emergency message | `mgmt.undecided.communication-approver-by-kind` | Nothing is released | Stops and raises the open question (entry, open question 3) |
| Whether to notify a breach, or the approval of a breach notice (to an authority or to individuals), is asked of this capability | `mgmt.not-permitted.notification-duty-decided-in-communications` | Nothing is decided or approved (guarantee 6) | Takes it to Breach notification (Business Support) |
| *Proposed.* The facts of the emergency or a prepared notice are to come from another domain on no agreed message | `mgmt.undecided.emergency-message-inputs-link-not-agreed` | Nothing is drafted on facts received on an unrecorded link | Stops and raises the open question (entry, open question 4) |
| A message is to be delivered to a Product Team's customers in the team's place | `mgmt.not-permitted.emergency-delivery-in-team-place` | Nothing is delivered to the team's customers here (guarantee 4) | Passes the approved message to the team |
| A Product Team's change or addition to the approved message is to be released | `mgmt.not-ready.communication-not-approved` | The approved message governs and stands as approved; the changed text does not leave (guarantee 8) | Brings the change here as a new draft for approval and the disclosure gate |
| *Proposed.* A released message is to be corrected or withdrawn as facts change | `mgmt.undecided.communication-correction-or-withdrawal` | The message stays as released | Stops and raises the open question (entry, open question 8) |
| *Proposed.* The record of what was said is asked for and none is kept for the emergency | `mgmt.not-found.emergency-message-record-not-found` | Nothing is returned as said | Checks whether any message was approved |

## Rules enforced

- `mgmt:catalog/policy/outside-communications-in-the-corporations-name`: preconditions 1 to 3, guarantees 1, 4 and 5, the `not-permitted.emergency-delivery-in-team-place` error.
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: precondition 2 and guarantee 3.
- Guarantee 3's approval and precondition 3 rest on the accepted specification's scenario "A message that is not approved, or has not passed the disclosure gate, does not leave".
- Precondition 4 and guarantee 6 rest on Business Support's Breach notification entry and contract and on Data Management & Security 7 (the decision and the notices are Privacy & data protection's).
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

1. Settled by Data Management & Security 7: breach notices, inside or outside a declared emergency, are approved in Privacy & data protection, and notices to authorities go on the Data protection authorities row.
2. Who approves, and in which order the disclosure gate and the approval come (entry, open questions 3 and 5). How the gate combines the two checks is settled (Strategy & Governance 10).
3. No row brings the inputs or carries the approved notice back (entry, open question 4).
4. *Settled* (The Board, second confirmation cycle, C-24; Q-141): this capability is the one emitter of the approved emergency message, delivered by `pt:capability/incident-intake-and-reporting`; Corporate communications no longer emits it.
5. Needs agreement from `bss-data-management-security` (breach notices and the decision to notify), `mgmt-risk-compliance` (declaration, the obligations check, dealings with regulators) and `pt-customer-experience` (delivery to the team's customers).

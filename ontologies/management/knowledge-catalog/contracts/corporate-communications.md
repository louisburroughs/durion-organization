---
id: mgmt:catalog/contract/corporate-communications
status: accepted
steward: mgmt:role/brand-communications-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/corporate-communications
graph_nodes: [mgmt:capability/corporate-communications]
sources:
  - mgmt:catalog/capability/corporate-communications
  - mgmt:catalog/specification/corporate-communications
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/contract/disclosure-policy
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 9, Strategy & Governance 10)
---

# Corporate communications: capability contract

Promises outside audiences, and the corporation, that what is said in Durion's name was approved by a role holder and passed the disclosure gate before it left the company; and promises a Product Team that in a declared emergency the outside message it delivers is the approved one. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter to communicate | What is to be said in the corporation's name, and to which outside audience | The subdomain whose matter it is. In `mgmt:journey/product-sale-or-spin-off`: Product portfolio management (the sale or spin-off of a product). *Proposed:* Open: no context-map row from another domain (entry, open question 7) | *Proposed:* Open: depends on the matter (entry, open question 6) | always |
| That the communication has passed the disclosure gate | The outcome of the check against the disclosure policy and against obligations | Governance (`mgmt:capability/disclosure-policy`); Compliance (`mgmt:capability/outbound-disclosure-compliance-check`). One decision in Disclosure policy, with Compliance's check as an input (Strategy & Governance 10) | no | before release |
| The approval, or the decision to withhold | A role holder's decision. *Proposed:* Open: who approves which kind of message | Brand & corporate communications; the Chief executive officer for statements (`mgmt:role/brand-communications-steward`; `mgmt:role/chief-executive-officer`) | no | before release |
| That an emergency is declared | A fact about the emergency | Enterprise risk (context-map row "Declared emergencies") | no | for an emergency message |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted communication | A draft; never a release | The approving role holder; the disclosure gate | Open (as the matter) |
| The released communication | What was said in the corporation's name, to which audience | The outside audience (external party; *Proposed:* Open: which channel) | Open (as the matter) |
| The withholding with reasons | That the communication is not released, and why | The subdomain whose matter it is | no |
| The approved outside message in a declared emergency | What Durion says outside about the emergency. Passed to the team by emergency communications coordination (`mgmt:event/emergency-communications-coordination/emergency-message-approved`), the one emitter; this capability no longer emits its own event (The Board, second confirmation cycle, C-24; Q-141) | Customer support (Product Team; `pt:capability/incident-intake-and-reporting`), which delivers it to its own customers (context-map row) | no |

## Preconditions

1. There is a matter to say in the corporation's name to an outside audience; it is not a communication under a product brand (policy, points 1 and 2).
2. For release: a role holder has approved the communication ("A drafted communication is not released until it is approved").
3. For release: the communication has passed the disclosure gate (`mgmt:capability/disclosure-policy`; "A communication that has not passed the disclosure gate is not released").
4. For an emergency message: Enterprise risk has declared the emergency ("In a declared emergency the Product Team delivers the approved outside message to its own customers").

## Guarantees

1. A communication released in the corporation's name was approved by a role holder before it left the company ("An approved communication that has passed the disclosure gate is released"; "A drafted communication is not released until it is approved").
2. A communication that has not passed the disclosure gate does not leave the company ("A communication that has not passed the disclosure gate is not released").
3. A communication ends released, or withheld with reasons ("A communication that is not approved is withheld with reasons"; journey outcome).
4. A communication under a product brand is not made here; it stays with the Product Team (policy, point 2). No scenario.
5. In a declared emergency the approved outside message reaches the Product Team once, from emergency communications coordination, and delivery to the team's own customers stays the team's ("In a declared emergency the Product Team delivers the approved outside message to its own customers"; C-24, Q-141: one emitter).
6. The communication decides nothing about its matter: it does not decide, sign or close a sale. No scenario.
7. A notice about a company-level transaction or a product sale may be prepared during negotiation and is sent only after signature; nothing is announced before signature (Strategy & Governance 9).
8. The disclosure gate gives one decision in Disclosure policy, with Compliance's check as an input, and the communication is released only on it (Strategy & Governance 10).

## Error behaviour

Codes with the prefix `mgmt` are defined in the Management Team's [`errors.md`](errors.md). `mgmt.not-ready.transaction-not-signed-before-announcement` is added by Strategy & Governance 9 and replaces `mgmt.undecided.sale-announcement-timing`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Release is asked for and no role holder has approved the communication | `mgmt.not-ready.communication-not-approved` | Nothing leaves the company (guarantee 1) | Takes the draft to approval |
| Release is asked for and the communication has not passed the disclosure gate | `mgmt.not-ready.communication-not-cleared-at-disclosure-gate` | Nothing leaves the company (guarantee 2) | Takes it through the gate (disclosure policy; Compliance's check) |
| The approving role holder decides the communication is not to be released | `mgmt.declined.communication-withheld` | The communication is withheld with reasons (guarantee 3) | Changes the draft and proposes it again, or drops it. *Proposed:* Open: what else follows |
| The communication is under a product brand | `mgmt.not-permitted.product-brand-communication` | Nothing is drafted here (guarantee 4) | The Product Team communicates under its own brand |
| An emergency message is asked for and no emergency is declared | `mgmt.not-ready.emergency-not-declared` | No message is passed to a team as approved | Waits for Enterprise risk's declaration; a team's own customer messages stay the team's |
| *Proposed.* No rule says who approves this kind of message | `mgmt.undecided.communication-approver-by-kind` | Nothing is released | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The channel or the audience for the release is needed and not decided | `mgmt.undecided.communication-channel-and-audience` | Nothing is assumed | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A released communication is to be corrected or withdrawn | `mgmt.undecided.communication-correction-or-withdrawal` | The communication stays as released | Stops and raises the open question (entry, open question 5) |
| A notice about a transaction or a product sale is to be sent before signature | `mgmt.not-ready.transaction-not-signed-before-announcement` | Nothing is released before signature (guarantee 7) | Waits for signature; the notice can be prepared meanwhile |
| *Proposed.* A communication is asked about and none is recorded | `mgmt.not-found.communication-not-found` | Nothing is returned | Checks whether the matter was brought |

## Rules enforced

- `mgmt:catalog/policy/outside-communications-in-the-corporations-name`: precondition 1, precondition 4, guarantees 4 and 5.
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: precondition 3 and guarantee 2.
- Guarantee 1 rests on decided scenarios.
- No external constraint is enforced: no law on public statements is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/product-sale-or-spin-off`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Corporate communications | requires | Disclosure policy (`mgmt:capability/disclosure-policy`) | Precondition 3: a communication is released only when it has passed the disclosure gate, whose Governance half is the check against the disclosure policy (both in stage 7) |
| Corporate communications | requires | Product sale and spin-off (`mgmt:capability/product-sale-and-spin-off`) | The sale is decided and led from stage 1; it is announced in stage 7, after signature: nothing is announced before signature (Strategy & Governance 9; the graph's edge). Retyped from "Product sale and spin-off precedes" (contract-tables review, 13 December 2026) |

The edge to Above-limit contract signature (this capability `requires` it) is in that capability's contract.

## Links

- Capability entry: [`../capabilities/corporate-communications.md`](../capabilities/corporate-communications.md)
- Specification: [`../specifications/corporate-communications.feature`](../specifications/corporate-communications.feature)
- Rules: [`../policies/outside-communications-in-the-corporations-name.md`](../policies/outside-communications-in-the-corporations-name.md), [`../policies/disclosure-gate-for-what-leaves-the-company.md`](../policies/disclosure-gate-for-what-leaves-the-company.md)
- Decisions: Management domain map, Decisions from review: "Who owns the corporate brand and corporate communications?"; "Who coordinates and approves what Durion says outside during a declared emergency?"
- Cross-domain contracts it relies on: [`brand-corporate-communications-to-customer-support-emergency-messages`](brand-corporate-communications-to-customer-support-emergency-messages.md). The row "Enterprise risk to Brand & corporate communications, Declared emergencies" is owned on the Enterprise risk side and has no contract yet.

## Open questions

1. Whether approval and release are one step or two. The journey has them as stages 3 and 4, so the operations keep them apart; no source says a release needs anything beyond the approval and the gate.
2. In which order approval and the disclosure gate come. The journey puts the gate (stage 2) before approval (stage 3); the scenarios need both before release and fix no order.
3. Guarantees 4 and 6 have no scenario.
4. Who approves which kind of message, the channel and correction (entry, open questions 1, 4 and 5). The timing of a sale's announcement is settled (Strategy & Governance 9).
5. Outside audiences are external parties, which connect through an anti-corruption layer; the context map names none for the public or the press under Brand & corporate communications.

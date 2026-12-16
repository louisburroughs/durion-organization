---
id: mgmt:catalog/contract/brand-corporate-communications-to-customer-support-emergency-messages
status: accepted
steward: mgmt:role/brand-communications-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/brand-corporate-communications
  to: pt:subdomain/customer-support
  carries: "Approved outside messages in a declared emergency, which the team delivers to its own customers"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/brand-corporate-communications
  - pt:subdomain/customer-support
  - mgmt:capability/emergency-communications-coordination
sources:
  - "ontologies/management/domain-models/context-map.md (section 3, Other Durion teams: Product Teams and Brand & corporate communications; section 1, Enterprise risk to Brand & corporate communications)"
  - ontologies/product-team/domain-models/context-map.md (Management Team, Customer support row)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who coordinates and approves what Durion says outside during a declared emergency?")
  - mgmt:catalog/capability/corporate-communications
  - mgmt:catalog/contract/corporate-communications
  - mgmt:catalog/capability/emergency-communications-coordination
  - mgmt:catalog/specification/emergency-communications-coordination
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 10)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - mgmt:catalog/contract/emergency-communications-coordination
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-24)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-141)
---

# Approved outside messages in a declared emergency: cross-domain contract

Promises a Product Team that, in a declared emergency, the outside message it delivers to its own customers has been approved in Brand & corporate communications, and that delivery to its customers stays the team's. Outside a declared emergency this contract carries nothing: a team's own customer messages are the team's.

## Context-map link realized

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Product Teams | Brand & corporate communications | Approved outside messages in a declared emergency, which the team delivers to its own customers | Out to the team |

Shown in [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 3) and in [`ontologies/product-team/domain-models/context-map.md`](../../../product-team/domain-models/context-map.md), which names the receiving subdomain: "Customer support | Approved outside messages in a declared emergency, which the team delivers to its own customers | Into the Product Team". The two maps word what flows the same way.

## Owner

Brand & corporate communications subdomain, Strategy & Governance domain, Management Team. It owns the approved message. Customer support (Product Team) is its customer and owns the delivery to the team's customers. A subdomain says where the responsibility lives; the accountable role is a separate question.

One emitter and one deliverer (The Board, second confirmation cycle, C-24; Q-141): the source capability is `mgmt:capability/emergency-communications-coordination`, which emits `mgmt:event/emergency-communications-coordination/emergency-message-approved`; `mgmt:capability/corporate-communications` emits nothing on this link. In Customer support, `pt:capability/incident-intake-and-reporting` delivers the approved message (operation `issue-emergency-message`); `pt:capability/support-request-handling` does not.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The approved outside message | What Durion says outside about the emergency, approved for every outside audience | no | When an emergency is declared and the message is approved in emergency communications coordination (its contract, guarantee 8) |
| *Proposed.* A change to the approved message | A fact about the message | no | Open (open question 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as needed from the Product Team on this link | Open: whether the team says what its customers need to hear, or confirms delivery (open question 1) | no | Open |

## Permitted interactions

Kind of interface: a published constraint with help to meet it, limited to a declared emergency by a recorded decision (Management domain map, Decisions from review, "Who coordinates and approves what Durion says outside during a declared emergency?"). It is not a routine approval gate: outside a declared emergency the team's messages to its own customers need no approval from the Management Team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Brand & corporate communications | Coordinate and approve what Durion says outside during a declared emergency, for every outside audience | Deliver to a Product Team's customers in the team's place; approve a team's customer messages outside a declared emergency |
| Customer support (Product Team) | Deliver the approved message to its own customers; bring a change or addition back to Brand & corporate communications as a new draft | Change or add to the approved message on its own: the approved outside message governs (Strategy & Governance 10) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Declared emergency | Management glossary | An emergency Enterprise risk has declared (Management domain map) |
| Approved outside message | Management glossary | Wording of the context-map row |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A message is asked for as an emergency message and no emergency is declared | `mgmt.not-ready.emergency-not-declared` | The team's own customer messages stay the team's |
| A message is passed to the team that has not been approved | `mgmt.not-ready.communication-not-approved` | The team waits for the approved message |
| The team's change or addition to the approved message is to be delivered before it is approved | `mgmt.not-ready.communication-not-approved` | The approved message governs; the team delivers it as approved and brings the change back as a new draft (Strategy & Governance 10) |

## Links

- Capability contracts on each side: Brand & corporate communications: [`emergency-communications-coordination`](emergency-communications-coordination.md) (no longer [`corporate-communications`](corporate-communications.md), C-24). Customer support (Product Team): `pt:catalog/contract/incident-intake-and-reporting`.
- Specifications: [`../specifications/emergency-communications-coordination.feature`](../specifications/emergency-communications-coordination.feature)
- Rules: [`../policies/outside-communications-in-the-corporations-name.md`](../policies/outside-communications-in-the-corporations-name.md)
- Decisions: Management domain map, Decisions from review, "Who coordinates and approves what Durion says outside during a declared emergency?".

## Open questions

1. Whether anything flows back from the team (what its customers are asking, that the message was delivered). The row is one-way.
2. How a change to an approved message reaches the team.
3. *Settled* (Strategy & Governance 10: in an emergency the approved outside message governs; Confirmation 16 of the second open register, 10 December 2026): the team does not adapt the approved message on its own; a change comes back as a new draft. `mgmt.undecided.emergency-message-adaptation` is retired (Q-141, confirmed by The Board in the second confirmation cycle). The Product Team's contracts follow it (`support-request-handling`, guarantee 5; `incident-intake-and-reporting`, guarantee 7).
4. The Business Support and Technical Teams have no such row; whether they speak outside in a declared emergency is not recorded.

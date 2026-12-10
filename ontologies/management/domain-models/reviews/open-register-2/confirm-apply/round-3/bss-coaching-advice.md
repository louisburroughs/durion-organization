---
id: mgmt:review/open-register-2-confirm-round-3-bss-coaching-advice
status: draft
owner: bss-coaching-advice
---

# Round 3: `bss-coaching-advice`

## Q-049: typed `requires` edges for facilitation, escalation and product handover (R3-3)

There is no round-3 candidate wording for this item, so this file gives an answer, not consent. The answer covers only the edge that starts or ends at `bss:capability/consensus-facilitation` (Consensus facilitation & escalation support). It gives information on the request-side edge and stands aside on the product-handover edge.

### 1. `bss:capability/consensus-facilitation` and `pt:capability/deadlock-escalation`

**Proposal** (the edge type is a choice; no decision names it):

- Add `pt:capability/deadlock-escalation` **`requires`** `bss:capability/consensus-facilitation`. The direction follows `ontologies/_schemas/README.md` ("`requires`: prerequisite: needs the target first"): escalation needs facilitation to have been tried first. Suggested `props.basis`: "Business Support decisions steward survey, Coaching & Advice 1; Management decisions steward survey, Strategy & Governance 7; pt:catalog/contract/deadlock-escalation precondition 3".
- Remove the existing `bss:capability/consensus-facilitation` `precedes` `pt:capability/deadlock-escalation` edge (Business Support graph, basis "Management domain map, Decisions from review, 5 December 2026"). The `requires` edge implies the order, so keeping both would record the same thing twice.
- Where the edge sits: in the graph of the source node's team (the Product Team graph). **Needs agreement from `pt-management`** (owner of Consensus decisions & escalation) and from `pt-product-development`, who also answers Q-049.

Why `requires` now fits: the precondition holds for **every** matter, no longer only for a hiring decision. Business Support decisions steward survey, Coaching & Advice 1: "Every matter a team cannot settle by consensus goes first to consensus facilitation ... then to escalation to Governance". The Product Team contract already enforces it as a precondition (`pt:catalog/contract/deadlock-escalation` precondition 3, failure `pt.not-ready.consensus-facilitation-not-tried`). The relation is therefore a prerequisite and not only a sequence. Its row 115 already says "whether it becomes `requires` is left for the steward".

Limits on what the edge means (all taken from recorded decisions; none is new):

- It requires that facilitation was **tried**, not that it succeeded. Escalation follows when facilitation has failed (Strategy & Governance 7).
- It does not cover a reserved matter, which "is referred, not escalated" (Strategy & Governance 7). Whether such a referral passes through `deadlock-escalation` at all stays open question 8 of that contract (`pt.undecided.escalation-without-failed-consensus`, Q-046). The edge does not settle it.
- It makes no other earlier step a prerequisite. Direct discussion, renegotiation, conflict coaching and `bss:capability/escalation-readiness-guidance` stay information only (Coaching & Advice 1), so none of them gets a `requires` edge.

### 2. `pt:capability/facilitation-and-mediation-requests` and `pt:capability/deadlock-escalation`

**Information for the owners, not a position** (the source capability is the Product Team's): from Coaching & Advice's side, the existing `precedes` edge is enough, and no `requires` edge is needed.

- The request capability also carries requests for conflict coaching and mediation, which Coaching & Advice 1 makes information only. A `requires` from escalation to the request capability would make those requests look like prerequisites too.
- The binding prerequisite is facilitation tried. Section 1 records it at its source, and the existing `facilitation-and-mediation-requests` `triggers` `bss:capability/consensus-facilitation` edge already links the request to it.

If `pt-management` and `pt-product-development` prefer `requires` here, I do not object, as long as the edge's `basis` names consensus facilitation only and not conflict coaching or mediation.

### 3. `product-handover` and `on-call-and-operating-procedures`

**Stand aside.** This edge is outside Coaching & Advice.

### Objections

None. No policy content is given.

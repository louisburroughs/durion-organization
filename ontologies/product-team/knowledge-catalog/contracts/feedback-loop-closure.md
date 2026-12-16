---
id: pt:catalog/contract/feedback-loop-closure
status: accepted
steward: pt:role/customer-insight-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/feedback-loop-closure
graph_nodes: [pt:capability/feedback-loop-closure]
sources:
  - pt:catalog/capability/feedback-loop-closure
  - pt:catalog/specification/feedback-loop-closure
  - pt:catalog/contract/roadmap-prioritization
  - pt:catalog/contract/feedback-collection-and-consolidation
  - pt:catalog/contract/customer-need-synthesis
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 19)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-046 codes 52 and 56)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (pt4-020, pt4-024)
---

# Feedback loop closure: capability contract

Promises customers who gave feedback that they are told what became of it, what was taken up and what was not, only from the roadmap the team has agreed and only once the Customer insight steward has approved the reply; and promises the team that no proposal it has not agreed is reported to customers. Written for `pt:journey/roadmap-cycle`, stage 9. It states no law. The grouping of inputs and outputs and the name "feedback reply" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The agreed roadmap | The order of improvements the team has agreed by consensus | Product roadmap & improvement; Roadmap steward (graph: "source of the roadmap outcome reported back to customers"; `pt:catalog/contract/roadmap-prioritization`, guarantee 1), on the row "Product roadmap & improvement → Customer feedback & discovery: The roadmap outcome, for closing the loop with the customers who gave the feedback" (open register 3, pt3-046 code 56) | no | always |
| The feedback and stated needs the round considered | What customers raised, and the needs stated from it | Customer feedback & discovery (Feedback collection and consolidation; Customer need synthesis; same subdomain) | Open: as in those contracts | always |
| Who gave the feedback | The customers, and their contacts, who raised it | Customer feedback & discovery, from the sources of the body of feedback (Customer support; Customer success & accounts) | yes; customer contacts; held where the feedback was recorded | always |
| The approval of a reply | Approved or declined | Customer insight steward | no | before a reply is given |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted reply | What a customer is to be told became of its feedback, drafted from the agreed roadmap | Customer insight steward | yes; addressed to a customer contact |
| The feedback reply | The approved reply | Account customers: Customer success partner, for delivery (graph: "Delivery of outcomes to account customers"; same domain). Other customers: through Customer support (steward survey, Product Evolution 19). *Proposed:* Open: no context-map row carries the reply to either (open question 3) | yes, as above |

## Preconditions

1. The team has agreed its roadmap by consensus (scenarios "Customers are told what became of their feedback once the roadmap is agreed" and "A reply rests only on the agreed roadmap"; made true by `pt:capability/roadmap-prioritization` with `pt:capability/consensus-decision-making`).
2. The feedback the reply concerns is in the body of feedback; feedback not yet in it is added through Feedback collection and consolidation before any reply (first scenario; scenario "Feedback not yet in the body of feedback is added before a reply"; `pt:capability/feedback-collection-and-consolidation`; steward survey, Customer Experience 7).
3. *Proposed.* Before a reply is given: the Customer insight steward has approved it (scenario "No reply is given until a person has approved it"; graph mode reason).

## Guarantees

1. Customers whose feedback the round considered are told what was taken up and what was not ("Customers are told what became of their feedback once the roadmap is agreed"; graph description).
2. *Proposed.* No reply is given to a customer until the Customer insight steward has approved it; a drafted reply changes nothing for the customer ("No reply is given until a person has approved it"; rests on the candidate mode).
3. Nothing in a prioritization proposal or an order the team has not agreed is reported to customers as taken up or not taken up ("A reply rests only on the agreed roadmap"; `pt:catalog/contract/roadmap-prioritization`, guarantee 2).
4. An approved reply to an account customer reaches it through the Customer success partner ("Account customers hear the outcome through the Customer success partner"; graph role edge).
5. *Proposed.* A declined reply is not given ("A declined reply is not given").
6. No reply is given about feedback that is not in the body of feedback; such feedback is added there first, so every reply traces to the consolidated record ("Feedback not yet in the body of feedback is added before a reply"; Customer Experience 7).
7. A reply reaches customers through Customer success & accounts and Customer support, and not directly from Customer feedback & discovery ("Customers hear the outcome through Customer success & accounts and Customer support"; steward survey, Product Evolution 19).
8. Feedback the round did not consider gets a reply that it was received and is kept for a later round ("Feedback the round did not consider is acknowledged and kept"; open register 3, pt3-046 code 52).
9. A reply never promises a date, unless the roadmap item is agreed and handed to planning ("A reply promises no date before the item is handed to planning"; same source).
10. A customer who asked not to be contacted gets no reply ("A customer who asked not to be contacted gets no reply"; same source).

It promises nothing about a customer who has left (open question 6), or about whether one reply goes per customer, item or round (open question 5). It changes nothing on the roadmap.

## Error behaviour

`pt.not-ready.roadmap-order-not-agreed`, `pt.not-found.roadmap-not-found` and `pt.not-found.consolidated-feedback-not-found` (proposed in the notes of the run for *Off-boarding a customer*) are reused. `pt.not-ready.feedback-reply-not-approved`, `pt.declined.feedback-reply-not-accepted`, `pt.not-found.feedback-reply-not-found` and `pt.undecided.feedback-reply-content` are new and proposed in the notes. `pt.undecided.roadmap-outcome-handover-not-agreed` is no longer raised here: the row is drawn (open register 4, pt4-020). No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A reply is to be drafted and the team has not agreed the roadmap by consensus | `pt.not-ready.roadmap-order-not-agreed` | Nothing is reported to customers (guarantee 3) | Waits for the team's consensus decision |
| *Proposed.* A reply is to be drafted and the product has no agreed roadmap | `pt.not-found.roadmap-not-found` | Nothing is reported | Has one prioritized and agreed |
| A reply is to be drafted for feedback not held in the body of feedback | `pt.not-found.consolidated-feedback-not-found` | No reply is drafted (guarantee 6) | Has the feedback added to the body of feedback in Feedback collection and consolidation, then drafts the reply |
| *Proposed.* A reply is to be given and the Customer insight steward has not approved it | `pt.not-ready.feedback-reply-not-approved` | It is not given (guarantee 2) | Has the Customer insight steward approve or decline it |
| *Proposed.* The Customer insight steward declines a drafted reply | `pt.declined.feedback-reply-not-accepted` | It is not given (guarantee 5) | Drafts again from the agreed roadmap, or leaves it |
| *Proposed.* A reply is looked for and none exists | `pt.not-found.feedback-reply-not-found` | Nothing is returned | Checks whether a reply was drafted |
| *Proposed.* A reply is for a customer who has left, and no rule says whether or what (narrowed, open register 3, pt3-046 code 52; the other cases are settled by guarantees 8 to 10) | `pt.undecided.feedback-reply-content` | Nothing is said on an assumed rule | Stops and raises the open question (open question 6) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 1 and guarantee 3.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: replies use customer contacts' details; no requirement is published to Customer feedback & discovery.
- Precondition 3 and guarantee 2 rest on the graph's candidate mode and its reason; no catalog rule states them.

## Related capabilities

Edges within `pt:journey/roadmap-cycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Feedback loop closure | requires | Roadmap prioritization (`pt:capability/roadmap-prioritization`) | Precondition 1 holds only because that capability keeps the agreed roadmap (its guarantee 1); stage 6 and 7 before stage 9 |
| Roadmap item handoff (`pt:capability/roadmap-item-handoff`) | precedes | Feedback loop closure | Stage 8 before stage 9. Mere order: no source makes the handoff a condition of a reply |
| Feedback loop closure | requires | Feedback collection and consolidation (`pt:capability/feedback-collection-and-consolidation`) | Precondition 2 holds only because that capability holds the body of feedback; feedback not yet in it is added before a reply (steward survey, Customer Experience 7). Stage 2 before stage 9 |

Not reported: an edge to Consensus decision-making or Team decision record (stage 7); the agreed roadmap reaches this capability as Roadmap prioritization keeps it.

## Links

- Capability entry: [`../capabilities/feedback-loop-closure.md`](../capabilities/feedback-loop-closure.md)
- Specification: [`../specifications/feedback-loop-closure.feature`](../specifications/feedback-loop-closure.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: none recorded for this capability.
- Cross-domain contracts it relies on: none written. The roadmap outcome crosses from Product roadmap & improvement (Product Evolution) into Customer Experience on the row drawn by open register 3 (pt3-046 code 56); Product roadmap & improvement owns that link and no cross-domain contract is written for it yet.

## Open questions

1. Settled (approval round 3): the capability sits in Customer feedback & discovery.
2. Settled: the row "Product roadmap & improvement → Customer feedback & discovery: The roadmap outcome, for closing the loop with the customers who gave the feedback" is drawn (open register 3, pt3-046 code 56), so `pt.undecided.roadmap-outcome-handover-not-agreed` is no longer raised here and is for the steward to retire (open register 4, pt4-020). Still open: no cross-domain contract or event carries the row (`pt-product-evolution` owns it).
3. Settled (steward survey, Product Evolution 19): customers are reached through Customer success & accounts and Customer support. Still open: how customers are split between them, and the context-map rows that carry the reply.
4. Settled (open register 3, pt3-046 code 52): feedback the round did not consider is acknowledged as received and kept for a later round; no date is promised unless the item is agreed and handed to planning (guarantees 8 and 9). What is said of an item held but not scheduled follows the same two rules.
5. Whether one reply goes per customer, per item of feedback or per round.
6. What follows when a customer has left. Whether a former customer may be contacted depends on Business Support's privacy policy (`bss-data-management-security`). A customer who asked not to be contacted gets no reply (guarantee 10). No law is stated on contacting customers (US federal and state law, states not listed; Canada federal and provincial; no source in the RAG).

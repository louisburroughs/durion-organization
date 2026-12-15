---
id: pt:catalog/capability/feedback-loop-closure
status: accepted
steward: pt:role/customer-insight-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/feedback-loop-closure]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer feedback & discovery)
  - ontologies/product-team/domain-models/context-map.md (section 1; section 3, external parties)
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/roadmap-prioritization
  - pt:catalog/contract/feedback-collection-and-consolidation
  - pt:catalog/contract/customer-need-synthesis
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 19)
---

# Feedback loop closure

Telling customers what became of the feedback they gave, including what was and was not taken up. (Graph description; candidate capability, `props.basis: proposal`.)

## Where it sits

Customer feedback & discovery subdomain, Customer Experience domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) The graph marks the capability `basis: proposal`: the domain map describes the subdomain as "Turning questions, complaints and signals into needs for the roadmap" and does not mention reporting back to customers (open question 1). The roadmap outcome it reports comes from Product roadmap & improvement (graph: "source of the roadmap outcome reported back to customers"), on the row "Product roadmap & improvement → Customer feedback & discovery: The roadmap outcome, for closing the loop with the customers who gave the feedback" (open register 3, pt3-046 code 56; open question 2).

## Roles

- Accountable: Customer insight steward (`pt:role/customer-insight-steward`).
- Contributing: Roadmap steward (`pt:role/roadmap-steward`): "Return of roadmap outcomes for reporting back to customers".
- Contributing: Customer success partner (`pt:role/customer-success-partner`): "Delivery of outcomes to account customers".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can draft each reply from roadmap decisions, but telling a customer what was not taken up deserves a person's approval.

## Starts when

The team has agreed its roadmap by consensus and customers gave feedback the round considered. In the journeys:

- *Agreeing the product roadmap* (`pt:journey/roadmap-cycle`), stage 9, "Closing the loop with customers on what was taken up", after the consensus decision (stage 7) and the handoff of roadmap items (stage 8).
- *Turning customer feedback into roadmap needs* (`pt:journey/feedback-to-roadmap`), stage 4, "Report back to customers on the outcome".

## Ends when

Each reply drafted for the customers who gave the feedback has been approved and given to them, through Customer success & accounts (the Customer success partner for account customers) and Customer support, or has been declined and not given (steward survey, Product Evolution 19).

## Exceptions

Settled by the sources:

- A reply is to be given before a person has approved it. It is not (graph mode reason; *Proposed* reading: every reply, since the mode puts every command behind an approval, not only replies on what was not taken up).
- A reply is to rest on a prioritization proposal or an order the team has not agreed. It does not: a proposed order is never the roadmap until the team has agreed it (`pt:catalog/contract/roadmap-prioritization`, guarantee 2; [consensus, not voting](../invariants/consensus-not-voting.md)).
- A reply is to be given about feedback that is not in the body of feedback. It is not: feedback loop closure requires feedback collection and consolidation, and such feedback is added to the body of feedback before the team replies (Decisions from review, steward survey, Customer Experience 7).

- A reply reaches customers through Customer success & accounts and Customer support, not directly from Customer feedback & discovery (steward survey, Product Evolution 19).
- Feedback the round did not consider gets a reply that it was received and is kept for a later round; a reply never promises a date unless the roadmap item is agreed and handed to planning; a customer who asked not to be contacted gets no reply (open register 3, pt3-046 code 52, settled by consent, 10 December 2026).

Not settled; each is an open question:

- How the two subdomains split customers between them, and the context-map rows that carry the reply to them.
- A customer who gave feedback is no longer a customer.

## Rules it depends on

- [Consensus, not voting](../invariants/consensus-not-voting.md) (draft): the outcome reported is the team's agreed roadmap.
- [Privacy requirements are published once, for every team, with help to meet them](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): replies use customer contacts' details; the policy states no requirement and no law, and neither does this entry.
- That a person approves each reply rests on the graph's candidate mode only; no rule in a catalog states it.

Jurisdiction: replying to customers uses customer contacts' details and may be a communication with them. Whether any law bears on it (US federal law and the law of the US states involved, which are not listed; then Canada, federal and provincial) is not stated here, because the RAG holds no source for it.

## Used by

- `pt:journey/roadmap-cycle` (*Agreeing the product roadmap*), stage 9.
- `pt:journey/feedback-to-roadmap` (*Turning customer feedback into roadmap needs*), stage 4.

## Specification

[`../specifications/feedback-loop-closure.feature`](../specifications/feedback-loop-closure.feature)

## Contract

[`../contracts/feedback-loop-closure.md`](../contracts/feedback-loop-closure.md) (draft)

## Open questions

1. Whether reporting back to customers sits in Customer feedback & discovery; the capability is a proposal and the domain map's wording of the subdomain does not mention it.
2. Settled: the row carrying the roadmap outcome from Product roadmap & improvement to Customer feedback & discovery is drawn (open register 3, pt3-046 code 56), and `pt.undecided.roadmap-outcome-handover-not-agreed` is no longer raised (open register 4, pt4-020). Still open: no cross-domain contract or event carries it; `pt-product-evolution` owns that link.
3. How customers are reached. Settled (Product Evolution 19): through Customer success & accounts ("renewals, reviews") and Customer support ("support requests"), not directly. Still open: how customers are split between the two, and the graph names the Customer success partner for account customers only.
4. Settled (open register 3, pt3-046 code 52): unconsidered feedback is acknowledged and kept; no date is promised before the item is handed to planning.
5. Whether one reply per customer, per item of feedback or per round, and who is told when feedback came from many customers.
6. What follows when a customer has left (`pt.undecided.feedback-reply-content`, narrowed to this case); it depends on Business Support's privacy policy. A customer who asked not to be contacted gets no reply (settled, pt3-046 code 52).

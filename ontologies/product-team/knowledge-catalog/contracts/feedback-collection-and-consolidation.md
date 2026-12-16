---
id: pt:catalog/contract/feedback-collection-and-consolidation
status: accepted
steward: pt:role/customer-insight-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/feedback-collection-and-consolidation
graph_nodes: [pt:capability/feedback-collection-and-consolidation]
sources:
  - pt:catalog/capability/feedback-collection-and-consolidation
  - pt:catalog/specification/feedback-collection-and-consolidation
  - pt:catalog/contract/customer-off-boarding
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-140)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-023, pt3-024)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (pt4-024)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-26)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-054)
---

# Feedback collection and consolidation: capability contract

Promises Customer need synthesis and the roles that pass feedback on that questions, complaints and signals from support, accounts and departing customers become one body of feedback, each problem held once with where it came from, and that the body of feedback is evidence that states no need and decides nothing on the roadmap. Written for `pt:journey/customer-off-boarding`, stage 6; the capability's other journeys were read for inputs. It states no law. The grouping of inputs and outputs, the name "body of feedback" (from the graph description: "one body of feedback") and the keeping of each item's source are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Questions and complaints | What customers asked and complained of in support cases | Customer support; Support specialist (context map, section 1, "questions & complaints"; same domain) | *Proposed:* Open: yes where a customer contact or a person is named (open question 3); held in Customer support | when there are any |
| Renewal and expansion signals | What customers say at renewal, in account reviews and about expansion | Customer success & accounts; Customer success partner (context map, section 1, "renewal & expansion signals"; same domain) | *Proposed:* Open, as above; held in Customer success & accounts | when there are any |
| The reasons for leaving | What a departing customer said in the exit conversation | Customer success & accounts (Customer off-boarding, guarantee 7; same domain) | *Proposed:* Open, as above | when the customer gave them |
| The cause of an at-risk account | Why an account was at risk, passed as a customer signal | Customer success & accounts (*Recovering an at-risk account*, stage 5; same domain) | *Proposed:* Open, as above | when there is one |
| *Proposed.* Feedback straight from customers | What a customer tells the team outside support and accounts | External party: customers. Open: no context-map row (open question 2) | Open, as above | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The body of feedback | Each customer problem raised, held once, with the sources it came from | Customer feedback & discovery (held there; Customer need synthesis, same subdomain); Customer insight steward | *Proposed:* Open (open question 3) |
| Feedback evidence on a delivered improvement | What the body of feedback holds about one improvement under review, aggregated and anonymised (*Proposed* name; open register 3, pt3-024; open register 4, pt4-024) | Product roadmap & improvement, for Improvement outcome review only, on [`customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs`](customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md) | no, unless the privacy check (`bss:capability/data-protection-impact-checks`) has been done for that use |

Not an output: the body of feedback for the roadmap. Consolidated feedback reaches Product roadmap & improvement only through stated needs, from Customer need synthesis, on the row "feedback & needs" ([`customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs`](customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md)); the body of feedback stays in Customer feedback & discovery (open register 2, Q-140, confirmed by The Board on 10 December 2026).

## Preconditions

1. An item of feedback has reached Customer feedback & discovery from a source the context map or a recorded hand-over carries: Customer support, Customer success & accounts, or Customer off-boarding (scenarios "Questions, complaints and signals from support and accounts become one body of feedback" and "The reasons a departing customer gives join the body of feedback").
2. For feedback evidence on an improvement: the improvement is under review in Improvement outcome review (Product roadmap & improvement) (scenario "Feedback evidence on an improvement under review is aggregated and names no person"; open register 3, pt3-024).

## Guarantees

1. *Proposed.* Each item that reaches Customer feedback & discovery becomes part of one body of feedback, with where it came from kept ("Questions, complaints and signals from support and accounts become one body of feedback"; graph description; keeping the source is *Proposed*).
2. *Proposed.* A customer problem that arrives from more than one source is held once, with every source it came from ("The same feedback from several sources is held once"; graph mode reason, "deduplicating and merging").
3. The reasons a departing customer gives, once Customer off-boarding has passed them on, are part of the body of feedback and available to Customer need synthesis ("The reasons a departing customer gives join the body of feedback"; `pt:catalog/contract/customer-off-boarding`, guarantee 7).
4. *Proposed.* Consolidation does not wait for a person to approve each item ("Feedback is consolidated without waiting for a person"; rests on the candidate mode). Whether a role reviews afterwards is Open (open question 1).
5. The body of feedback is never given as a stated need or as a decision on the roadmap; stating needs is Customer need synthesis and the roadmap is the team's consensus ("Consolidated feedback is not a stated need and decides nothing on the roadmap"; `pt:catalog/invariant/consensus-not-voting`).
6. Feedback evidence on an improvement goes only to Improvement outcome review, only for the one improvement under review, aggregated and anonymised; it names no person unless the privacy check (`bss:capability/data-protection-impact-checks`) has been done for that use, and it is evidence, not a stated need or a decision ("Feedback evidence on an improvement under review is aggregated and names no person"; open register 3, pt3-024, the Q-140 fallback; open register 4, pt4-024). *Proposed:* "Aggregated" means that each figure the evidence reports draws on at least a minimum number of customers and on at least a minimum number of people, and a figure below either minimum is left out (open register 5, P-26, option A; both minimums are not yet set: for The Board to set, on advice from Data Management & Security; needs evidence: whether US federal or state privacy law, then Canada's, sets a threshold) (scenario "A figure below either minimum is left out of the feedback evidence").

It promises nothing about how long feedback is kept, whether it may name a person, or what is done with a support matter it reveals (open questions 3 to 5).

## Error behaviour

`pt.not-found.consolidated-feedback-not-found`, `pt.declined.feedback-is-not-a-stated-need`, `pt.undecided.customer-feedback-personal-data` and `pt.undecided.feedback-source-not-agreed` are new with this contract and are proposed in the notes. `pt.declined.analysis-findings-are-not-a-decision` exists. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The body of feedback is looked for, for a problem, a source or a period, and nothing is held | `pt.not-found.consolidated-feedback-not-found` | Nothing is returned as feedback | Checks whether the feedback reached Customer feedback & discovery from its source |
| Consolidated feedback is asked for as a stated need for the roadmap | `pt.declined.feedback-is-not-a-stated-need` | It is not given as a need (guarantee 5) | Takes it to Customer need synthesis |
| Consolidated feedback is asked for as a decision on the roadmap | `pt.declined.analysis-findings-are-not-a-decision` | Nothing is decided (guarantee 5) | Takes it to the team's consensus decision on the roadmap |
| *Proposed.* Feedback arrives from a source no context-map row or recorded hand-over carries (for example straight from a customer) | `pt.undecided.feedback-source-not-agreed` | Open: the item is not consolidated on an assumed link | Stops and raises the open question (open question 2) |
| *Proposed.* It must be known whether an item may be held with a person named in it, how long it is kept, or what follows when a customer asks that it not be used | `pt.undecided.customer-feedback-personal-data` | Nothing that names a person is added to the body of feedback on an assumed rule | Stops and raises the open question (open questions 3 and 4) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 5.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: named for the personal-data row; no requirement is published to Customer feedback & discovery.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: feedback is a record the team keeps itself; no period is recorded (open question 4).
- Guarantees 1, 2 and 4 rest on the graph's description and candidate mode; no catalog rule states them.

## Related capabilities

Edges within `pt:journey/customer-off-boarding` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Customer off-boarding (`pt:capability/customer-off-boarding`) | triggers | Feedback collection and consolidation | Both stage 6: when Customer off-boarding records the reasons for leaving and passes them on (its guarantee 7), their consolidation starts (guarantee 3 here) |

Not reported: an edge to Customer off-boarding at stage 7 (confirmation of completion): whether recorded reasons are a condition of completion is open in that contract (its open question 6).

## Links

- Capability entry: [`../capabilities/feedback-collection-and-consolidation.md`](../capabilities/feedback-collection-and-consolidation.md)
- Specification: [`../specifications/feedback-collection-and-consolidation.feature`](../specifications/feedback-collection-and-consolidation.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md), [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: open register 2, Q-140 (consolidated feedback crosses only through stated needs), confirmed by The Board on 10 December 2026 (`ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md`; `BOARD-ANSWERS.md`).
- Cross-domain contracts: [`customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs`](customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md) (written with this contract) carries stated needs, and from this capability only the feedback evidence on an improvement under review (guarantee 6). The rows that bring feedback in ("questions & complaints", "renewal & expansion signals") run inside the Customer Experience domain, which shares one model, so no cross-domain contract is needed for them.

## Open questions

1. Whether a role reviews the body of feedback after it is recorded, and which; the mode reason names no review.
2. Whether customers give feedback to Customer feedback & discovery directly; no context-map row connects them.
3. Whether the body of feedback may name a customer or a person. No privacy requirement is published to the subdomain, and no law is stated (US federal and state law, states not listed; Canada federal and provincial; no source in the RAG).
4. How long feedback is kept, and what follows when a customer asks that what it said not be used.
5. What follows when feedback reveals a support matter, an incident or a complaint not yet with Customer support; no row runs back to Customer support.
6. Whether the reasons for leaving travel on the row "renewal & expansion signals" or a link of their own (inside one domain).
7. Settled (open register 2, Q-140, confirmed by The Board on 10 December 2026): consolidated feedback crosses to Product roadmap & improvement only through stated needs; the event `feedback-consolidated` and the output "The body of feedback, for the roadmap" were dropped. Settled (open register 3, pt3-023 A and pt3-024 B): the Roadmap steward's read stays removed, and the Business analyst (Business analytics, Go-to-Market) no longer reads the body of feedback; an improvement review uses stated needs. Accepted as an optional addition: an event carrying feedback evidence on an improvement, aggregated and anonymised, naming no person unless the privacy check (`bss:capability/data-protection-impact-checks`) is done. Written for the W row pt4-024 (open register 4): output, precondition 2 and guarantee 6 here, the operation `issue-improvement-feedback-evidence` and the event `pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued` on the existing "feedback & needs" contract; the event id is accepted (open register 5, pt5-054, option A) and the operation id stays *Proposed*. What "aggregated" means is settled as draft (open register 5, P-26, option A; guarantee 6), but its two minimums are not yet set. `pt-product-evolution` adds the conditional input and the `consumes` entry on Improvement outcome review (pt5-054).

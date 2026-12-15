---
id: pt:catalog/capability/improvement-outcome-review
status: accepted
steward: pt:role/roadmap-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/improvement-outcome-review]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/roadmap-prioritization
  - pt:catalog/contract/business-analytics-to-product-roadmap-improvement-usage-insights
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 18)
---

# Improvement outcome review

Checking, after an improvement or a new release reaches customers, whether it achieved what the roadmap intended, and feeding the result back into the roadmap (graph description, unchanged in meaning). In the journey *Agreeing the product roadmap* (`pt:journey/roadmap-cycle`) it is stage 4, "Review of earlier improvement outcomes": what earlier improvements achieved is one of the things the next roadmap round is informed by.

The review compares against the measurable intended result every roadmap item states when it is handed on, and it covers product improvements only; a kaizen walk's review sits in Business Support's Team & individual coaching (decisions from the steward survey, Product Evolution 18).

## Where it sits

Subdomain **Product roadmap & improvement** (`pt:subdomain/product-roadmap-improvement`), in the Product Team's **Product Evolution** domain: "Improving the product within its existing scope, informed by strategy, feedback and analysis" (domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to three other subdomains:

- **Business analytics** (Go-to-Market): "source of usage and results after release". Carried by the context-map row "Business analytics | Product roadmap & improvement | usage insights | Usage shapes the roadmap"; its cross-domain contract is [`business-analytics-to-product-roadmap-improvement-usage-insights`](../contracts/business-analytics-to-product-roadmap-improvement-usage-insights.md).
- **Customer feedback & discovery** (Customer Experience): "source of customer feedback on the change". The nearest row is "Customer feedback & discovery | Product roadmap & improvement | feedback & needs | Feedback drives improvement"; whether feedback on one released change is what that row carries is not recorded (open question 4).
- **DevOps** (Product Development): "notice of when the release was deployed". **No context-map row** runs from DevOps to Product roadmap & improvement (open question 3).

## Roles

- **Accountable:** Roadmap steward (`pt:role/roadmap-steward`), whose description includes "reviewing whether improvements achieved what was intended, without authority over members or the final decision".
- **Contributing:** Business analyst (`pt:role/business-analyst`): "Post-release usage and results analysis". Customer insight steward (`pt:role/customer-insight-steward`): "Customer feedback on the released change".
- **In `pt:journey/roadmap-cycle`, stage 4:** Roadmap steward and Business analyst.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led, human-approved**; provider **in-house**. Reason given there: "AI can compare results with what the roadmap intended; a role holder accepts the conclusion before it changes the roadmap."

*Proposed* (shape only): the work is described in two parts, a **drafted outcome conclusion** (the comparison of what the improvement achieved with what was intended, drafted by AI or a person) and the **outcome judgement** (the conclusion once the Roadmap steward has accepted it; the journey's outcome calls it "a recorded judgement of the improvement's effect"). The judgement informs the roadmap; the roadmap itself changes only by the team's consensus, through Roadmap prioritization (see Exceptions).

## Starts when

- A roadmap improvement has been released to customers (trigger of `pt:journey/improvement-outcome-review`); or
- A roadmap round is opened and the outcomes of earlier improvements are reviewed (`pt:journey/roadmap-cycle`, stage 4); or
- A launch is reviewed (`pt:journey/product-launch`, stage 6) or customer feedback on delivered improvements arrives (`pt:journey/feedback-to-roadmap`, stage 5). These two were read for triggers only.

## Ends when

- The Roadmap steward has accepted a conclusion: the outcome judgement is recorded in Product roadmap & improvement and is available to Roadmap prioritization (journey outcome, "fed back into the roadmap"; `pt:journey/improvement-outcome-review`, stage 5, uses Roadmap prioritization and Team decision record).
- Or the Roadmap steward has declined the drafted conclusion: it does not stand and nothing is fed back.

## Exceptions

Settled by the sources:

- **A draft is not the judgement.** Nothing is fed back into the roadmap until the Roadmap steward has accepted the conclusion (graph mode reason, a candidate).
- **The judgement does not change the roadmap by itself.** The roadmap is "a collective decision" (context map, row "team decisions"); an order is the roadmap only by the team's consensus ([Consensus, never voting](../invariants/consensus-not-voting.md)). The judgement is evidence for the next prioritization.
- **An improvement not yet released is not reviewed.** The journey starts when the improvement "has been released to customers".
- **A kaizen walk.** It is not reviewed here; its review sits in Business Support's Team & individual coaching (Product Evolution 18), and `bss:journey/kaizen-gemba-walk` no longer uses this capability at stage 5 (The Board, round 5b, 15 December 2026, G4).
- **The form of the intended result.** One named measure and its source, the baseline at hand-off, the target, when it is checked, and no personal data, only aggregates (third open register P-55, pt3-060, 10 December 2026; draft). An intended result missing a part counts as not stated.
- **Feedback on the change.** It reaches the review only as stated needs, with no person named; the Business analyst does not read the body of feedback (open register 2, Q-140; third open register pt3-024).

Not settled; each is an open question:

- Which evidence beyond the named measure (usage, feedback, support signals) must be present before a conclusion is drafted. (When it is checked is now stated by each item, P-55.)
- How the release reaches the review (no context-map row from DevOps).

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, invariant): the judgement informs the roadmap and never reorders it.
- Recorded statements with no catalog rule entry, not turned into rules here: "Improving the product within its existing scope, informed by strategy, feedback and analysis" (domain map); "The roadmap is a collective decision" (context map).

The approval before the conclusion takes effect is the graph's candidate mode, not a rule.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/roadmap-cycle`, Agreeing the product roadmap | 4, Review of earlier improvement outcomes |
| `pt:journey/improvement-outcome-review`, Reviewing whether an improvement achieved its aim | 4, Assessment of the outcome |
| `pt:journey/product-launch`, Launching a product or major release to market | 6, Launch review |
| `pt:journey/feedback-to-roadmap`, Turning customer feedback into roadmap needs | 5, Customer feedback on delivered improvements |

This draft was written for the first row; the others were read for triggers and inputs only.

## Specification

[`../specifications/improvement-outcome-review.feature`](../specifications/improvement-outcome-review.feature)

## Contract

[`../contracts/improvement-outcome-review.md`](../contracts/improvement-outcome-review.md) (draft)

## Personal data

*Proposed:* the judgement states an improvement's effect across customers and names no customer or person. Whether usage insights or feedback on a change can identify a customer or a person is open on both source links (usage insights cross-domain contract, open question 3). Not reviewed by Data Management & Security. Nothing is stored in this repository.

## Open questions

1. **How the intended result of a roadmap item is expressed.** *Settled (Product Evolution 18; third open register P-55, pt3-060):* five parts, as in Exceptions.
2. **Which evidence must be present before a conclusion is drafted**, and how long after release the review is made. No period or condition is recorded.
3. **No context-map row carries the release from DevOps** to Product roadmap & improvement, though the graph relates the capability to DevOps for "notice of when the release was deployed".
4. **Whether the row "feedback & needs" carries customer feedback on a released change**, or only stated needs (glossary, "Stated need"). Needs agreement from `pt-customer-experience`.
5. **Whether the outcome judgement also informs product health** (row "Product roadmap & improvement | Product succession & continuity | product health"). The graph does not relate this capability to that row.
6. **Whether the team must agree a judgement by consensus**, or only the roadmap change it leads to. The journey's stage 5 uses Team decision record; the mode names one accepting role.
7. **Role question, parked:** who holds the Roadmap steward role is for the Management domain map's open questions.

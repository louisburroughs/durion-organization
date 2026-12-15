---
id: pt:catalog/capability/customer-need-synthesis
status: accepted
steward: pt:role/customer-insight-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/customer-need-synthesis]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer feedback & discovery)
  - ontologies/product-team/domain-models/context-map.md (section 1, row "feedback & needs"; section 2, "Customer Experience → Product Evolution")
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/feedback-collection-and-consolidation
  - pt:catalog/contract/customer-discovery-research
  - pt:catalog/contract/roadmap-prioritization
  - pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
---

# Customer need synthesis

Turning consolidated feedback into stated customer needs that the roadmap can act on. (Graph description; candidate capability, `props.basis: map`.) A stated need is evidence for the roadmap; it orders nothing and decides nothing.

## Where it sits

Customer feedback & discovery subdomain, Customer Experience domain, Product Team: "Turning questions, complaints and signals into needs for the roadmap" (domain map). (A subdomain says where the responsibility lives; it does not act.) Stated needs cross to Product roadmap & improvement (Product Evolution) over the row "feedback & needs" (context map, section 1), a Customer–supplier link between domains ("Feedback and needs shape the roadmap", section 2).

## Roles

- Accountable: Customer insight steward (`pt:role/customer-insight-steward`), "without authority over roadmap decisions" (role description).
- Contributing: Roadmap steward (`pt:role/roadmap-steward`): "Intake of synthesized customer needs for the roadmap".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can draft stated needs from the feedback, but a person should confirm each before the roadmap acts on it.

## Starts when

There is consolidated feedback, or discovery findings, from which needs can be stated. In the journeys:

- *Agreeing the product roadmap* (`pt:journey/roadmap-cycle`), stage 2, "Gathering of customer needs and feedback", beside Feedback collection and consolidation.
- *Turning customer feedback into roadmap needs* (`pt:journey/feedback-to-roadmap`), stages 2 and 3.
- *Researching customer problems* (`pt:journey/customer-discovery-research`), stage 4, "Synthesis of findings" (discovery findings are stated as needs here, not in Customer discovery research: `pt:catalog/capability/customer-discovery-research`, Ends when).
- *Designing the customer experience* (`pt:journey/customer-experience-design`), stage 1.

## Ends when

Each need drafted from the feedback has been confirmed by the Customer insight steward and is a stated need available to Product roadmap & improvement, or has been declined and is not one.

## Exceptions

Settled by the sources:

- A drafted need is to reach the roadmap before a person has confirmed it. It does not (graph mode reason).
- A stated need is asked to order or decide the roadmap. It does not: the roadmap is the team's consensus ([consensus, not voting](../invariants/consensus-not-voting.md)) and the Customer insight steward has no authority over roadmap decisions (role description).
- Discovery findings are asked for as a stated need without synthesis. They are not one (`pt.declined.findings-are-not-a-stated-need`, Customer discovery research contract); they are stated as needs here.

Not settled; each is an open question:

- The Customer insight steward and the Roadmap steward disagree on whether a need is stated rightly.
- A stated need lies beyond the product's existing scope.
- Whether a stated need may name a customer or a person.
- How a stated need is withdrawn or revised when later feedback contradicts it.

## Rules it depends on

- [Consensus, not voting](../invariants/consensus-not-voting.md) (draft): a stated need informs the roadmap and does not decide it.
- [Privacy requirements are published once, for every team, with help to meet them](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): accepted as given; it states no requirement and no law, and neither does this entry.
- That a person confirms each need rests on the graph's candidate mode only; no rule in a catalog states it.

## Used by

- `pt:journey/roadmap-cycle`, stage 2.
- `pt:journey/feedback-to-roadmap`, stages 2 and 3.
- `pt:journey/customer-discovery-research`, stage 4.
- `pt:journey/customer-experience-design`, stage 1.

## Specification

[`../specifications/customer-need-synthesis.feature`](../specifications/customer-need-synthesis.feature)

## Contract

[`../contracts/customer-need-synthesis.md`](../contracts/customer-need-synthesis.md) (draft). Cross-domain: [`customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs`](../contracts/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md) (draft).

## Open questions

1. What a stated need must contain (the problem, the customers it concerns, the feedback it rests on, how widely it is felt). *Proposed*: a stated need names the customer problem and the feedback or findings it rests on, by kind, and no person.
2. Whether a stated need may name a customer or a person (glossary, *Stated need*: "not recorded").
3. What follows when the Customer insight steward and the Roadmap steward disagree on a need, and whether the Roadmap steward's intake is a check or a receipt.
4. What happens to a stated need that lies beyond the product's existing scope; the roadmap orders only improvements within it (`pt:catalog/contract/roadmap-prioritization`, precondition 1), and no row runs from Customer feedback & discovery to New product & ontology proposals.
5. How a stated need is revised or withdrawn, and how long stated needs are kept.
6. In *Designing the customer experience*, stage 1, the needs go to Customer experience design in Customer success & accounts; the graph gives that capability's link as the Customer insight steward's contribution, and no row is needed (same domain).

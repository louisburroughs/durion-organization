---
id: pt:catalog/contract/new-product-idea-referral
status: accepted
steward: pt:role/innovation-liaison
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/new-product-idea-referral
graph_nodes: [pt:capability/new-product-idea-referral]
sources:
  - pt:catalog/capability/new-product-idea-referral
  - pt:catalog/specification/new-product-idea-referral
  - pt:catalog/contract/opportunity-assessment
  - pt:catalog/contract/proposed-ontology-drafting
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 7)
---

# New product idea referral: capability contract

Promises whoever works on a new product proposal that a new product idea in New product & ontology proposals was passed on by decision of the accountable role, came from an innovation that points beyond the existing product's scope, and proposes and authorizes nothing. It sits in **Local innovation** (Product Team, Product Evolution). `pt:journey/new-product-proposal` uses it at stage 1. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The innovation | An innovation discovered in the team and held in Local innovation | Local innovation (same subdomain; discoveries arrive from Product engineering, context map: "discoveries"). Ideas from a customer need or a scope review do not come through here: they go straight to New product & ontology proposals (Product Evolution 7) | *Proposed:* no (the innovation is described; no person is named) | always |
| The scope of the existing product | What the team's present product mandate covers | Product roadmap & improvement (same domain). *Proposed:* Open: how the scope is stated (open question 3) | no | always |
| The decision on the referral | That the accountable role approves or declines passing the drafted referral on; the Innovation liaison decides alone, with no consensus of the team (Product Evolution 1) | Innovation liaison (candidate role) | no | always, before anything is passed on |
| The take-up | That the Venture proposer has taken the referred idea up, or declined it with reasons | Venture proposer, New product & ontology proposals (same domain; Product Evolution 7) | no | to end the referral |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The new product idea | The innovation, referred as a candidate new product. *Proposed:* Open: what the referral must contain (open question 4) | New product & ontology proposals (context map: "new product ideas"); Venture proposer (candidate role: intake of referred ideas) | no |
| That the innovation is within the existing scope | A finding that the innovation is not a new product idea | *Proposed:* Open: no row carries it to Product roadmap & improvement (open question 5) | no |
| A referral not passed on | That the accountable role declined the drafted referral | Local innovation (stays where the innovation is held) | no |
| The end of the referral | That the referred idea was taken up, or declined with the Venture proposer's reasons | *Proposed:* Local innovation (Innovation liaison) | no |

No input or output is personal data as the sources describe them. That a referral names no person is *Proposed* and has not been reviewed by Data Management & Security.

## Preconditions

1. An innovation is held in Local innovation (scenario "An innovation the Innovation liaison decides to pass on becomes a new product idea", first Given; domain map, Local innovation: "Innovations discovered in the team"; `pt:capability/innovation-capture`, which no stage of this journey uses).
2. Before anything is passed on: the Innovation liaison has approved the drafted referral (same scenario, When; Product Evolution 1). No consensus of the team is needed (Product Evolution 1).
3. The idea comes from an innovation; an idea from a customer need or a scope review is not referred here (scenario "An idea from a customer need or a scope review goes straight to New product & ontology proposals"; Product Evolution 7).

## Guarantees

1. A referral the Innovation liaison approves puts the new product idea with New product & ontology proposals, where the Venture proposer can take it in as a candidate new product proposal ("An innovation the Innovation liaison decides to pass on becomes a new product idea"; context map, "new product ideas").
2. Nothing is passed on as a new product idea until the Innovation liaison has approved the referral ("A referral that is not approved passes nothing on").
3. An innovation found to fall within the existing product's scope is not passed on as a new product idea ("An innovation within the existing product's scope is not referred as a new product idea"; domain map, Product roadmap & improvement).
4. A referral makes no venture proposal and authorizes nothing: it starts no venture and commits no funding or people ("A referral proposes and authorizes nothing"; domain map, "The Management Team decides whether to authorize a new venture").
5. The referral ends only when the Venture proposer takes the idea up or declines it with reasons; *Proposed:* the reasons come back to Local innovation (scenario "A referral ends when the idea is taken up or declined with reasons"; Product Evolution 7).

It promises nothing about whether the Venture proposer takes the idea up, nor about whether the idea meets incubation criteria, which are set per venture in Product portfolio management when a venture is authorized (fourth open register P-36 and C-08, 11 December 2026; draft).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A referral is asked for and no innovation is held in Local innovation for it | `pt.not-found.innovation-not-found` | Nothing is drafted or passed on | Have the innovation recorded in Local innovation first (Innovation capture) |
| The new product idea is asked for and the drafted referral has not been approved | `pt.not-ready.new-product-idea-referral-not-approved` | No new product idea has been referred (guarantee 2) | Take the drafted referral to the Innovation liaison for approval |
| The Innovation liaison declines the drafted referral | `pt.declined.new-product-idea-referral-not-accepted` | Nothing is passed on; the innovation stays in Local innovation | Change the referral and propose it again, or leave the innovation where it is |
| The innovation falls within the existing product's scope | `pt.declined.idea-within-existing-product-scope` | It is not passed on as a new product idea (guarantee 3) | Treat it as an improvement of the existing product (Product roadmap & improvement). *Proposed:* Open: how it gets there |
| *Proposed.* It cannot be said whether the innovation is inside or outside the existing product's scope | `pt.undecided.new-product-scope-boundary` | Open: where the line falls is not defined | Stops and raises the open question (open question 3) |
| A referral is asked for an idea that comes from a customer need or a scope review, with no innovation behind it | `pt.not-permitted.new-product-idea-not-from-innovation`; replaces `pt.undecided.new-product-idea-origin-undefined`, settled by Product Evolution 7 | Nothing is referred (precondition 3) | Take the idea straight to New product & ontology proposals |
| The Venture proposer declines the referred idea | `pt.declined.new-product-idea-declined-with-reasons` | The referral ends; *Proposed:* the reasons are with Local innovation (guarantee 5) | Leave the innovation in Local innovation, or share it with the Technical Team |
| *Proposed.* A referral is looked for and none exists for the innovation | `pt.not-found.new-product-idea-referral-not-found` | Nothing is returned as a referral | Have one drafted |

## Rules enforced

No catalog policy or invariant exists for this capability. It upholds two statements of the Product Team domain map that have no catalog entry: improving the product within its existing scope sits in Product roadmap & improvement (guarantee 3), and the Management Team decides whether to authorize a new venture (guarantee 4).

## Related capabilities

Edges to capabilities of `pt:journey/new-product-proposal` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| New product idea referral | precedes | Opportunity assessment (`pt:capability/opportunity-assessment`) | Order only, replacing the earlier `requires`: ideas from a local innovation come through the referral, but ideas from a customer need or a scope review go straight to New product & ontology proposals (Product Evolution 7; opportunity assessment contract, precondition 1; graph edge) |
| New product idea referral | precedes | Proposed ontology drafting (`pt:capability/proposed-ontology-drafting`) | Order only, replacing the earlier `requires`, for the same reason (Product Evolution 7; graph edge). The one end point is take-up, so `pt.not-ready.new-product-idea-not-taken-up` is the code that stands; for an idea from a customer need or a scope review the requirement is on New product & ontology proposals, not on this capability |
| New product idea referral | precedes | Market and competitor analysis (`pt:capability/market-and-competitor-analysis`) | Journey stage 1 before stage 2. Mere order |
| New product idea referral | precedes | Customer discovery research (`pt:capability/customer-discovery-research`) | Journey stage 1 before stage 2. Mere order |

## Links

- Capability entry: [`../capabilities/new-product-idea-referral.md`](../capabilities/new-product-idea-referral.md)
- Specification: [`../specifications/new-product-idea-referral.feature`](../specifications/new-product-idea-referral.feature)
- Rules: none in the catalog
- Decisions: Product Team decisions from the steward survey, Product Evolution 1 and 7; fourth open register P-36 and C-08. Domain map, Product Evolution rows "Product roadmap & improvement", "Local innovation" and "New product & ontology proposals".
- Cross-domain contracts it relies on: none. The row to New product & ontology proposals is inside the Product Evolution domain (partnership; shared model: roadmap item, innovation, proposal).

## Open questions

1. *Settled (Product Evolution 7):* an idea from a customer need or a scope review goes straight to New product & ontology proposals. No context-map row inside the domain names that route yet.
2. *Settled (Product Evolution 7):* the referral ends when the Venture proposer takes the idea up or declines it with reasons. Opportunity assessment's precondition now reads "taken up" as well.
3. Where the line of the existing product's scope falls, and how the scope is stated.
4. What a referral must contain, and whether it may name the member who made the discovery. *Proposed:* it names no person.
5. What happens to an innovation within the existing scope, or within another team's product.
6. Whether a referred innovation is also shared with the Technical Team, and in which order.
7. *Settled (Product Evolution 1):* the Innovation liaison refers alone; the team's consensus is needed only to submit the proposal that may follow.
8. Whether a local trial must come before a referral.

---
id: pt:catalog/contract/opportunity-assessment
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/opportunity-assessment
graph_nodes: [pt:capability/opportunity-assessment]
sources:
  - pt:catalog/capability/opportunity-assessment
  - pt:catalog/specification/opportunity-assessment
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 9)
---

# Opportunity assessment: capability contract

Promises whoever prepares a venture proposal that an opportunity assessment it relies on has been approved by the accountable role, states who the product would serve and why the idea falls outside the existing product's scope, and authorizes nothing. It sits in **New product & ontology proposals** (Product Team, Product Evolution). `mgmt:journey/new-venture-to-running-team` uses it at stage 1. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The new product idea | An idea taken up in New product & ontology proposals as a candidate new product | Local innovation, through New product idea referral, for an idea from an innovation (context map: "new product ideas"); straight from a customer need or a scope review otherwise (Product Evolution 7) | no | always |
| The scope of the existing product | What the team's present product mandate covers | Product roadmap & improvement (same domain) | no | always |
| Evidence of customer needs | Needs beyond the existing product's scope, by kind, from discovery research (which may include non-customers) or from feedback already held, with its basis stated | Customer feedback & discovery (Customer discovery research, or feedback already held; Product Evolution 8 and 9); Customer insight steward (candidate role). Open: no context-map row carries it | no, as *Proposed* (needs by kind, no named person); the research applies the Research privacy safeguards, widened to cover it (Product Evolution 9) | always (Product Evolution 8) |
| The market study | A study of the new market | Marketing (Market and competitor analysis; Product Evolution 9). Open: no context-map row carries it | no | used where one exists; not a condition (Product Evolution 8) |
| Customer and usage analysis | Analysis for the opportunity case | Business analyst (candidate role); Business analytics. Open: no context-map row carries it | no | Open |
| The approval of the assessment | That the accountable role approves or declines the assembled case and its claims about who it serves | Venture proposer (candidate role) | no | always, before the assessment supports a proposal |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The opportunity assessment | The case for the idea: who it serves and why it falls outside the existing product's scope | New product & ontology proposals (`pt:capability/new-venture-proposal`) | no |
| That the idea is within the existing scope | A finding that the idea is not a new product idea | Open: no row carries it to Product roadmap & improvement (open question 4) | no |

## Preconditions

1. A new product idea has been taken up in New product & ontology proposals, whether referred from Local innovation or brought straight from a customer need or a scope review (scenario "An approved opportunity assessment supports a proposal", Given; Product Evolution 7).
2. Before the assessment supports a proposal: the accountable role has approved it, including the claims about who the product would serve (same scenario; rests on the candidate mode). The Venture proposer approves alone; the team's consensus is needed only to submit the proposal (Product Evolution 1).
3. Before the assessment is approved: it carries evidence of customer needs, from discovery research or from feedback already held, with its basis stated (scenario "An assessment without evidence of customer needs is not approved"; Product Evolution 8).

## Guarantees

1. An approved assessment states who the product would serve and why the idea falls outside the existing product's scope ("An approved opportunity assessment supports a proposal"; graph description).
2. An assessment that is not approved never supports a proposal ("An assessment that is not approved supports no proposal").
3. No assessment for a venture proposal is approved for an idea found to be within the existing product's scope ("An idea within the existing product's scope is not assessed as a new product").
4. The assessment authorizes nothing: it starts no venture and commits no funding or people ("An opportunity assessment authorizes nothing"; domain map, "The Management Team decides whether to authorize a new venture").

5. An approved assessment carries evidence of customer needs with its basis stated; a market study is used where one exists, and its absence does not hold the assessment back ("An assessment without evidence of customer needs is not approved"; "A market study is used where one exists but is not a condition"; Product Evolution 8).

It promises nothing about whether the idea meets incubation criteria, which are not defined (domain map, open question 5).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An assessment is asked for and no new product idea has been taken up | `pt.not-ready.new-product-idea-not-taken-up` (replaces `pt.not-ready.new-product-idea-not-referred`: take-up is the one end point, Product Evolution 7) | Nothing is assessed | Have the idea taken up in New product & ontology proposals |
| The assessment is to be approved and carries no evidence of customer needs, or none with its basis stated | `pt.not-ready.opportunity-customer-evidence-missing` (Product Evolution 8) | It is not approved and supports no proposal (precondition 3) | Gather the evidence from Customer feedback & discovery, from discovery research or feedback already held, and state its basis |
| The assessment is asked for to support a proposal and has not been approved | `pt.not-ready.opportunity-assessment-not-approved` | It supports no proposal (guarantee 2) | Take the assembled case to approval |
| The assembled case is declined at approval | `pt.declined.opportunity-assessment-not-accepted` | The draft does not stand | Change the case and propose it again |
| The idea falls within the existing product's scope | `pt.declined.idea-within-existing-product-scope` | No assessment for a proposal is approved (guarantee 3) | Treat the idea as an improvement of the existing product (Product roadmap & improvement). Open: how it gets there |
| An assessment is looked for and none exists for the idea | `pt.not-found.opportunity-assessment-not-found` | Nothing is returned as an assessment | Have one prepared |
| The caller asks whether the idea meets the incubation criteria, or for their figures | `pt.undecided.incubation-criteria-undefined` (narrowed by P-56, pt3-061: the form is decided, the figures are not) | Open: no figure is assumed. Product portfolio management sets the envelope, time box and milestones when it authorizes a venture; an idea is not judged against them here | Stops and raises the open question (domain map, open question 5) |

## Rules enforced

No catalog policy or invariant exists for this capability. It upholds two statements of the Product Team domain map that have no catalog entry: improving the product within its existing scope sits in Product roadmap & improvement (guarantee 3), and the Management Team decides whether to authorize a new venture (guarantee 4).

## Related capabilities

Edges to capabilities of `mgmt:journey/new-venture-to-running-team` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| New venture proposal (`pt:capability/new-venture-proposal`) | requires | Opportunity assessment | The proposal rests on the approved case (its contract, precondition 1) |
| Opportunity assessment | precedes | Proposed ontology drafting (`pt:capability/proposed-ontology-drafting`) | `pt:journey/new-product-proposal`, stage 2 before stage 3. Mere order |
| Customer discovery research (`pt:capability/customer-discovery-research`) and Market and competitor analysis (`pt:capability/market-and-competitor-analysis`) | parallel_with | Opportunity assessment | Stage 2. Kept as `parallel_with`, not `requires`: evidence may come from feedback already held, and a market study is not a condition (Product Evolution 8) |
| New product idea referral (`pt:capability/new-product-idea-referral`) | precedes | Opportunity assessment | Replaces the graph's `requires` from this capability to the referral: an idea from a customer need or a scope review does not pass through the referral (Product Evolution 7); to be applied in the graph |
| Opportunity assessment | precedes | Product business model outline (`pt:capability/product-business-model-outline`) | Same journey, stage 2 before stage 4. Mere order: no source says the outline rests on the assessment |

## Links

- Capability entry: [`../capabilities/opportunity-assessment.md`](../capabilities/opportunity-assessment.md)
- Specification: [`../specifications/opportunity-assessment.feature`](../specifications/opportunity-assessment.feature)
- Rules: none in the catalog
- Decisions: none recorded for this capability. Domain map, Product Evolution rows "Product roadmap & improvement" and "New product & ontology proposals".
- Cross-domain contracts it relies on: none. The row from Local innovation is inside the Product Evolution domain (shared model: roadmap item, innovation, proposal).

## Open questions

1. *Settled (Product Evolution 7):* an idea from a customer need or a scope review comes straight to New product & ontology proposals. No context-map row inside the domain names that route.
2. What an assessment must contain beyond evidence of customer needs (settled, Product Evolution 8); the incubation criteria are not defined.
3. Whether evidence of customer needs may identify a customer or a person. *Partly settled (Product Evolution 9):* the research sits in Customer feedback & discovery, which applies the Research privacy safeguards widened to cover it. No context-map row carries customer needs, the market study or usage analysis into this subdomain.
4. What happens to an idea within the existing scope, or within another team's product.
5. *Settled (Product Evolution 1):* the Venture proposer approves the assessment; consensus is needed only to submit the proposal.

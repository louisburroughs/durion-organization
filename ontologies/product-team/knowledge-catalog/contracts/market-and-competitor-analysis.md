---
id: pt:catalog/contract/market-and-competitor-analysis
status: accepted
steward: pt:role/business-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/market-and-competitor-analysis
graph_nodes: [pt:capability/market-and-competitor-analysis]
sources:
  - pt:catalog/capability/market-and-competitor-analysis
  - pt:catalog/specification/market-and-competitor-analysis
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 9)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-36, C-08)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 9)
---

# Market and competitor analysis: capability contract

Promises whoever drafts positioning or sets prices and plans that a market study they rely on has been checked and approved by the accountable role, states the market, its size and the competing or substitute products, was made by the team itself, and decides nothing. It sits in **Marketing** (Product Team, Go-to-Market). `pt:journey/new-product-proposal` uses it at stage 2. The grouping of inputs and outputs, and the terms "market question" and "market study", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The market question | What is to be studied (the market, its size, competing or substitute products) and for what use | Product marketer (`pt:role/product-marketer`; graph: "Market questions"). *Proposed:* Open: who puts it at the assessment of an opportunity (open question 2) | no | always |
| The research method | A method for sizing a market and analysing competitors and substitute products | Marketing methods & training, Business Support Team (context map: "marketing methods, training") | no | *Proposed:* Open: whether a study must follow a published method (open question 3) |
| Market evidence | Evidence about the market, its size and competing or substitute products | *Proposed:* Open: no source names where it comes from or which sources may be used (open question 4) | *Proposed:* no, as *Proposed* (markets, products and organizations by kind, no named person); Open (open question 5) | always (graph, mode reason) |
| *Proposed.* Corporate-level market intelligence | Market intelligence gathered for strategy | Strategy, Management Team (graph edge). Open: no context-map row carries it, and its direction is not stated (open question 6) | no | Open |
| The approval of the study | That the accountable role, having checked the study, approves or declines it | Business analyst (`pt:role/business-analyst`; steward survey, Go-to-Market 9) | no | always, before the study informs positioning, pricing or an opportunity assessment |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The market study | The market, its size and the competing or substitute products, for the question put | Marketing (`pt:capability/product-positioning`; Product marketer) and Pricing & subscriptions (Pricing steward), both inside Go-to-Market | no |
| The market study, for the assessment of an opportunity | The same, for a new product idea; used where it exists, not a condition (Product Evolution 9) | New product & ontology proposals (Opportunity assessment). *Proposed:* Open: no context-map row runs from Marketing to New product & ontology proposals (open question 1) | no |

## Preconditions

1. A market question has been put (scenario "A checked market study informs positioning and pricing", first Given; entry, Starts when).
2. Before the study informs positioning, pricing or an opportunity assessment: the Business analyst role has checked and approved it (same scenario, When; steward survey, Go-to-Market 9).

## Guarantees

1. An approved market study states the market, its size and the competing or substitute products for the question put ("A checked market study informs positioning and pricing"; graph description).
2. A market study that is not approved never informs positioning, pricing or an opportunity assessment ("A market study that has not been checked informs nothing"; Go-to-Market 9).
3. The study is the team's own work: Business Support provides methods and training and does not make the study ("The team makes its own market study with Business Support's methods"; Product Team domain map, Go-to-Market).
4. The study decides nothing: it sets no positioning and no price, and authorizes no venture ("A market study decides nothing"; domain map, authority table and Product Evolution).
5. A market study records the method and version used; for a new product with no history it states market evidence and baselines, recorded as starting values without judgement; a retired method does not stop a study in progress, which is marked as done with a retired method ("A market study records its method and version"; steward survey, Go-to-Market 8).
6. Marketing studies the market of a new product idea; the opportunity assessment uses an approved study where one exists, and the study is not a condition of the assessment ("A market study for a new product idea is used where it exists"; steward survey, Product Evolution 9).

It promises nothing about how recent a study is or about which sources were used, neither of which is defined. It does not judge whether a new product idea meets incubation criteria: there are no company-wide criteria, and Product portfolio management sets each venture's envelope, time box and milestones when it authorizes it (P-36, The Board, fourth open register; C-08).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A study is asked for and no market question has been put | `pt.not-ready.market-question-not-stated` | Nothing is studied | State what is to be studied and for what use |
| The study is asked for to inform positioning or pricing and has not been approved | `pt.not-ready.market-study-not-approved` | It informs nothing (guarantee 2) | Take the prepared study to the accountable role's check |
| A study is to be recorded with no method and version stated | `pt.not-ready.analysis-method-not-recorded` | Nothing is recorded as a study (guarantee 5) | State the method and version used; new with the steward-survey decisions, defined in `errors.md` |
| The prepared study is declined at the check | `pt.declined.market-study-not-accepted` | The draft does not stand | Change the study and propose it again |
| *Proposed.* A study is looked for and none exists for the question | `pt.not-found.market-study-not-found` | Nothing is returned as a market study | Put the market question and have a study prepared |
| *Proposed.* The caller asks what a study must contain, or whether it must follow a published method | `pt.undecided.market-study-content-undefined` | Open: no rule exists | Stops and raises the open question (open question 3) |
| *Proposed.* The caller asks whether a source of evidence about a competitor, or evidence naming a person, may be used | `pt.undecided.market-evidence-sources-undefined` | Open: no rule exists; the evidence is not used on this capability's word | Stops and raises the open question (open questions 4 and 5) |

## Rules enforced

No catalog policy or invariant exists for this capability. It upholds three statements of the Product Team domain map that have no catalog entry: the team produces its own marketing and analysis using Business Support's methods and training (guarantee 3); the team decides the marketing approach and product pricing within limits (guarantee 4: the study makes neither decision); and the Management Team decides whether to authorize a new venture (guarantee 4).

## Related capabilities

Edges to capabilities of `pt:journey/new-product-proposal` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Market and competitor analysis | parallel_with | Opportunity assessment (`pt:capability/opportunity-assessment`) | Same stage of the journey (stage 2). No source makes the study a condition of the assessment: its contract names no market study among its inputs (open question 1) |
| Market and competitor analysis | parallel_with | Customer discovery research (`pt:capability/customer-discovery-research`) | Same stage of the journey (stage 2); no source orders the two |
| Market and competitor analysis | precedes | Proposed ontology drafting (`pt:capability/proposed-ontology-drafting`) | Stage 2 before stage 3. Mere order |
| Market and competitor analysis | precedes | Product business model outline (`pt:capability/product-business-model-outline`) | Stage 2 before stage 4. Mere order: no source says the outline rests on the study |

## Links

- Capability entry: [`../capabilities/market-and-competitor-analysis.md`](../capabilities/market-and-competitor-analysis.md)
- Specification: [`../specifications/market-and-competitor-analysis.feature`](../specifications/market-and-competitor-analysis.feature)
- Rules: none in the catalog
- Decisions: Product Team steward survey, Go-to-Market 8 and 9, Product Evolution 9; fourth open register P-36 and C-08. Domain map, Go-to-Market ("The team produces its own marketing and analysis using Business Support's methods and training") and the authority table.
- Cross-domain contracts it relies on: none written. The row "Marketing | marketing methods, training | Into the Product Team" is owned on Business Support's side (Marketing methods & training); no cross-domain contract for it exists yet. Positioning and pricing are inside the Go-to-Market domain (shared kernel: customer, lead, plan, price).

## Open questions

1. Settled in part (steward survey, Product Evolution 9): Marketing studies the new market, and the assessment uses the study where it exists, not as a condition (guarantee 6; the `parallel_with` edge to Opportunity assessment stands). Still open: no context-map row runs from Marketing to New product & ontology proposals. `pt.undecided.market-study-for-new-product-idea` is no longer used here.
2. Who puts the market question at the assessment of an opportunity (the journey names the Venture proposer and the Product marketer). Who checks the study is settled: the Business analyst role approves it before use (Go-to-Market 9).
3. What a study must contain, and whether it must follow a method published by Business Support.
4. Which sources of market evidence may be used and what limits apply to gathering and using information about competitors (US federal and state law first, then Canada); the RAG holds no source.
5. Whether market evidence may name a person, and under which privacy requirements.
6. What the graph's edge to Strategy ("gathering of corporate-level market intelligence") carries, and in which direction; no context-map row exists.
7. When an approved study is too old to rely on, and whether the team agrees a study by consensus.

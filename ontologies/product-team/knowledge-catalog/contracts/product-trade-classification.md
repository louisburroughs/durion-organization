---
id: pt:catalog/contract/product-trade-classification
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/product-trade-classification
graph_nodes: [pt:capability/product-trade-classification]
sources:
  - pt:catalog/capability/product-trade-classification
  - pt:catalog/specification/product-trade-classification
  - mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance
  - mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-screening
  - bss:catalog/contract/trade-compliance-advice
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/knowledge-graph/graph.yaml
---

# Product trade classification: capability contract

Promises the team, and the Management Team's Compliance that receives it, a trade classification of the team's own product made from its technical characteristics, approved by a person before it is recorded or passed on, and kept current as the product changes. It sits in Product engineering. It promises that it classifies only, screens nobody and leaves no classification to anyone outside the team. It states no law: the RAG holds no source on export controls or sanctions. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| What calls for a classification | A new product, a change to the product's technical characteristics, or a change to the trade-compliance programme (`pt:journey/product-trade-classification`, trigger) | Product engineering; Compliance for a programme change | no | always. Open: which product changes count (entry, open question 1) |
| The product's technical characteristics | What the classification rests on; the journey names encryption and shipped components as examples | Product engineering (Product engineer; journey stage 2) | no | always |
| The shipped component inventory | The third-party and open-source components the product ships | Product engineering (`pt:capability/shipped-component-inventory`, same journey stage 2) | no | Open: when the classification rests on shipped components |
| The programme's classification guidance | What the team classifies against | Compliance (`mgmt:subdomain/compliance`; journey stage 1; context-map row "Trade-compliance programme ... from the Management Team") | no | Open: what it holds (entry, open question 5) |
| The approved trade-compliance advice | Which constraints apply to the product and why, with the jurisdiction of each | Regulatory & compliance advisory (`bss:subdomain/regulatory-compliance-advisory`) | no | when the team asked for it. Open: no context-map row carries it (entry, open question 4) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The proposed classification | A classification prepared from the characteristics, with what it rests on | Product engineer, for approval | no |
| The product's trade classification | The approved classification, recorded by the team, with what it rests on | Product engineering | no |
| The record of the approval | That the Product engineer approved the classification before it was recorded or passed on | Product engineering | no |
| The classification passed back | The product's current approved classification | Compliance (`mgmt:subdomain/compliance`; context-map row "the product's classification back"). Open: whether Compliance reviews it or records it as given (entry, open question 2) | no |
| The product's technical characteristics, for advice | What a classification question is about | Regulatory & compliance advisory, when the team asks (`bss:catalog/contract/trade-compliance-advice`, Inputs). Open: no context-map row | no |

## Preconditions

1. Something has called for a classification: a new product, a change to its technical characteristics, or a change to the programme (`pt:journey/product-trade-classification`, trigger; `bss:journey/trade-compliance-advice`, trigger). Which product changes count is open.
2. The product's technical characteristics are described (journey stage 2; scenario "The team classifies its own product from its technical characteristics").
3. Before a classification is recorded or passed on: the Product engineer has approved it (graph mode reason; scenario "A proposed classification that is not approved is not the product's classification").
4. Open: the programme has published what the team classifies against (`pt:journey/product-trade-classification`, stage 1; `mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance`, point 2, "under the programme"). The programme has no entry yet.

## Guarantees

1. The classification is the team's own, made from the product's technical characteristics (scenario "The team classifies its own product from its technical characteristics"; Product Team domain map, Decisions from review).
2. No classification is recorded as the product's or passed to Compliance until the Product engineer has approved it; a proposal that is not accepted does not stand (scenario "A proposed classification that is not approved is not the product's classification").
3. Advice, where the team asked for it, informs the classification and is not the classification; neither Business Support nor Compliance classifies the product for the team (scenario "Advice informs the classification and the classification stays the team's"; policy point 2; `bss:catalog/contract/trade-compliance-advice`, guarantee 4).
4. It screens nobody and decides no screening result (same scenario; policy point 1).
5. The approved classification is passed back to Compliance (scenario "The approved classification is passed back to Compliance"; context-map row). What Compliance does with it is Compliance's.
6. When the characteristics the classification rests on change, a classification is proposed again and recorded only once approved (scenario "The classification is kept current when the characteristics it rests on change"; graph description).

## Error behaviour

Codes marked *new* are proposed in this run and are not in `errors.md` yet.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The product's technical characteristics are not described | `pt.not-ready.product-characteristics-not-described` (*new*) | Nothing is proposed (precondition 2) | Describe the characteristics, then start again |
| The classification is asked for, or is to be passed to Compliance, and only an unapproved proposal exists | `pt.not-ready.product-classification-not-approved` (*new*) | The proposal is not given as the classification and nothing is passed on (guarantee 2) | Take the proposal to the Product engineer |
| The Product engineer does not accept the proposed classification | `pt.declined.product-classification-not-accepted` (*new*) | The proposal does not stand; an earlier recorded classification is unchanged (guarantee 2) | Change the proposal, or the description it rests on, and propose again |
| No classification of the product is recorded | `pt.not-found.product-classification-not-found` (*new*) | Nothing is assumed | Classify the product |
| Someone outside the team is to classify the product, or advice or a screening is to be recorded as the classification | `pt.not-permitted.classification-stays-with-the-team` (*new*) | Nothing is recorded (guarantee 3) | The team classifies; advice goes in as advice |
| The team is asked to screen a party, or to give or change a screening result | `pt.not-permitted.screening-sits-in-compliance` | Nothing is screened here (guarantee 4) | Take it to Compliance (Management Team) |
| The programme has published nothing to classify against | `pt.undecided.classification-guidance-not-published` (*new*) | Nothing is classified on an assumed scheme | Stop and raise the open question (entry, open question 5) |
| It must be known whether a change to the product calls for a new classification | `pt.undecided.reclassification-triggers-not-defined` (*new*) | The recorded classification is left as it is; nothing is assumed | Stop and raise the open question (entry, open question 1) |
| The classification is passed back and it must be known whether Compliance reviews it or records it as given | `pt.undecided.classification-review-by-compliance` (*new*) | The team's classification stands as recorded | Stop and raise the open question (entry, open question 2) |
| The classification is to be passed back and no cross-domain contract governs that half of the row | `pt.undecided.classification-handback-not-agreed` (*new*) | The approved classification stays recorded in Product engineering | Stop and raise the open question (entry, open question 3) |
| A question for advice, or the advice, is to pass between Product engineering and Regulatory & compliance advisory with no context-map row | `bss.undecided.trade-advice-handover-message` | Nothing is passed on an assumed link | Stop and raise the open question (entry, open question 4) |

## Rules enforced

- `mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance`: guarantees 3 and 4, precondition 4, and the two `not-permitted` errors.
- Product Team domain map, Decisions from review, "Who owns trade compliance ...?": guarantee 1. A recorded decision; the Management policy states it as a rule.
- No external constraint is enforced: no law on export controls or the classification of a product is in the RAG.

## Related capabilities

Only edges to capabilities of `bss:journey/trade-compliance-advice`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/trade-compliance-advice` | precedes | `pt:capability/product-trade-classification` | Advice at stage 2, classification at stage 3 (`bss:journey/trade-compliance-advice`); in `pt:journey/product-trade-classification` advice (stage 3) comes before classification and recording (stage 4). Not `requires`: the team classifies with or without advice (input needed only "when the team asked for it") |
| `pt:capability/product-trade-classification` | requires | `mgmt:capability/trade-compliance-programme` | A team classifies its product under the published programme, with the guidance it publishes (`mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance` point 2; `pt:journey/product-trade-classification` stage 1 before stage 4; the graph's edge) |
| `pt:capability/product-trade-classification` | precedes (proposal, not decided) | `mgmt:capability/trade-compliance-programme` | Not in the graph, which has the `requires` above in the opposite order. Classification at stage 3, the programme at stage 4; in `pt:journey/product-trade-classification` the hand-over to Compliance and its recording (stage 5) follow the team's recording (stage 4). What the programme does with it is open |
| `pt:capability/product-trade-classification` | precedes | `mgmt:capability/sanctions-and-export-screening` | Stage 3 before stage 4; the screening contract needs "the product's classification" but says how it is used is open, so not `requires` |

The programme's publication of classification guidance (`pt:journey/product-trade-classification`, stage 1) is the `requires` row above, on the basis of the Compliance policy's point 2; whether precondition 4 makes it a hard precondition is still open.

## Links

- Capability entry: [`../capabilities/product-trade-classification.md`](../capabilities/product-trade-classification.md)
- Specification: [`../specifications/product-trade-classification.feature`](../specifications/product-trade-classification.feature)
- Rules: [`trade-compliance-programme-and-screening-sit-in-compliance`](../../../management/knowledge-catalog/policies/trade-compliance-programme-and-screening-sit-in-compliance.md) (Management)
- Decisions: Product Team domain map, Decisions from review, "Who owns trade compliance (sanctions screening, export control, product classification)?"
- Cross-domain contracts it relies on: [`mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-screening`](../../../management/knowledge-catalog/contracts/compliance-to-product-engineering-trade-compliance-programme-and-screening.md) realizes the row, for screening only; the classification half has no contract (open question 2).

## Open questions

1. Which changes to the product call for a new classification (entry, open question 1).
2. The classification half of the context-map row has no cross-domain contract; whether Product engineering writes one, as owner of the classification, is not decided. Needs agreement from `mgmt-risk-compliance`.
3. Whether Compliance reviews a classification or records it as given (entry, open question 2).
4. What the programme publishes to classify against (entry, open question 5).
5. How a question for advice and the advice pass between Product engineering and Regulatory & compliance advisory (entry, open question 4).
6. Whether the approving person may be the one who described the product, and where and for how long the classification is kept (entry, open questions 6 and 7).
7. Outside law on classifying a software product, US federal first, then Canada federal: no source in the RAG.

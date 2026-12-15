---
id: pt:catalog/capability/product-trade-classification
status: accepted
steward: pt:role/product-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/product-trade-classification]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance
  - mgmt:catalog/capability/sanctions-and-export-screening
  - mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-screening
  - bss:catalog/capability/trade-compliance-advice
  - bss:catalog/contract/trade-compliance-advice
  - pt:catalog/capability/shipped-component-inventory
---

# Product trade classification

Classifying the team's own product for trade compliance from its technical characteristics, and keeping the classification current as the product changes.

This entry states no law: the RAG holds no source on export controls or sanctions, in the US, in Canada or elsewhere.

## Where it sits

Subdomain **Product engineering**, in the Product Team's **Product Development** domain (`pt:subdomain/product-engineering`). (A subdomain says where the responsibility lives; it does not act.) The decision that places it there: "Who owns trade compliance (sanctions screening, export control, product classification)? **Compliance** owns the programme and the screening; each **Product Team** classifies its own product. Business Support's Legal domain advises." (Product Team domain map, Decisions from review; the same decision is in the Management and Business Support domain maps.)

The graph relates the capability to:

- **Compliance** (Management Team): "the trade-compliance programme and screening; destination of the classification". The context-map row is "Product engineering | Trade-compliance programme from the Management Team; the product's classification back | Two-way" (Product Team context map, Management Team; the screening is on the Sales & customer contracts row, Q-032) and "Product Teams | Compliance | Trade-compliance programme and screening out; each product's classification back | Two-way" (Management context map, team interfaces).
- **Regulatory & compliance advisory** (Business Support Team): "advice on the classification". No context-map row carries a request for that advice from Product engineering, or the advice back (open question 4).

## Roles

- **Accountable:** Product engineer (`pt:role/product-engineer`).
- **Contributing:** none recorded in the graph.
- **Named on the journeys' stages:** Product engineer (classification, and the description of the product's technical characteristics); Regulatory advisor (`bss:role/regulatory-advisor`) on the advice; Trade compliance officer (`mgmt:role/trade-compliance-officer`) on the programme, the recording of the classification and the screening.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **mode** AI-led and human-approved; **provider** in-house. Reason given: "AI can match technical characteristics to classification criteria; a role approves each result because a wrong classification has legal consequences."

## Starts when

- In `bss:journey/trade-compliance-advice` (stage 3, "Classification of the product by the team"): the journey's trigger includes "A team classifies its product".
- In `pt:journey/product-trade-classification` (stages 2 and 4): "A new product, a change to the product's technical characteristics such as encryption or shipped components, or a change to the trade-compliance programme" (journey trigger). Which product changes call for reclassification is not defined (gap on stage 2; open question 1).

## Ends when

The team has a current classification of its product, approved by the role that approves it and recorded by the team, and the classification has been passed back to Compliance (`pt:journey/product-trade-classification`, stages 4 and 5; context-map row). What Compliance does with it, and how it is used in screening, belong to Compliance.

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Nobody else classifies the team's product.** "Compliance does not classify a product for a team" ([`mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance`](../../../management/knowledge-catalog/policies/trade-compliance-programme-and-screening-sit-in-compliance.md), point 2). Business Support's advice is advice: it "classifies no product" ([`bss:catalog/contract/trade-compliance-advice`](../../../business-support/knowledge-catalog/contracts/trade-compliance-advice.md), guarantee 4).
- **The classification is not a screening.** The programme and the screening sit in Compliance (same policy, point 1; [`mgmt:catalog/capability/sanctions-and-export-screening`](../../../management/knowledge-catalog/capabilities/sanctions-and-export-screening.md), Exceptions).
- **A proposed classification is not a classification until it is approved** (graph mode and mode reason; candidate).

Not settled; each is an open question:

- Which changes to the product call for a new classification (gap, `pt:journey/product-trade-classification`, stage 2).
- Whether Compliance reviews a team's classification or records it as given (gap, same journey, stage 5).
- What happens when the programme has published no classification guidance for the team to classify against.
- What the team does when the advice and its own reading of the product differ.

## Rules it depends on

- [The trade-compliance programme and the screening sit in Compliance; each Product Team classifies its own product](../../../management/knowledge-catalog/policies/trade-compliance-programme-and-screening-sit-in-compliance.md) (`mgmt`, application policy), points 1 to 3.
- The decision on who owns trade compliance (Product Team domain map, Decisions from review). Recorded as a decision; the Management policy above states it as a rule.

No external constraint is linked: no law on export controls or the classification of a product is in the RAG.

## Used by

| Journey | Stage |
| --- | --- |
| `bss:journey/trade-compliance-advice` | 3, Classification of the product by the team |
| `pt:journey/product-trade-classification` | 2, Description of the product's technical characteristics; 4, Classification and its recording by the team |

## Specification

[`../specifications/product-trade-classification.feature`](../specifications/product-trade-classification.feature)

## Contract

[`../contracts/product-trade-classification.md`](../contracts/product-trade-classification.md) (draft). No cross-domain contract was written for the classification passed back to Compliance: a cross-domain contract already exists for the row (`mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-screening`), and it covers only the screening half, leaving the programme and the classification ungoverned (its open question 3). See open question 3.

## Open questions

1. **Reclassification.** Which changes to the product (for instance to its technical characteristics or its shipped components, as the journey's trigger names) call for a new classification. Gap on `pt:journey/product-trade-classification`, stage 2. For the steward.
2. **Compliance's part.** Whether Compliance reviews the team's classification or records it as given (gap, same journey, stage 5). Needs agreement from `mgmt-risk-compliance`. For the steward.
3. **The classification half of the row.** The row "the product's classification back" has no cross-domain contract. The Product Team owns the classification; whether that half gets its own contract, owned by Product engineering, or is folded into the existing Management contract is not decided. Needs agreement from `mgmt-risk-compliance`.
4. **Advice.** No context-map row carries a request for trade-compliance advice from Product engineering to Regulatory & compliance advisory, or the advice back (`bss:catalog/contract/trade-compliance-advice`, open question 1). In `bss:journey/trade-compliance-advice` the question enters through Business Support's service request intake (stage 1). Needs agreement from `bss-legal`.
5. **Classification guidance.** What the programme publishes for a team to classify against (`pt:journey/product-trade-classification`, stage 1). The programme (`mgmt:capability/trade-compliance-programme`) is being written in a separate run.
6. **The approver.** The graph names the Product engineer as accountable and the mode says "a role approves each result"; whether the approving person may be the one who described the product is not recorded.
7. **Keeping the record.** Where the team keeps the classification and its history, and for how long: no retention rule names it.
8. **Outside law.** Which US federal export-control and sanctions rules govern how a software product is classified, and where Canada's federal rules differ: no source in the RAG. Beyond the US and Canada the answer would change.

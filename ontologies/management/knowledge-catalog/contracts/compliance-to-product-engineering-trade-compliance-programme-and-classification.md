---
id: mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-classification
status: accepted
steward: mgmt:role/trade-compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/compliance
  to: pt:subdomain/product-engineering
  carries: "Trade-compliance programme"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/compliance
  - pt:subdomain/product-engineering
  - mgmt:capability/trade-compliance-programme
sources:
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md (Decisions from review, who owns trade compliance)
  - ontologies/product-team/domain-models/journey-map.md (Classifying the product under the trade-compliance programme)
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/capability/trade-compliance-programme
  - mgmt:catalog/specification/trade-compliance-programme
  - mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance
  - mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-screening
  - mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 15)
---

# Trade-compliance programme and product classification for a Product Team: cross-domain contract

What a Product Team may expect of the trade-compliance programme Compliance publishes: the programme and the guidance to classify its own product, and a place in Compliance where the classification it hands back is held for screening. This contract covers the whole of the Product engineering row: the programme, and the product's classification back. Under the second confirmation cycle (Q-032, 10 December 2026) the screening of a customer is on its own row, Compliance to Sales & customer contracts, governed by [`compliance-to-sales-customer-contracts-trade-screening`](compliance-to-sales-customer-contracts-trade-screening.md); the earlier screening contract on this row is retired, and the row's label narrows to "Trade-compliance programme".

## Context-map link realized

The two maps word the row differently:

- Management context map, team interfaces: `| Product Teams | Compliance | Trade-compliance programme out; each product's classification back, from Product engineering (Q-032) | Two-way |` (`ontologies/management/domain-models/context-map.md`).
- Product Team context map, "Management Team": `| Product engineering | Trade-compliance programme from the Management Team; the product's classification back (the screening is on the Sales & customer contracts row; Q-032) | Two-way |` (`ontologies/product-team/domain-models/context-map.md`). This table does not name the Management Team subdomain.

For the programme and the classification both maps and the graph agree on Product engineering (graph: `mgmt:capability/trade-compliance-programme` relates to `pt:subdomain/product-engineering`, "classification of the team's own product under the programme; return of the classification"). The front matter copies the Management map's wording. One row realized by two contracts is open question 1.

## Owner

**Compliance**, Risk & Compliance domain, Management Team, owns the meaning of the programme and its guidance and so governs this contract. The Product Team is its customer: it owns its product and its product's classification, which it hands back. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The published programme | Which parties and transactions are screened, against which restrictions | no | Once the Trade compliance officer has decided a version. Open: none is published; what it covers is not recorded |
| The classification guidance | What a team needs to classify its own product under the programme | no | With each published version. Open: its content |
| That a version has been published | A new or changed version of the programme | no | When it is published |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The product's classification | How the team has classified its own product, naming the product and the programme version it was made under; Compliance records it as given (steward survey, Business Support, Legal 15) | no | When the team has classified, or reclassified, its product (`pt:journey/product-trade-classification`, stage 5). *Proposed:* Open: whether a programme change obliges reclassification |

## Permitted interactions

Kind of interface: a **published constraint with help to meet it**. The programme is published once for every Product Team; the guidance and Business Support's advice are the help. Holding a classification is not an approval of it: Compliance records it as given, without review (steward survey, Business Support, Legal 15).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product Team (the Product engineer, in Product engineering) | Read the published programme and guidance; classify its own product; hand the classification back; ask Business Support for advice | Have Compliance classify its product; set or change the programme |
| Compliance (the Trade compliance officer) | Publish the programme and guidance; hold each product's classification for screening | Classify a team's product; treat holding a classification as approving the product |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Trade-compliance programme | none | Reported for the Management glossary |
| Classification guidance | none | Reported for the Management glossary; proposed name |
| Product's trade classification | Product Team | Held as "Product trade classification"; the Product Team owns the classification |
| Trade-compliance advice | Business Support | Advice only; decides nothing |
| Trade screening | Management | The classification is held for it |

## Error behaviour

Codes are raised by the capability contract `mgmt:catalog/contract/trade-compliance-programme`; all are *new* in this run.

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The programme or guidance is asked for and no version is published | `mgmt.not-ready.trade-programme-not-published` | Waits for a published version |
| The team asks Compliance to classify its product | `mgmt.declined.product-classified-by-its-team` | Classifies its own product, with the guidance and, if it wishes, Business Support's advice |
| *Proposed.* The classification is handed back without naming the product or the programme version, or not under a published version | `mgmt.not-ready.classification-not-identified` | Completes the hand-back and hands it back again |

## Links

- Capability contracts on each side: Compliance: [`trade-compliance-programme`](trade-compliance-programme.md). Product Team: [`product-trade-classification`](../../../product-team/knowledge-catalog/contracts/product-trade-classification.md).
- Specifications: [`../specifications/trade-compliance-programme.feature`](../specifications/trade-compliance-programme.feature)
- Rules: [`../policies/trade-compliance-programme-and-screening-sit-in-compliance.md`](../policies/trade-compliance-programme-and-screening-sit-in-compliance.md)
- Decisions: Management domain map, Decisions from review, "Who owns trade compliance (sanctions screening, export control, product classification)?"

## Open questions

1. *Settled (second confirmation cycle, Q-032, 10 December 2026):* the row is split; screening is on the Sales & customer contracts row and its own contract, and this contract alone realizes the Product engineering row, labelled "Trade-compliance programme".
2. *Decided 7 December 2026 (steward survey, Business Support, Legal 15):* Compliance records a team's classification as given, naming the product and the programme version.
3. What the programme covers and what the guidance contains (capability entry, open questions 1 and 3).
4. Whether a programme change obliges each team to reclassify, and by when (capability entry, open question 7).
5. Business Support's advice to Compliance and to a team has no context-map row (`bss:catalog/contract/trade-compliance-advice`, open question 1).

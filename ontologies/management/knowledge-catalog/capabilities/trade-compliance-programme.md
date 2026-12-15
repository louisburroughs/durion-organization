---
id: mgmt:catalog/capability/trade-compliance-programme
status: accepted
steward: mgmt:role/trade-compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/trade-compliance-programme]
sources:
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance; Decisions from review, who owns trade compliance)
  - ontologies/management/domain-models/context-map.md (Product Teams and Compliance; External legal counsel and Compliance)
  - ontologies/product-team/domain-models/context-map.md (Management Team, Product engineering)
  - ontologies/business-support/domain-models/journey-map.md (Advice on sanctions and export-control constraints)
  - ontologies/product-team/domain-models/journey-map.md (Classifying the product under the trade-compliance programme)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and mode)
  - mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance
  - mgmt:catalog/capability/sanctions-and-export-screening
  - bss:catalog/capability/trade-compliance-advice
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 15)
---

# Trade-compliance programme

Maintains the corporation's trade-compliance programme for sanctions and export control, and gives Product Teams what they need to classify their own products under it.

This entry states no law. The repository holds no source on sanctions or export controls, in the US or in Canada (see Open questions and the run's evidence list).

## Where it sits

Compliance subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) By decision, Compliance owns the programme and the screening, each Product Team classifies its own product, and Business Support's Legal domain advises ([policy](../policies/trade-compliance-programme-and-screening-sit-in-compliance.md)).

## Roles

- Accountable: Trade compliance officer (`mgmt:role/trade-compliance-officer`).
- Contributing: Compliance officer (`mgmt:role/compliance-officer`), for the alignment of the programme with the obligations register.
- In the journeys that use it: the Product engineer (Product Team) classifies the team's product and hands the classification over; the Regulatory advisor (Business Support Team) advises.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: third-party. Reason given in the graph: how sanctions and export rules apply to Durion is legal judgement from outside counsel; a role holder works with it to run the programme. The provider link is the Management context map row "External legal counsel | Compliance | Regulatory advice | Two-way".

## Starts when

- Compliance needs to set or change the programme: *Proposed:* when outside counsel's view of how the rules apply changes, or when the obligations register changes. Neither trigger is recorded; Open.
- A Product Team hands over its product's classification (`pt:journey/product-trade-classification`, stage 5).
- In `bss:journey/trade-compliance-advice`, stage 4, when a trade question has reached screening under the programme.

## Ends when

A published version of the programme and its classification guidance is available to every Product Team (`pt:journey/product-trade-classification`, stage 1), and each product's classification handed over by its team is held in Compliance for use in screening (same journey, outcome).

## Exceptions

Settled by a recorded decision:

- Compliance is asked to classify a team's product. It does not: the team classifies its own product; Compliance gives guidance and Business Support advises ([policy](../policies/trade-compliance-programme-and-screening-sit-in-compliance.md), points 2 and 3).
- Advice is offered as if it were the programme. Advice is advice; the programme is Compliance's (same policy, point 3).
- A team member hands back the team's classification. Compliance records it as given, without review, naming the product and the programme version; a team member's classification question enters advice at stage 1 (steward survey, Business Support, Legal 15).

Not settled; each is an open question:

- What the programme covers: which restrictions, which parties and which transactions (open question 1).
- Outside counsel does not deliver, or cannot say how a rule applies (open question 4).

## Rules it depends on

- [The trade-compliance programme and the screening sit in Compliance; each Product Team classifies its own product](../policies/trade-compliance-programme-and-screening-sit-in-compliance.md) (Management Team, draft).
- [Obligations published once for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): where a sanctions or export restriction is an obligation, it is published in the obligations register. Whether the programme cites the register or carries its own statement is open (open question 6).
- No external constraint: no law on sanctions or export controls is in the RAG.

## Used by

- `bss:journey/trade-compliance-advice`, stage 4, "Screening under the compliance programme" (with `mgmt:capability/sanctions-and-export-screening`).
- `pt:journey/product-trade-classification`, stage 1, "Publication of the programme and classification guidance", and stage 5, "Hand-over to Compliance and recording of the classification".

## Specification

[`../specifications/trade-compliance-programme.feature`](../specifications/trade-compliance-programme.feature)

## Contract

[`../contracts/trade-compliance-programme.md`](../contracts/trade-compliance-programme.md) (draft). Cross-domain: [`compliance-to-product-engineering-trade-compliance-programme-and-classification`](../contracts/compliance-to-product-engineering-trade-compliance-programme-and-classification.md) (draft; the programme and classification half of the row).

## Open questions

1. Which sanctions and export restrictions the programme covers, and which parties and transactions are screened under it. No source records them (US federal first; then Canada; other countries where Durion sells). Until it is stated, screening stops on `mgmt.undecided.screening-scope-not-defined`.
2. *Decided 7 December 2026 (steward survey, Business Support, Legal 15):* Compliance records a team's classification as given, naming the product and the programme version (`pt:journey/product-trade-classification`, stage 5 gap closed).
3. What the classification guidance contains, and what a team must describe about its product (the Product Team's open point on which product changes trigger reclassification, stage 2 gap, depends on it).
4. How outside counsel is engaged for this work, and what Compliance does when counsel does not deliver or cannot say.
5. How Business Support's trade-compliance advice reaches Compliance: no context-map row carries it (Business Support's trade compliance advice contract, open question 1). Needs agreement from `bss-legal`.
6. How the programme and the obligations register relate: whether sanctions and export obligations are published in the register and the programme refers to them, or the programme states them itself.
7. Whether a change to the programme obliges each team to reclassify, and by when. The Product Team journey names a programme change as a trigger; nothing records what it obliges.
8. Which version of the programme a classification was made under, and whether a classification under an earlier version still holds for screening.

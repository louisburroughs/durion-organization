---
id: pt:catalog/capability/market-and-competitor-analysis
status: accepted
steward: pt:role/business-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/market-and-competitor-analysis]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/knowledge-graph/graph.yaml
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 9)
---

# Market and competitor analysis

Studies the product's market, its size and competing or substitute products to inform positioning and pricing. The study informs; it sets no positioning and no price, and it authorizes nothing.

## Where it sits

Marketing subdomain, Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Business analyst (`pt:role/business-analyst`).
- Contributing: Product marketer (`pt:role/product-marketer`: market questions and use of the findings in positioning); Pricing steward (`pt:role/pricing-steward`: use of the findings when setting prices and plans).
- The journey `pt:journey/new-product-proposal` names the Venture proposer, the Product marketer and the Customer insight steward at the stage that uses this capability (stage 2) and does not name the Business analyst; the graph gives the Venture proposer no edge to this capability (open question 2).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can gather and synthesize market evidence; a role checks each study before it informs positioning and pricing.

The team makes the study itself. Business Support provides the methods and the training, not the research (Product Team domain map, Go-to-Market: "The team produces its own marketing and analysis using Business Support's methods and training"; Business Support context map: "Methods, templates and training are published once. Each team produces its own marketing and analysis with them").

## Starts when

A market question is put to the capability (*Proposed* term: what is to be studied, and for what use). The sources show three occasions:

- a new product idea is being assessed (`pt:journey/new-product-proposal`, stage 2, "Assessment of the opportunity");
- the product's positioning is being drafted (`pt:journey/product-positioning`, stage 1, "Study of the market and competitors");
- prices or plans are being set or changed (`pt:journey/price-and-plan-change`, stage 1, "Gathering of market, usage and cost evidence").

Whether a study is also made on a regular cycle, with no question put, is not recorded (open question 6).

## Ends when

The accountable role has checked and approved the market study, and it can inform positioning and pricing; or the study is declined at the check and does not stand.

## Exceptions

Settled by decision:

- **Approval before use.** A study that informs positioning, pricing or an opportunity assessment is approved by the Business analyst role before it is used (steward survey, Go-to-Market 9).
- **Method, version and baselines.** A study records the method and version used; for a new product with no history it gives market evidence and baselines, recorded as starting values without judgement; a retired method is a notice, and a study in progress may finish marked as such (Go-to-Market 8).
- **A new product idea.** Marketing studies the new market; research into the idea among non-customers sits in Customer feedback & discovery. The opportunity assessment uses an approved study where one exists; the study is not a condition of the assessment (steward survey, Product Evolution 9).

Settled by the graph and the maps:

- A study that the accountable role has not checked informs no positioning and no pricing (graph, mode reason; candidate).
- The team asks Business Support to make the study. Business Support's capability supplies methods, not research (`bss:capability/market-and-competitor-research-methods`, mode reason; `bss:journey/method-application-help`: "without doing the team's marketing or analysis for it"). The team makes its own study, and may ask for help applying a method.

Not settled; each is an open question:

- The evidence found does not support a figure for the market's size, or the sources disagree.
- A source of evidence about a competitor may not be lawful or permitted to use (open question 4).
- The market evidence would name a person (open question 5).

## Rules it depends on

- No catalog policy or invariant governs this capability yet.
- Product Team domain map, Go-to-Market: "The team produces its own marketing and analysis using Business Support's methods and training." Recorded in the map; no catalog entry was written for it (parked in the notes).
- Product Team domain map, authority table: the team decides "the marketing approach and product pricing within limits". The study informs those decisions and makes neither.
- Product Team domain map, Product Evolution: "The Management Team decides whether to authorize a new venture." A study used at the assessment of an opportunity authorizes nothing.

## Used by

- `pt:journey/new-product-proposal`, Proposing a new product or ontology: stage 2, "Assessment of the opportunity".
- Also, in the graphs, not taken through phase 5: `pt:journey/product-positioning` (stage 1), `pt:journey/price-and-plan-change` (stage 1), `bss:journey/marketing-method-lifecycle` (stage 6, "Use of the method by teams for their own marketing") and `bss:journey/method-application-help` (stage 3).

## Specification

[`../specifications/market-and-competitor-analysis.feature`](../specifications/market-and-competitor-analysis.feature)

## Contract

[`../contracts/market-and-competitor-analysis.md`](../contracts/market-and-competitor-analysis.md) (draft)

## Open questions

1. Settled in part (steward survey, Product Evolution 9): this capability covers the market of a new product idea, and the assessment uses the study where it exists, not as a condition. Still open: how the study reaches the opportunity assessment. The graph describes "the product's market" and links the capability to Pricing & subscriptions, Marketing methods & training and Strategy, not to New product & ontology proposals; no context-map row runs from Marketing to New product & ontology proposals; the contract of [Opportunity assessment](opportunity-assessment.md) names no market study among its inputs. The journey puts both at stage 2. No scenario was written for it.
2. Who puts the market question at the assessment of an opportunity: the journey names the Venture proposer and the Product marketer. Role questions are parked until roles are agreed. The check is settled: the Business analyst role approves the study before it informs an opportunity assessment (Go-to-Market 9).
3. What a market study must contain beyond the market, its size and competing or substitute products, and whether it must follow a method published by Business Support (the methods are an open host service the team uses; no source says a study made another way does not stand).
4. Which sources of market evidence may be used, and what limits apply to gathering and using information about competitors (US federal and state law first, then Canada; the states are not listed). The RAG holds no source; see the notes, evidence needed. The Product Team context map names no external party that supplies market evidence to Marketing (the Management Team's map has "Industry analysts & associations" into Strategy).
5. Whether market evidence may name a person (for example someone at a competitor or a prospect). *Proposed:* the study states markets, products and organizations by kind and names no person.
6. Whether a study is made only on a question or also on a regular cycle, and when an approved study is too old to rely on. No time limit is recorded.
7. What "gathering of corporate-level market intelligence" (graph edge to the Management Team's Strategy) means for this capability: whether the team's study feeds Strategy, Strategy's intelligence feeds the study, or both. No context-map row carries either.
8. Whether the team must agree a study by consensus, or only the positioning and prices it informs. The graph's mode reason names "a role".

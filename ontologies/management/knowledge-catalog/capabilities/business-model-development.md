---
id: mgmt:catalog/capability/business-model-development
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/business-model-development]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy row; Decisions from review, profit participation rules)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:rag/organizational-operating-model
  - mgmt:catalog/contract/reserved-authority-definition
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
---

# Business model development

Develops the corporate business model and revises it from feedback on how it works in practice. (Graph description, meaning unchanged.)

The capability is a proposal (`basis: proposal`): no domain map names the business model. The Strategy row names corporate strategy, benchmarking and company-level moves.

## Where it sits

Strategy subdomain, Strategy & Governance domain, Management Team (graph, `part_of`; candidate). A subdomain says where the responsibility lives; it does not act.

What does not sit here: who may change the business model and how (Governance, [Reserved authority definition](reserved-authority-definition.md)); the profit participation rules that are part of the model (Accounting & financial reporting, by decision); each product's own business model within the corporate one (the Product Team, New product & ontology proposals).

## Roles

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`).
- Contributing: Portfolio steward (`mgmt:role/portfolio-steward`), "feedback from the products and Product Teams on the model in practice"; Governance rules steward (`mgmt:role/governance-rules-steward`), "rules on who may change the business model and how".
- In the journey *Revising the corporate business model*: the Financial controller in drafting (stage 3); the Product Team's Team finance steward and Business Support's Product economics analyst in the collection of evidence (stage 1).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: revising the business model is a judgement with company-wide consequences; AI gathers the feedback and models alternatives.

## Starts when

Feedback from teams, product results or investors shows the business model is not working as intended (trigger of `mgmt:journey/business-model-revision`; candidate).

## Ends when

A revised corporate business model has been drafted from the evidence and, once those with the right to change it have approved it, is recorded as the model in force (journey outcome: "approved by those with the right to change it and published"); or the draft is not approved and the model in force stands. Publication is done by other capabilities (journey stage 5).

## Exceptions

Settled by a recorded decision:

- A revision would change a profit participation rule: the rule is not changed here. The profit participation rules sit in Accounting & financial reporting, and where the Management Team is paid under them the board approves (Management domain map, Decisions from review; [policy](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md)).

Not settled; each is an open question:

- The revision is not approved.
- A product's own business model no longer fits the revised corporate one.

## Rules it depends on

- [Profit participation rules are set by the Management Team and applied by Business Support](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md) (Management Team, draft).
- [Which profits a member shares in follows the team the member belongs to](../policies/profit-sharing-follows-team-membership.md) (Management Team, draft): part of the model a revision would touch.
- Management context map, section 1, Governance to Strategy ("Strategy is set within the authority governance grants"). No catalog entry.

No external constraint is stated. Whether Delaware (US) law or the corporate documents reserve a change of the business model to the board or the shareholders is not in the RAG; Canada is not covered.

## Used by

- `mgmt:journey/business-model-revision`, stage 1, "Collection of evidence on how the model works", and stage 3, "Drafting of the revised model".

## Specification

[`../specifications/business-model-development.feature`](../specifications/business-model-development.feature)

## Contract

[`../contracts/business-model-development.md`](../contracts/business-model-development.md) (draft)

## Open questions

1. What the corporate business model is, as a recorded thing. The operating model describes how Durion earns and shares (Product Teams as autonomous enterprises, profit sharing, Business Support funded by an agreed share of total profits), but no entry or decision names "the business model" or says what it holds.
2. *Settled* (Strategy & Governance 1 and 2): who may change it is the Management Team, by consensus, with no board approval of the model itself. `mgmt.undecided.business-model-change-authority` is retired (open register 3, mgmt3-048); the journey's gap on this stage is listed for the graph.
3. How a revision and a change to the profit participation rules are kept in step. The journey records that such a change "needs [Accounting & financial reporting's] agreement"; no context-map row links Strategy and Accounting & financial reporting. Needs agreement from `mgmt-finance-investor-relations`.
4. How a Product Team's outline of its product's business model reaches Strategy, and what "within the corporate one" requires. The Product Team row for proposals goes to Product portfolio management, not Strategy. Needs agreement from `pt-product-evolution`.
5. How evidence on how the model works reaches Strategy (stage 1): the product results and the product P&L are carried on rows to Product portfolio management and to Product Teams, not to Strategy.
6. Whether Strategy is the right subdomain, or whether the business model belongs with the proposed constitution in Governance. The capability is a proposal and no decision places it.

---
id: pt:catalog/capability/support-demand-planning
status: accepted
steward: pt:role/support-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/support-demand-planning]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer support; Management, Project management)
  - ontologies/product-team/domain-models/context-map.md (section 1; section 2, Customer Experience shared kernel; section 3, row "support requests")
  - ontologies/product-team/domain-models/journey-map.md (Designing and reviewing the support service)
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/support-request-handling
  - pt:catalog/contract/support-performance-measurement
  - pt:catalog/contract/commitment-and-capacity-matching
  - pt:catalog/capability/analytics-data-preparation
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
---

# Support demand planning

Forecasting the volume of support requests, comparing actual volume with the forecast and telling the team what support effort is needed. (Graph description; candidate capability, `props.status: candidate`, `basis: proposal`.) The forecast and the effort it points to are evidence for the team: who takes on the effort is matched to members' commitments elsewhere, and changes to support are agreed by the team (see Exceptions).

## Where it sits

Customer support subdomain, Customer Experience domain, Product Team (`pt:subdomain/customer-support`): "Answering customers and guiding resolution, using the product ontology to interpret questions" (domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph relates it to:

- **Project management** (Product Team, Management domain), for the "matching of the support effort needed to members' commitments". The journey *Designing and reviewing the support service* "leads to Management: project management (support effort)". No context-map row runs from Customer support to Project management (open question 3).
- **Business analytics** (Go-to-Market domain), as the "source of usage and customer analysis for the forecast". No context-map row runs from Business analytics to Customer support (open question 4; the same gap is recorded in `pt:catalog/capability/support-performance-measurement`, open question 4).

## Roles

- Accountable: Support specialist (`pt:role/support-specialist`).
- Contributing: none in the graph.
- In the journey, beside it: the Support specialist alone at stage 2; the Work coordinator and the Support specialist at stage 4, where the effort is matched to commitments (Commitment and capacity matching).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous, with deterministic as the secondary mode. Provider: in-house. Reason given in the graph: "Forecasting volume and comparing it with actuals is routine modelling; the team reviews the resulting effort estimate rather than each forecast." So forecasts and comparisons are made with no person approving each one, and the effort estimate is reviewed afterwards. Which role reviews it for the team is not recorded; the Support specialist, as the accountable role, is the *Proposed* reviewer (open question 5).

*Proposed* (shape only): what it records is called the **support demand forecast** (forecast volume for a period), the **forecast comparison** (actual volume set against the forecast) and the **support effort needed** (the effort the forecast points to).

## Starts when

The support service is set up for a product or comes up for review as the product and its customers change (trigger of `pt:journey/support-service-review`), after support performance and satisfaction have been measured (stage 1). A comparison of actual with forecast volume needs a period for which customer support requests are held in Customer support (`pt:catalog/contract/support-request-handling`, guarantee 1).

## Ends when

A support demand forecast for a period is recorded, actual volume has been compared with any earlier forecast for the periods that have passed, and the support effort needed is available to the Support specialist, who brings it to the matching of support effort to commitments (stage 4) and to the design of the support service (stage 3).

## Exceptions

Settled by the sources:

- **The effort needed is asked for as a commitment or a decision.** It is neither. Planned work is matched to a member's commitment only once the member has accepted the match (`pt:catalog/contract/commitment-and-capacity-matching`, guarantee 1), and changes to support are agreed by the team (*Designing and reviewing the support service*, stage 5; [consensus, not voting](../invariants/consensus-not-voting.md)).
- **Business Support is asked to forecast the team's support demand.** It does not: Business Support supplies analytics methods and training only, and the team does its own analysis ([Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md)).
- **No support requests are held for the period to compare.** No comparison is made for it (precondition of the contract).

Not settled; each is an open question:

- Which periods a forecast covers and how often it is made.
- How volume is turned into effort (the basis of the support effort needed).
- How the support effort needed reaches Project management (no context-map row).
- Usage and customer analysis from Business analytics (no context-map row).
- Which role reviews the effort estimate after the effect, and what follows when it is not accepted.

## Rules it depends on

- [Consensus, not voting](../invariants/consensus-not-voting.md) (Product Team, draft): the forecast and the effort estimate inform the team's decision and decide nothing.
- [Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft): the team forecasts its own demand; using a published method needs no approval.
- That forecasts are made with no person approving each one, and the effort estimate reviewed afterwards, rests on the graph's candidate mode only; no catalog rule states it.

Jurisdiction: a forecast counts requests; it states no law. If it were to use support records that name a customer contact, which privacy law applies (US federal and the US states involved, not listed; Canada federal and provincial) has no source in the RAG.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/support-service-review`, Designing and reviewing the support service | 2, Forecast of support demand |

## Specification

[`../specifications/support-demand-planning.feature`](../specifications/support-demand-planning.feature)

## Contract

[`../contracts/support-demand-planning.md`](../contracts/support-demand-planning.md) (draft). No cross-domain contract: no context-map row carries the support effort needed to Project management, or analysis from Business analytics to Customer support.

## Open questions

1. **Forecast periods.** Which periods a forecast covers, how far ahead, and how often it is made or compared. None is recorded.
2. **From volume to effort.** How the forecast volume becomes the support effort needed (for example by the measures of Support performance measurement, whose measures are themselves not recorded). None is recorded.
3. **Hand-over to Project management.** The graph and the journey ("leads to Management: project management (support effort)") send the support effort needed to Project management; no context-map row carries it from Customer support. The Support specialist is named at stage 4, but a role carrying it is not a recorded link.
4. **Business analytics.** The graph makes Business analytics the source of usage and customer analysis for the forecast; no context-map row carries analysis to Customer support.
5. **Review after the effect.** The mode reason says "the team reviews the resulting effort estimate"; which role reviews it for the team, and what happens when the review does not accept it, is not recorded.
6. **Promised service levels.** Whether the effort needed must allow for the service levels promised to customers in the contract register (Sales & customer contracts); no row runs from that subdomain to Customer support.
7. **How long forecasts and comparisons are kept**: no period is published.

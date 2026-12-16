---
id: mgmt:catalog/capability/company-benchmarking
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.1
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries); corrected in approval round 5c (B3)"
graph_nodes: [mgmt:capability/company-benchmarking]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy row; Decisions from review, "Who owns lobbying, community relations and benchmarking?"; open question 3)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:rag/organizational-operating-model
---

# Company benchmarking

Compares the corporation's performance and practices with those of other companies and feeds the results into strategy. (Graph description, meaning unchanged.)

## Where it sits

Strategy subdomain, Strategy & Governance domain, Management Team (Management domain map, Strategy row: "Also benchmarking against other companies"; Decisions from review: "Benchmarking sits with **Strategy**"). A subdomain says where the responsibility lives; it does not act.

It is not the pay benchmark: the market a published pay rate is based on is kept in Talent acquisition (Management glossary, "Pay benchmark").

## Roles

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`).
- Contributing: Chief technology officer (`mgmt:role/chief-technology-officer`), "comparison of technology practices"; Portfolio steward (`mgmt:role/portfolio-steward`), "comparisons relevant to the products and Product Teams".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can gather comparators and produce the comparison; a role holder checks its validity before it feeds strategy.

## Starts when

A portfolio review is due or the strategy changes (`mgmt:journey/portfolio-review-cycle`, trigger), or the strategy is due for renewal or called into question (`mgmt:journey/corporate-strategy-cycle`, trigger). Both journeys are candidates.

## Ends when

A comparison the Management Team has approved by consensus (mgmt-088) is available to strategy work in Strategy and, where it concerns the products and Product Teams, to Product portfolio management (graph edge, "destination of comparisons relevant to the products and Product Teams"); or the compiled comparison is returned with reasons and nothing relies on it.

## Exceptions

None is settled by a recorded decision; each is an open question.

- No comparable company, or no usable outside information, can be found.
- The corporation's own figures for the comparison are not available.
- A comparison already approved rests on outside information that is later found to be wrong.

## Rules it depends on

No catalog policy or invariant exists for this capability.

- Management domain map, Decisions from review, "Who owns lobbying, community relations and benchmarking?": benchmarking sits with Strategy.
- Management context map, section 1, Governance to Strategy ("Strategy is set within the authority governance grants"): who may approve a comparison is a decision right defined in Governance.
- Operating model, "Benchmarks, risks and next decisions" (evidence, not policy): reference models are "design precedents, not proof of Durion's future performance"; "Use proven mechanisms selectively; validate Durion's model through practice."

No external constraint is stated. What US law (federal antitrust law in particular) allows competitors to exchange or compare is not in the RAG, so no rule is stated here; Canada likewise. See the notes' evidence needed.

## Used by

- `mgmt:journey/portfolio-review-cycle`, stage 3, "Update of investment cases".
- `mgmt:journey/corporate-strategy-cycle`, stage 3, "Assessment of the corporation's own capability and position".

## Specification

[`../specifications/company-benchmarking.feature`](../specifications/company-benchmarking.feature)

## Contract

[`../contracts/company-benchmarking.md`](../contracts/company-benchmarking.md) (draft)

## Open questions

1. Which companies are compared, on which measures and practices, and how often. Nothing is recorded; the operating model names reference models for the operating model only.
2. Where the outside information comes from. The context map has one external party that could carry it ("Industry analysts & associations | Strategy | Market intelligence"); whether benchmarking uses that link, bought data or public information is not recorded.
3. No context-map row carries the corporation's own financial figures from Accounting & financial reporting to Strategy; the graph relates them. Needs agreement from `mgmt-finance-investor-relations`.
4. Which Management subdomain uses Business Support's analytics methods and common metric definitions is open question 3 of the Management domain map; the context map places it in Strategy until decided. Needs agreement from `bss-marketing-analytics-enablement`.
5. *Settled* (open register mgmt-088): the approval is the Management Team's consensus decision; it is not on the executive decision list. The CEO is the accountable role (candidate) for preparing it.
6. Whether an investment case may be updated without a current comparison. In the portfolio review both are used in one stage and no source makes the comparison a condition.
7. Whether a comparison may be shown outside the Management Team (to a Product Team, the board or investors). If it leaves the company, the disclosure gate applies ([policy](../policies/disclosure-gate-for-what-leaves-the-company.md)).
8. Whether comparing pay or people practices belongs here or with the pay benchmark in Talent acquisition.

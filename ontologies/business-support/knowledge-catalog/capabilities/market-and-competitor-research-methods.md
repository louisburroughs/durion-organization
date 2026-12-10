---
id: bss:catalog/capability/market-and-competitor-research-methods
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/market-and-competitor-research-methods]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 12)
---

# Market and competitor research methods

Provides methods teams use to size a market and to analyse competitors and substitute products for their own product, and that the Management Team uses for its corporate market intelligence (decided, Marketing & Analytics Enablement 12). The capability supplies methods, not research: each team makes its own study.

## Where it sits

Marketing methods & training subdomain, Marketing & Analytics Enablement domain, Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

Candidates from the graph; none is agreed.

- Accountable: Marketing methods steward (`bss:role/marketing-methods-steward`).
- Contributing: Analytics methods steward (`bss:role/analytics-methods-steward`): analysis methods for the market and customer data the research produces.
- In `mgmt:journey/corporate-strategy-cycle`, stage 1, the Management Team's Portfolio steward and Chief executive officer gather their own market intelligence. In the Product Team journey "Positioning the product" the Business analyst, Product marketer and Pricing steward study their own market.

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: the capability supplies methods, not research; AI drafts them from published practice and a role holder approves each.

## Starts when

One of these, each from a journey map (candidates):

- A research method is drafted or revised (`bss:journey/marketing-method-lifecycle`, stage 2).
- A team asks how to apply a research method, or the Management Team asks for methods for market intelligence (`bss:journey/method-application-help`, stage 2; `bss:journey/management-team-method-support`, stage 2).
- A team picks up a method to study its own market and competitors. In `mgmt:journey/corporate-strategy-cycle`, stage 1, that is the Management Team gathering market intelligence for the corporate strategy.

## Ends when

The team holds the approved research methods and sizes its own market and analyses its own competitors and substitute products with them; for the Management Team, it gathers its own corporate market intelligence with them. Business Support has made no study.

## Exceptions

Settled by recorded text:

- Business Support is asked to make a team's market or competitor study, or the Management Team's market intelligence: it declines; the team still holds the methods ([Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md); graph mode reason, "supplies methods, not research").

Settled by decision (Business Support, `decisions-steward-survey.md`):

- **Corporate market intelligence** (Marketing & Analytics Enablement 12): the methods serve the Management Team's corporate market intelligence as well as Product Teams, with a new context-map row from Marketing methods & training to Strategy. Needs agreement from `mgmt-strategy-governance`.

Resting on the graph's mode (candidate):

- A drafted method has not been approved by the Marketing methods steward: it is not provided as a method.

Not settled; each is an open question:

- A method is to be revised or retired (whether the library review covers research methods depends on open question 3).
- A method touches a legal limit on how competitors may be researched.

## Rules it depends on

- [Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft).
- Business Support context map, design principles 1 and 2 ("Product Teams are customers", "Enable, don't gate"): a team needs no approval to use a method. No catalog entry states the principles yet.

## Used by

- `mgmt:journey/corporate-strategy-cycle`, stage 1, "Gathering of market intelligence".
- `bss:journey/marketing-method-lifecycle`, stage 2.
- `bss:journey/method-application-help`, stage 2.
- `bss:journey/management-team-method-support`, stage 2.
- Product Team journey map: "Positioning the product", stage 1, "Study of the market and competitors".

## Specification

[`../specifications/market-and-competitor-research-methods.feature`](../specifications/market-and-competitor-research-methods.feature)

## Contract

[`../contracts/market-and-competitor-research-methods.md`](../contracts/market-and-competitor-research-methods.md) (draft)

## Open questions

1. Settled (Marketing & Analytics Enablement 12): the capability serves the Management Team's corporate market intelligence. The graph description ("for their own product") and its `relates_to` edges (Product Team subdomains only) do not yet say so.
2. The context-map row from Marketing methods & training to Strategy (Marketing & Analytics Enablement 12) is now in both teams' context maps; no cross-domain contract is written for it yet. `bss.undecided.research-methods-for-corporate-market-intelligence` is retired (second open register, points confirmed, point 16).
3. Whether the approved methods are published through the Marketing method library or by this capability: `bss:journey/marketing-method-lifecycle` names both at drafting (stage 2) and only the library at publication (stage 5).
4. Revision and retirement: settled by Marketing & Analytics Enablement 4 (a method is revised through a new approved release and retired by an approved mark at the scheduled method library review, staying readable, marked retired, for a notice period); `bss.undecided.method-revision-or-retirement` is retired (second open register, points confirmed, point 16). The third open register (10 December 2026) set the notice period at 90 days after the retirement is approved, then the archive (P-02, draft), the review point at once a year from publication, earlier if usage reports show no use for six months (P-03, draft), and the Marketing methods steward as the role that proposes and approves the mark (R-04). Which capability marks these methods at the review follows open question 3; the gap in `bss:journey/marketing-method-lifecycle`, stage 7, is for the steward to close.
5. Legal limits on researching competitors and on using market and customer data in research (United States federal and state law first, the states not listed; Canada after): the RAG holds no source, so none is stated and no scenario covers it. Stage 3 of `bss:journey/marketing-method-lifecycle` builds advertising, consent and privacy constraints into methods; whether that stage applies to research methods is not recorded.
6. Where help with applying a method stops and making the team's study begins (gap in `bss:journey/method-application-help`, stage 2).
7. Which published practice the methods are drafted from is not recorded, and the RAG holds no source for it.
8. How a draft method is tried with a team before publication is not described (gap in `bss:journey/marketing-method-lifecycle`, stage 2).
9. Where this capability's methods end and the Analytics method library's begin for "analysis of the market and customer data the research produces" (graph, `relates_to` Business analytics) is not drawn; the two subdomains share a model inside the domain.

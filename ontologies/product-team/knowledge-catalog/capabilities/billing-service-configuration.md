---
id: pt:catalog/capability/billing-service-configuration
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/billing-service-configuration]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market; Product Development, DevOps)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
  - pt:catalog/invariant/consensus-not-voting
---

# Billing service configuration (Product Team)

Keeps plans and prices correctly set up in the standard billing service embedded in the product. (Graph description; candidate capability, `props.basis: proposal`.) The Management Team's graph holds a capability of the same name (`mgmt:capability/billing-service-configuration`, in Revenue collection & billing operations); how the two divide the work is not drawn (open question 1).

## Where it sits

Pricing & subscriptions subdomain, Go-to-Market domain, Product Team: "Billing runs through the standard billing service embedded in the product; the Management Team collects revenue centrally" (domain map). (A subdomain says where the responsibility lives; it does not act.) The embedded billing integration is run in DevOps; billing data goes to Revenue collection & billing operations (Management Team), which collects revenue centrally.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Pricing steward (`pt:role/pricing-steward`).
- Contributing: Delivery engineer (`pt:role/delivery-engineer`): "Configuration of plans and prices in the embedded billing integration".
- In the journey, the Billing operations specialist (`mgmt:role/billing-operations-specialist`, Management Team) holds the Management Team's capability of the same name.

## How it is done

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: AI can translate agreed plans and prices into billing setup; a role approves each change because errors misbill customers.

## Starts when

The team has agreed new or revised prices or plans (*Introducing or changing prices and plans*, stage 6, after "Team agreement of prices and plans"), or agreed a change to bring them within a changed pricing limit, or plans and prices are prepared for a release.

## Ends when

The plans and prices set up in the billing service are the ones the team agreed, and the Pricing steward has approved the setup. The journey's outcome: "Agreed prices and plans are live in billing, within the pricing limit".

## Exceptions

Settled by a recorded rule, or resting on the candidate mode:

- A proposed setup changes nothing in billing until the Pricing steward approves it; a declined proposal leaves billing as it was (mode; candidate).
- Only plans and prices the team has agreed are set up. Configuration sets no price and designs no plan ([policy](../policies/prices-and-plans-within-the-team-pricing-limit.md), point 1).

Not settled; each is an open question:

- Which parts of the billing service's setup are the team's and which are Revenue collection & billing operations'.
- A changed price or plan for customers already subscribed (journey gap, stage 7).
- A setup found wrong after customers were billed on it.

## Rules it depends on

- [The team sets its own prices and plans, within the team pricing limit](../policies/prices-and-plans-within-the-team-pricing-limit.md) (Product Team, draft): what is set up is what the team set.
- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): the journey sets up what the team agreed (stages 5 and 6).
- [Subscription fees are paid by card on file or prepayment](../policies/subscription-fees-by-card-on-file-or-prepayment.md) (Product Team, draft): no plan is set up to be paid on credit.

## Used by

- `pt:journey/price-and-plan-change` (*Introducing or changing prices and plans*), stage 6, "Configuration in the billing service".
- Product Team journey map: self-service sign-up (stage 1); *Responding to a change in the team pricing limit* (stage 4); the launch journey (stage 3); the billing integration journey (stages 1 and 3).
- Management journey map: the plan and price journey (stage 2, "Configuration in the billing service"), new-product billing set-up, the ending of billing on retirement, and operational set-up of a new venture. Technical journey map: "Configuration of the billing service for products". Each records the same gap.

## Specification

[`../specifications/billing-service-configuration.feature`](../specifications/billing-service-configuration.feature)

## Contract

[`../contracts/billing-service-configuration.md`](../contracts/billing-service-configuration.md) (draft)

## Open questions

1. The split between the team's plan setup and the Management Team's configuration of the billing service is not drawn in either domain map (journey gap, in three teams' journey maps). The Management journey map adds: "the domain map puts the configuration and data in Revenue collection & billing operations. Who may change a plan's configuration is not stated." This entry reads the team's part as setting up the plans and prices the team agreed, and nothing else.
2. Whether a setup the Pricing steward has approved also needs anything from Revenue collection & billing operations before it is live (for example on sales tax: the journey "leads to" sales tax oversight on new plans). Between a team and a Product Team an interface is never a routine approval gate unless a decision says so; none does.
3. How a changed price or plan takes effect for existing subscribers (journey gap, stage 7).
4. What is done when a setup is found wrong after customers were billed: credits and refunds are decided in Customer success & accounts and issued by central billing; nothing links a setup error to them.
5. When the secondary mode (deterministic) applies, that is, which setup changes need no approval.
6. What law applies to how a price is charged and shown, and to sales tax on a plan (US states, which are not listed; then Canada). Not in the RAG; no rule is stated.

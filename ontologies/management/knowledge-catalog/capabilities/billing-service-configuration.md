---
id: mgmt:catalog/capability/billing-service-configuration
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/billing-service-configuration]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Revenue collection & billing operations; Decisions from review, "Is the standard billing service part of the finance system?", "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?" and "Where does the payment platform account for a product's own customer payments sit?")
  - ontologies/management/domain-models/context-map.md (section 1, Workplace technology & support to Revenue collection & billing operations; section 3, Billing service provider, Product Teams and Technical Team with Revenue collection & billing operations)
  - ontologies/management/domain-models/journey-map.md (journeys that use the capability; the gap "Who may change a plan's configuration is not stated")
  - ontologies/product-team/domain-models/domain-map.md (Pricing & subscriptions; DevOps)
  - ontologies/product-team/domain-models/context-map.md (Billing service provider and Pricing & subscriptions; Pricing & subscriptions, "billing data")
  - ontologies/product-team/domain-models/journey-map.md (Introducing or changing prices and plans, stage 6 and its gap)
  - ontologies/technical/domain-models/context-map.md (Component sourcing, "billing requirements ⇄ standard billing service")
  - ontologies/management/knowledge-catalog/glossary.md (Finance system, Configuration change (finance system), Shared vendor, Delegated limits)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 3)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-030)
---

# Billing service configuration

Configures the standard billing service and looks after the data in it, as a system separate from the finance system.

## Where it sits

Revenue collection & billing operations subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) By decision, the billing service is separate from the finance system: its configuration and data sit here, the vendor relationship with the billing provider sits in Procurement, and staff accounts and access to the provider's console sit in Workplace technology & support. The configuration and data of the finance system sit in Accounting & financial reporting. The Technical Team sources the one standard billing service and provides the integration; each Product Team embeds and runs billing in its product (DevOps) and sets its prices and plans within the pricing limit (Pricing & subscriptions). The Product Team graph holds a capability of the same name (`pt:capability/billing-service-configuration`); see Open questions 1.

## Roles

- Accountable: Billing operations specialist (`mgmt:role/billing-operations-specialist`).
- Contributing: Financial controller (consistency of billing data with the separate finance system).
- In `pt:journey/price-and-plan-change`, stage 6 names the Pricing steward and the Delivery engineer (Product Team) beside the Billing operations specialist.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can prepare and test configuration changes; a role holder approves each because errors charge every customer wrongly.

## Starts when

A stated need calls for a change to what the standard billing service is set up to hold or do.

In `pt:journey/price-and-plan-change`, stage 6 ("Configuration in the billing service"), the need is that a Product Team has agreed new or revised prices and plans by consensus (stage 5) and they are to go live in billing.

## Ends when

The change a role holder has approved is in effect in the billing service, or a declined change does not stand and the configuration is unchanged. In the journey the outcome is: agreed prices and plans are live in billing, within the pricing limit.

## Exceptions

Settled by a map, a decision or a catalog entry:

- The billing service is not part of the finance system: nothing configured here changes the finance system's configuration or data (Decisions from review, "Is the standard billing service part of the finance system?").
- Staff accounts and access to the provider's console are not granted here; they sit in Workplace technology & support (same decision; context map, Workplace technology & support to Revenue collection & billing operations).
- The contract and the relationship with the billing provider are not held here; they sit in Procurement (Decisions from review, shared vendor).
- Prices and plans are the Product Team's to set within the pricing limit: configuration does not weigh, approve or refuse a team's agreed prices (Product Team domain map, Pricing & subscriptions; an interface to a Product Team is never a routine approval gate).
- Sales tax is handled by the billing provider (domain map, Tax & statutory filings).
- The one platform account of the standard payment service, used when a product takes card payments from its own customers, sits here beside Durion's own billing. Its configuration and the provider's secret credentials for it are held and changed here, under the same approval as any other change. Two things are not done here, because they are the Product Team's (`pt:capability/billing-integration-operation`): onboarding a customer's own account under the platform account, and running the integration. Customers' money never passes through Durion's accounts: a customer is the merchant of record on its own account (Decisions from review, "Where does the payment platform account for a product's own customer payments sit?", The Board, 15 December 2026; EP-ARC-10, a proposed standard).
- Configuration changes stay approved by a role holder (mode above). Collecting a customer-started first fee within the approved offering runs unattended in billing operations once configured; Shared Operations 15 is named here: a person confirms any irreversible or outward effect beyond that (conflict 15). The approved offering bounds the first fee, and a start outside it goes to a person (point 3, confirmed 9 December 2026). The cap on an unattended first fee is held in this capability's configuration: it is the highest first-period price in the approved offering, with no fixed dollar figure, and a person decides any first fee above it (The Board, P-30, third open register item mgmt3-074, draft; it replaces the optional cap of point 3). It is an exception threshold, not a second pricing limit.

Not settled; each is an open question:

- What the Product Team's capability of the same name still does once the team hands over its published prices and plans (Go-to-Market 5; Open questions 1).
- A change that would charge existing subscribers differently: notice and migration have no capability (gap in the journey, stage 7).
- A change is found to be wrong after it took effect.
- The billing provider does not confirm a change.
- What looking after the data covers (correction, retention, disposal) under Business Support's security and privacy policy for billing data.

## Rules it depends on

- "Is the standard billing service part of the finance system?" (Management domain map, Decisions from review): no; configuration and data here, vendor relationship in Procurement, staff access in Workplace technology & support. Recorded as a decision; no catalog entry.
- "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?" (Management domain map, Decisions from review): Procurement.
- Delegated limits (Management glossary): the team pricing limit is set in Governance and published by Business Support in the service catalog; its value is not yet defined.
- Business Support's security and privacy policies (Data Management & Security): one of the constraints a team must accept as they are. Which policy binds billing data is not in a catalog; see Open questions 6.
- The approval of each change rests on the capability's candidate mode, not on a recorded rule.

## Used by

- `pt:journey/price-and-plan-change`, stage 6, "Configuration in the billing service".
- Also, per the graphs: `mgmt:journey/product-billing-setup` (stage 2), `mgmt:journey/venture-financial-setup` (stage 5), `mgmt:journey/product-financial-wind-down` (stage 2), `mgmt:journey/shared-vendor-contracting` (stage 6), `pt:journey/billing-integration-change` (stage 3) and `tech:journey/billing-service-sourcing-and-integration` (stage 6); not examined for this entry.

## Specification

[`../specifications/billing-service-configuration.feature`](../specifications/billing-service-configuration.feature)

## Contract

[`../contracts/billing-service-configuration.md`](../contracts/billing-service-configuration.md) (draft). No cross-domain contract was written: no context-map row carries a team's agreed prices and plans to Revenue collection & billing operations to be configured (see the run notes, hand-overs without a row); on the row "Product Teams, Revenue collection & billing operations: Billing data from each product's embedded billing" the Product Team owns what is exposed; the row from Workplace technology & support is that subdomain's to write.

## Personal data

The configuration is not personal data by kind. The data in the billing service includes customers' identities and payment records; where a customer is an individual that is personal data, held in the billing service (Revenue collection & billing operations) and flagged in the contract. Card details are handled by the billing service provider; nothing in this entry says they are held by Durion.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal, tax or security rule. See the run notes, evidence needed.

## Open questions

1. **The split with the Product Team's capability of the same name.** Both graphs hold a billing service configuration capability; the domain map puts the configuration and data here, and the Product Team sets prices and plans. *Settled* (Go-to-Market 5): the team agrees and publishes its prices and plans in Pricing & subscriptions and hands them over, and this capability configures them in the billing service as a service, without re-checking the price. What the Product Team's capability of the same name still does is for `pt-go-to-market`.
2. *Settled* (Go-to-Market 5): configuration does not re-check the price, so the limit is not checked here. The limit's value is still not defined.
3. Whether, and how, a change is tested before it is approved (the graph's reason says AI can prepare and test; no source says what a test must show).
4. Who may approve a change, and whether the Financial controller's view on consistency with the finance system is needed before approval.
5. What happens when a change is wrong after it took effect, and how customers charged wrongly are put right.
6. What looking after the billing data covers, and which of Business Support's security and privacy policies bind it.
7. *Settled for a Product Team* (second open register, pt2-030): a team's agreed prices and plans arrive on the row Pricing & subscriptions to Revenue collection & billing operations, widened to two-way, and the acceptance of the hand-over (configured, or returned with reasons) goes back on it to `pt:capability/billing-service-configuration`, read by `pt:capability/sales-readiness-confirmation`; the acceptance is not a re-check of the price. Still open: how a need reaches this capability from the Technical Team (billing requirements).
8. Outside rules that bear on billing configuration (card-data security, sales tax on new plans, notice to customers of a price change; US federal and the states involved, then Canada) have no source in the RAG.
9. **Settled (Finance & Investor Relations 13, 7 December 2026):** this capability sets a new plan's sales tax treatment before the plan goes live; a plan does not go live without it. A sales tax difference found later is corrected here only after Tax & statutory filings has decided it. What the treatment must be (which states, which product taxability) is not stated and no source is in the RAG.
10. **Settled (Finance & Investor Relations 7):** at a product's financial wind-down, billing for the product ends only after the unused prepayments have been refunded.
11. **Settled (Finance & Investor Relations 5):** Durion runs billing itself on a bought service; the mode and in-house provider stand. The split with the Product Team's own configuration capability (question 1) is not settled by it.
12. **Settled (The Board, 15 December 2026, "Where does the payment platform account for a product's own customer payments sit?"):** the payment platform account sits here (Exceptions). Still open:
    - No context-map row or cross-domain contract carries a customer account a Product Team has onboarded, or a change the platform account needs, between Revenue collection & billing operations and `pt:capability/billing-integration-operation`.
    - No graph edge links the two capabilities for this purpose.
    - Whether any fee is earned on customers' payments is not recorded.

    The request to the Product Team and the graph is in `ontologies/technical/domain-models/reviews/engineering-principles/standards-review/payment-account-knock-on.md`.

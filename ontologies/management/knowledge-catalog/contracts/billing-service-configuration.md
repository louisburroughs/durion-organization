---
id: mgmt:catalog/contract/billing-service-configuration
status: draft
steward: TBD
version: 0.2.0
supersedes:
contract_kind: capability
capability: mgmt:capability/billing-service-configuration
graph_nodes: [mgmt:capability/billing-service-configuration]
sources:
  - mgmt:catalog/capability/billing-service-configuration
  - mgmt:catalog/specification/billing-service-configuration
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 3)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-030)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-30, P-35)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-043, pt4-048; README W row mgmt4-004)
---

# Billing service configuration: capability contract

Promises everyone who relies on the standard billing service that its configuration changes only by a change prepared for a stated need and approved by a role holder, that the billing service stays separate from the finance system, and promises a Product Team that configuration never weighs the prices and plans the team has agreed. Written for `pt:journey/price-and-plan-change`, stage 6. The team agrees and publishes its prices and plans in Pricing & subscriptions and hands them over; this capability configures them in the billing service as a service, without re-checking the price (Go-to-Market 5). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The need for a change | What the billing service is to hold or do differently, and why. An input fact, not a request that is approved. In the journey: the prices and plans a Product Team has agreed by consensus, on the row Pricing & subscriptions to Revenue collection & billing operations, widened to two-way (second open register, pt2-030) | Pricing & subscriptions (Product Team) in the journey; Revenue collection & billing operations for its own needs; Open for the Technical Team's billing requirements | no | always |
| The current configuration | What the billing service is set up to hold and do | Revenue collection & billing operations; reaches the provider through an anti-corruption layer (context map, Billing service provider) | no | always |
| The team pricing limit | The delegated limit for pricing (Management glossary, "Delegated limits") | Governance; published by Business Support in the service catalog. Open: its value, and whether configuration checks it (entry, open question 2) | no | Open |
| The approval or the decline of a prepared change | A role holder's decision on the change | Billing operations specialist (candidate role). Open: who may approve (entry, open question 4) | no | always, before a change is in effect |
| Tax & statutory filings' decision on a sales tax difference | How a difference found by sales tax oversight is to be corrected (Finance & Investor Relations 13) | Tax & statutory filings | no | before a sales tax correction |
| The refunds issued at a wind-down | That unused prepayments have been refunded (Finance & Investor Relations 7) | Revenue collection & billing operations (refund and credit issuance) | no | before billing of a retired product ends |
| The provider's confirmation | That the change is in effect in the billing service (context map, Billing service provider: two-way) | Billing service provider (external party, through an anti-corruption layer) | no | before a change is treated as in effect |
| The standard billing service, made known as sourced | Which service is the one standard billing service for every product (`tech:catalog/contract/component-sourcing-build-or-buy-to-revenue-collection-billing-operations-standard-billing-service`, Exposed; event `tech:event/billing-service-sourcing/standard-billing-service-sourced`) | Component sourcing (build or buy), Technical Team | no | when the service is first sourced or replaced (open register 2, Confirmation 23) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The prepared change, awaiting approval | A change to the configuration, prepared for the stated need. Open: whether it is tested first (entry, open question 3) | Billing operations specialist | no |
| The configuration in effect | What the billing service is now set up to hold and do | Revenue collection & billing operations; Billing service provider (external party) | no |
| The acceptance of the hand-over | For a team's agreed prices and plans: that they are configured, or the hand-over returned with reasons; it states only that billing is configured and is not a re-check of the price (second open register, pt2-030) | Pricing & subscriptions (Product Team), on the row widened to two-way; received by `pt:capability/billing-service-configuration` and read by `pt:capability/sales-readiness-confirmation`. For a need stated elsewhere: *Proposed* shape only, no row | no |

The data in the billing service (customers' identities and payment records) is neither an input nor an output of a configuration change. It is held in Revenue collection & billing operations and is personal data where a customer is an individual.

## Preconditions

1. A need for a change has been stated ("A configuration change takes effect only once a role holder has approved it", Given: "prepared for a stated need").
2. For a change to be in effect: a change has been prepared for the need ("A prepared change that is not approved changes nothing", Given).
3. For a change to be in effect: a role holder has approved the prepared change ("A configuration change takes effect only once a role holder has approved it"; rests on the capability's candidate mode).
4. For a new plan to go live: its sales tax treatment has been set here ("A new plan's sales tax treatment is set before the plan goes live"; Finance & Investor Relations 13).
5. For a correction of a sales tax difference: Tax & statutory filings has decided the difference (Finance & Investor Relations 13).
6. For billing of a product being wound down to end: its unused prepayments have been refunded (Finance & Investor Relations 7).

## Guarantees

1. A change to the configuration of the standard billing service is in effect only once a role holder has approved it ("A configuration change takes effect only once a role holder has approved it").
2. A prepared change that no role holder has approved changes nothing: customers are billed on the configuration in effect before it ("A prepared change that is not approved changes nothing").
3. A declined change does not stand and the configuration is unchanged ("A declined change does not stand").
4. Nothing configured here changes the configuration or data of the finance system ("The billing service stays separate from the finance system").
5. No account on, or access to, the billing provider's console is granted here ("Access to the billing provider's console is not granted here").
6. Configuration never weighs, approves, refuses or re-checks the prices and plans a Product Team has agreed and handed over: they arrive as a fact (entry, Exceptions; "A team's handed-over prices and plans are configured without re-checking the price"; Go-to-Market 5).
7. Nothing here holds or changes the contract with the billing provider (entry, Exceptions; no scenario).
8. No new plan goes live without its sales tax treatment, and no sales tax difference is corrected before Tax & statutory filings has decided it (Finance & Investor Relations 13).
9. Billing for a product being wound down ends only after its unused prepayments are refunded (Finance & Investor Relations 7).
10. The cap on an unattended first fee is held in this configuration: it is the highest first-period price in the approved offering, with no fixed dollar figure, and a person decides any first fee above it; it is an exception threshold, not a second pricing limit (point 3; The Board, P-30, third open register item mgmt3-074, 10 December 2026, draft, replacing the optional cap).
11. When a product is wound down, customers are given notice 60 days before billing ends ("Customers are given 60 days' notice before billing ends at a wind-down"; The Board, P-35, third open register item mgmt3-078, draft, "needs evidence"). The notice is given from Revenue collection & billing operations, as the customer is told there (non-payment policy, point 3); `issue-wind-down-notice` in the tool design sends it (fourth open register, mgmt4-004). The 60 days are a minimum: a customer contract or a law that asks for more wins (K-19). The Product Team's retirement files cite P-35 and P-36 by reference (pt4-048, option C). The notice says one fixed list of facts: the product, the date billing ends (at least 60 days after the notice, P-35), that unused prepayments are refunded (P-36), and whom to contact; sent in-app and by email (The Board, P-08, fifth open register, 11 December 2026, draft; mgmt5-048). Before it is sent, the Billing operations specialist (`mgmt:role/billing-operations-specialist`) approves a notice an AI agent prepared: the end date matches Product portfolio management's decision and is at least 60 days after sending (The Board, R-03, fifth open register; mgmt5-060). Whether any state's or province's law asks for more content or notice is not checked (state law parked, E-03; research item mgmt5-062).
12. The one platform account of the standard payment service, used when a product takes card payments from its own customers, is configured here, beside Durion's own billing. The provider's secret credentials for it are held here, and the account changes only under guarantees 1 to 3.
    - Nothing here onboards a customer's own account or runs a product's integration. Both are the Product Team's (`pt:capability/billing-integration-operation`).
    - Nothing configured here routes a customer's money through Durion's accounts. A customer is the merchant of record on its own account.

    Source: Management domain map, Decisions from review, "Where does the payment platform account for a product's own customer payments sit?" (The Board, 15 December 2026). EP-ARC-10 is a proposed standard.

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers the `undecided`, `not-found` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change is to be prepared and no need has been stated | `mgmt.not-ready.billing-service-change-not-stated` (*new*) | Nothing is prepared | States the need, then starts again |
| (Settled, Go-to-Market 5: the team agrees and publishes its prices and plans and hands them over; configuration is made here as a service) | `mgmt.undecided.billing-configuration-split-with-team-plan-setup` (*new*) is no longer raised here | The configuration is made here from the handed-over prices and plans | None |
| (Settled, Go-to-Market 5: the price is not re-checked here) | `mgmt.undecided.pricing-limit-check-at-configuration` (*new*) is no longer raised here | Nothing is treated as within or outside a limit here (guarantee 6) | None |
| A change is to take effect, or is asked for as the configuration, and no role holder has approved it | `mgmt.not-ready.billing-service-change-not-approved` (*new*) | The configuration in effect is unchanged (guarantee 2) | Takes the prepared change to approval |
| The role holder declines a prepared change | `mgmt.declined.billing-service-change-not-accepted` (*new*) | The change does not stand; the configuration is unchanged (guarantee 3) | Changes the need or has the change prepared again |
| A change is asked about, approved or declined and none has been prepared | `mgmt.not-found.billing-service-change-not-found` (*new*) | Nothing is returned as a change | Checks whether a need was stated |
| It is asked whether, or how, a change must be tested before approval | `mgmt.undecided.billing-service-change-testing` (*new*) | Nothing is assumed | Stops and raises the open question (entry, open question 3) |
| An account on, or access to, the provider's console is asked for here | `mgmt.not-permitted.console-access-outside-workplace-technology` (*new*) | No account or access is granted (guarantee 5) | Takes the need to Workplace technology & support |
| A change to the finance system's configuration or data is asked for here | `mgmt.not-permitted.finance-system-change-outside-accounting` (*new*) | The finance system is unchanged (guarantee 4) | Takes the need to Accounting & financial reporting |
| The billing provider has not confirmed that an approved change is in effect | `mgmt.provider-unavailable.billing-service-change-not-confirmed` (*new*) | The change is not treated as in effect | Asks the provider again; Open |
| A change in effect is found to be wrong, or existing subscribers would be charged differently by it | `mgmt.undecided.billing-change-effect-on-existing-subscribers` (*new*) | Nothing is corrected or migrated by assumption | Stops and raises the open question (entry, open question 5; journey gap, stage 7) |
| It is asked what looking after the billing data requires (correction, retention, disposal) | `mgmt.undecided.billing-data-care-not-defined` (*new*) | Open | Stops and raises the open question (entry, open question 6) |
| Billing for a wound-down product would end fewer than 60 days after its customers were given notice | `mgmt.not-permitted.billing-end-before-wind-down-notice-period` (*new*, proposed in the fourth open register apply notes) | Billing does not end before 60 days after the notice (guarantee 11) | Product portfolio management is told; the end of billing waits until 60 days after the notice. The same request succeeds unchanged once 60 days after the notice have passed: retry yes, after waiting (The Board, P-12, fifth open register, mgmt5-052) |

## Rules enforced

- Management domain map, Decisions from review, "Is the standard billing service part of the finance system?" (no catalog entry): guarantees 4 and 5.
- Management domain map, Decisions from review, the shared vendor decision (no catalog entry): guarantee 7.
- Management domain map, Decisions from review, "Where does the payment platform account for a product's own customer payments sit?" (The Board, 15 December 2026; no catalog entry): guarantee 12.
- Product Team domain map, Pricing & subscriptions ("Setting prices and plans within the Management Team's pricing limits"), and the context-map design rule that an interface to a Product Team is never a routine approval gate: guarantee 6.
- The capability's candidate mode (graph: "a role holder approves each because errors charge every customer wrongly"): precondition 3, guarantees 1 to 3. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Introducing or changing prices and plans* (`pt:journey/price-and-plan-change`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team decision record (`pt:capability/team-decision-record`) | precedes | Billing service configuration | Order only: stage 5 (team agreement of prices and plans) comes before stage 6. No row carries the agreed prices and plans to this capability, so no `requires` is reported |
| Billing service configuration | requires | Billing service configuration (Product Team) (`pt:capability/billing-service-configuration`) | Revenue collection & billing operations configures the prices and plans the team agrees, publishes and hands over, without re-checking the price (Product Team steward survey, Go-to-Market 5). Replaces the earlier `parallel_with` |
| Billing service configuration | parallel_with | Billing integration operation (`pt:capability/billing-integration-operation`) | Same stage; no source makes one wait for the other |
| Billing service configuration | precedes | Subscription order handling (`pt:capability/subscription-order-handling`) | Order only: stage 6 before stage 7 |

No edge is reported to delegated limit setting or delegated limits publication (stage 4): whether configuration checks the pricing limit is open.

## Links

- Capability entry: [`../capabilities/billing-service-configuration.md`](../capabilities/billing-service-configuration.md)
- Specification: [`../specifications/billing-service-configuration.feature`](../specifications/billing-service-configuration.feature)
- Rules: none in the catalog; the decisions below.
- Decisions: Management domain map, Decisions from review, "Is the standard billing service part of the finance system?"; "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?"
- Cross-domain contracts it relies on: none written. A Product Team's configuration need and its acceptance travel on the row Pricing & subscriptions to Revenue collection & billing operations, widened to two-way (second open register, pt2-030), for which no contract is written yet; no row carries a configuration need from the Technical Team; the row "Workplace technology & support, Revenue collection & billing operations: Staff accounts and access to the billing provider's console" is that subdomain's to write.

## Open questions

1. *Settled* (Go-to-Market 5): the team agrees and publishes prices and plans in Pricing & subscriptions and hands them over; this capability configures them in the billing service as a service. Which handed-over changes the Product Team's own capability of the same name still makes is for `pt-go-to-market` (entry, open question 1).
2. *Settled* (Go-to-Market 5): configuration does not re-check the price (guarantee 6).
3. Testing before approval, and who approves (entry, open questions 3 and 4).
4. A wrong change and its effect on customers; notice to and migration of existing subscribers (entry, open question 5).
5. The care of the billing data has no guarantee here beyond where it is held (entry, open question 6): the capability's description covers it and no source says what it requires.
6. *Settled for a team's agreed prices and plans* (second open register, pt2-030): the acceptance (configured, or returned with reasons) goes back to Pricing & subscriptions on the row widened to two-way. For a need stated elsewhere the output is still *Proposed* shape with no row behind it, and the cross-domain contract for the widened row is not yet written.
7. Guarantee 12 has no input or output of its own yet. No row, cross-domain contract, event or typed edge carries anything between this capability and `pt:capability/billing-integration-operation` for the platform account, such as a customer account the team has onboarded or a need to change the account. The existing `parallel_with` edge stays. The request is in `ontologies/technical/domain-models/reviews/engineering-principles/standards-review/payment-account-knock-on.md`.

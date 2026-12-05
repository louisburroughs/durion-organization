---
id: pt:domain-model/review/price-and-plan-change
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Introducing or changing prices and plans

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/price-and-plan-change` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-finance-investor-relations-1`, `pt-go-to-market-1`, `pt-go-to-market-2`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Who changes a plan's or a price's configuration in the standard billing service: the Product Team itself (its own capability of the same name, in Pricing & subscriptions) with the Management Team configuring only the service around it, or the Management Team on the team's stated need? Options: (a) the team sets up its own plans and prices; Management configures the account, tax, payment and attribution settings; (b) Management makes every change, the team's agreed prices arriving as a fact; (c) the team prepares, Management approves the technical correctness only. | A capability's owner (one of the two same-named capabilities may be redundant or need renaming), stage 6 of pt:journey/price-and-plan-change and stage 2 of mgmt:journey/product-billing-setup, and the specification's outcomes (no scenario is written for a price change going live). Needs agreement from pt-go-to-market and pt-product-development. |
| `mgmt-finance-investor-relations-1` | Does billing service configuration check a price or plan against the team pricing limit before it goes live? | A specification outcome (a decline or stop at configuration) and whether stage 4's capabilities are required by stage 6. A check that refuses would be an approval gate on a Product Team, which the context-map design rules exclude unless it is a published constraint. |
| `pt-go-to-market-1` | Where is the line between the Product Team's Billing service configuration and the Management Team's capability of the same name: does the team set up its own plans and prices in the billing service, or does Revenue collection & billing operations configure them on the team's agreed plans and prices? | The owner of pt:capability/billing-service-configuration (or its merger into the Management capability) and stage 6 of Introducing or changing prices and plans. |
| `pt-go-to-market-1` | Is every price and every plan agreed by the team's consensus, or may the Pricing steward set some alone? The journey and the graph's mode reason say the team agrees; no domain-map line says which pricing matters are collective. | The outcome of the second scenario of Price setting and of Plan and subscription design, and precondition 1 of Billing service configuration. |
| `pt-go-to-market-1` | What happens when the team's preferred price falls outside the team pricing limit: is there a request route to Governance? | Stage 4 of the journey (a new stage or capability) and a specification outcome of Price setting. |
| `pt-go-to-market-1` | Who confirms that a service level a plan offers can be kept, before the team agrees the plan? | A possible new stage between stages 2 and 5, and a scenario of Plan and subscription design. |
| `pt-go-to-market-2` | Does a role review usage insights afterwards (as the Business analyst does for Customer analysis), or is the team's judgement when it uses them the only check? The tool design had to name a reviewer after the effect to satisfy the AI-autonomous rule. | A specification outcome of Usage analysis (a review scenario) and the approver in its tool design. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | pt:subdomain/pricing-subscriptions | mgmt:subdomain/revenue-collection-billing-operations | The prices and plans a Product Team has agreed, as a need for a configuration change; the only row in carries 'billing data from each product's embedded billing'. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/revenue-collection-billing-operations | pt:subdomain/pricing-subscriptions | That a configuration change is in effect or was declined; the only row out to the team carries the status of service stopped or resumed. |
| `mgmt-finance-investor-relations-1` | mgmt:subdomain/revenue-collection-billing-operations | mgmt:subdomain/tax-statutory-filings | That a new or changed plan is live, for sales tax oversight (the journey's 'Leads to: Management Team: sales tax oversight on new plans'); same domain, no row. |
| `pt-go-to-market-1` | bss:subdomain/pricing-budgeting-expense-advisory | pt:subdomain/pricing-subscriptions | Pricing advice for a price proposal (the row lands in Team budget & P&L). |
| `pt-go-to-market-1` | bss:subdomain/service-catalog-service-levels | pt:subdomain/pricing-subscriptions | The published team pricing limit (the service catalog row lands in Purchasing & outside services; the Management row on limits in Consensus decisions & escalation). |
| `pt-go-to-market-1` | pt:subdomain/pricing-subscriptions | pt:subdomain/consensus-decisions-escalation | Price proposals and drafted plans for the team's agreement, and the agreement back. |
| `pt-go-to-market-1` | pt:subdomain/pricing-subscriptions | pt:subdomain/devops | The setup of agreed plans and prices to be configured in the embedded billing integration. |
| `pt-go-to-market-1` | pt:subdomain/pricing-subscriptions | mgmt:subdomain/revenue-collection-billing-operations | A plan's or price's setup, where central billing configures part of the billing service (only 'billing data' has a row). |
| `pt-go-to-market-1` | pt:subdomain/sre | pt:subdomain/pricing-subscriptions | A view on whether a service level a plan offers can be kept. |
| `pt-go-to-market-1` | pt:subdomain/business-analytics | pt:subdomain/customer-success-accounts | Retention and expansion findings (graph relation only). |
| `pt-go-to-market-1` | pt:subdomain/business-analytics | pt:subdomain/customer-feedback-discovery | Customer findings used to support feedback findings (contributing role only). |
| `pt-go-to-market-2` | pt:subdomain/business-analytics | pt:subdomain/sre | Usage trends for capacity planning (journey stage only). |
| `pt-go-to-market-2` | pt:subdomain/business-analytics | pt:subdomain/customer-success-accounts | Usage insights for account reviews (journey stage only). |
| `pt-go-to-market-2` | pt:subdomain/business-analytics | pt:subdomain/customer-feedback-discovery | Usage findings used to support feedback findings (contributing role only). |
| `pt-go-to-market-2` | pt:subdomain/business-analytics | pt:subdomain/knowledge-acquisition-practitioner-research | Usage evidence gathered for practitioner research (journey stage only). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-finance-investor-relations-1` | Security requirements for configuring and administering a service that handles card payment data | industry standard, applies in the US and Canada | PCI Security Standards Council |
| `mgmt-finance-investor-relations-1` | Sales tax treatment of a new or changed plan, and what must be configured for the billing provider to handle it | US states (not listed); Canada GST/HST and provincial sales tax | state revenue departments, Streamlined Sales Tax Governing Board; Canada Revenue Agency; the provider's documentation |
| `mgmt-finance-investor-relations-1` | Notice to existing subscribers of a price change and rules on automatic renewal | US federal and the customers' states (not listed); Canadian provinces | regulator (US Federal Trade Commission; state and provincial consumer-protection law). Not on the research allow-list: candidate hosts to add |
| `mgmt-finance-investor-relations-1` | Retention, correction and disposal of customers' billing records | US federal and states (not listed); Canada (federal privacy law) | regulator guidance; Business Support's security and privacy policy once written |
| `pt-go-to-market-1` | Rules on changing the price of an existing subscription and on the notice a subscriber must be given, and on how prices and recurring charges must be shown | US federal and the customers' states (not listed); then Canada federal and provinces | regulator guidance and statute text (for example from www.ftc.gov for the US) |
| `pt-go-to-market-1` | Sales tax on subscription plans (the journey leads to sales tax oversight on new plans) | US states (not listed); then Canada federal and provinces | tax authority publications |
| `pt-go-to-market-1` | What customer data may be used for a seller's own analytics, and whether findings may identify a person | US federal and the states involved (not listed); then Canada federal and provinces | regulator guidance and statute text; privacy law comparisons (iapp.org) |
| `pt-go-to-market-1` | Competition law limits on how prices are set (for example on agreeing or signalling prices with competitors) | US federal; then Canada federal | regulator guidance (www.ftc.gov for the US; the Canadian competition regulator, a candidate for the allow-list) |
| `pt-go-to-market-2` | What data about how customers, and the people who use the product on a customer's behalf, use a product may be analysed by the seller, and whether insights may identify a person | US federal and the states involved (not listed); then Canada federal and provinces | regulator guidance and statute text; privacy law comparisons (iapp.org) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-finance-investor-relations-1` | Both the Management graph and the Product Team graph hold a capability 'Billing service configuration' used in the same stage (pt:journey/price-and-plan-change stage 6; mgmt:journey/product-billing-setup stage 2). The Management domain map (Decisions from review) puts the billing service's configuration and data in Revenue collection & billing operations; the Product Team domain map gives Pricing & subscriptions the setting of prices and plans, and its context map links Pricing & subscriptions to the billing service provider directly ('subscriptions, invoices', two-way). Neither map draws the split. Files: ontologies/management/domain-models/domain-map.md and ontologies/product-team/domain-models/domain-map.md (and both journey maps, which record the gap). Its answer would change a capability's owner and the journey's stage 6: for the steward now. |
| `pt-go-to-market-1` | Billing service configuration: the Product Team and Management graphs each hold a capability of this name; the Management journey map says the domain map puts the configuration and data in Revenue collection & billing operations, while the Product Team graph has the Pricing steward approve each change. Files: ontologies/product-team/domain-models/journey-map.md (stage 6 gap), ontologies/management/domain-models/journey-map.md. Would change: a capability's owner. |
| `pt-go-to-market-1` | Limits to teams: bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog (open question 3) records that the Management context map also sends limits to Product Teams directly; the Product Team map lands them in Consensus decisions & escalation, and nothing lands in Pricing & subscriptions. Would change: none of the journey's stages; park in the Product Team domain map. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-finance-investor-relations-1` | No policy entry was written for the decision that the billing service is separate from the finance system (configuration and data in Revenue collection & billing operations, vendor in Procurement, staff access in Workplace technology & support); it is cited from the domain map. Whether it becomes a catalog policy is for a consolidation. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | What 'looks after the data in it' requires, and which Business Support security and privacy policy binds billing data; the contract has no guarantee for the data. Needs agreement from bss-data-management-security. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Testing before approval, who may approve, and whether the Financial controller's view is needed first. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | How the Technical Team's billing requirements and the standard billing service (two-way row with Component sourcing) relate to configuration; which Revenue collection capability states the requirements is not recorded. | ontologies/management/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | Notice to and migration of existing subscribers has no capability (journey gap, stage 7). | ontologies/product-team/domain-models/domain-map.md |
| `mgmt-finance-investor-relations-1` | The mode's rule puts an approval block on the decline operation; whether a decline needs one is the Technical Team's method question. | ontologies/technical/domain-models/domain-map.md |
| `pt-go-to-market-1` | The team pricing limit has no value and nothing says what it measures. | ontologies/management/domain-models/domain-map.md |
| `pt-go-to-market-1` | No context-map row lands pricing advice or the published limit in Pricing & subscriptions (needs agreement from bss-financial-advisory and bss-service-management). | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | No capability covers delivering analysis findings or keeping a shared record of analyses (journey gap). | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | No privacy requirement is published to Business analytics; the graph places customer-data privacy requirements on Analytics data preparation, which has no entry. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | pt.provider-unavailable.billing-service-not-reachable is one code, also listed in the notes of pt:journey/lead-to-signed-contract (b7/4, pt-go-to-market-1); it is repeated here so each batch can stand alone. pt.not-ready.plan-not-configured-in-billing and pt.undecided.subscriber-notice-and-migration are in that journey's notes (pt-go-to-market-2). | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Subscription order handling (stage 7 of this journey) was written in the run for pt:journey/lead-to-signed-contract (b7/4, pt-go-to-market-2); its edge to Billing service configuration is reported here. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | The policy prices-and-plans-within-the-team-pricing-limit is the Product Team's side of bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog; the Management Team has no entry for the pricing limit itself. | ontologies/management/domain-models/domain-map.md |
| `pt-go-to-market-2` | The glossary defines Usage insights as analysis 'of how the product is used and of its results'; the capability's graph description covers usage only, and Commercial results reporting reports results. Which capability produces the results part is open. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-2` | The codes pt.not-ready.analytics-data-not-prepared, pt.undecided.customer-data-use-in-analysis, pt.undecided.analysis-findings-handover-not-agreed and pt.declined.analysis-findings-are-not-a-decision used by this run's contracts are defined in the notes of run pt-go-to-market-1 of this journey. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-2` | The plan lists Subscription order handling under this run, but the run's block lists only Usage analysis; Subscription order handling was written in the run for pt:journey/lead-to-signed-contract (b7/4, pt-go-to-market-2). | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-2` | Whether anything flows back from Product roadmap & improvement to Business analytics (questions for analysis); needs agreement from pt-product-evolution. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed

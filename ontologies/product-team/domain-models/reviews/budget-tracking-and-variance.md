---
id: pt:domain-model/review/budget-tracking-and-variance
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Tracking spend against the budget and acting on variances

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/budget-tracking-and-variance` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-financial-advisory-1`, `pt-customer-experience-1`, `pt-go-to-market-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-financial-advisory-1` | What does Credit and refund advice do at stage 2 of pt:journey/budget-tracking-and-variance ('Inclusion of service credit and refund costs')? Its description covers credits and refunds a team is considering or has promised, not those issued, and no context-map row carries anything from it to Team budget & P&L. Does it supply or explain the cost for the comparison, or does it not belong in the stage? | The journey's stage 2 (the capability is removed, or a context-map row to Team budget & P&L is added and the edge to Budget tracking and variance becomes requires) and a scenario of the specification |
| `bss-financial-advisory-1` | Does the advice reach the team before or after a role has reviewed it (graph mode: AI-autonomous, reviewed afterwards), and what follows when the review finds it wrong after the team has decided or the credit or refund has been issued? | A specification scenario and the operations (an approval before the effect would make it AI-led and human-approved) |
| `bss-financial-advisory-1` | How does a service credit or refund enter a team's profit participation? The journey names the effect on participation as part of the advice, and no rule says how (Management Team's profit rules). | A specification scenario (the effect on profit participation is not promised until this is recorded) |
| `pt-customer-experience-1` | Is a service credit or refund decided by the Customer success partner alone (the graph's candidate owner and mode), or is it, for all or some cases, a collective decision the team takes by consensus? | The specification's outcome (who approves before anything is passed on) and the stages of pt:journey/service-credit-or-refund and this journey's stage 2 (a consensus stage would be added) |
| `pt-customer-experience-1` | What happens to a credit or refund above the team pricing limit, and is the limit checked in Customer success & accounts, in Revenue collection & billing operations, or in both? The limit has no value or measure. | The specification's outcome (precondition 3 cannot be tested; an above-limit scenario is missing) and the stages of the credit and refund journeys in the Product Team and Management maps |
| `pt-customer-experience-1` | Does the cost of decided credits and refunds reach Team budget & P&L from this decision, or from the Management Team's books once issued? | Stage 2 of pt:journey/budget-tracking-and-variance (which capability supplies the cost) and whether budget tracking requires this capability |
| `pt-go-to-market-1` | Is the commercial results report the source of revenue actuals for the budget comparison, or do revenue actuals come from the Management Team's central billing (Revenue collection & billing operations)? No context-map row carries either into Team budget & P&L. | Stage 1 of pt:journey/budget-tracking-and-variance (which capability supplies revenue), a new context-map row, and the edge to Budget tracking and variance (precedes would become requires). Needs agreement from pt-finance and mgmt-finance-investor-relations. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-financial-advisory-1` | bss:subdomain/pricing-budgeting-expense-advisory | pt:subdomain/team-budget-pl | The financial effect, or the cost, of service credits and refunds for the team's budget tracking (the graph relates the capability to Team budget & P&L, and pt:journey/budget-tracking-and-variance uses it at stage 2); the only row for this advice ends in Customer success & accounts |
| `bss-financial-advisory-1` | pt:subdomain/customer-success-accounts | bss:subdomain/pricing-budgeting-expense-advisory | The team's request and the credit or refund it is considering or has promised; the row for the advice is one-way, out to the team |
| `bss-financial-advisory-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/pricing-budgeting-expense-advisory | The published team pricing limit that credits and refunds fall under, as an input to the advice (two domains of Business Support; no row in section 1 of the context map) |
| `bss-financial-advisory-1` | mgmt:subdomain/revenue-collection-billing-operations | bss:subdomain/pricing-budgeting-expense-advisory | Credits and refunds as issued, if the advice or the product results are to reflect them (the graph relates the capability to billing; the only Management row into Financial Advisory is 'team books & actuals' to Product economics & profit participation) |
| `pt-customer-experience-1` | pt:subdomain/sales-customer-contracts | pt:subdomain/customer-success-accounts | The signed contract's terms and the service levels promised to the customer, read from the contract register for a credit or refund decision (the register rows go only to SRE and Pricing & subscriptions) |
| `pt-customer-experience-1` | bss:subdomain/service-catalog-service-levels | pt:subdomain/customer-success-accounts | The published team pricing limit that credits and refunds fall under (the service catalog row lands in Purchasing & outside services) |
| `pt-customer-experience-1` | pt:subdomain/customer-success-accounts | pt:subdomain/team-budget-pl | The cost of decided service credits and refunds, to be tracked against the team's budget (stage 2 of this journey) |
| `pt-customer-experience-1` | mgmt:subdomain/revenue-collection-billing-operations | pt:subdomain/customer-success-accounts | That a decided credit or refund was issued, failed or was returned (the row is one-way, out of the Product Team) |
| `pt-customer-experience-1` | pt:subdomain/customer-success-accounts | bss:subdomain/contract-support | The team's question and the signed contract, to obtain advice (the advice rows are one-way, into the Product Team); the same holds for the question to Pricing, budgeting & expense advisory |
| `pt-go-to-market-1` | pt:subdomain/business-analytics | pt:subdomain/team-budget-pl | The commercial results report (revenue side of the budget comparison; reading alongside the product P&L). The graph relates them; no context-map row. |
| `pt-go-to-market-1` | mgmt:subdomain/revenue-collection-billing-operations | pt:subdomain/business-analytics | Billing and revenue data from central billing for the team's own analysis (journey gap, pt:journey/commercial-results-reporting stage 1). The only row on billing data runs out of the team, from Pricing & subscriptions. |
| `pt-go-to-market-1` | pt:subdomain/business-analytics | pt:subdomain/product-roadmap-improvement | Commercial results as evidence for the roadmap and for product results reporting. The row there carries 'usage insights'; whether commercial results travel as usage insights is open. |
| `pt-go-to-market-1` | bss:subdomain/business-analytics-methods-training | pt:subdomain/business-analytics | Reporting standards and common metric definitions. The row carries 'analytics methods, training'; reporting standards are named in Business Support's domain map but not in the row. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-financial-advisory-1` | How a service credit and a refund to a customer are accounted for (for example against revenue) and in which period, so that the effect on revenue and product P&L can be stated | US (US GAAP); Canada where the books would differ | Accounting standard-setter (FASB; for Canada the applicable standards body) and the Management Team's accounting policy, which is not in the RAG |
| `bss-financial-advisory-1` | Sales-tax treatment of a refund or credit to a customer | US states involved (not listed); Canada federal and provincial (GST/HST and provincial sales taxes) | State revenue departments; Canada Revenue Agency. Tax sits with the Management Team; needed only if the advice is to state a tax effect |
| `pt-customer-experience-1` | What a customer is owed by law when a paid service is not delivered as promised, and any rule on refunds or on credits against future fees (consumer protection, automatic renewal and cancellation rules) | US federal and the customers' states (not listed); then Canada, federal and provincial | regulator guidance and statute; the customer contract terms |
| `pt-customer-experience-1` | Rules on returning money to a card on file (refund timing, card-network or payment rules) that would bind how a decided refund is issued | US federal; Canada federal | regulator guidance; the billing service provider's terms (not in the RAG) |
| `pt-go-to-market-1` | What customer data (including data about a customer who is a person) may be used in a team's commercial reporting, and whether a report may show results for a named customer. | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance or statute on consumer and customer data privacy; Business Support's privacy requirements once published |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-financial-advisory-1` | The Business Support graph relates bss:capability/credit-and-refund-advice to pt:subdomain/team-budget-pl ('the effect of the credit or refund, carried in the team's budget and product P&L') and pt:journey/budget-tracking-and-variance uses it at stage 2, while both context maps (ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md) end the only row for this advice in Customer success & accounts, and pt:catalog/contract/budget-tracking-and-variance records that no row carries the cost of credits and refunds into Team budget & P&L. Its answer would change the journey's stage 2. Not resolved. |
| `bss-financial-advisory-1` | The graph description limits the capability to credits and refunds 'within the team pricing limit', and the Pricing and budget advisor contributes their 'fit ... within the team pricing limit'; the Management contract mgmt:catalog/contract/refund-and-credit-issuance leaves open whether issuance checks the limit. Where a credit or refund is checked against the limit (advice, the team's decision, or issuance) is recorded in none of the three teams' maps. Its answer would change no stage of this journey; park in the Management domain map's open questions. |
| `pt-customer-experience-1` | The Management journey 'Issuing a service credit or refund' has a stage 2 'Check against the team pricing limit' in central billing, while mgmt:catalog/contract/refund-and-credit-issuance guarantee 4 says the team's decision is not approved, changed or refused there, and the context-map design rule forbids a routine approval gate on a Product Team. Whether a limit check in billing is a gate is not resolved (ontologies/management/domain-models/journey-map.md versus ontologies/management/knowledge-catalog/contracts/refund-and-credit-issuance.md). Would change a journey's stages. |
| `pt-customer-experience-1` | The Management context map names the sender of decided credits and refunds as 'Product Teams'; the Product Team context map names Customer success & accounts. Same wording of what crosses; no change to stages, owner or outcome. Park in ontologies/management/domain-models/domain-map.md. |
| `pt-go-to-market-1` | 'Product results' has two meanings (bss glossary: a product's actual figures, the product-level P&L view; mgmt glossary: what a team sends to Product portfolio management); how 'commercial results' relates to either is not recorded. Already raised by other contracts; changes no stage, owner or outcome. Park in ontologies/product-team/domain-models/domain-map.md. |
| `pt-go-to-market-1` | The journey map (pt:journey/budget-tracking-and-variance, stage 1) uses Commercial results reporting for revenue, while pt:catalog/contract/budget-tracking-and-variance (pt-finance) treats the source of revenue actuals as open and the budget-revision review names Revenue collection & billing operations (Management Team) as an alternative. Would change the journey's stage 1 and a capability edge; raised under for_steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-financial-advisory-1` | What the financial effect is measured in (revenue, product P&L, budget), which depends on the undefined cost allocation method | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The value of the team pricing limit, what it measures for a credit or refund, and what happens to a credit or refund outside it (the Management issuance entry holds the same question) | ontologies/management/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Whether a request for this advice may name a customer who is a person, or only the amount and the product are needed; the tool design flags the team's facts as personal data until decided | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Whether this advice and Contract support's advice reach the team as one joint answer or two | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Whether the team's budget is an input (the Pricing and budget advisor contributes the fit within the limit and budget; the budget is held in Team budget & P&L, not Customer success & accounts) | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Whether 'advice on credits and refunds sits in two places, by question' should be a catalog policy; whether the advice is recorded and for how long; the service level; the candidate role names | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | Who decides final credits and refunds when a product is retired, sold or spun off, and so who asks for this advice then (bss:journey/product-end-economics, stage 3) | ontologies/management/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The existing code bss.undecided.delegated-limit-values and bss.undecided.no-product-results-baseline are reused; their raised_by lists in errors.md should gain bss:catalog/contract/credit-and-refund-advice | ontologies/business-support/domain-models/domain-map.md |
| `bss-financial-advisory-1` | The cross-domain contract pricing-budgeting-expense-advisory-to-team-budget-pl-advice already says the credit and refund row 'needs its own contract'; it is now written, and that contract was not edited | ontologies/business-support/domain-models/domain-map.md |
| `pt-customer-experience-1` | What a decided credit or refund carries, and the definitions of 'service credit' and 'refund'. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | How the decision is communicated to the customer and whether that is part of this capability; the external-party row for Customer success & accounts carries 'renewals, reviews' only. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Who decides a credit or refund due at a subscription's ending, and the final ones at a product's retirement, sale or spin-off. | ontologies/management/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether Business Support's two pieces of advice arrive as one joint answer or two. | ontologies/business-support/domain-models/domain-map.md |
| `pt-customer-experience-1` | The Team finance steward is given read access on the evidence of the graph edge to Team budget & P&L; the role has no edge to the capability. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | The policy team-decides-service-credits-and-refunds was written with this run from four 'Decisions from review' rows; its point 4 overlaps point 4 of prices-and-plans-within-the-team-pricing-limit. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | A new cross-domain contract was written for the row to Revenue collection & billing operations; the Management side (refund-and-credit-issuance tool design) does not yet mirror the event pt:event/service-credit-and-refund-decisions/decided-credit-or-refund. | ontologies/management/domain-models/domain-map.md |
| `pt-customer-experience-1` | The journey map shows 5 stages for 'Deciding a service credit or refund' while the graph uses this capability at stages 1, 4 and 6 of pt:journey/service-credit-or-refund. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Privacy requirements for a credit or refund case or message that names a customer who is a person are not written; personal-data flags not reviewed by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `pt-go-to-market-1` | What 'commercial results' hold (which results and measures); no source lists them. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | How the team receives billing and revenue data from central billing for its analysis (journey gap; no capability on either side). | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | The reporting period for commercial results and how it relates to the budget period. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether team reporting must follow Business Support's reporting standards, and whether those are Management-approved standards (already open in bss:journey/reporting-standard-lifecycle). | ontologies/business-support/domain-models/domain-map.md |
| `pt-go-to-market-1` | Whether commercial results travel to Product roadmap & improvement as 'usage insights' (glossary: 'and of its results'); same point as Usage analysis entry, question 2. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | Who reviews the AI commentary (secondary mode AI-autonomous), if anyone, and what follows when figures already used are found wrong. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | The Roadmap steward is named beside the capability in two journeys' stages and has no graph edge to it (role question). | ontologies/management/domain-models/domain-map.md |
| `pt-go-to-market-1` | Reused error codes need this contract added to their 'raised by' column in pt errors.md: pt.not-ready.analytics-data-not-prepared, pt.declined.analysis-findings-are-not-a-decision, pt.undecided.customer-data-use-in-analysis, pt.undecided.analysis-findings-handover-not-agreed. The last one's meaning says only usage insights has a row; still true. | ontologies/product-team/domain-models/domain-map.md |
| `pt-go-to-market-1` | The tool design leaves realization not_decided; no sourcing proposal was made in this pass. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed

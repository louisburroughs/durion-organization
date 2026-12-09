---
id: mgmt:domain-model/review/survey-knock-on/pt-go-to-market
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, Pass 1: Go-to-Market (Product Team)

Scope: `ontologies/product-team/domain-models/decisions-steward-survey.md`, rows Go-to-Market 1 to 20, and the sales-targets question answered by `pt-go-to-market` and recorded in `ontologies/business-support/domain-models/decisions-steward-survey.md` as "Marketing & Analytics Enablement other 18". Only files of capabilities `part_of` Marketing, Sales & customer contracts, Pricing & subscriptions and Business analytics were edited. All stay `status: draft`; mode and provider are unchanged. Paths below are under `ontologies/product-team/`; "4 files" means the capability entry (`knowledge-catalog/capabilities/<slug>.md`), specification (`knowledge-catalog/specifications/<slug>.feature`), contract (`knowledge-catalog/contracts/<slug>.md`) and tool design (`tools/operations/<slug>.yaml`).

Decisions 11, 17, 18 and 20 touch no Go-to-Market file: they are carried only in the tables for other domains. Decision 19 touches Go-to-Market only through the data-quality report of Analytics data preparation.

## Changed

93 files across 24 capabilities.

| Decision | File | What changed |
| --- | --- | --- |
| 1, 2 | contract-signature-routing (4 files) | Contracts within the delegated limit are signed in Sales & customer contracts under the delegated authority; this capability checks against the limit and sends above-limit contracts to Governance; Business Support's Signature routing only checks the draft and returns it. No contract is signed while the trade-screening result is not clear. Spec 6 scenarios. Contract: screening input, precondition 4, guarantee 6, codes `pt.not-ready.screening-not-cleared` and `pt.declined.prospect-blocked-by-screening`; removed the undecided delegated-signatory code. Edges: Signature routing `precedes` (was `parallel_with`); `requires` Customer screening referral. Tool: request-delegated-signature closed |
| 2 | customer-screening-referral (4 files) | A pending match does not stop negotiation; a blocked result binds and closes the opportunity; a self-service customer is not billed until the result is clear. Guarantees 4 to 6 rewritten; three undecided codes removed; scenario on acting on an adverse result removed. Tool: check-screening-status closed |
| 2, 15 | customer-terms-negotiation (4 files) | Screening is not a condition of agreeing terms; a blocked result ends the negotiation (2 scenarios). A negotiated expansion is one request with any renewal and its setup is agreed first; a self-service upgrade goes straight to Subscription order handling (guarantee 6, code `pt.not-ready.expansion-setup-not-agreed`, 1 scenario) |
| 2, 3, 15 | opportunity-management (4 files) | A blocked screening result closes the opportunity; a customer whose activation fails after signature is still won. An expansion opportunity ends on signature and subscription change, or on failure; one that commits capacity needs the team's consensus (guarantee 6, code `pt.not-ready.capacity-commitment-not-agreed`, 2 scenarios). Tool: record-opportunity-outcome gets two conditional inputs and guarantee 6 |
| 2, 3, 4, 5, 14, 15 | subscription-order-handling (4 files) | Entry, specification and contract rewritten: preconditions 1 to 7, guarantees 1 to 12; screening, activation, self-service first fee, configuration in central billing, existing subscribers keep terms until renewal (Customer success & accounts tells and moves them), expansion setup agreed before change. New codes for screening, expansion setup and change before renewal; two undecided codes removed. Edges: `requires` Customer contract register (was `precedes`), Customer screening referral and `mgmt:capability/billing-service-configuration` (was the Product Team capability); `precedes` New account handover. Tool rewritten; new operation `record-subscription-activation` carries the billing-data event |
| 3, 4 | payment-terms-and-service-suspension (4 files) | With no usable payment method the order stays taken and not active (1 scenario); open question 3 settled. Tool: record-payment-terms closed |
| 3 | new-account-handover (4 files) | Input "the state of the subscription" and guarantee 4: a failed activation is handed over with the account; the undecided hand-over-before-activation code removed; 1 scenario |
| 5, 6, 14 | billing-service-configuration (4 files) | Rewritten as the hand-over of agreed prices and plans to Revenue collection & billing operations, which configures them without re-checking the price. Contract preconditions 1 to 2, guarantees 1 to 5. Edges: `mgmt:capability/billing-service-configuration` `requires` this capability (was `parallel_with`); the `requires` edge to Billing integration operation is recorded as no longer holding. Tool: propose closed; approve output to `mgmt:subdomain/revenue-collection-billing-operations` |
| 5, 6, 7, 14 | price-setting (4 files) | 7 scenarios; guarantees 1 to 7. A price outside the team pricing limit is requested from Governance (new output; new operation `request-price-outside-limit`; code `pt.undecided.price-request-to-governance-handover-not-agreed`); existing subscribers keep their price until renewal. Edge: Delegated limits publication `triggers` Price setting (was `requires`). Two undecided codes removed. Tool: publish-agreed-prices closed |
| 6, 14 | plan-and-subscription-design (4 files) | A plan's service levels stand only with SRE's confirmation (input, precondition 3, guarantee 6, code `pt.not-ready.plan-service-levels-not-confirmed`); existing subscribers keep their plan until renewal. 6 scenarios; two undecided codes removed. Tool: publish-agreed-plans gets an input from `pt:subdomain/sre` and is closed |
| 8 | channel-performance-analysis (4 files) | Baselines are starting values without judgement; every finding records method and version; a retired method is a notice (input, guarantees 5 to 7, code `pt.not-ready.analysis-method-not-recorded`, 8 scenarios). The undecided baselines code removed |
| 8, 19 | analytics-data-preparation (4 files) | Prepared data records method and version; retired-method notice; a data-quality report carries no personal data (guarantees 5 and 6, 2 scenarios). Tool: record-prepared-data gets the notice input, guarantee 5, the new code and an updated open note |
| 8, 9 | usage-analysis (4 files) | Insights record method and version (guarantee 4); routine insights reviewed afterwards by the Business analyst role, insights that inform a decision approved before use (guarantee 5, code `pt.not-ready.analysis-not-approved-for-decision`). 3 scenarios; entry open question 5 and contract open question 4 settled |
| 8, 9 | market-and-competitor-analysis (4 files) | Approval by the Business analyst role before a study informs positioning, pricing or an opportunity assessment (precondition 2, guarantee 2); method, version and new-product baselines (guarantee 5). 2 scenarios; open question 2 narrowed. Tool: retired-method input and the new code |
| 8, 9 | customer-analysis (4 files) | Guarantees 5 (method and version) and 6 (approval before use for a decision); two new codes; 2 scenarios. Tool: record and read operations updated |
| 8 | marketing-effectiveness-analysis (4 files) | Guarantee 6: method and version; baselines before measures are agreed; retired method. 2 scenarios; tool input and code |
| 8 | commercial-results-reporting (4 files) | Baselines are starting values without judgement (guarantee 2); guarantee 6 method and version; 1 scenario; tool code |
| 10 | product-launch-coordination (4 files) | The team decides go or no-go by consensus, recorded in the Team decision record; each area confirms explicitly; if an area is not ready the team decides to wait or go without it; this capability runs the review on stage 6. Precondition 5, guarantee 6, code `pt.not-ready.launch-decision-not-agreed` replacing two undecided codes; edge `requires` Team decision record; 2 scenarios. Tool: record-launch-decision takes the decision from `pt:subdomain/consensus-decisions-escalation` |
| 12 | product-brand-management (4 files) | Corporate brand rules do not bind a product brand (guarantee 6); the brand stands once consensus is recorded in the Team decision record. Its undecided corporate-brand code row removed; edge to Team decision record is `requires` (was `precedes`); 1 scenario. Material naming both brands stays open |
| 13, 14 | campaign-management (4 files) | Before a profit share exists the agreed operating budget may fund campaigns; a purchase from the marketing fund is checked against the fund (guarantee 7; codes `pt.not-ready.campaign-funding-not-available` and `pt.declined.campaign-spend-beyond-marketing-fund`). Published prices and plans and the chosen channels are inputs (guarantee 8). 3 scenarios; open question 1 settled |
| 8, 14 | sales-channel-selection (4 files) | A new product's proposal rests on market evidence and baselines; existing customers keep their terms until renewal on a channel change, with a notice to Customer success & accounts and Pricing & subscriptions (guarantee 6, code `pt.not-ready.change-before-renewal`). Two undecided codes removed; 2 scenarios |
| 16 | customer-contract-register (4 files) | Chargeback evidence is supplied from confirmed entries (input, output, guarantee 7, code `pt.undecided.chargeback-evidence-handover-not-agreed`, 1 scenario). New operation `hand-over-chargeback-evidence` |
| BSS other 18 | sales-target-setting (4 files) | Agreed targets stay inside Go-to-Market and reach Team budget & P&L only as the revenue expectation: output to Team budget & P&L removed, guarantee 6, code `pt.not-permitted.sales-targets-sent-to-budget-directly` replacing the undecided hand-over code, 1 scenario |
| BSS other 18 | knowledge-catalog/contracts/revenue-expectation-forecasting.md | The sales-targets input is the only way targets reach the budget; open question 3 narrowed |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| 1 | Product Team (and Business Support) | `bss:capability/signature-routing` `precedes` `pt:capability/contract-signature-routing`, replacing `parallel_with` (applied: business-support) (not applied: conflicts with Legal 1 and Service Management 7 (requires from contract-signature-routing to signature-routing) for the same pair; a steward must choose the edge type) |
| 1 | Product Team | `pt:journey/lead-to-signed-contract` stage 5: roles and gap (the within-limit signature is decided) (not applied: names no roles or gap wording) |
| 2 | Product Team | `pt:capability/contract-signature-routing` `requires` `pt:capability/customer-screening-referral` (applied) |
| 2 | Product Team | `pt:capability/subscription-order-handling` `requires` `pt:capability/customer-screening-referral` (applied) |
| 2 | Product Team | `pt:capability/customer-screening-referral`: description and mode reason ("before terms are agreed" no longer holds) (not applied: no wording given for the description or mode reason) |
| 2, 4 | Product Team | Self-service sign-up journey, stage 2 gap (not applied: names no change to the gap) |
| 3 | Product Team | `pt:capability/subscription-order-handling` `requires` `pt:capability/customer-contract-register`, replacing `precedes` (applied) |
| 3, 5 | Product Team | Remove `pt:capability/billing-service-configuration` `requires` `pt:capability/billing-integration-operation` (applied) |
| 5 | Product Team | `pt:capability/subscription-order-handling` `requires` `mgmt:capability/billing-service-configuration`, replacing the `requires` on `pt:capability/billing-service-configuration` (applied) |
| 5 | Product Team and Management | `mgmt:capability/billing-service-configuration` `requires` `pt:capability/billing-service-configuration`, replacing `parallel_with` (applied: Management graph) (applied: the edge exists in the Management graph (it starts at a Management node)) |
| 5, 6 | Product Team | Relabel `pt:capability/billing-service-configuration` (for example "Agreed price and plan handover"); description and mode reason (not applied: no label given ("for example")) |
| 6 | Product Team | Edge from the SRE capability that confirms plan service levels to `pt:capability/plan-and-subscription-design` (which capability is open) (not applied: the capability is not named (open)) |
| 7 | Product Team and Business Support | `bss:capability/delegated-limits-publication` `triggers` `pt:capability/price-setting`, replacing Price setting `requires` it (applied: business-support) (applied: Price setting no longer requires the publication; the triggers edge starts at a Business Support node and belongs to the Business Support graph) |
| 5, 6, 7, 14 | Product Team | `pt:journey/price-and-plan-change`: stage 4 `uses` `pt:capability/price-setting`; gaps on stages 4, 6 and 7 (applied: stage 4 uses price-setting; gap wording for stages 4, 6 and 7 not given, gaps left as they are) |
| 8 | Product Team | `pt:capability/channel-performance-analysis` mode reason ("against agreed measures": baselines are starting values) (not applied: no wording given for the mode reason) |
| 9 | Product Team | `pt:capability/usage-analysis` mode reason: routine insights reviewed afterwards, insights for a decision approved before use (not applied: no wording given for the mode reason) |
| 10 | Product Team | `pt:journey/product-launch` stage 6 `uses` `pt:capability/product-launch-coordination` (applied) |
| 10 | Product Team | `pt:capability/product-launch-coordination` `requires` `pt:capability/team-decision-record` (applied) |
| 12 | Product Team | `pt:capability/product-brand-management` `requires` `pt:capability/team-decision-record`, replacing `precedes` (applied) |
| 13 | Product Team | `pt:journey/marketing-campaign` stage 1 gap (funding before a profit share is decided) (not applied: names no gap wording and the stage has no gap now) |
| 15 | Product Team | `pt:capability/opportunity-management` `requires` `pt:capability/consensus-decision-making` for an expansion that commits capacity (or a conditional note) (applied) |
| 16 | Management | `mgmt:journey/card-chargeback` stage 2 `uses` `pt:capability/customer-contract-register` (or a new evidence-supply capability in Sales & customer contracts, if the steward prefers one); stage 2 gap updated (applied: Management graph) |
| BSS other 18 | Product Team | Reword the `relates_to` from `pt:capability/sales-target-setting` to `pt:subdomain/team-budget-pl` ("use of the targets in the budget and forecast"); `pt:journey/commercial-goal-setting` stage 5 hands over the forecast, not the targets (applied: the relates_to role has the wording; stage 5 wording not given, stage left unchanged) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| 1, 2, 3 | Product Team | `pt.not-ready.screening-not-cleared` | A contract is to be signed, or a subscription activated, and the trade-screening result is not clear (applied) |
| 2 | Product Team | `pt.declined.prospect-blocked-by-screening` | Compliance has returned a blocked result; the opportunity is closed and nothing proceeds (applied) |
| 15 | Product Team | `pt.not-ready.expansion-setup-not-agreed` | An expansion is to change a subscription, or its terms be recorded, before its setup is agreed (applied) |
| 14 | Product Team | `pt.not-ready.change-before-renewal` | An existing customer's terms are to change before renewal because of a price, plan or channel change (applied) |
| 7 | Product Team | `pt.undecided.price-request-to-governance-handover-not-agreed` | A price outside the limit is to be requested from Governance and no context-map row carries the request (applied) |
| 6 | Product Team | `pt.not-ready.plan-service-levels-not-confirmed` | A plan's service levels are to stand without SRE's confirmation (applied) |
| 8 | Product Team | `pt.not-ready.analysis-method-not-recorded` | An analytic output is to be recorded without its method and version (applied) |
| 9 | Product Team | `pt.not-ready.analysis-not-approved-for-decision` | An analytic output is to inform a decision and the Business analyst role has not approved it (applied) |
| 10 | Product Team | `pt.not-ready.launch-decision-not-agreed` | A launch is to go, or to go without an area, without the team's recorded consensus (applied) |
| 13 | Product Team | `pt.not-ready.campaign-funding-not-available` | Campaign spend is to be approved with neither a committed marketing fund nor, before a profit share, an agreed operating budget (applied) |
| 13 | Product Team | `pt.declined.campaign-spend-beyond-marketing-fund` | A purchase from the marketing fund would exceed what remains of it (applied) |
| 15 | Product Team | `pt.not-ready.capacity-commitment-not-agreed` | An expansion that commits capacity is to be pursued without the team's consensus (applied) |
| 16 | Product Team | `pt.undecided.chargeback-evidence-handover-not-agreed` | Chargeback evidence is to go to Revenue collection & billing operations and no context-map row carries it (applied) |
| BSS other 18 | Product Team | `pt.not-permitted.sales-targets-sent-to-budget-directly` | Agreed sales targets are to be sent to Team budget & P&L other than as the revenue expectation (applied) |
| 2 | Product Team | `pt.undecided.terms-before-screening-result` | Retire: settled; no catalog or tool file uses it now (applied) |
| 2 | Product Team | `pt.undecided.adverse-screening-result-action` | Retire: settled; no longer used (applied) |
| 2, 4 | Product Team | `pt.undecided.self-service-sign-up-screening` | Retire: settled; no longer used (applied) |
| 3 | Product Team | `pt.undecided.handover-before-subscription-active` | Retire: settled; no longer used (applied) |
| 5 | Product Team | `pt.undecided.billing-configuration-split-with-central-billing` | Retire: settled; no longer used (applied) |
| 14 | Product Team | `pt.undecided.subscriber-notice-and-migration` | Retire: settled; no longer used (applied) |
| 14 | Product Team | `pt.undecided.revised-price-for-existing-subscribers` | Retire: settled; no longer used (applied) |
| 6 | Product Team | `pt.undecided.plan-service-level-deliverability` | Retire: settled; no longer used (applied) |
| 14 | Product Team | `pt.undecided.plan-change-with-existing-subscribers` | Retire: settled; no longer used (applied) |
| 8 | Product Team | `pt.undecided.channel-baselines-without-agreed-measures` | Retire: settled; no longer used (applied) |
| 10 | Product Team | `pt.undecided.launch-decision-holder` | Retire: settled; no longer used (applied) |
| 10 | Product Team | `pt.undecided.launch-readiness-criteria` | Retire: settled; no longer used (applied) |
| 8 | Product Team | `pt.undecided.channel-selection-without-findings` | Retire: settled; no longer used (applied) |
| 14 | Product Team | `pt.undecided.dropped-channel-effect-on-customers` | Retire: settled; no longer used (applied) |
| BSS other 18 | Product Team | `pt.undecided.sales-targets-handover-to-budget-not-agreed` | Retire: settled; no longer used (applied) |
| 1 | Product Team | `pt.undecided.delegated-signatory-not-named` | Keep for now: Go-to-Market no longer uses it, but Finance's Outside service contracting still does (applied) |
| 13 | Product Team | `pt.undecided.campaign-funding-without-profit-share` | Keep for now: Go-to-Market no longer uses it, but Finance's Marketing fund allocation and its cross-domain contract still do (applied) |

## Context-map links implied

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| 1 | Sales & customer contracts (Product Team) | Governance (Management Team) | An above-limit customer contract for signature, and the signed contract or reasons back | Customer–supplier (reserved authority). The Product Team row now lands on Consensus decisions & escalation (applied: product-team) (applied: management, already present) |
| 2 | Sales & customer contracts (Product Team) | Compliance (Management Team) | Trade-screening referral, and the result back | Published constraint (legal obligation). The Product Team row now lands in Product engineering (applied: product-team) (applied: management, already present) |
| 3 | Pricing & subscriptions | Customer success & accounts | A failed activation after signature | Customer–supplier, inside the team between domains (applied) |
| 5 | Pricing & subscriptions (Product Team) | Revenue collection & billing operations (Management Team) | Agreed prices and plans for configuration in central billing | Customer–supplier; the Management side configures without re-checking the price (applied: product-team) (applied: management, already present) |
| 6 | SRE | Pricing & subscriptions | Confirmation that a plan's service levels can be delivered | Customer–supplier, inside the team between domains (applied) |
| 7 | Pricing & subscriptions (Product Team) | Governance (Management Team) | A request for a price outside the team pricing limit, and the answer back | Customer–supplier (reserved authority) (applied: product-team) (applied: management, already present) |
| 10 | Marketing | Customer support; Customer onboarding & education | Launch readiness request, and each area's explicit confirmation back | Customer–supplier, inside the team between domains (applied) |
| 10, 12 | Consensus decisions & escalation | Marketing | The team's recorded consensus on a launch or a product brand (Team decision record) | Customer–supplier, inside the team between domains (applied) |
| 13 | Team budget & P&L | Marketing | The agreed operating budget available for campaigns before a profit share | Customer–supplier, inside the team between domains (applied) |
| 14 | Customer success & accounts | Pricing & subscriptions | Moving an existing customer at renewal after a price, plan or channel change | Customer–supplier, inside the team between domains (applied) |
| 14 | Sales & customer contracts | Customer success & accounts | Notice of a channel change for existing customers | Customer–supplier, inside the team between domains (applied) |
| 16 | Revenue collection & billing operations (Management Team) | Sales & customer contracts (Product Team) | A request for chargeback evidence, and the evidence back | Customer–supplier (applied: product-team) (applied: management, already present) |

## Domain map

| Decision | Team | Change |
| --- | --- | --- |
| 13 | Product Team | Open question 4 (funding campaigns before a profit share) is settled: the agreed operating budget may fund them; a purchase from the marketing fund is checked against the fund (not applied: open question 4 here is a catalog open question; the domain map has none on funding campaigns) |
| 16 | Management | Open question 7 (who in a Product Team supplies chargeback evidence) is settled as to where it sits (Sales & customer contracts, from the contract register); the role question stays parked (applied) |
| 1 | Product Team | Sales & customer contracts row: the within-limit signature sits there under the delegated authority; above-limit contracts go to Governance (applied: the Sales & customer contracts row already says so) |
| BSS other 18 | Product Team | Go-to-Market to Finance: the only commercial hand-over to Team budget & P&L is the revenue expectation; no row for sales targets (not applied: names no domain-map text; it is a context-map row) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| 1 | `bss-legal` | `ontologies/business-support/knowledge-catalog/contracts/signature-routing.md` and its specification and tool | Signature routing only checks the draft and returns it; it does not route within-limit signatures |
| 1 | `mgmt-strategy-governance` | `ontologies/management/knowledge-catalog/contracts/above-limit-contract-signature.md` | Receives above-limit contracts from Sales & customer contracts |
| 1 | `pt-finance` | `ontologies/product-team/knowledge-catalog/contracts/outside-service-contracting.md`; `tools/operations/outside-service-contracting.yaml` | Still uses `pt.undecided.delegated-signatory-not-named`; check against decision 1 |
| 2 | `mgmt-risk-compliance` | Compliance's screening contract | A pending match lets negotiation go on; the result is a condition of signing and activation |
| 3, 6 | `pt-product-development` | `ontologies/product-team/knowledge-catalog/contracts/billing-integration-operation.md`; an SRE capability | Billing integration operation only keeps the integration running; an SRE capability confirms plan service levels |
| 4, 5, 16, 17 | `mgmt-finance-investor-relations` | `ontologies/management/knowledge-catalog/contracts/billing-service-configuration.md`; issue-invoice and record-payment-collection tool designs; payment dispute handling | Configures agreed prices without re-checking them; self-service first fee callers unattended; asks Sales & customer contracts for chargeback evidence; hands a handed-back chargeback to Lawsuit and claim intake |
| 7 | `bss-financial-advisory` | `ontologies/business-support/knowledge-catalog/contracts/pricing-advice.md`; `tools/operations/pricing-advice.yaml` | Still uses `bss.undecided.price-outside-pricing-limit`; a price outside the limit is requested from Governance |
| 10, 11, 14, 15, 3 | `pt-customer-experience` | Launch readiness, help-content, renewal, account-expansion and failed-activation files | Each area confirms launch readiness explicitly; help content through the help centre and in-product help, accessibility checked in Customer onboarding & education; Customer success & accounts tells and moves customers at renewal; account expansion as decided; failed activation notice |
| 10, 12 | `pt-management` | `ontologies/product-team/knowledge-catalog/contracts/team-decision-record.md` | Holds the team's consensus on a launch and on a product brand, readable by Marketing (applied) |
| 12 | `mgmt-strategy-governance` | `ontologies/management/knowledge-catalog/contracts/brand-usage-rules.md` | Consistent already (no corporate rule applies to a product brand); material naming both stays open |
| 13 | `pt-finance` | `ontologies/product-team/knowledge-catalog/contracts/marketing-fund-allocation.md`; `profit-participation-allocation-to-marketing-marketing-fund.md`; `tools/operations/marketing-fund-allocation.yaml` | Still use `pt.undecided.campaign-funding-without-profit-share`; the fund is committed by consensus on the split, and the operating budget funds campaigns before a profit share |
| 17 | `mgmt-risk-compliance` | Lawsuit and claim intake, escalated chargeback takeover | Records a handed-back chargeback as a claim on the hand-back alone; a coordinator may only send the file back for correction |
| 18 | `mgmt-shared-operations` (procurement), `bss-data-management-security`, Technical Team sourcing | Vendor selection and shared component files | Security, privacy and sanctions checks bind; others advise; the Management Team's procurement buys a shared component |
| 19 | `bss-data-management-security`, `pt-product-development`, `bss-coaching-advice`, `bss-people-enablement` | Usability, mediation and people-risk files | Personal data kept to the minimum in the owning area's store and passed on only in aggregate |
| 20 | Technical Team (delivery practices), `pt-management` | Dependency watch and vulnerability tracking; architecture decision records | One notice from Dependency watch tooling; the business-decision record is the Team decision record (applied for `pt-management`: Team decision record side only) |
| BSS other 18 | `pt-finance` | `ontologies/product-team/knowledge-catalog/contracts/operating-budget-planning.md` and revenue-and-cost forecasting | Receive the revenue expectation only, never the sales targets |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| 1 | Which role holds the delegated signature authority is a role question, parked |
| 2 | What the prospect is told on a blocked screening result is not decided |
| 6 | Which SRE capability confirms a plan's service levels is not named |
| 7 | What Governance's answer to a price request does (approves a price, raises the limit) is not decided |
| 9 | No operation records the Business analyst role's approval before use; the read operations carry the error only |
| 10 | Whether the billing setup is a condition of launch readiness is still open |
| 12 | The decision speaks of a product brand; `pt.undecided.corporate-brand-rules-for-product-marketing` is left in Product positioning, Marketing materials production and Campaign management until the steward confirms it settles them too |
| 15 | Contract signature routing needed no change; account expansion itself is Customer Experience's |
| 16 | Written as an operation of Customer contract register; whether the evidence-supply step is its own capability is for the graph; the supplying role is parked |
| 11, 17, 18, 20 | No Go-to-Market file is affected |
| All | Bash was not available, so `validate_catalog.py` and `validate_tools.py` were not run. Expected failures until Pass 2: the 14 new error codes not yet in `errors.md`; the new operations' permissions (`request-price-outside-limit`, `record-subscription-activation`, `hand-over-chargeback-evidence`) not yet in `permissions.yaml` (`generate_tools.py --check`) |

## Pass 2: rows from other domains

Rows addressed to `pt-go-to-market` in the other agents' "Other domains' files" sections: 19 rows. Each file was read first; nothing was duplicated. 16 rows were found already carried in Go-to-Market files by the interrupted earlier run (no edit made now), 3 are not applied, and 1 of the 16 is applied in part. As instructed, only this file and Go-to-Market files were touched, so the ` (applied)` / ` (not applied: ...)` markers were not written into the other agents' notes; the marker each row should get is in the last column. `validate_catalog.py` and `validate_tools.py` were not run (no shell).

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| `bss-financial-advisory` | FA 3 | Pricing & subscriptions entries (`price-setting`, `plan-and-subscription-design`; contract `price-setting`) | Already carried: both entries and the price-setting contract cite Financial Advisory 3 and read "team P&L explained" in Team budget & P&L. Marker: (applied) |
| `bss-legal` | Legal 1 | `contract-signature-routing` and sales contract files | Not applied: Legal 1 (and Service Management 7) make Business Support's Signature routing the one limit check that others call, while Go-to-Market 1 (recorded in the Product Team decisions) says Contract signature routing checks the delegated limit and Business Support's Signature routing only checks the draft and returns it. The files keep Go-to-Market 1. Marker: (not applied: conflicts with Go-to-Market 1; see Open points) |
| `bss-legal` | Legal 9, 10 | `customer-contract-register` (entry, contract, specification) | Already carried: a customer non-renewal is recorded in the register and goes to off-boarding; a written notice only where the contract requires one (Legal 9 cited in all three files). Marker: (applied) |
| `bss-marketing-analytics-enablement` | 8 | `marketing-material-compliance-check` entry, specification, contract; `campaign-management` contract | Already carried (entry, specification, contract; campaign-management guarantee 10). Tool design not written: the graph node has no mode or provider (the contract's open question 1). Marker: (applied) for entry, specification, contract; (not applied: no mode or provider in the graph) for the tool design |
| `bss-marketing-analytics-enablement` | 11 | `analytics-data-preparation` entry, specification, contract | Already carried: de-identified by default; identifiable data only where the contract and applicable state or provincial law allow (Marketing & Analytics Enablement 11 cited). Marker: (applied) |
| `bss-marketing-analytics-enablement` | 3 | `product-positioning`, `marketing-materials-production` contracts | Already carried: material made with a flagged method or template is re-checked. Marker: (applied) |
| `bss-service-management` | Service Management 7 | `contract-signature-routing.*` | Not applied: same conflict as Legal 1. The Business Support decision (amended in review) puts one limit check in Contract support's Signature routing; Go-to-Market 1 keeps the check against the limit in Contract signature routing. The contract records Signature routing as `precedes` this capability. Marker: (not applied: conflicts with Go-to-Market 1; see Open points) |
| `mgmt-finance-investor-relations` | 5 | `payment-terms-and-service-suspension` (entry, contract, operations) | Already carried: the capability sets up payment terms and shows the status only; no service suspension; Pricing & subscriptions activates subscriptions; `pt.undecided.payment-terms-split-with-central-billing` is no longer used by any Go-to-Market file. The graph id keeps its name (ids are stable). Marker: (applied) |
| `pt-customer-experience` | CE 6 | `customer-contract-register` contract | Already carried: Customer support reads the promised service levels from the register (input, guarantee 4, scenario, tool note). Marker: (applied) |
| `pt-customer-experience` | CE 6 (context-map row) | Sales & customer contracts to Customer support | No Go-to-Market file to change: the contract already reads the register by decision and notes "context-map row to be added". The row itself is for the cartographers. Marker: (not applied: not a Go-to-Market file; the contract states the read and awaits the row) |
| `pt-customer-experience` | CE 10 | `product-launch-coordination` entry and contract | Already carried: stage 4 takes support and education readiness only from the result of release education readiness (contract guarantee 7, specification scenario). Marker: (applied) |
| `pt-customer-experience` | GTM 11 | none | No file named; carried in Customer Experience's own help-content file. Marker: (applied: nothing to change) |
| `pt-finance` | Finance 6, 7 | `revenue-expectation-forecasting`, `commercial-results-reporting` | Already carried: results and expectations reach the draft budget only through Revenue and cost forecasting; expectations stand on the Pricing steward's approval. Marker: (applied) |
| `pt-management` | Management 7 | `marketing-goal-setting`, `sales-target-setting` (entries, contracts, specifications, tool designs) | Already carried: a decision is reopened only by consensus (Management 7 cited); no file uses `pt.undecided.decision-revisiting`. Marker: (applied) |
| `pt-management` | Management 6 | `sales-channel-selection` files | Already carried (Management 6 cited in entry and contract). Marker: (applied) |
| `pt-product-evolution` | PE 9 | `market-and-competitor-analysis` | Already carried: the market study is used where it exists and is not a condition (entry, contract guarantee 6, scenario, tool note). Marker: (applied) |
| `pt-management` | Management 7 and 6 (own rows 210, 211) | `team-decision-record` | Not a Go-to-Market file; these are pt-management's own changes. No action here. |
| `bss-coaching-advice`, `bss-people-enablement` | GTM 19 | Mediation and People Enablement files | No Go-to-Market file named; the Go-to-Market change for decision 19 (data-quality report carries no personal data) is already in Analytics data preparation. No action. |
| `mgmt-team-management` | TM 1 | `team-decision-record` fold | Not addressed to Go-to-Market; Go-to-Market files keep the Team decision record as a capability they `require` (Go-to-Market 10, 12). Noted as the conflict that row's own note already records. No action. |

Counts: 19 rows read; 14 already applied, 1 applied in part (tool design for Marketing material compliance check not written), 2 not applied (Legal 1 and Service Management 7, one conflict), 3 no Go-to-Market file to change (rows 210/211 own, GTM 19, TM 1), and the CE 6 context-map row left to the cartographers. Files edited in this run: none besides this notes file.

Open points added in Pass 2:

| Decision | Why it could not be carried through |
| --- | --- |
| Legal 1, Service Management 7 vs Go-to-Market 1 | Two recorded decisions disagree on where the check of a contract against the delegated signature limit sits: Business Support's Signature routing (Legal 1; Service Management 7, as amended) or Contract signature routing in Sales & customer contracts (Go-to-Market 1). The answer would change a capability's owner and the `precedes` or `requires` edge between `bss:capability/signature-routing` and `pt:capability/contract-signature-routing`. For The Board; park in the Product Team and Business Support domain maps' open questions |
| Marketing & Analytics Enablement 8 | Tool design for `pt:capability/marketing-material-compliance-check` needs a mode, provider and accountable role in the graph; none is decided |

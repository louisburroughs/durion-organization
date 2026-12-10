---
id: mgmt:domain-model/review/open-register-2/confirm-apply/pt-go-to-market
status: draft
owner: Product Team (Go-to-Market domain agent, pt-go-to-market)
---

# Step 2 notes: pt-go-to-market (Marketing, Sales & customer contracts, Pricing & subscriptions, Business analytics)

Carries The Board's confirmations of 10 December 2026 ([`../CONFIRMATIONS.md`](../CONFIRMATIONS.md)) through the Go-to-Market domain's own catalog entries, contracts and tool designs, using [`lists-product-team.md`](lists-product-team.md). No other team's list names `pt-go-to-market`.

**Points with nothing to apply in this domain.** Points 1, 2, 3, 5, 9, 10, 13, 14, 19 and 20 touch no Go-to-Market capability. A search of `ontologies/product-team/knowledge-catalog/` and `tools/` found no Go-to-Market file citing the codes or contracts they rename or retire (`bss.declined.financing-documents-not-drafted-in-contract-support`, `devops-to-enterprise-risk-delivery-risk`, `bss.not-ready.materials-release-under-revision`). Point 15: none of the three Product Team codes in list 2 is cited by a Go-to-Market file.

## Changed

| File | Change | Basis |
| --- | --- | --- |
| `ontologies/product-team/knowledge-catalog/contracts/customer-screening-referral.md` | Removed the error row `pt.undecided.screening-referral-handover-not-agreed`. The input "result of the screening", the output "the referral", Links and open question 1 now name the existing context-map row "Sales & customer contracts: Trade-screening referrals; the result back" (two-way). Open question 1 is marked settled. | Point 16 (doubtful code 34, confirmed by the owner): Go-to-Market 2 plus the row already drawn in both maps (Product Team `context-map.md`, Management Team table; Management `context-map.md`, "Product Teams / Compliance") |
| `ontologies/product-team/knowledge-catalog/capabilities/customer-screening-referral.md` | Open question 3 marked settled, naming the same row; the Product engineering row stays for the product's classification. | Same |
| `ontologies/product-team/tools/operations/customer-screening-referral.yaml` | Removed `pt.undecided.screening-referral-handover-not-agreed` from `request-screening` and `record-screening-result`. Updated their open notes. `record-screening-result` is now `open: false`, since nothing else in it is open. Updated the open question on events: the row exists but has no cross-domain contract yet. | Same |
| `ontologies/product-team/knowledge-catalog/contracts/product-launch-coordination.md` | The support and education readiness input and the readiness-request output now name the rows "Marketing / Customer support" and "Marketing / Customer onboarding & education" ("Launch readiness request; the area's explicit confirmation back", Go-to-Market 10). The `launch-handover-not-agreed` error row now covers only what is released and when, and the launch review, with Product roadmap & improvement. Links updated. Open question 4 is marked settled in part. | Point 16 (doubtful code 70): kept open, with its use narrowed to the part no row carries |
| `ontologies/product-team/tools/operations/product-launch-coordination.yaml` | Removed `pt.undecided.launch-handover-not-agreed` from `request-launch-readiness`, since its rows exist. In `check-launch-readiness`, split the input "Support and education readiness" (`from: "open"`) into "Support readiness" from `pt:subdomain/customer-support` and "Education readiness" from `pt:subdomain/customer-onboarding-education`, and set the operation to `open: false`. Updated the open notes and the open question on events. The code stays on `record-launch` and `record-launch-review`. | Same |
| `ontologies/product-team/tools/operations/campaign-management.yaml` | Added the event `pt:event/marketing-fund-allocation/marketing-fund-committed` (`direction: consumes`, counterpart `pt:subdomain/profit-participation-allocation`, cross-domain contract `pt:catalog/contract/profit-participation-allocation-to-marketing-marketing-fund`, operation `propose-campaign-plan`, which already takes the committed fund as an input). Added `pt.not-ready.marketing-approach-not-agreed` to the `errors` of `approve-campaign-plan`. The operation's open note and the contract's error table already named it, but its errors list did not. | Point 23 (list 3, `pt-finance` table: the other side of this event is Marketing); point 16 (code 66) |
| `ontologies/product-team/tools/operations/product-positioning.yaml` | Added the event `pt:event/approved-knowledge-publishing/published-language-for-accurate-positioning` (`direction: consumes`, counterpart `pt:subdomain/catalog-stewardship-change-control`, cross-domain contract `pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning`, operation `propose-positioning`, which already takes the published language as an input). | Point 23 (list 3, `pt-product-ontology` table: the other side of this event is Marketing) |

I did not run `python3 scripts/validate_tools.py` in this pass (no shell available). The main session's run of the checks should confirm that the two `consumes` events now clear their "no tool design consumes it" warnings and that no new warning appears.

## Point 16: the owner's ruling on each Go-to-Market code

### Settled list (1a)

| # | Code | Ruling | Reason | What I did |
| --- | --- | --- | --- | --- |
| 28 | `pt.undecided.marketing-compliance-check-before-release` | **Rejected: keep open** | Open register pt-048 and Marketing & Analytics Enablement 8 (Business Support `decisions-steward-survey.md`) settle only *who* checks: Marketing material compliance check, with the Product marketer approving release. The code's meaning in `errors.md` also asks *what the advertising and marketing-consent rules are*, and every citing row (contracts `campaign-management`, `marketing-material-compliance-check`, `marketing-materials-production` and their tool designs) already uses the code only for that second part, which is policy content with no source in the RAG. | Nothing; the citations stay. See "Error codes needed" for a narrower meaning. |
| 47 | `pt.undecided.market-study-for-new-product-idea` | **Confirmed** | Product Evolution 8 (and 9): a market study is used where one exists but is not a condition of the opportunity assessment. `market-and-competitor-analysis.md` already says the code "is no longer used here", and no tool design cites it. | Nothing left to remove in my files. Retire. |

### Doubtful list (1b)

| # | Code | Ruling | Reason |
| --- | --- | --- | --- |
| 22 | `pt.undecided.contract-measure-against-signature-limit` | Keep open | Conflict 10 and Go-to-Market 1 place the limit check. No decision says what about a contract is compared (price, term, total value, non-standard terms); that is limit content for Governance (Management open question 13, policy). |
| 23 | `pt.undecided.negotiated-term-against-pricing-limit` | Keep open | Legal 10 settles what the Account executive may agree without the team, and Go-to-Market 6 and 7 cover prices. Whether a discount or non-standard term counts against the team pricing limit depends on what the limit measures, which is not defined. |
| 24 | `pt.undecided.opportunity-won-not-defined` | Keep open | Go-to-Market 15 defines the end of an *expansion* opportunity (signature and subscription change). Go-to-Market 3 says a customer whose activation fails is "still won", which rules out "active subscription" for a new customer. Neither states whether a new customer is won at agreed terms or at signature. It is listed under Open points for The Board. |
| 33 | `pt.undecided.customer-data-use-in-analysis` | Keep open | Marketing & Analytics Enablement 11 sets the de-identified default and allows identifiable data only where the customer contract and the applicable US state (or Canadian province) law allow; which states apply stays open, and whether a finding may name a customer who is a person is not answered. The citing rows already state the de-identified default. |
| 34 | `pt.undecided.screening-referral-handover-not-agreed` | **Confirmed: settled** | Go-to-Market 2 says Sales & customer contracts receives the result, and the context-map row "Sales & customer contracts: Trade-screening referrals; the result back" (two-way) is drawn in both the Product Team and the Management Team maps. The code's condition (no row carries it) can no longer arise. |
| 35 | `pt.undecided.subscription-change-handover-not-agreed` | Keep open | The row "Customer success & accounts / Pricing & subscriptions / Moving an existing customer at renewal" (Go-to-Market 14) covers moves at renewal only. The code also covers other changes, endings, and arrivals from Product succession & continuity, which no row carries (the off-boarding row runs from the Management Team to Customer success & accounts). |
| 36 | `pt.undecided.subscription-change-outside-plan-rules` | Keep open | Go-to-Market 15 sends a negotiated *expansion* through Sales & customer contracts. A change outside the plan's rules that is not an expansion (for example a downgrade or pause) is not named. |
| 42 | `pt.undecided.billing-and-revenue-data-source-undefined` | Keep open | Finance 8 and 10 and the row "Team budget & P&L: Actuals from the books" bring actuals to Team budget & P&L, not to Business analytics. No row or capability brings billing or revenue data to the commercial results report. |
| 66 | `pt.undecided.campaign-plan-consensus` | **Confirmed: settled** | Marketing & Analytics Enablement 8 (Business Support `decisions-steward-survey.md`, recorded and confirmed by The Board): "the Product marketer approves campaigns within an approach the team agreed by consensus". That answers exactly the code's question (consensus, or the accountable role within the agreed approach). The steward's list did not cite it. The contract `campaign-management.md` already replaces the code with `pt.not-ready.marketing-approach-not-agreed`, and no tool design cites the old code. |
| 70 | `pt.undecided.launch-handover-not-agreed` | Keep open, narrowed | The readiness request and confirmation now have rows (Go-to-Market 10), so the code was removed from `request-launch-readiness`. What is released and when (Product roadmap & improvement to Marketing) and the launch review (Marketing to Product roadmap & improvement) still have no row. |

## Graph changes needed

None.

## Error codes needed

For the Product Team steward (`ontologies/product-team/knowledge-catalog/contracts/errors.md`):

- **retire `pt.undecided.market-study-for-new-product-idea`** (Product Evolution 8; no contract or tool design cites it).
- **retire `pt.undecided.screening-referral-handover-not-agreed`** (Go-to-Market 2 and the row "Sales & customer contracts: Trade-screening referrals; the result back"; citations removed above).
- **retire `pt.undecided.campaign-plan-consensus`** (Business Support Marketing & Analytics Enablement 8; replaced by `pt.not-ready.marketing-approach-not-agreed`, which is already defined). Its replacement note in `campaign-management.md` line 95 may stay as history.
- `pt.undecided.marketing-compliance-check-before-release`: **not retired**. Narrow its meaning to the part still open, for example: "It must be known which advertising and marketing-consent rules (US federal, the states involved, then Canada) marketing material or a campaign must meet before release; who checks is settled (open register pt-048; Marketing & Analytics Enablement 8). Nothing is presented as having passed such a check." Also add `pt:catalog/contract/marketing-material-compliance-check` to its "Raised by" column, since that contract cites it.
- `pt.undecided.launch-handover-not-agreed`: not retired. Narrow its meaning to "what is released and when, or the launch review, between Marketing and Product roadmap & improvement".
- No new code is needed.

## Context-map links implied

None new. These changes only cite rows already drawn: "Sales & customer contracts: Trade-screening referrals; the result back" (Product Team map, Management Team table), "Marketing / Customer support" and "Marketing / Customer onboarding & education" (launch readiness), "Profit participation allocation / Marketing / marketing fund" and "Catalog stewardship & change control / Marketing / accurate positioning".

## Domain map

No change.

## Other domains' files

Point 23: the six events Go-to-Market tool designs emit with no consumer. For each, the missing other side and where I would expect it, from the event's cross-domain contract and the context map. Each is for the named agent to add as `direction: consumes` with the same event id (no id mismatch was found; no other side uses a different id for these facts).

| Event (emitted by) | Cross-domain contract | Missing consumer | Owning agent | Suggested consuming tool design |
| --- | --- | --- | --- | --- |
| `pt:event/customer-contract-register/promised-service-levels` (`customer-contract-register`) | `sales-customer-contracts-to-sre-service-levels-promised-to-each-customer` | SRE | `pt-product-development` | `reliability-monitoring.yaml` (row "Sales & customer contracts / SRE": SRE monitors against the promised levels). Customer support also reads the levels (row from Customer Experience 6, pt-092), through the register's read operation; `pt-customer-experience` may consume the same event in `support-service-design.yaml` if it wants notice of a change. |
| `pt:event/new-account-handover/new-account-handed-over` (`new-account-handover`) | `sales-customer-contracts-to-customer-success-accounts-new-accounts` | Customer success & accounts | `pt-customer-experience` | `customer-onboarding.yaml`, or the Customer success & accounts tool design that receives the account (contract: "Receive the new account and start the relationship") |
| `pt:event/opportunity-management/contract-request-and-deal-facts` (`opportunity-management`) | `bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals` | Contract support (Business Support Team) | `bss-legal` | `business-support/tools/operations/contract-drafting.yaml` (no consumes today). If the request goes through Service request intake instead (opportunity-management contract, open question 3), `bss-service-management`'s design consumes it |
| `pt:event/revenue-expectation-forecasting/revenue-expectations-approved` (`revenue-expectation-forecasting`) | `pricing-subscriptions-to-team-budget-pl-revenue-expectations` | Team budget & P&L | `pt-finance` | `revenue-and-cost-forecasting.yaml` (it already raises `pt.not-ready.revenue-expectations-not-available`) |
| `pt:event/subscription-order-handling/billing-data` (`subscription-order-handling`) | `pricing-subscriptions-to-revenue-collection-billing-operations-billing-data` | Revenue collection & billing operations (Management Team) | `mgmt-finance-investor-relations` | `management/tools/operations/billing-operations.yaml` (it already raises `mgmt.not-ready.subscription-billing-data-not-received`) |
| `pt:event/usage-analysis/usage-insights-reported` (`usage-analysis`) | `business-analytics-to-product-roadmap-improvement-usage-insights` | Product roadmap & improvement | `pt-product-evolution` | `improvement-outcome-review.yaml` (it already raises `pt.not-found.usage-insights-not-found`) or the roadmap prioritization design |

The two events with Marketing as the other side (`marketing-fund-committed` from `pt-finance` and `published-language-for-accurate-positioning` from `pt-product-ontology`) are fixed in my own files (see Changed); their emitters need no change.

## Open points

1. **What makes a new customer "won"** (`pt.undecided.opportunity-won-not-defined`, cited by `opportunity-management` and `new-account-handover`). Go-to-Market 3 rules out "active subscription", and Go-to-Market 15 fixes the end of an expansion at signature and change. The choice left is between agreed terms and a signed contract recorded in the register. Reading the two decisions together points to signature, but no decision says so, so the code stays. Question for The Board: A, won at signature (contract signed within or above the limit and recorded in the customer contract register); B, won when terms are agreed; C, leave open. My recommendation as owning agent is A, because an opportunity "binds nobody" (opportunity-management guarantee 4) and the order is taken on a signed contract (Go-to-Market 3). If A is chosen, the code would be replaced in both files by the existing `pt.not-found.customer-contract-not-in-register`.
2. **Advertising and marketing-consent rules** (`pt.undecided.marketing-compliance-check-before-release`) remain policy content with no evidence in the RAG (US federal, e.g. the FTC; the states involved; then Canada). This is an evidence item for `bss-legal` and `bss-marketing-analytics-enablement`, not a decision I can make.
3. **No cross-domain contract** is written for the screening referral row or the launch readiness rows, so no events are defined for them. This is for the next contract pass, not for this apply.

## Proposals for The Board

None. Points 8 and 21 do not concern `pt-go-to-market`.

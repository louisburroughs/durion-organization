---
id: mgmt:domain-model/review/open-register/apply/pt-go-to-market
status: draft
owner: Management Team (Governance)
---

# Open register apply: pt-go-to-market

Items carried: bss-017, pt-021, pt-022, pt-023, pt-048, pt-052, pt-057, pt-071, pt-109, pt-110 (T, from `FINAL-SET.md`) and the W rows pt-018, pt-066, pt-067, pt-068, pt-069, pt-070, pt-091. Not mine (named first by another agent, or not a decision for me): pt-017 and pt-015, pt-019, pt-024, pt-025 (D), pt-049 and pt-058 (R, parked), pt-072 (S), pt-079 and pt-092 (pt-customer-experience first), bss-096 (bss-legal first). Source line added to every entry changed: `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)`. No shell was available; the checks were not run.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| bss-017, pt-021 | `product-team/knowledge-catalog/contracts/contract-signature-routing.md` | Above-limit request: the row exists, no team consensus is needed to send it as such (guarantee 3 widened); the row `pt.undecided.above-limit-request-route` removed; open question 2 narrowed; output row reworded |
| bss-017, pt-021 | `product-team/knowledge-catalog/capabilities/contract-signature-routing.md` | Open question 4 closed by the decision; source lines |
| bss-017, pt-021 | `product-team/tools/operations/contract-signature-routing.yaml` | `pt.undecided.above-limit-request-route` removed from `request-above-limit-signature`; open note reworded |
| pt-022 | `product-team/knowledge-catalog/contracts/price-setting.md` | Guarantee 9 (Governance's answer approves one price as a recorded exception and leaves the limit unchanged; a limit change is a separate act under `mgmt:capability/delegated-limit-setting`, published by `bss:capability/delegated-limits-publication`, then prices re-checked); open question 2 narrowed |
| pt-022 | `product-team/knowledge-catalog/capabilities/price-setting.md` | Exception added; open question 2 narrowed; the "not settled" line removed |
| pt-022 | `product-team/knowledge-catalog/specifications/price-setting.feature` | New scenario "Governance's answer approves one price and leaves the limit unchanged" (1 scenario) |
| pt-022 | `product-team/tools/operations/price-setting.yaml` | Open note of `request-price-outside-limit` |
| pt-022 | `product-team/knowledge-catalog/policies/prices-and-plans-within-the-team-pricing-limit.md` | Point 5 added; "what this entry does not say" line on the route removed |
| pt-023 | `product-team/knowledge-catalog/contracts/customer-screening-referral.md` | Guarantee 7 (one fixed message to a blocked prospect, no reason, detail or result, questions to Compliance, opportunity closed; Compliance approves the wording once, Legal advises); declined-code row and open question 3 reworded; intro, precondition 1 and the negotiation edge no longer say "before terms are agreed" (pt-066) |
| pt-023, pt-066 | `product-team/knowledge-catalog/capabilities/customer-screening-referral.md` | Description, mode reason, starts-when, exceptions and open questions 1 and 2 reworded to Go-to-Market 2 and the fixed message |
| pt-023, pt-066 | `product-team/knowledge-catalog/specifications/customer-screening-referral.feature` | New scenario "A blocked prospect is told one fixed message"; first scenario's Given no longer says terms are not agreed (7 scenarios in all) |
| pt-023, pt-066 | `product-team/tools/operations/customer-screening-referral.yaml` | New command `issue-blocked-prospect-message` (deterministic, no approval, wording not fixed); `request-screening` wording; open questions |
| pt-048 | `product-team/tools/operations/marketing-material-compliance-check.yaml` | **New tool design**: mode `ai-led-human-approved`, secondary `deterministic`, provider in-house; 4 operations (`propose-compliance-check-result`, `approve-compliance-check-result`, `decline-compliance-check-result`, `read-compliance-check-result`); approver `pt:role/product-marketer`, moment `before_effect`; realization `not_decided` |
| pt-048 | `product-team/knowledge-catalog/capabilities/marketing-material-compliance-check.md` and `contracts/marketing-material-compliance-check.md` | Mode, provider and the Product marketer's approval stated; open question 1 narrowed to the role (pt-049, parked) |
| pt-052 | `product-team/knowledge-catalog/contracts/plan-and-subscription-design.md` | Input row, a `requires` row to `pt:capability/plan-service-level-confirmation`, open question 2 closed (confirmation rests on the team's recorded targets where there are no measurements; no SRE to Pricing & subscriptions row) |
| pt-052 | `product-team/knowledge-catalog/capabilities/plan-and-subscription-design.md`, `tools/operations/plan-and-subscription-design.yaml` | Same, in the entry and the open note |
| pt-057 | `product-team/knowledge-catalog/capabilities/customer-contract-register.md`, `contracts/customer-contract-register.md`, `tools/operations/customer-contract-register.yaml` | `hand-over-chargeback-evidence` stays an operation of this capability; no new capability; condition that stage 2 of `mgmt:journey/card-chargeback` still names the hand-over to Revenue collection & billing operations |
| pt-071 | `product-team/knowledge-catalog/capabilities/billing-service-configuration.md`, `contracts/billing-service-configuration.md` | Label "Agreed price and plan handover" (id unchanged); description kept; the proposed mode reason in the entry; open question 1 reworded |
| pt-068 | `product-team/knowledge-catalog/capabilities/channel-performance-analysis.md`, `contracts/channel-performance-analysis.md` | Mode reason "against baselines recorded as starting values"; open question 1 |
| pt-069, pt-070 | `product-team/knowledge-catalog/capabilities/usage-analysis.md`, `contracts/usage-analysis.md` | Mode reason (routine insights reviewed afterwards, decision insights approved before use); open question 4 names the approval operation |
| pt-070 | `product-team/tools/operations/usage-analysis.yaml` | New command `approve-insight-for-decision` (Business analyst, `approval.required: true`, `before_effect`, no AI caller); open-questions line reworded (3 operations in all) |
| pt-109 | `product-team/knowledge-catalog/capabilities/sales-readiness-confirmation.md`, `specifications/sales-readiness-confirmation.feature`, `contracts/sales-readiness-confirmation.md`, `tools/operations/sales-readiness-confirmation.yaml` | **New capability** (entry, 4 scenarios, contract, tool design with 2 operations `record-sales-readiness` and `read-sales-readiness`), mode ai-assisted, provider in-house |
| pt-109 | `product-team/knowledge-catalog/capabilities/product-launch-coordination.md`, `contracts/product-launch-coordination.md`, `specifications/product-launch-coordination.feature`, `tools/operations/product-launch-coordination.yaml` | Billing setup is a condition of sales readiness for a launch that sells (guarantee 8); `requires` row to the new capability; open question 2 closed; the sales readiness input now comes from Sales & customer contracts |
| pt-110 | `product-team/knowledge-catalog/capabilities/` and `contracts/` of `product-positioning`, `marketing-materials-production`, `campaign-management` (contracts; entry for the first two and for campaign management), `specifications/product-positioning.feature`, `specifications/marketing-materials-production.feature`, and `tools/operations/` of the same three | The undecided code on corporate brand rules removed from every contract row and tool design; corporate brand rules do not bind a product brand (guarantee 7 in the two contracts); the Proposal for material naming both brands kept as a Proposal; corporate brand input now conditional |
| pt-018, pt-067, pt-066, pt-068, pt-069 | (graph rows only) | See Graph changes needed |
| pt-091 | none | Already correct: the only Go-to-Market to Team budget & P&L row is "Pricing & subscriptions to Team budget & P&L, revenue expectations" (Product Team context map, line 54); no sales-target row exists. Nothing changed |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| pt-109 | Product Team | **Add node** `pt:capability/sales-readiness-confirmation`: label "Sales readiness confirmation"; description "Confirms explicitly that sales is ready to sell a launch's release; for a launch that sells, not until Revenue collection & billing operations has accepted the hand-over of the agreed prices and plans."; `props.status: candidate`; `props.basis: proposal`; `props.mode: ai-assisted`; `props.provider: in-house`; `props.mode_reason`: "Sales readiness is a person's explicit confirmation that the team can sell the release; AI tracks the checklist of conditions and drafts nothing that stands as the confirmation."; `sources: ["pt:catalog/capability/sales-readiness-confirmation", "pt:catalog/contract/sales-readiness-confirmation"]` |
| pt-109 | Product Team | Add edges: `pt:capability/sales-readiness-confirmation` `part_of` `pt:subdomain/sales-customer-contracts`; `pt:capability/sales-readiness-confirmation` `owned_by` `pt:role/account-executive`; `pt:capability/product-launch-coordination` `requires` `pt:capability/sales-readiness-confirmation`; `pt:capability/sales-readiness-confirmation` `requires` `pt:capability/billing-service-configuration`; `pt:capability/sales-readiness-confirmation` `relates_to` `mgmt:capability/billing-service-configuration` (props.role "acceptance of the hand-over of agreed prices and plans"); `pt:journey/product-launch` `uses` `pt:capability/sales-readiness-confirmation` (props.stage 4) |
| pt-109 | Product Team | Add Document nodes `pt:specification/sales-readiness-confirmation` (kind specification) and `pt:contract/sales-readiness-confirmation` (kind contract, contract_kind capability), with `pt:capability/sales-readiness-confirmation` `documented_by` each |
| pt-109 | Product Team | Remove `pt:role/account-executive` `relates_to` `pt:capability/product-launch-coordination` ("Sales readiness for the release") only if the steward prefers the role to sit on the new capability; otherwise keep it. Not required by the answer |
| pt-052 | Product Team | Add edge `pt:capability/plan-and-subscription-design` `requires` `pt:capability/plan-service-level-confirmation`. The node `pt:capability/plan-service-level-confirmation` (`part_of` `pt:subdomain/sre`, mode, provider, owner) is `pt-product-development`'s row; no SRE to Pricing & subscriptions row |
| pt-048 | Product Team | On node `pt:capability/marketing-material-compliance-check` add `props.mode: ai-led-human-approved`, `props.mode_secondary: [deterministic]`, `props.provider: in-house`, `props.mode_reason`: "AI checks material against Business Support's advertising and consent guidance and fixed checklists; the Product marketer approves release because published claims bind the team." (no `owned_by` edge: pt-049 is parked) |
| pt-071 | Product Team | On node `pt:capability/billing-service-configuration`: `label` "Agreed price and plan handover" (id unchanged); description unchanged; `props.mode_reason`: "AI assembles the agreed prices and plans into the handover; a role approves each handover because a wrong handover misbills customers, and the receiving side does not re-check the price." |
| pt-066 | Product Team | The node `pt:capability/customer-screening-referral` already reads "before the contract is signed or the subscription activated" and its mode reason already names signature and activation: nothing to change in the graph (already done) |
| pt-068 | Product Team | The node `pt:capability/channel-performance-analysis` mode reason already reads "against baselines recorded as starting values": already done |
| pt-069 | Product Team | The node `pt:capability/usage-analysis` mode reason already carries the review and approval wording: already done |
| pt-070 | Product Team | Proposal, for the steward: on node `pt:capability/usage-analysis` add `props.mode_secondary: [ai-led-human-approved]`, because the new operation is a before-effect approval and the capability is `ai-autonomous` (mgmt-082 reads before-effect confirmation as the `ai-led-human-approved` secondary mode); if the steward prefers to keep the primary mode alone, `validate_tools.py` may reject the approval block |
| pt-018 | Product Team | On `pt:journey/lead-to-signed-contract`, the stage "Signature under delegated or Management authority": replace the `gap` with "A contract within the limit is signed by a Contract support role on Governance's list of delegated signatories, and Sales receives the signed result; above the limit Governance signs or returns reasons. Not yet recorded: which Contract support role is on the list, and the values of the limits." Roles of that stage: `bss:role/delegated-contract-signatory` is replaced by the Contract support role on Governance's list if the steward's role map names one (pt-017 and bss-014 are open) |
| pt-067 | Product Team | On `pt:journey/self-service-subscription`, stage "Trade screening of the sign-up": replace the `gap` with "A self-service sign-up waits for a clear screening result before it is billed (Go-to-Market 2), and the first fee may run with no person present (Go-to-Market 4). Not yet recorded: whether the screening runs inside the sign-up or the billing flow, and whether existing customers are screened again." |
| pt-110 | Product Team | None (the code is not in the graph). The draft code `pt.undecided.corporate-brand-rules-for-product-marketing` is retired below |
| pt-022 | Management | For `mgmt-strategy-governance`: new capability `mgmt:capability/above-limit-price-decision` in `mgmt:subdomain/governance` (mode ai-led-human-approved, provider in-house; per FINAL-SET). Not mine; the edge from `pt:capability/price-setting` to it is listed under Open points |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| pt-109 | Product Team | `pt.not-ready.billing-handover-not-accepted` (new) | Sales readiness is to be confirmed for a launch that sells and Revenue collection & billing operations has not accepted the hand-over of the agreed prices and plans; sales readiness is not confirmed. Used by `sales-readiness-confirmation` (contract and tool design) |
| pt-110 | Product Team | `pt.undecided.corporate-brand-rules-for-product-marketing` | **Retire** by the rule of mgmt-099: no contract or tool design of mine uses it any longer; keep the row, mark it retired, cite pt-110 (Go-to-Market 12: corporate brand rules do not bind a product brand), no replacement code. The competency questions citing it (`ontologies/product-team/domain-models/competency-questions.md` lines about brand-usage-rules and Product positioning, `ontologies/management/domain-models/competency-questions.md`) are flagged for retest |
| pt-021 | Product Team | `pt.undecided.above-limit-request-route` | **Retire** by the rule of mgmt-099: no contract or tool design uses it any longer; keep the row, mark it retired, cite pt-021 and bss-017, no replacement code (no consensus is needed to send the request as such) |
| pt-023 | Product Team | none | `pt.declined.prospect-blocked-by-screening` is reused for the fixed message; no new code (the wording and legal disclosure stay open) |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| pt-021, bss-017 | Product Team, Sales & customer contracts | Management Team, Governance (Strategy & governance) | Above-limit contract for signature; the signed contract or reasons back | None to add: the row already exists (Product Team lines 215 and 277, Management row 235); kept as it is |
| pt-052 | Product Team, SRE | Product Team, Pricing & subscriptions | Plan service levels confirmation | **None**: option A was chosen, no row is drawn |
| pt-109 | Management Team, Revenue collection & billing operations | Product Team, Pricing & subscriptions (and Sales & customer contracts) | Acceptance of the hand-over of agreed prices and plans | Not decided by the answer: the contract and tool design say no row or event carries it back yet (listed under Open points) |
| pt-091 | Product Team, Go-to-Market | Product Team, Team budget & P&L | Revenue expectation only | None: the existing row is correct |
| pt-092 | Product Team, Sales & customer contracts | Product Team, Customer support | Service levels promised (read) | Not mine (pt-customer-experience first); my contract (`customer-contract-register`) already states the read; I do not object |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| pt-021, pt-022, pt-023, pt-109, pt-110 | Product Team | None: the Product Team domain map has no open question or text on these points (checked: no line on above-limit requests, blocked prospects, corporate brand rules or sales readiness). Open question 1 on the values of the limits stays open (pt-019, D) |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| pt-052 | `pt-product-development` | SRE catalog entry, specification, contract and tool design of `pt:capability/plan-service-level-confirmation` | Write them (the capability is in `pt:subdomain/sre`; my contract states the `requires` edge and that the confirmation rests on the team's recorded targets where there are no measurements) |
| pt-109 | `pt-customer-experience` | `pt:capability/support-launch-readiness-confirmation` (Customer support) and its place in `pt:journey/release-education-readiness` | Write them; my launch contract points to it |
| pt-022 | `mgmt-strategy-governance` | `mgmt:capability/above-limit-price-decision` entry, specification, contract and tool design | Write them; my price-setting contract names it as where Governance's decision is taken |
| pt-023 | `mgmt-risk-compliance`, `bss-legal` | Compliance's wording of the blocked-prospect message and Legal's advice on it | Needs agreement from both (stated in the answer); the legal test of what may be disclosed is an evidence point (E) |
| pt-057 | `mgmt-finance-investor-relations` | `mgmt:journey/card-chargeback` stage 2 | Keep its use of `pt:capability/customer-contract-register` and keep naming the hand-over to Revenue collection & billing operations (the condition of the Board choice) |
| bss-017 | `bss-legal` | Business Support's row to Contract support | Keeps only the check and the within-limit signature (the answer's own wording); nothing to change in my files |
| pt-110 | `bss-marketing-analytics-enablement`, `mgmt-strategy-governance` | none | Both can live with my Proposal on material naming both brands (it stays a Proposal) |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| pt-022 | The edge `pt:capability/price-setting` to `mgmt:capability/above-limit-price-decision` (request route) is not stated by the answer, so it is not listed as a graph change; no context-map row carries the price request from Pricing & subscriptions to Governance (pt-021's answer concerns the contract row only). Left open in the price-setting contract |
| pt-023 | The wording of the blocked-prospect message is Compliance's, with Legal advising; what may lawfully be disclosed to a blocked party (US federal and state law first, then Canada; EU/UK would change it) needs outside evidence (E). The new operation `issue-blocked-prospect-message` is marked open for this reason and needs its permission generated (`generate_tools.py`) |
| pt-048 | Role accountable for the check (pt-049, R) is parked; "Product marketer" is not an agreed role name. Component sourcing has proposed no realization (`not_decided`) |
| pt-070 | Whether the before-effect approval on an `ai-autonomous` capability needs `mode_secondary: [ai-led-human-approved]` (graph row above) is for the steward; the new operation's permission needs generating |
| pt-109 | How the acceptance of the hand-over by Revenue collection & billing operations is carried back to the team (row, event) is not decided; what else makes sales ready, which role confirms, and how a launch that does not sell is recognised are open (sales-readiness-confirmation contract, open questions 1 to 4) |
| pt-052 | The detailed content of the SRE confirmation is for `pt-product-development` |
| pt-057 | The role that supplies chargeback evidence stays parked (pt-058, R); no context-map row carries the request and evidence (my contract's open question 7, unchanged) |
| pt-071 | Whether "Billing service configuration" in older review notes, the capability map and the index should show the new label is for the generators; I did not change a generated file |
| pt-091, pt-092 | Nothing to apply for pt-091. pt-092's row (Sales & customer contracts to Customer support) is `pt-customer-experience`'s; I record that I do not object, so it need not become a T item |
| pt-110 | Competency questions citing the retired code are to be flagged for retest by the steward (`competency-questions.md`, Product Team and Management); the review notes (`reviews/product-positioning.md`, `reviews/operating-budget-setting.md`) are historical |

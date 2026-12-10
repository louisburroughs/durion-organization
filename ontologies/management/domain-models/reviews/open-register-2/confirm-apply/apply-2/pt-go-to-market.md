---
id: mgmt:review/open-register-2-apply-2/pt-go-to-market
status: draft
owner: Product Team (Go-to-Market)
---

# Apply 2, Step 1: `pt-go-to-market` (10 December 2026)

These items touch the Go-to-Market domain (Marketing, Sales & customer contracts, Pricing & subscriptions, Business analytics):

- **Round 2 consent:** Q-032 (screening events), Q-052 (`contract-draft-for-deal`), Q-053 (`pricing-options-given`), Q-089 (b) (pricing advice row) and Q-134 (what makes a new customer won).
- **The Board:** Q-138 / C-30 item 2 (stage 6 of `pt:journey/price-and-plan-change`).
- **No change needed:** Q-066 (`price-setting` `precedes` `above-limit-price-decision`, kept as it is), Q-093 (the credit or refund route; the work is on `pt-customer-experience`'s side) and Q-130 (Go-to-Market's doubtful codes stay open).
- **Stood aside:** Q-014, Q-047 and Q-126.

ROUND-3-OUTCOME names nothing in this domain. The domain has no new capability (C-14, C-15) and no C-06 command.

## Changed

**Q-134: a new-customer opportunity is won at signature** (the customer contract is signed and recorded in the customer contract register). `pt.undecided.opportunity-won-not-defined` is replaced by `pt.not-found.customer-contract-not-in-register`.

- `ontologies/product-team/knowledge-catalog/contracts/opportunity-management.md`:
  - New input "That the customer contract is signed and recorded in the customer contract register", from Customer contract register, same domain.
  - Output "The recorded outcome": the "Open" note is removed.
  - New guarantee 7: won at signature and registration. Agreed terms alone do not make it won, and an active subscription is not needed (Go-to-Market 3).
  - The error row for the undecided code is replaced by a `pt.not-found.customer-contract-not-in-register` row.
  - Rules enforced, the error note and open question 1 (settled) are updated, and a source is added.
- `ontologies/product-team/knowledge-catalog/specifications/opportunity-management.feature`:
  - Two scenarios added: "A new-customer opportunity is won at signature" and "Agreed terms alone do not make a new-customer opportunity won".
  - The header no longer lists "won" as undecided.
- `ontologies/product-team/knowledge-catalog/capabilities/opportunity-management.md`:
  - The won rule moves into "Settled by a recorded rule".
  - Open question 1 is marked settled, and a source is added.
- `ontologies/product-team/tools/operations/opportunity-management.yaml`, `record-opportunity-outcome`:
  - New conditional input (signed contract recorded in the register).
  - Guarantees `[2, 4, 5, 6, 7]`.
  - In the errors list, `pt.undecided.opportunity-won-not-defined` is replaced by `pt.not-found.customer-contract-not-in-register`.
  - `open_note` is reworded.
- `ontologies/product-team/knowledge-catalog/contracts/new-account-handover.md` (Sales & customer contracts, this domain):
  - Precondition 1 now states what "won" means.
  - The undecided error row is removed and the error note reworded.
  - Open question 1 is narrowed to the fixed trigger, and a source is added.
- `ontologies/product-team/knowledge-catalog/capabilities/new-account-handover.md` and `specifications/new-account-handover.feature`: the same reading. "What makes a customer won" leaves the open list, and the fixed trigger stays open.
- `ontologies/product-team/tools/operations/new-account-handover.yaml`: `pt.undecided.opportunity-won-not-defined` is removed from `hand-over-new-account` (`pt.not-found.customer-contract-not-in-register` was already there), and `open_note` is reworded.

**Q-032: Sales & customer contracts receives the screening result and the match decision.**

- `ontologies/product-team/tools/operations/customer-screening-referral.yaml`:
  - New `events` block: `consumes` `mgmt:event/sanctions-and-export-screening/screening-result` and `.../match-decision`, both on `pt:operation/customer-screening-referral/record-screening-result`.
  - Counterpart `mgmt:subdomain/compliance`.
  - Cross-domain contract: for now, the existing `mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-screening` (see Other domains' files).
  - A note is added to the input, and the first open question is reworded.
- `ontologies/product-team/knowledge-catalog/contracts/customer-screening-referral.md`: Links ("Cross-domain contracts it relies on") and open question 1 are updated (the Product engineering row narrows to "Trade-compliance programme", and the relink-or-split choice is `mgmt-risk-compliance`'s). A source is added.

**Q-052: the approved draft for a deal is consumed by Customer terms negotiation.**

- `ontologies/product-team/tools/operations/customer-terms-negotiation.yaml`:
  - `record-agreed-terms` gets a new conditional input "The draft contract for the deal" from `bss:subdomain/contract-support`, with personal data.
  - `events` goes from `[]` to one `consumes` entry: `bss:event/contract-drafting/contract-draft-for-deal` under `bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals`.
  - The first open question is reworded.
- `ontologies/product-team/knowledge-catalog/contracts/customer-terms-negotiation.md`: the same input row is added, and two sources are added.
- `compliant-alternatives-given`: no Go-to-Market consumer (I stand aside, as in round 2).

**Q-053 and Q-089 (b): pricing advice to Pricing & subscriptions.**

- `ontologies/product-team/tools/operations/price-setting.yaml`:
  - `record-price-proposal`: the "Pricing advice" input note now names the row to Pricing & subscriptions. "Open: the row lands in Team budget & P&L" is removed.
  - New `events` block: `consumes` `bss:event/pricing-advice/pricing-options-given` on `record-price-proposal`. Counterpart `bss:subdomain/pricing-budgeting-expense-advisory`; contract `bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice`, the one the emitter names today.
  - `open_note` and open questions are reworded.
- `ontologies/product-team/knowledge-catalog/contracts/price-setting.md`:
  - The "Pricing advice" input row is updated.
  - The `pt.undecided.pricing-inputs-handover-not-agreed` row is narrowed to the published limit.
  - The cross-domain contracts link is updated.
  - Open question 4 is settled for the advice and stays open for the limit. A source is added.
- `ontologies/product-team/knowledge-catalog/capabilities/price-setting.md`: "Where it sits" names the new row, open question 4 is updated the same way, and a source is added.
- Revenue expectation forecasting (Q-089 b names its requests too; Q-053 names Price setting as the event's only consumer, so no `consumes` entry was added here):
  - `ontologies/product-team/knowledge-catalog/contracts/revenue-expectation-forecasting.md`: the "Pricing advice" input row and open question 6 name the new row, and a source is added.
  - `ontologies/product-team/knowledge-catalog/capabilities/revenue-expectation-forecasting.md`: open question 5 is updated.
  - `ontologies/product-team/tools/operations/revenue-expectation-forecasting.yaml`: the input note is updated.

## Graph changes needed

- **C-30 item 2 / Q-138 (J3):** remove the edge `pt:journey/price-and-plan-change` `uses` `pt:capability/billing-integration-operation` (stage 6).
  - Stage 6 keeps `pt:capability/billing-service-configuration` and `mgmt:capability/billing-service-configuration`.
  - Its roles and name are **not** changed. My Proposal (drop `pt:role/delivery-engineer` from stage 6; rename the stage "Hand-over of agreed prices and plans for configuration in central billing") stays open, as The Board said.
- No new nodes or typed edges for Q-134. The relation is already carried by the existing edges between Opportunity management, Customer contract register and Contract signature routing in `pt:journey/lead-to-signed-contract`, and no source names a new edge. I propose none.
- No new nodes or typed edges for Q-032, Q-052 or Q-053.

## Error codes needed (Product Team `errors.md`)

- **Retire** `pt.undecided.opportunity-won-not-defined` (row 259).
  - Replacement: `pt.not-found.customer-contract-not-in-register`. Source: second open register Q-134, round-2 consent confirmed by The Board on 10 December 2026.
  - No contract table or tool-design `errors` list cites it any more: `opportunity-management` and `new-account-handover` were both changed. Only the prose notes in those two contracts mention it as replaced.
- **Widen** `pt.not-found.customer-contract-not-in-register`, "Raised by":
  - Add `pt:catalog/contract/opportunity-management` (guarantee 7) and `pt:catalog/contract/new-account-handover` (already cited there).
  - Add to the meaning: "or a new-customer opportunity is to be closed as won and the signed contract is not in the register".
- **Narrow** `pt.undecided.pricing-inputs-handover-not-agreed` (row 358) to: "The published team pricing limit is to arrive in Pricing & subscriptions and no context-map row carries it there (the service catalog row lands in Purchasing & outside services, the Management row on limits in Consensus decisions & escalation)."
  - Pricing advice is dropped from the meaning (Q-089 b, "the code stays, narrowed, for the published pricing limit").
  - Raised by is unchanged (`pt:catalog/contract/price-setting`).
- No codes are added.

## Context-map links implied

These are all from ROUND-2-OUTCOME section 3 a. None is new here.

- **W-12 (Q-089 b):**
  - A two-way row from Pricing, budgeting & expense advisory (Business Support) to Pricing & subscriptions (Product Team): the request for pricing advice out from Price setting and Revenue expectation forecasting, and the advice back.
  - Product Team line 295, "Team budget & P&L | pricing, expense, budget and funding advice | Two-way", narrows to "expense, budget and funding advice".
  - Business Support line 231 drops "Pricing & subscriptions".
  - Both maps.
- **W-04 (Q-032):** the screening goes on the Compliance (Management Team) to Sales & customer contracts (Product Team) row, "Trade-screening referrals; the result back", two-way (already drawn in both maps). The Product engineering row label narrows to "Trade-compliance programme", in both maps.
- **Q-052:** the existing row Contract support (Business Support) to Sales & customer contracts (Product Team), "contract drafts for deals", is unchanged. No new row.

## Other domains' files

- **`bss-financial-advisory`:** `ontologies/business-support/tools/operations/pricing-advice.yaml`, event `bss:event/pricing-advice/pricing-options-given`.
  - Change `counterpart` from `pt:subdomain/team-budget-pl` to `pt:subdomain/pricing-subscriptions` (this id exists in the Product Team graph) (Q-053).
  - If it writes a separate cross-domain contract for the new row, tell the Product Team steward the new id. `price-setting.yaml`'s `consumes` entry then takes it; until then it names `bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice`.
- **`mgmt-risk-compliance`:** `ontologies/management/tools/operations/sanctions-and-export-screening.yaml`, events `screening-result` and `match-decision`.
  - Change `counterpart` from `pt:subdomain/product-engineering` to `pt:subdomain/sales-customer-contracts` (Q-032).
  - If the screening is split onto a new contract, give the new id to the Product Team steward for both `consumes` entries in `ontologies/product-team/tools/operations/customer-screening-referral.yaml`.
  - Either way, the contract `compliance-to-product-engineering-trade-compliance-programme-and-screening` narrows to the programme or is relinked (Q-032).
- **`bss-legal`:** `ontologies/business-support/tools/operations/contract-drafting.yaml`, event `contract-draft-for-deal`. No change; its counterpart is already `pt:subdomain/sales-customer-contracts`.
- **Product Team steward:** `ontologies/product-team/knowledge-catalog/contracts/errors.md`, row `pt.declined.price-outside-team-pricing-limit`. If its text still names `bss.undecided.price-outside-pricing-limit` as "what follows", reword it to the decided route: a request from Price setting to Governance (Go-to-Market 7). This was raised earlier by `bss-financial-advisory` and I have not re-checked the row.

## Open points

- **C-30, my role-and-rename Proposal for stage 6 of `pt:journey/price-and-plan-change`:** stays open for The Board, as BOARD-ANSWERS says. Not applied.
- **Q-032:** relinking the Compliance contract or splitting it is `mgmt-risk-compliance`'s choice. I can live with either, and the tool design follows the id.
- **Q-089 (b):** whether Revenue expectation forecasting's calculation on an unagreed pricing option is part of the advice request, and whether it needs approval, stays open (that capability's open question 5 / contract open question 6). Needs `bss-financial-advisory`.
- **Q-130:** Go-to-Market codes kept open, unchanged:
  - Policy content (P): `contract-measure-against-signature-limit` and `negotiated-term-against-pricing-limit`.
  - Evidence with policy content (E with P): `customer-data-use-in-analysis`.
  - Evidence (E): `marketing-compliance-check-before-release`.
  - Waiting for the named agreements: `subscription-change-handover-not-agreed`, `subscription-change-outside-plan-rules`, `billing-and-revenue-data-source-undefined` and `launch-handover-not-agreed`.
- **Not run:** I had no shell in this pass, so `validate_catalog.py`, `validate_tools.py` and `generate_tools.py` were not run. The edits follow existing patterns (guarantee 7 exists in the contract; every code cited exists in `errors.md`). The main session's Step 3 checks should confirm them, and `generate_tools.py` must reassemble `permissions.yaml`, `access-capabilities.yaml` and `lexicon.yaml`.

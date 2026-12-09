---
id: mgmt:domain-model/review/open-register/apply/bss-financial-advisory
status: draft
owner: Management Team (Governance)
---

# Open register apply: bss-financial-advisory

Items taken: bss-010, bss-027, bss-053, bss-054, bss-055, bss-069, bss-080, bss-081 (FINAL-SET.md); W rows bss-079, bss-088, bss-095, bss-101 (register-business-support.md). bss-028 (R, owner role of `calculated-allocation-confirmation`), bss-029 (D of mgmt-077) and bss-009, bss-011 (settled earlier) are not mine to change. Source line added to every changed entry: `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)`.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| bss-010 | `business-support/knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md` | States that a team's request, with the spend report the team itself shares, is carried by this two-way row; no team-triggered service from Financial Advisory is drawn and no row is added. |
| bss-027 | `business-support/knowledge-catalog/contracts/profit-participation-calculation.md` | Precondition 5 and open question 2 now name `mgmt:capability/calculated-allocation-confirmation` (ai-led-human-approved, secondary deterministic, in-house; a person in Accounting & financial reporting confirms before the figures issue). |
| bss-027 | `business-support/knowledge-catalog/capabilities/profit-participation-calculation.md` | Open question 3 closed by stating the decision. |
| bss-053 | `business-support/knowledge-catalog/capabilities/funding-and-phasing-options.md` | New exception and open question 3 closed: without product results or a forecast, partial advice on the budget effect alone naming the missing inputs; forecast used when the team has one. |
| bss-053 | `business-support/knowledge-catalog/contracts/funding-and-phasing-options.md` | Precondition 3 removed; inputs product results and forecast conditional; new guarantee 6; error row for no results replaced by "not an error"; open question 3. |
| bss-053 | `business-support/knowledge-catalog/specifications/funding-and-phasing-options.feature` | New scenario "Without product results or a forecast, partial advice still goes out". |
| bss-053 | `business-support/tools/operations/funding-and-phasing-options.yaml` | Product results input conditional; forecast input added; `bss.undecided.no-product-results-baseline` and precondition 3 removed from `propose-alternatives`; guarantee 6 added to both operations. |
| bss-053 | `business-support/knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md` | "Funding advice" exposed row filled; the "no product results" error row replaced by partial advice. |
| bss-055 | `business-support/knowledge-catalog/contracts/product-results-explanation.md`, `.../capabilities/product-results-explanation.md`, `.../pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md` | States that no link exists or is drawn between a team pricing limit and the operating budget or profit share; only the notice of a change to the limit is drawn. |
| bss-069 | `business-support/knowledge-catalog/contracts/product-results-explanation.md`, `.../capabilities/product-results-explanation.md` | Open question 3 and the output row closed: the explanation of a change lands in Team budget & profit-share allocation in the Technical, Business Support and Management Teams; rows exist; only the wording fix to line 295 remains. The stale "AI-autonomous" text in the entry's "How it is done" corrected to the graph's mode. |
| bss-080 | `business-support/tools/operations/expense-advice.yaml` | `issue-expense-advice` replaced by `propose-expense-advice` (approval before_effect) and `approve-expense-advice` (approval before_effect, `bss.declined.expense-advice-not-accepted`, no AI caller); event now emitted by the approve operation; header and open questions corrected. |
| bss-080 | `business-support/tools/operations/product-results-explanation.yaml` | `issue-product-results-explanation` replaced by `propose-results-explanation` and `approve-results-explanation` (`bss.declined.results-explanation-not-accepted`); event moved to the approve operation. |
| bss-080 | `business-support/knowledge-catalog/contracts/expense-advice.md`, `.../capabilities/expense-advice.md`, `.../contracts/product-results-explanation.md`, `.../capabilities/product-results-explanation.md` | Text that said the tool design could not show review before issue now describes the two operations; modes stated as the graph has them. |
| bss-081 | `business-support/tools/operations/profit-participation-calculation.yaml` | `approve-profit-participation` now only returns the calculated allocation (`calculated-allocation-returned`); new `issue-profit-participation` (runs after the confirmation event is consumed; emits `profit-participation-issued`); consumed event `mgmt:event/calculated-allocation-confirmation/calculated-allocation-confirmed` added; order propose, review, confirmation, issue. |
| bss-081 | `business-support/knowledge-catalog/contracts/profit-participation-calculation.md`, `.../capabilities/profit-participation-calculation.md`, `.../product-economics-...-profit-participation.md` | Sources and text state the split; the cross-domain contract's error rows add `bss.not-ready.allocation-not-confirmed-by-accounting` and replace the funding-envelope code with `bss.not-ready.product-has-no-profit`. |
| bss-088 | `business-support/tools/operations/expense-advice.yaml`, `.../product-results-explanation.yaml`, `.../profit-participation-calculation.yaml` | Operations for FA 4 (propose and approve, expense advice and explanation) and FA 9 (issue after confirmation; new `hand-over-rules-dispute` to Accounting & financial reporting, approval before_effect). Run `generate_tools.py` to assemble the permissions. |
| bss-095 | `business-support/knowledge-catalog/contracts/product-economics-profit-participation-to-profit-participation-allocation-profit-participation.md` | Front matter `context_map_link.to` and `graph_nodes` re-pointed to `pt:subdomain/team-budget-pl`; owner, permitted interactions and open question 2 reworded (Profit participation allocation reads the message there). Contract id and file name keep the old name (ids are stable). |
| bss-095 | `business-support/tools/operations/profit-participation-calculation.yaml`, `.../capabilities/profit-participation-calculation.md`, `.../contracts/profit-participation-calculation.md` | Issued figure output and event counterpart point to `pt:subdomain/team-budget-pl`. |
| bss-079 | `business-support/tools/operations/expense-advice.yaml`, `.../product-results-explanation.yaml` | Checked: every command of both now has `approval.required: true`, `moment: before_effect` (`hand-over-team-budget` already had it; `list-*` are queries). `tmlu-procedure-guidance` is Coaching & Advice's file and was not checked here. |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| bss-027 | management | Node `mgmt:capability/calculated-allocation-confirmation` (exists, `part_of` `mgmt:subdomain/accounting-financial-reporting`, mgmt-077): set `props.status: candidate`, `props.mode: ai-led-human-approved`, `props.mode_secondary: [deterministic]`, `props.provider: in-house`, `props.mode_reason: "The books decide whether a calculated figure stands: a person in Accounting & financial reporting confirms it before the figures issue; the comparison with the books is by rule."`. Description: "Confirms a team's calculated profit participation against the books before it is issued to the team." No `owned_by`: the accountable role is the open question bss-028 (R). No typed edge is added: the decision does not give the stage order (return, confirmation, issue), so none is drawn until the steward decides it. |
| bss-054 | business-support | Node `bss:capability/budget-and-limit-guidance`: `props.mode: ai-led-human-approved` (was `ai-autonomous`), keep `props.mode_secondary: [deterministic]`, `props.mode_reason: "Limits and budgets are published rules that can be checked by code; AI explains how a purchase fits within them; a Business Support role reviews the guidance before it reaches a team (Product Team decision Finance other 16)."` (Procurement Advisory's capability; row for `bss-procurement-advisory`'s entry and tool design below.) |
| bss-095 | business-support | Add edge `bss:capability/profit-participation-calculation` `relates_to` `pt:subdomain/team-budget-pl`, `props.role: "destination of the issued profit participation, read there by Profit participation allocation"`. Keep the existing edge to `pt:subdomain/profit-participation-allocation` ("destination of the amount allocated there"), which is about the team's own allocation. |
| bss-101 | management | `mgmt:journey/yearly-pay-rate-adjustment`, stage 2 ("Costing of the adjustment against budgets and envelopes"): add `uses` edge to `bss:capability/budget-planning-advice` with `props.stage: 2` (the subdomain Pricing, budgeting & expense advisory costs the planned pay adjustment, Financial Advisory 1; the decision names the subdomain and not a capability, so the capability is the steward's to confirm). Reword the stage's `gap` ("How the adjustment reaches each team's budget and P&L is not decided.") only if the Management steward finds it settled by FA 1: it is not stated here. |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| bss-027 | business-support | `bss.undecided.management-confirmation-of-calculated-allocations` | Retire by the mgmt-099 rule: no contract or tool design uses it any more (the contract now names it only as the code `bss.not-ready.allocation-not-confirmed-by-accounting` replaces). Keep its row, mark it retired, replaced by `bss.not-ready.allocation-not-confirmed-by-accounting` and `bss.declined.allocation-not-confirmed-by-accounting`, cite FINAL-SET.md bss-027; flag any competency question that cites it for retest. |
| bss-053 | business-support | `bss.undecided.no-product-results-baseline` | Not retired: still used by `cost-driver-analysis`, `credit-and-refund-advice`, `product-p-l-reporting` and the customer-success cross-domain contract. Funding and phasing options and the Team budget & P&L advice contract no longer use it; remove them from the "Used by" column of its row if listed. |
| bss-081 | business-support | `bss.undecided.profit-participation-of-product-on-funding-envelope` | No contract or tool design of mine uses it any more (replaced by `bss.not-ready.product-has-no-profit`, Financial Advisory 10); retire by mgmt-099 if the steward finds no other user; keep the row. |
| bss-080 | business-support | `bss.declined.expense-advice-not-accepted`, `bss.declined.results-explanation-not-accepted` | Already defined; update "Used by" to the approve operations (`approve-expense-advice`, `approve-results-explanation`). |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| bss-069 | Business Support, Product economics & profit participation | Business Support, Team budget & profit-share allocation | Wording fix to row at line 295 of `business-support/domain-models/context-map.md`: the receiving end "Team budget" reads "Team budget & profit-share allocation" (the diagram label too); no new row. | Out to the team (existing) |
| bss-095 | Business Support, Product economics & profit participation | Product Team, Team budget & P&L | Redraw the row "team P&L explained, profit participation" so it ends in Team budget & P&L (Business Support section "Product Teams" line 178, and the Product Team map's "Business Support Team" row that ends in Profit participation allocation), in both tables and both `.dot` files. Duplicate of pt-090; needs agreement from `pt-finance`. | Open host service (existing), end redrawn |
| bss-010 | none | none | No row added or removed. | n/a |
| bss-055 | none | none | No row added: the only row between a team pricing limit's notice and a team is the FA 11 row. | n/a |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| bss-010, bss-055, bss-069 | business-support | Close the Financial Advisory open questions listed in the register README §3 and §4 ("Also open", FA 11) by citing FINAL-SET.md; in `domain-map.md` of Business Support state that no team-triggered service from Financial Advisory exists and that no link exists between a team pricing limit and the operating budget or profit share. |
| bss-053 | business-support | Close the open question on whether funding and phasing options need product results (FA 5 extended). |
| bss-027 | business-support, management | Close the open question on the mode and provider of `calculated-allocation-confirmation`. |
| bss-080, bss-081 | business-support | Replace any text that says the tool design cannot show review before issue, or that one approve operation both returns and issues. |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| bss-027 | `mgmt-finance-investor-relations` | `management/knowledge-catalog/capabilities/calculated-allocation-confirmation.md` and its specification, contract and `tools/operations/calculated-allocation-confirmation.yaml` | New candidate capability files (none exist): mode ai-led-human-approved, secondary deterministic, in-house; approve verb before the effect; mirror the event id `mgmt:event/calculated-allocation-confirmation/calculated-allocation-confirmed` that `bss:operation/profit-participation-calculation/issue-profit-participation` consumes (or give the id it will use, and I will change mine). Capability owner is open (bss-028). |
| bss-027 | `mgmt-finance-investor-relations` | `management/knowledge-catalog/contracts/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules.md` | The returning half: the confirmed or declined result goes back to Business Support (my `issue-profit-participation` consumes it). |
| bss-054 | `bss-procurement-advisory` | `business-support/knowledge-catalog/capabilities/budget-and-limit-guidance.md`, its contract and `tools/operations/budget-and-limit-guidance.yaml` | The capability sits in Sourcing & purchasing advice. Mode ai-led-human-approved: replace `issue-budget-and-limit-guidance` (approval after_effect) by propose and approve operations with approval `before_effect`; change `mode:`; the entry's "How it is done" and open question 6; add the source line (bss-054). I did not edit them: not my domain's files. |
| bss-095 | `pt-finance` | Product Team context map row and any Product Team contract that ends in Profit participation allocation (pt-090) | Same redraw as under Context-map links. |
| bss-079 | `bss-coaching-advice` | `business-support/tools/operations/tmlu-procedure-guidance.yaml` | Confirm every command carries `approval.required: true`, `moment: before_effect`. |
| bss-101 | `mgmt-human-resources` | `mgmt:journey/yearly-pay-rate-adjustment` stage 2 | Confirm which Financial Advisory capability costs a planned pay adjustment (I propose `bss:capability/budget-planning-advice`). |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| bss-027 | The graph node `mgmt:capability/calculated-allocation-confirmation` has no catalog entry, specification, contract or tool design; they belong to `mgmt-finance-investor-relations` (mgmt-077). Its stage in `bss:journey/profit-participation-calculation` and the typed edge to `bss:capability/profit-participation-calculation` are not stated by the decision. |
| bss-081 | `issue-profit-participation` names an approver role (`bss:role/profit-participation-calculator`) because the mode needs an approval before the effect; who in Accounting & financial reporting confirms is the open owner question bss-028 (R). The consumed event id is this file's proposal. Permissions for the new operations (`propose-expense-advice`, `approve-expense-advice`, `propose-results-explanation`, `approve-results-explanation`, `issue-profit-participation`, `hand-over-rules-dispute`) are assembled by `generate_tools.py`, which I did not run. |
| bss-095 | Whether the issued profit participation itself, and not only the explanation, reaches Team budget & P&L is read from the register row (the whole row "team P&L explained, profit participation") and FA 3; the Product Team's own contract and map are pt-finance's. |
| bss-053 | Needs agreement from `pt-finance` (already named in the answer); the remaining open questions in the entry (envelope, not-yet-profitable funding, no fitting alternative) are untouched. |
| bss-054 | The three files are Procurement Advisory's; see Other domains' files. |
| bss-101 | The decision names a subdomain, not a capability; the edge is proposed, not certain. |
| bss-028 | R item, stays open: no owner role for `calculated-allocation-confirmation` is named. |

---
id: mgmt:review/open-register-2-confirm-apply-2-bss-financial-advisory
status: draft
owner: bss-financial-advisory
---

# Apply 2, step 1: `bss-financial-advisory` (10 December 2026)

Scope: Product economics & profit participation, and Pricing, budgeting & expense advisory. Items found in the sources: Q-053, Q-054, Q-089, Q-090, Q-091, Q-093, Q-095 (round 2 and round 3), Q-130 (round 3). None of The Board's choices C-01 to C-31 names this domain or its capabilities. Q-014, Q-047 and Q-126: stood aside, nothing to apply. No personal data; no figures, limits or rule text added.

## Changed

All under `ontologies/business-support/`.

| File | Change | Source |
| --- | --- | --- |
| `knowledge-catalog/contracts/credit-and-refund-advice.md` | Precondition 3 (product results) removed, kept numbered as removed; product results input now "when the team has them". New guarantee 8 (partial advice without product results, naming the missing inputs) and guarantee 9 (above the team pricing limit: the advice states the effect and that it is above the limit, nothing more; the credit or refund goes to Governance as a request through `mgmt:capability/above-limit-price-decision`; the advice never makes the request). Error rows for `bss.undecided.no-product-results-baseline` and `bss.undecided.credit-or-refund-outside-pricing-limit` become "None: not an error", naming the code each replaces. Rules enforced, Related capabilities note, parked open question 5 and sources updated | Q-090; Q-093 (Go-to-Market 7; Strategy & Governance 5; pt-022; mgmt2-010) |
| `knowledge-catalog/specifications/credit-and-refund-advice.feature` | Background no longer assumes product results (moved into the first scenario's Given). Two scenarios added: "Without product results, partial advice still goes out"; "A credit or refund above the limit is advised on and goes to Governance as a request". Header comment and feature text no longer say "within the team pricing limit" only | Q-090; Q-093 |
| `knowledge-catalog/capabilities/credit-and-refund-advice.md` | Two settled exceptions added (no product results; above the limit); both removed from "Not settled"; open question 5 marked decided for the above-limit case | Q-090; Q-093 |
| `tools/operations/credit-and-refund-advice.yaml` | `issue-financial-effect-advice`: product results input `required: conditional`; preconditions `[1, 2]`; guarantees add 8 and 9; errors drop `bss.undecided.no-product-results-baseline` and `bss.undecided.credit-or-refund-outside-pricing-limit`; when-not-to-use and open note reworded; one open question added (the request to Governance is the team's, not an operation here) | Q-090; Q-093 |
| `knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect.md` | The two error rows become "None: not an error", naming the code each replaces; Customer success & accounts "May" send a credit or refund above the limit to Governance as a request | Q-090; Q-093 |
| `knowledge-catalog/contracts/product-p-l-reporting.md` | Error text: credit and refund advice now also goes out as partial advice; `cost-allocation-method-not-defined` is replaced by `bss.not-ready.cost-allocation-method-not-in-force` | Q-090; Q-091 |
| `knowledge-catalog/contracts/profit-participation-calculation.md` | Precondition 3 requires the method to be in force as an accounting policy, not the interim method. Error row now `bss.not-ready.cost-allocation-method-not-in-force` (replaces `bss.undecided.cost-allocation-method-not-defined`). Dispute input now from Team budget & P&L, any figure of an explained P&L. Output: Pricing & subscriptions no longer reads the participation in Team budget & P&L; the same message goes to the Technical Team. Open question 7 marked decided for the Technical Team; link to the new contract | Q-091; Q-095; Q-089; Q-054 |
| `knowledge-catalog/capabilities/profit-participation-calculation.md` | Exception "No cost allocation method is in force" added; open question 8 notes the Technical Team's share (Q-054); Contract section links the new contract | Q-091; Q-054 |
| `tools/operations/profit-participation-calculation.yaml` | `propose-profit-participation` errors add `bss.not-ready.cost-allocation-method-not-in-force` and its when-not-to-use names the interim method; `hand-over-rules-dispute` input note names Team budget & P&L; open questions on the Technical Team's share (same event, Q-054) and on Q-091. Event fields unchanged (Q-054: they keep naming the Product Team contract until the format point is settled) | Q-091; Q-095; Q-054 |
| `knowledge-catalog/contracts/product-economics-profit-participation-to-profit-participation-allocation-profit-participation.md` | Pricing & subscriptions no longer a reader of this message (Q-089); dispute route on the widened row (Q-095); open question 7 decided (Q-054) | Q-089; Q-095; Q-054 |
| **New:** `knowledge-catalog/contracts/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation.md` | Cross-domain contract for the row "Product economics & profit participation \| profit participation \| Out to the team" (Technical Team), id as proposed in Q-054; from `bss:subdomain/product-economics-profit-participation` to `tech:subdomain/team-budget-profit-share-allocation`; mirrors the Product Team contract; consumer `tech:operation/profit-share-allocation/record-allocation-proposal` | Q-054; W-67 |
| `knowledge-catalog/contracts/pricing-advice.md` | Request and pricing question now from New product & ontology proposals (proposed product, Q-089 a) or Pricing & subscriptions (existing product, from Price setting or Revenue expectation forecasting, Q-089 b); output back on the same rows, a `conditional` input, never a precondition. Error row for `bss.undecided.pricing-advice-for-proposed-product` narrowed to "the row is not yet drawn". Open question 3 decided; open question 11 added (no contract for the new rows) | Q-089; Q-053 |
| `knowledge-catalog/capabilities/pricing-advice.md` | "Where it sits" and open question 5 record Q-089 | Q-089 |
| `tools/operations/pricing-advice.yaml` | Request and pricing question `from: pt:subdomain/new-product-ontology-proposals` (this journey's asker; note names Pricing & subscriptions for an existing product). `approve-pricing-options` outputs to `pt:subdomain/new-product-ontology-proposals` and `pt:subdomain/pricing-subscriptions` instead of Team budget & P&L. Event `pricing-options-given` counterpart is now `pt:subdomain/pricing-subscriptions`; its `cross_domain_contract` is unchanged, as Q-053 says | Q-089; Q-053 |
| `knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md` | `carries` narrowed to "expense, budget and funding advice"; Pricing advice row in Exposed says it is no longer on this link; note that the team's budget comparison reaches the advisors only on this row (Financial Advisory 7; Q-130); open question 6 decided | Q-089; Q-130 |
| `knowledge-catalog/contracts/product-results-explanation.md` | Q-095's wide reading recorded: `bss.undecided.disputed-figure-route` retires; a Product Team's dispute arrives from Team budget & P&L | Q-095 |

Not changed: no Business Support file cites `pt.undecided.budget-comparison-handover-not-agreed` (Q-130). The catalog `index.md` files must be regenerated for the new contract (generated; main session).

## Graph changes needed

Business Support graph (`ontologies/business-support/knowledge-graph/graph.yaml`):

1. **New node** `bss:contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation`, type `Document`, label "Profit participation to the Technical Team: cross-domain contract", props `status: draft`, `kind: contract`, `contract_kind: cross-domain`, sources `["bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation"]` (Q-054).
2. **New edges** for it, as for the Product Team contract: `bss:subdomain/product-economics-profit-participation` `documented_by` the new contract; the new contract `relates_to` `bss:term/calculated-allocation`, `tech:term/profit-share-technical-team` and `mgmt:term/profit-participation-rules`, each with `role: "shared-meaning"`.
3. No capability, mode, owner or journey stage changes in this domain from these sources.

Not applied, listed only (no source in this cycle names it):

- `bss:journey/pricing-advice`, stage 5 gap ("What happens when the team's preferred price falls outside the limit (who it goes to) is not described") is answered by Go-to-Market 7, an earlier decision; whether to remove it is for the steward.
- `bss:journey/credit-refund-financial-effect` has no stage for a credit or refund above the limit going to Governance; Q-093 names only the edge on `pt-customer-experience`'s side.
- `bss:journey/profit-participation-query`, stage 3 gap (no message carries a correction request to Accounting & financial reporting) touches Q-095's second leg, which is still waiting on `mgmt-finance-investor-relations`.

## Error codes needed

Business Support `errors.md` (steward):

| Code | Action | Meaning / replacement | Source |
| --- | --- | --- | --- |
| `bss.undecided.no-product-results-baseline` | Retire | Replaced by partial advice on credit and refund advice (guarantee 8 of `credit-and-refund-advice`); no replacement code. No Business Support contract table or tool-design `errors` list raises it after this pass; contracts still mention it as "replaced" in prose | Q-090; W-45 |
| `bss.undecided.cost-allocation-method-not-defined` | Retire, replaced by the next row | Replaced by `bss.not-ready.cost-allocation-method-not-in-force` | Q-091; W-46 |
| `bss.not-ready.cost-allocation-method-not-in-force` | **Add** | A profit participation that feeds pay is to be calculated and no cost allocation method is in force as an accounting policy set in Accounting & financial reporting; the stated interim method labelled provisional is not enough (Finance & Investor Relations 10; Financial Advisory 2 covers only the P&L view and cost driver analysis). Raised by `bss:catalog/contract/profit-participation-calculation`. Guaranteed afterwards: nothing is calculated. Caller: waits until the method is in force. Now cited in `tools/operations/profit-participation-calculation.yaml` (`propose-profit-participation`), so the tool check fails until it is defined | Q-091 (rename Proposal of this agent, accepted by `mgmt-finance-investor-relations`) |
| `bss.undecided.credit-or-refund-outside-pricing-limit` | Retire | No replacement: the advice states the effect and that it is above the limit; the credit or refund goes to Governance (`mgmt:capability/above-limit-price-decision`) | Q-093; W-47 |
| `bss.undecided.disputed-figure-route` | Retire | No replacement: Financial Advisory 9 covers every figure of an explained P&L. `pt-finance` drops its three citations (W-48) | Q-095 (rounds 2 and 3); W-48 |
| `bss.undecided.pricing-advice-for-proposed-product` | Narrow (not retire) | Narrowed to "the row from New product & ontology proposals is not yet drawn in both maps". No source names its retirement; once the cartographer draws the Q-089 (a) row it can no longer arise, so its retirement is a point for the steward to confirm, not applied here | Q-089 |

## Context-map links implied

For the cartographer; all rest on the sources above.

| Business Support side | Other side | Team | Label | Source |
| --- | --- | --- | --- | --- |
| Pricing, budgeting & expense advisory | New product & ontology proposals | Product Team | "pricing advice for a proposed product, on request, from New product & ontology proposals, and the advice back" (Two-way) | Q-089 (a); W-12 |
| Pricing, budgeting & expense advisory | Pricing & subscriptions | Product Team | pricing advice: the request out from Price setting (and Revenue expectation forecasting), the advice back (Two-way) | Q-089 (b); W-12 |
| Pricing, budgeting & expense advisory | Team budget & P&L | Product Team | Narrow "pricing, expense, budget and funding advice" to "expense, budget and funding advice" in both maps (Business Support line 232; Product Team line 295) | Q-089; W-12 |
| Product economics & profit participation | Team budget & P&L | Product Team | Business Support line 231: drop "and Pricing & subscriptions" from "(Profit participation allocation and Pricing & subscriptions read it there)" | Q-089; W-12 |
| Product economics & profit participation | Team budget & P&L | Product Team | Business Support line 266: widen "Dispute of a figure that feeds pay, from Team budget & P&L" to "Dispute of a figure in an explained P&L, from Team budget & P&L", with its Product Team mirror | Q-095; W-13 |
| Product economics & profit participation | Team budget & profit-share allocation | Technical Team | Technical map, Business Support table, mirror row: "Team budget & profit-share allocation \| the team's calculated share of company profits for a period, from Profit participation calculation \| Into the Technical Team" (the Business Support side is line 287) | Q-054; W-19 |

## Other domains' files

| Agent | File | Change |
| --- | --- | --- |
| `tech-team-management` | `ontologies/technical/tools/operations/profit-share-allocation.yaml` | Add the `consumes` entry for `bss:event/profit-participation-calculation/profit-participation-issued` on `tech:operation/profit-share-allocation/record-allocation-proposal`, `cross_domain_contract: "bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation"` (now exists), `counterpart: "bss:subdomain/product-economics-profit-participation"`; reword the input note at line 77 and the open question at line 207 (the contract now exists) (Q-054; W-67) |
| `tech-team-management` | `ontologies/technical/knowledge-catalog/contracts/profit-share-allocation.md` | Line 40 and open question 6: the Technical map's mirror row is agreed (Q-054) and the cross-domain contract now exists |
| `pt-finance` | `ontologies/product-team/knowledge-catalog/contracts/product-p-l-review.md` (line 81) and `ontologies/product-team/tools/operations/product-p-l-review.yaml` (line 113) | Where they say `bss.undecided.cost-allocation-method-not-defined` "stays Business Support's", say it is replaced by `bss.not-ready.cost-allocation-method-not-in-force`, raised only by `profit-participation-calculation` (Q-091) |
| `pt-finance` | `product-p-l-review` contract, tool design and capability entry | Drop the three citations of `bss.undecided.disputed-figure-route` with no narrowed Product Team code (Q-095; W-48), subject to the open point below |
| `pt-customer-experience` | `ontologies/product-team/knowledge-catalog/contracts/service-credit-and-refund-decisions.md` and its tool design Information only, no change asked: the advice no longer stops on "no product results" or "above the limit" (Q-090, Q-093); any citation there of the two retired `bss` codes should go. Their own Q-093 work (edge to `above-limit-price-decision`, contract input row) is theirs as named in Q-093 |
| `pt-product-evolution` | `ontologies/product-team/tools/operations/product-business-model-outline.yaml` (open question at line 174) | The counterpart is now Pricing & subscriptions (Q-053), and no cross-domain contract exists yet for the Q-089 (a) row (see Open points); the `consumes` entry still waits |

## Open points

1. **A cross-domain contract for the two new pricing rows** (Q-089 a and b), one or two: no source names it, so none was written. Until it exists, `pricing-options-given` names the Team budget & P&L contract (as Q-053 says) although that row no longer carries pricing advice, and `pt-product-evolution` cannot write its `consumes` entry. The event has one counterpart (Pricing & subscriptions); a proposed product's advice to New product & ontology proposals has no event of its own. Changes no journey stage, owner or specification outcome; for the steward or a later round.
2. **Q-095, second leg:** `mgmt-finance-investor-relations` has not yet confirmed that its consent covers a disputed figure that does not feed pay being corrected in Accounting & financial reporting (CHOICES.md, "Still without an answer"). If it declines, `pt-finance` keeps a narrowed Product Team code for that leg; this domain's files are unaffected either way (guarantee 9 of `product-results-explanation` already routes every dispute here first).
3. **`bss.undecided.pricing-advice-for-proposed-product`:** narrowed, not retired (see Error codes needed).
4. **Q-054 format point:** one event naming more than one cross-domain contract. Until settled, `profit-participation-issued` keeps naming the Product Team contract and counterpart; the Technical consumer names the new contract.
5. **What the team pricing limit measures for a credit or refund** stays open (`pt.undecided.credit-or-refund-against-pricing-limit`, Q-130, the Product Team's); while the limit has no value, `bss.undecided.delegated-limit-values` still applies to credit and refund advice.
6. Kept open in this domain, untouched by any item: `corporate-budget-procedures-not-defined`, `p-l-view-readers`, `team-budget-handover-to-sourcing`, `results-explanation-for-other-teams`; how a credit or refund enters profit participation (`credit-and-refund-effect-on-profit-participation`).
7. Not run here (no shell in this pass): `validate_catalog.py` and `validate_tools.py` will report `bss.not-ready.cost-allocation-method-not-in-force` as undefined until the steward adds it.

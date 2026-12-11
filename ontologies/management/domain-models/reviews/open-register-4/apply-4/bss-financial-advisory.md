---
id: mgmt:review/open-register-4-apply-4/bss-financial-advisory
status: draft
owner: Business Support Team
---

# Apply 4, step 1: bss-financial-advisory

Items carried through for Financial Advisory: bss4-044, bss4-045, bss4-046, bss4-047, bss4-048, bss4-064 (terms), bss4-065, pt4-050, pt4-051 (Business Support side), C-04, P-03, P-12, P-17, P-36, P-37, R-05, C-08 (where it touches the funding envelope), C5, C30 and C31 (as notes), and the W rows bss4-011, bss4-012 and bss4-028. Nothing was invented: every change below rests on the source named. No commits.

## Changed

All in `ontologies/business-support/`. Every file is still `status: draft`; each changed file has the fourth register added to its `sources`.

**Credit and refund advice** (bss4-045, P-17, P-03, bss4-065)
- `knowledge-catalog/capabilities/credit-and-refund-advice.md`: "Ends when" reads "costs, product P&L and profit participation" (bss4-065; K-23). New Exceptions bullets: what "one month's fees" means (P-17), the dollar cap as a rule with no dollar amount until the first operating budget (P-03; the agents' "not checked" note kept), and the 12-month history stated by the team with its request (bss4-045). Roles: the Profit participation calculator comes off stage 3 and stays at stage 6 (bss4-065). "Used by" gives the renamed stage 3. Open questions 2 and 5 updated; what is left open: publication, the cap's dollar amount, a credit that covers several products.
- `knowledge-catalog/contracts/credit-and-refund-advice.md`: the limit input carries P-17 and P-03. The 12-month history input's "From" becomes Customer success & accounts, stated by the team; Revenue collection & billing operations is not read (bss4-045). Guarantee 11, the error row for unpublished limits and open question 5 updated. No new scenario: the cap still has no dollar amount.
- `knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect.md`: new Required row for the 12-month total stated by the team (bss4-045). The Team pricing limit note carries P-17 and P-03.
- `tools/operations/credit-and-refund-advice.yaml`: the 12-month input `from: open` becomes `pt:subdomain/customer-success-accounts` (bss4-045). The limit note carries P-17 and P-03. `when_to_use` says "a cost booked", not "lower revenue" (K-23, so it matches guarantee 10). `open_note` updated.

**Funding and phasing options** (bss4-046, P-37, P-36, C-08)
- `knowledge-catalog/capabilities/funding-and-phasing-options.md`: "Starts when" reworded as in the candidate wording. Open question 1 closed. Open question 2 partly decided (P-37 funding rule; P-36 per-venture envelope and review default, agents' note kept). Open question 4 stays open (no row carries the envelope).
- `knowledge-catalog/specifications/funding-and-phasing-options.feature`: the Background and feature text cover the funding envelope before a first budget. New scenario "A new product's needs do not fit its funding envelope".
- `knowledge-catalog/contracts/funding-and-phasing-options.md`: new guarantee 8 (bss4-046). Precondition 2 is made true by the envelope case. The `bss.undecided.plan-against-funding-envelope` row becomes "not an error". The `funding-for-not-yet-profitable-product` row cites P-37 and stays (there is no envelope figure). Open question 1 closed.
- `tools/operations/funding-and-phasing-options.yaml`: `when_not_to_use`, the envelope input note (P-01, bss4-046, C-08), `open_note` and the open question all updated. `bss.undecided.plan-against-funding-envelope` removed from `propose-alternatives`. Guarantee 8 added to both operations.

**Pricing advice** (bss4-048, pt4-050 b, pt4-051 a, bss4-028, bss4-064, P-03)
- `tools/operations/pricing-advice.yaml`: `bss.undecided.pricing-advice-for-proposed-product` removed from both `errors` lists (bss4-048). Two `consumes` entries added on `propose-pricing-options`:
  - `pt:event/price-setting/pricing-advice-requested`, under the Pricing & subscriptions contract;
  - `pt:event/product-business-model-outline/proposed-product-pricing-advice-requested`, under the New product & ontology proposals contract.

  The first open question is replaced (pt4-051; bss4-028). The conditional input "option whose effect is asked for" now travels inside the request event, and the approve output says the effect comes back inside `pricing-options-given`, which Price setting consumes (pt4-050 b). The limit note carries P-03.
- `knowledge-catalog/contracts/pricing-advice.md`: the error row for `pricing-advice-for-proposed-product` is removed. Open question 12 is closed (bss4-048) and a new open question 13 records pt4-050 and pt4-051. Open question 1 carries P-03.
- `knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice.md`: the Required row names the request event. Open questions 1 and 3 closed. The Shared meaning table says *Pricing option* is in the Business Support glossary and adds *Pricing question* (the lag `bss-financial-advisory` named in round 3 for bss4-064).
- `knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice.md`: the Required row names the request event (pt4-051). The effect row travels inside `pricing-options-given` (pt4-050 b). Shared meaning gets the same glossary fix, plus P-17 and P-03 in the limit note. Open question 1 closed.
- `knowledge-catalog/capabilities/pricing-advice.md`: open questions 1 (P-03) and 5 (request events, retired code) updated.

**Profit participation calculation** (bss4-044, bss4-047, C-04, P-37, P-12, R-05; C5 closed)
- `tools/operations/profit-participation-calculation.yaml`: per bss4-044 A, `profit-participation-issued` gets a second `emits` entry: Technical contract, counterpart `tech:subdomain/team-budget-profit-share-allocation`. Per bss4-047, it gets a third `emits` entry: the new Management contract, counterpart `mgmt:subdomain/team-budget`. Two outputs are added on `issue-profit-participation` to match. The rules input note carries C-04 and P-37. The open questions now state the format point as settled and add the Management share (P-12 base and timing) and teams without a product (P-12: same base).
- **New file** `knowledge-catalog/contracts/product-economics-profit-participation-to-team-budget-profit-participation.md`: the cross-domain contract to the Management Team's Team budget & profit-share allocation. Its id is the one proposed in the bss4-047 candidate wording. It mirrors the Technical contract. It carries no figure: the percentage is set by the board, and none is proposed before the first audited yearly accounts (P-12).
- `knowledge-catalog/contracts/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation.md` (Technical): open question 1 closed (bss4-044). Open question 2 partly decided (P-12: same base).
- `knowledge-catalog/contracts/profit-participation-calculation.md`: the output row adds the Management Team. The definitions error row cites C-04 and P-37. Open question 4 records C-04 and P-37. Open question 7 records bss4-044, bss4-047 and P-12. The new contract is added to Links.
- `knowledge-catalog/capabilities/profit-participation-calculation.md`: Roles reflect R-05 A (the Service credit financial advisor no longer contributes). The graph paragraph notes bss4-047. Open question 2 records C-04 and P-37 (replacing the P-49 text). Open question 8 records bss4-047, C5's reading of R-23, P-12 and bss4-044. Open question 9 records R-05. The new contract is added under Contract.

**W rows**
- `tools/permissions.yaml` (bss4-011): descriptions written and `described: true` for `expense-advice/propose-expense-advice`, `expense-advice/approve-expense-advice`, `product-results-explanation/propose-results-explanation` and `product-results-explanation/approve-results-explanation`. The existing credit-and-refund description now says "costs, product P&L and profit participation" (K-23).
- `tools/access-capabilities.yaml` (bss4-011): label and description written, `described: true`, for `bss:access/expense-advice`, `bss:access/product-results-explanation` and `bss:access/profit-participation-calculation`.
- `domain-models/competency-questions.md` (bss4-012): I retested my own flagged questions and added "Retest" or "Retest flag" lines (11 December 2026):
  - `bss-initial-budget-01` and `-03`: partly, closer to yes;
  - `bss-product-economics-01`: partly;
  - `bss-product-economics-04`: partly, closer to yes;
  - `bss-product-economics-02` (R-05), `bss-budget-advice-02` (C31) and `bss-variance-03` (P-03, P-17): flagged for retest after the steward's graph or `errors.md` change.

  The answers and result counts in the file are not rewritten.

## Graph changes needed

Business Support graph (`ontologies/business-support/knowledge-graph/graph.yaml`), for `steward-bss`:

1. **R-05 A:** remove the edge `bss:role/service-credit-financial-advisor` `relates_to` `bss:capability/profit-participation-calculation` (props.role "Effect of service credits and refunds on the participation amount"; about line 14007). The role's `owned_by` from `bss:capability/credit-and-refund-advice` stays.
2. **bss4-065 A**, `bss:journey/credit-refund-financial-effect`:
   - description becomes "Tells a Product Team what a service credit or refund it is considering or has promised does to its costs, product P&L and profit participation, alongside Legal's advice on what the contract obliges.";
   - stage 3 name becomes "Assessment of the effect on costs, product P&L and profit participation";
   - stage 3 roles become `["bss:role/service-credit-financial-advisor"]` (remove `bss:role/profit-participation-calculator`);
   - stage 6 is unchanged.
3. **bss4-047**, a new `Document` node `bss:contract/product-economics-profit-participation-to-team-budget-profit-participation`:
   - label "Profit participation to the Management Team: cross-domain contract";
   - props `status: draft`, `kind: contract`, `contract_kind: cross-domain`;
   - sources `["bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-participation"]`.

   With its edges:
   - `bss:subdomain/product-economics-profit-participation` `documented_by` the new node;
   - `relates_to` (`role: "shared-meaning"`) from the node to `bss:term/calculated-allocation` and to `mgmt:term/profit-participation-rules`. Both are existing terms named in the contract's Shared meaning table, as on the Technical contract node.
4. **bss4-047, implied; confirm:** `bss:capability/profit-participation-calculation` `relates_to` `mgmt:subdomain/team-budget`, props.role "destination of the Management Team's own share". The entry has long noted that the graph has no such relation. The source names the counterpart but not the edge.
5. **bss4-064**, term edges. From `bss:contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice` and from `bss:contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice`, `relates_to` (`role: "shared-meaning"`) to each of:
   - `bss:term/team-pricing-limit`
   - `bss:term/advice-as-opposed-to-approval`
   - `bss:term/pricing-option`
   - `bss:term/pricing-question`

   That is 8 edges, as named in `round-3/bss-financial-advisory.md`. "Effect of a pricing option" gets no edge (no glossary entry).

Management graph, for `steward-mgmt`: `mgmt:subdomain/team-budget` `documented_by` `bss:contract/product-economics-profit-participation-to-team-budget-profit-participation` (the receiving side's edge, as for the Technical contract).

No new role, journey or capability node.

## Error codes needed

Business Support `errors.md`, for `steward-bss`:

- **Retire** `bss.undecided.pricing-advice-for-proposed-product` (bss4-048 B). Replacement: none, because the row is drawn in both maps (bss3-032). No contract table or tool design `errors` list cites it now. Prose mentions remain in `pricing-advice.md` and in two competency questions, as history.
- **Retire** `bss.undecided.p-l-view-readers` (C31; R-10). Replacement: `bss.not-permitted.p-l-view-reader-not-named`. Hold the retirement until `pt-finance` rewords `ontologies/product-team/knowledge-catalog/contracts/product-p-l-review.md` (line 44 still cites it). No Business Support contract or tool design cites it.
- **Retire, to confirm** `bss.undecided.plan-against-funding-envelope`. Replacement: none, because the case is now guarantee 8 of `funding-and-phasing-options` (bss4-046). The bss4-046 wording does not name the code. It follows from the decision, and I removed the code from the contract table and the tool design. If the steward does not accept this, put it back in both.
- **Keep** `bss.undecided.funding-for-not-yet-profitable-product`. P-37 says where such funding comes from, but no envelope figure exists. Widen its meaning to "...the funding rule is P-37; no envelope figure is set yet".
- **No change** to `bss.undecided.credit-or-refund-outside-pricing-limit`: it is already retired (Q-093). C30 concerns the Product Team and Management codes only.
- **No change** to `bss.undecided.delegated-limit-values`: P-03 is a rule without a dollar amount, and the limit is not published.
- No new code.

## Context-map links implied

- **bss4-047:** Business Support `Product economics & profit participation` → Management Team `Team budget & profit-share allocation` (`mgmt:subdomain/team-budget`). Label: "the Management Team's own share of company-wide distributable profit, issued once confirmed against the books (bss4-047)". Out of Business Support, into the Management Team. Mirror it in both maps (Business Support context map, section 4, Management Team table; Management context map, Business Support table). It rests on the bss4-047 wording and names both subdomains. The new contract realizes it.
- **pt4-051:** no new row. The two pricing advice rows are already drawn two-way.
- **pt4-072:** no new row (option b).

## Other domains' files

- `ontologies/management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md` (`mgmt-finance-investor-relations`):
  - Point 4 still gives the P-49 "net subscription revenue minus direct costs..." definition. C-04 chose Financial Advisory's: "the product P&L's operating profit less a reserve share, with losses carried forward".
  - Add P-37 (the reserve rule; pre-profit funding as a loss carried forward, repaid before any participation).
  - Add P-12 to point 6 (company-wide base, timing, Business Support and Technical shares on the same base).
  - Bring the open questions into line.
- `ontologies/management/tools/operations/profit-share-allocation.yaml` (`mgmt-team-management`): add a `consumes` entry for `bss:event/profit-participation-calculation/profit-participation-issued`, `cross_domain_contract: bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-participation`, counterpart `bss:subdomain/product-economics-profit-participation` (bss4-047 apply note).
- `ontologies/management/knowledge-catalog/contracts/profit-share-allocation.md` (`mgmt-team-management`): in the input row "The Management Team's share...", replace "no row carries the share to this subdomain (open question 1)" with the new contract's id, once the cartographer draws the row.
- `ontologies/product-team/knowledge-catalog/contracts/product-p-l-review.md` (`pt-finance`): line 44 still cites `bss.undecided.p-l-view-readers`. Change the input "The product-level P&L view" from "Open" to "always, for the owning team", and update the `precedes` note (C31; pt4-055).
- `ontologies/product-team/tools/operations/price-setting.yaml` (`pt-go-to-market`): add `request-pricing-advice` emitting `pt:event/price-setting/pricing-advice-requested` (pt4-051 a). It is not checked here whether this is done.
- The Product Team contract for the business model outline (`pt-product-evolution`): drop "Proposed" from the output row naming `proposed-product-pricing-advice-requested` (pt4-051).
- `ontologies/business-support/knowledge-catalog/glossary.md` (`steward-bss`): the *Team pricing limit* entry still says "whether it applies to a proposed product is not recorded"; Financial Advisory 10 records that it applies as it would apply (round 3 note, bss4-064).

## W rows done and not done

- **bss4-011:** done for Financial Advisory's TODOs (4 permissions, 3 access capabilities). `bss:access/budget-and-limit-guidance` and its two permissions are Procurement Advisory's, not touched.
- **bss4-012:** done for Financial Advisory's flagged questions (7 notes, listed above). The counts in the file's "Result" lines are not recomputed. The examples the W row names (lines 290 and 299, the capacity-shortfall questions, the privacy-check questions) are other domains'.
- **bss4-028:** done for my part. The `consumes` entry for `proposed-product-pricing-advice-requested` is in `pricing-advice.yaml`, with the entry for `pricing-advice-requested` beside it. "The P&L and budget-and-limit rows" are not exactly named in the source:
  - the P&L part is C31's `errors.md` retirement (steward) and `pt-finance`'s file;
  - the budget-and-limit part is `bss-procurement-advisory`'s (pt4-052).

  Not done by me.

## Open points

- **Checks not run:** this session has no shell. The main session should run `validate_tools.py`, `validate_catalog.py`, `generate_tools.py --check` and `generate_catalog_index.py` (the new contract needs the index regenerated). `validate_tools.py` may warn that the Product Team side does not yet emit the two consumed request events, or consume the third `profit-participation-issued` entry.
- **The Management share's company-wide base:** the calculation needs "corporate costs not allocated to a product" (P-12). No context-map row and no subdomain is named as their source, so no operation input was designed. Not guessed.
- **Business Support's own share:** P-12 gives it the same base. No `events` entry, contract or context-map row carries it to `bss:subdomain/team-budget-profit-share-allocation`, and no source decides one.
- **Wording to bring into line, no outcome change:** the credit-and-refund contract (guarantee 1, the Advice output row) and the specification (scenarios at lines 27 and 68) still say "revenue and product P&L". Since K-23 and bss4-065 the effect is on costs. The effect on profit is the same. Left for a wording sweep.
- **A credit that concerns several products:** P-17 counts only "the product the credit concerns". The case of one credit covering several products is not answered.
- **No dollar figures:** P-03, P-12 and P-37 fix none now. The cap's amount comes at the first operating budget. The Management percentage waits for the first audited yearly accounts. The reserve percentage is set at the first operating budget.
- **Retirement of `plan-against-funding-envelope`:** inferred from bss4-046, not named in it. For the steward to confirm (see Error codes needed).

No cross-team conflict found. `mgmt-finance-investor-relations`, `mgmt-team-management`, `pt-finance`, `pt-go-to-market` and `pt-product-evolution` are named above only for their own files.

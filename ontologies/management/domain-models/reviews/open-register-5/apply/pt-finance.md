---
id: mgmt:review/open-register-5-apply/pt-finance
status: draft
owner: pt:subdomain/team-budget-pl
---

# Apply notes: `pt-finance` (fifth open register, step 1)

Items carried: P-28 (pt5-073), P-29 (pt5-074, X6), P-32 (pt5-076), P-33 (pt5-078), P-03 (reserve wording), bss5-045 (X18), pt5-039 (X7), pt5-040, pt5-049, and the W rows pt5-014, pt5-017, pt5-018, pt5-019, pt5-037 and pt5-091. Paths are under `ontologies/product-team/`. No figure is given that the answers do not give.

## Changed

| File | Change | Source |
| --- | --- | --- |
| `knowledge-catalog/contracts/profit-share-allocation.md` | New guarantee 10: a held portion is carried into the team's next allocation, split by consensus; not recalculated; lapse time limit not set; "needs evidence" (deferred pay) kept. Open question 2: P-29 direct-costs method, P-33 share base, reserve wording; held share marked set. Sources line. Scenarios cited for precondition 3 and guarantee 10. | P-28, P-29, P-33, P-03, pt5-019 |
| `knowledge-catalog/capabilities/profit-share-allocation.md` | Open question 2 settled in part (P-28). Two-boards wording in the "no consensus" route. Sources line. | P-28, pt5-091 |
| `knowledge-catalog/policies/team-allocates-its-own-profit-participation.md` | Open question 2: held share settled (P-28); P-29 and P-33 noted; reserve "set by the board of directors each year". Sources line. | P-28, P-29, P-33, pt5-091 |
| `knowledge-catalog/contracts/bonus-structure-design.md` | New guarantee 14 (held portion is not allocated here; carried into the next split). Guarantee 10 narrowed to the lapse limit. Error row split: held portion settled; `pt.undecided.bonus-portion-remainder` kept for "allocations do not add up" and a loss. Open question 4 settled for the held portion. Scenarios cited for guarantees 13 and 14. Sources line. | P-28, pt5-019 |
| `knowledge-catalog/capabilities/bonus-structure-design.md` | Two-boards wording ("never sends it to the board of directors"). | pt5-091 |
| `knowledge-catalog/policies/bonus-structure-within-corporate-rules.md` | The held unpaid rest is carried into the next allocation (P-28). Sources line. | P-28 |
| `tools/operations/bonus-structure-design.yaml` | `propose-bonus-allocations` open_note: P-28 recorded. | P-28 |
| `knowledge-catalog/contracts/product-p-l-review.md`, `knowledge-catalog/capabilities/product-p-l-review.md` | Open question 7 (and the capability's "shared cost" trigger): method chosen is direct costs only; corporate costs not allocated; set out by Accounting & financial reporting as an accounting policy (X6); "provisional" label stays until adopted; P-33. Sources lines. | P-29, P-33, X6 |
| `knowledge-catalog/contracts/outside-service-contracting.md` | Precondition 5: confirmed as the rule by P-32 (the "if policy, Proposal" proviso removed); scenario cited. Open question 7: P-32, and bss5-045's termination and assignment routing, pointing to Signature routing. Guarantee 11: scenario cited. Sources lines. | P-32, bss5-045, pt5-019 |
| `knowledge-catalog/contracts/team-vendor-management.md` | Guarantee 11: confirmed by P-32; scenario cited. Sources line. | P-32, pt5-019 |
| `knowledge-catalog/contracts/purchase-submission-for-payment.md`, `product-purchasing.md`, `team-vendor-exit-planning.md` | Scenario cited for guarantee 6, 13 and 9 respectively. | pt5-019 |
| `knowledge-catalog/specifications/` `team-vendor-management`, `outside-service-contracting` (2), `purchase-submission-for-payment`, `profit-share-allocation` (2), `product-purchasing`, `bonus-structure-design` (2), `team-vendor-exit-planning` `.feature` | 11 scenarios added: one per pt5-019 guarantee, plus one each for the new guarantees 10 (profit share) and 14 (bonus). | pt5-019, P-28 |
| `tools/permissions.yaml` | Descriptions written, `described: true`: `request-vendor-check`, `request-budget-and-limit-guidance`. | pt5-018 |
| `tools/access-capabilities.yaml` | The two bundles sharing the id `pt:access/product-purchasing` given distinct ids: `pt:access/ordering-under-a-shared-vendor-contract` (label kept) and `pt:access/budget-and-limit-guidance-for-buying` (described). `pt:access/outside-service-contracting` (TODO) became `pt:access/vendor-security-check-request` (described). The generator keys kept bundles by id, so a shared id would lose one bundle at the next run. | pt5-017, pt5-018 |
| `domain-models/competency-questions.md` | Retest note on `pt-revision-04`. Both codes it cites are retired. The funding request route now exists (`request-extra-funding`, `funding-request-decided`, `record-funding-decision`). Still not recorded: a deferred or refused need. "Answered today" is left for the steward. | pt5-014 |

Checks run (read-only): `validate_catalog.py` and `validate_tools.py` show no error in Finance's files. The errors left belong to other domains' work in progress.

## Graph changes needed

- pt5-037 (optional; not applied, journeys live in the graph): add to stage 1 of `pt:journey/product-purchase-to-payment` a gap note: "The rule for the outside-buying cap is decided (fourth open register, P-03 option A); its dollar value waits for the first operating budget (fifth open register, P-02 and P-05)." For `knowledge-steward`.
- pt5-049: none (option B, no edge).
- No role answer names a new Finance role.

## Error codes needed

- **Narrow** `pt.undecided.bonus-portion-remainder`: drop "a held portion" from its meaning (P-28 settles it). It still covers "allocations do not add up to the agreed bonus portion" and "the participation is a loss". It is still cited by `contracts/bonus-structure-design.md` and `tools/operations/bonus-structure-design.yaml` (`propose-bonus-allocations`).
- **Keep** `pt.undecided.profit-share-split-without-distributable-profit`. It waits on the rules reaching the Management Team's profit participation policy, and no longer on the held share.
- **Keep** `pt.undecided.credit-or-refund-against-pricing-limit` (pt5-002: it retires when the dollar cap is set).
- **Widen** `pt.not-ready.profit-participation-not-calculated` (still pending from pt4-049) to cover a participation not yet final.
- No retirement and no new code.

## Context-map links implied

None new. bss5-045 changes no row. Its guarantee belongs to Signature routing (`bss-legal`), and the existing Purchasing & outside services / Contract support rows carry it.

## Other domains' files

| File | Change | Owner |
| --- | --- | --- |
| `ontologies/business-support/knowledge-catalog/contracts/signature-routing.md` | bss5-045's new guarantee next to 17 (termination and assignment routing). Finance's contract now points to it. | `bss-legal` |
| A Business Support tool design (`vendor-security-requirements`) | Add a `consumes` entry for `pt:event/outside-service-contracting/vendor-check-requested`. `validate_tools.py` warns "no tool design consumes it". | `bss-data-management-security` |
| `ontologies/management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md` | Write P-28 (held portion carried forward), P-29 (direct costs only) and P-33 (base measured once) into the Management Team's rules. Finance's code waits on this. | `mgmt-finance-investor-relations` |
| Accounting & financial reporting's accounting policy | Set out P-29's method (X6). | `mgmt-finance-investor-relations` |

## W rows done and not done

| Row | Status |
| --- | --- |
| pt5-014 | Done (retest note). |
| pt5-017 | Done for Finance: the regrouped `pt:access/product-purchasing` label is checked and split into two ids. The main session runs `generate_tools.py`. |
| pt5-018 | Done for Finance: 2 permissions and 2 bundles described. No Finance TODO is left. |
| pt5-019 | Done: one scenario for each of the 8 guarantees and preconditions, cited in the contracts. |
| pt5-037 | Not done: it is a graph edit (see Graph changes needed). |
| pt5-091 | Done in Finance's files: the 3 process steps that went "to The Board" now read "the board of directors" (profit-share and bonus escalation, and the yearly reserve). Decision citations are kept. A grep of Finance's files finds no "to The Board" left. |
| bss5-015 | Already done: `product-p-l-review.md` cites `bss.not-permitted.p-l-view-reader-not-named`. |
| bss5-027 (warning on `budget-and-limit-guidance-request`) | Cleared: Business Support's `budget-and-limit-guidance.yaml` now consumes it, and the warning no longer appears. |
| pt5-039, pt5-040, pt5-049 | Nothing changes in Finance's files. Purchase submission guarantee 6 already has X7's wording. |

## Open points

1. **P-29's "provisional" label.** The Board's chosen option says the interim method and label stay "until The Board adopts the method". Choosing option A may itself be that adoption, or adoption may come when Accounting & financial reporting writes the accounting policy (X6). The files keep the label and say "until the method is adopted". For The Board to confirm.
2. **P-28's lapse time limit** is not set (for The Board to set). Needs evidence: deferred-pay rules (US federal and the states where members work, E-03 parked; Canada differs).
3. **Reserve wording (two-boards).** "Sets it each year with the operating budget" now names the board of directors. The first value stays a figure for The Board (P-03). Confirm that the yearly setting is the board of directors' step.
4. **Access bundle ids.** Three bundle ids were changed by hand, because `generate_tools.py` keys kept bundles by id. The main session should run the generator and check that all three survive.

## Stage 2

Two rows in `apply/` are addressed to `pt-finance`.

**Applied:**

- `bss-financial-advisory`, bss5-015 (`contracts/product-p-l-review.md`: replace `bss.undecided.p-l-view-readers` with `bss.not-permitted.p-l-view-reader-not-named`): already in. The contract cites the new code and marks the old one retired. No edit was needed. (applied)

**Not applied:**

- `mgmt-shared-operations`: add a `consumes` entry for `mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed` in the Purchasing & outside services tool design. (not applied: the row names neither the file nor the consuming operation. `tools/operations/product-purchasing.yaml` already consumes `shared-vendor-contract-held` under `mgmt:catalog/contract/procurement-to-purchasing-outside-services-contracts-with-shared-vendors`, so it is the likely file. But choosing the operation, such as `request-order-under-shared-contract`, would be a guess.) `mgmt-shared-operations` or the Product Team steward needs to name the operation. Until then, `validate_tools.py` may warn that the event has no consumer in the Product Team.

**Checks:** `validate_tools.py` and `validate_catalog.py` report no error or warning in Finance's files. The Product Team warnings that remain (TODO permissions and bundles) belong to other domains.

**Still needed from a steward:** nothing new. The step-1 items still stand: pt5-037 gap note on the graph; narrowing `pt.undecided.bonus-portion-remainder` and widening `pt.not-ready.profit-participation-not-calculated` in errors.md; the main session's `generate_tools.py` run to check the access bundle ids.

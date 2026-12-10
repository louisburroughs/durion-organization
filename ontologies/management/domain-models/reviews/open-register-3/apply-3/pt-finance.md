---
id: mgmt:review/open-register-3-apply-3/pt-finance
status: draft
owner: Product Team (Finance)
---

# Third open register, apply step 1: pt-finance

Domain: Finance (Team budget & P&L; Profit participation allocation; Purchasing & outside services). Sources: `FINAL-SET.md`, `REVISIT.md`, `BOARD-ANSWERS.md`. Only Finance's own files were changed. No check script was run from this pass (no shell); the steward's run will show any slip.

## Changed

| File (under `ontologies/product-team/`) | Change | Source |
| --- | --- | --- |
| `knowledge-catalog/capabilities/profit-share-allocation.md`; `contracts/profit-share-allocation.md` (error table); `specifications/profit-share-allocation.feature` (scenario "Nothing goes toward Bonus payout while the team's consensus on the split fails") | Escalation wording: Business Support's mediation, then the Consensus facilitator sends the matter to the Management Team, whose decision binds the team; the team never sends it to The Board. Replaces "escalation to Governance, which returns the matter to the team". | E-0 to E-3 |
| `knowledge-catalog/capabilities/bonus-structure-design.md`; `contracts/bonus-structure-design.md` (error table) | Same escalation wording. | E-0 to E-3 |
| `knowledge-catalog/capabilities/operating-budget-planning.md`; `specifications/operating-budget-planning.feature` (scenario "The team cannot reach consensus on the budget") | Same escalation wording ("mediate"; Consensus facilitator sends to the Management Team; decision binds). | E-0 to E-3 |
| `contracts/team-vendor-exit-planning.md` (new error row `pt.declined.consensus-not-reached`) | Escalation route written in the new row. | E-0 to E-2 |
| `contracts/outside-service-contracting.md`; `tools/operations/outside-service-contracting.yaml` | Vendor check result now consumed as `bss:event/vendor-security-requirements/vendor-assessment-result-approved` under `bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check`, on `request-contract`, conditional, never a precondition. New precondition 4: the P-11 results on record before signature (P-13 light check noted). Open question 4: the P-31 rule and R-31; question 7: R-37. | bss3-024, P-11, P-13, P-31, R-31, R-37 |
| `tools/operations/product-purchasing.yaml`; `contracts/product-purchasing.md`; `capabilities/product-purchasing.md` | `bss.undecided.purchase-above-outside-buying-limit` replaced by `pt.not-ready.above-limit-item-not-decided` on `check-purchase-fit`, `propose-order`, `approve-order` and in the contract's error table. R-31 (CEO decides; Corporate secretary records and returns). P-31 rule and P-07 (AI model provider account under the same limit). mgmt3-062 noted. | pt3-019, R-31, P-07, P-31, mgmt3-062 |
| `contracts/team-vendor-management.md`; `tools/operations/team-vendor-management.yaml`; `capabilities/team-vendor-management.md`; `specifications/team-vendor-management.feature` | New operation `pt:operation/team-vendor-management/record-vendor-renewal-decision` (coordinator renews on unchanged terms within budget and limit; renegotiation or exit by team consensus; renewal advice a conditional input). Consumes `bss:event/renewal-and-exit-advice/renewal-and-exit-advice` (renewal side). New inputs, output, precondition 4, guarantee 10 and three scenarios. `pt.undecided.vendor-renewal-decision-route` removed from `list-team-vendors` and from the error table. P-06 (warning 30 then 7 days) on the warning input. | pt3-030, R-37, R-34, P-06 |
| `contracts/team-vendor-exit-planning.md`; `tools/operations/team-vendor-exit-planning.yaml`; `capabilities/team-vendor-exit-planning.md`; `specifications/team-vendor-exit-planning.feature` | The exit plan now stands on the team's consensus, not on the Team purchasing coordinator's approval: precondition 3, guarantee 4, error rows, two scenarios renamed and reworded; `approve-vendor-exit-plan` and `decline-vendor-exit-plan` take the consensus from Consensus decisions & escalation, `approver` in words (team by consensus, recorded by the Consensus facilitator), Consensus facilitator added as caller. Note on the renewal side of the advice updated. | R-37, R-34 |
| `contracts/profit-share-allocation.md`; `tools/operations/profit-share-allocation.yaml` | New guarantee 9: an allocation in a pay run is never edited; a revision is a new record, agreed by consensus, naming the one it corrects; increase in the next run; decrease recorded "difference not recovered" (P-47). Error table split for `pt.undecided.profit-share-split-revision`. Open question 2: P-49 definition of distributable profit and P-20 (credits through the P&L). `record-agreed-split` lists guarantee 9. | pt3-049, P-20, P-47, P-49 |
| `contracts/bonus-structure-design.md`; `tools/operations/bonus-structure-design.yaml`; `policies/bonus-structure-within-corporate-rules.md` | New guarantee 12 (same revision rule) on `hand-over-bonus-allocations`. P-58's seven corporate bonus rules, P-26 yearly review and P-59 (bonus counts toward overtime, US federal) written into the contract's open questions 1, 6, 7 and the policy entry, as draft. | pt3-049, P-26, P-47, P-58, P-59 |
| `contracts/operating-budget-planning.md` | Guarantee 5, error row and open question 5: P-19 (full cost for the rest of the budget period; no corporate approval) settles the budget half; P-48 the personnel half (not yet in the Management policy); P-01 funding envelope; P-31. | P-19, P-48, P-01, P-31 |
| `contracts/budget-tracking-and-variance.md`; `tools/operations/budget-tracking-and-variance.yaml` | New input: tracked capacity cost from DevOps, reconciled here (existing row DevOps to Team budget & P&L). Usage report read by the Team finance steward for its own team only, groups under 5 not reported. Credits and refunds lower revenue in the period booked; closed periods never reopened. | pt3-047 `capacity-cost-tracking-source-undefined`, R-09, P-15, P-20 |
| `contracts/financial-risk-reporting.md`; `capabilities/financial-risk-reporting.md` | The Work coordinator sends the team's risk report; quarterly cycle. | R-34, P-32 |

## Graph changes needed

1. `pt:journey/team-vendor-review-and-renewal`: add `uses` `pt:capability/team-vendor-management` at stage 3 ("Decision to renew, renegotiate or exit"), for `record-vendor-renewal-decision` (pt3-030, R-37).
2. `pt:capability/team-vendor-exit-planning` `governed_by` `pt:invariant/consensus-not-voting` (the plan now stands on consensus, R-37). The contract names the invariant in plain words until the edge exists; once it does, the steward may turn the line back into the backticked rule id.
3. `pt:journey/team-vendor-review-and-renewal` stage 2 and `pt:journey/team-vendor-exit` stage 2: add `pt:role/consensus-facilitator` to the stage roles where the exit plan is approved (R-37, R-34). No new role.
4. Edge `pt:capability/operating-budget-planning` `relates_to` `bss:subdomain/pricing-budgeting-expense-advisory`: set `props.role` to "expense, budget and funding advice" (pt3-021).
5. No new role node is needed. R-31's CEO and Corporate secretary are Management roles; R-09's "budget steward" is read here as `pt:role/team-finance-steward` (see Open points).

## Error codes needed

| Code | Action | Meaning or reason |
| --- | --- | --- |
| `pt.undecided.vendor-renewal-decision-route` | Retire, no replacement | pt3-030 with R-37. No contract table or tool-design `errors` list in Finance cites it now (the contract names it only in a "Retired here" sentence). |
| `pt.not-ready.above-limit-item-not-decided` | Widen "Raised by" | Add `pt:catalog/contract/product-purchasing` and `pt:tools/operations/product-purchasing` (pt3-019). It is also raised now by `record-vendor-renewal-decision` (team vendor management), for a renewal above the limit. |
| `pt.not-permitted.renewal-beyond-coordinator-authority` | Add (new) | A renewal on changed terms, or outside the team budget or the limit, is to be recorded on the Team purchasing coordinator's decision alone. Nothing is recorded; bring it to the team's consensus as a renegotiation, or confirm budget first. Retry: no, until the decision is the team's. Used in the `team-vendor-management` contract table (written there without backticks until the code exists); add it to `record-vendor-renewal-decision`'s `errors` once defined. |
| `pt.undecided.profit-share-split-revision` | Narrow | To "an agreed split is to be changed after marketing or R&D funds are committed". The bonus case (an allocation already in a pay run) is settled by pt3-049 (guarantee 9 and 12). The contract table still cites it for an in-place edit of a pay-run allocation; the steward may instead replace that row with a `not-permitted` code if one is preferred (none named by a source). |
| `pt.undecided.hire-budget-procedures-undefined` | Narrow | To the corporate personnel procedures only; P-19 settles the budget half. |
| `pt.undecided.corporate-bonus-rules-undefined` | Narrow | To "the corporate bonus rules (decided as P-58) are not yet in Governance's catalog entry". Retire when `mgmt-strategy-governance` writes them. |
| `pt.undecided.bonus-coverage-on-membership-change` | Keep | P-58 says leavers are covered pro rata, but this collides with Finance 3 (see Collisions). |
| `bss.undecided.purchase-above-outside-buying-limit` | Not Finance's | No longer cited in Finance's files; Business Support's steward may retire it if nothing else cites it. |

## Context-map links implied

| From | To | Teams | Label | Source |
| --- | --- | --- | --- | --- |
| Purchasing & outside services | DevOps | Product Team (one map) | The decision to leave the vendor (the approved vendor exit plan); one-way | pt3-032 |
| Purchasing & outside services | Governance | Product Team and Management Team | Widen the Product Team row (line 263) to "Above-limit purchases for decision and signature; the decision (a recorded exception, or declined with reasons) and the signature result back", two-way | pt3-031, A11 |
| Security policy & risk | Purchasing & outside services | Business Support and Product Team | The signed-off vendor check result (passed, not passed), on the two-way row; contract `security-policy-risk-to-purchasing-outside-services-vendor-check` | bss3-024 |
| Consensus decisions & escalation | Business Support's consensus facilitation, and the Management Team | Product Team, Business Support, Management | The escalation path (mediation, then decision); the cartographer's general change | E-0 to E-3 |

## Other domains' files

| File | Change | For |
| --- | --- | --- |
| `ontologies/management/knowledge-catalog/capabilities/corporate-bonus-rule-setting.md` (and its contract) | Write P-58's seven rules, P-26 yearly review and P-59 into Governance's entry as draft, so `pt.undecided.corporate-bonus-rules-undefined` can retire. | `mgmt-strategy-governance` |
| `ontologies/management/knowledge-catalog/policies/hiring-within-corporate-procedures.md` | Write P-19 (budget half) and P-48 (personnel procedure) as numbered draft points. | `mgmt-strategy-governance` / `mgmt-human-resources` with `pt-management` |
| `ontologies/management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md` | Write P-49 (distributable profit) and P-20 (credits through the P&L) as draft points; no reserve percentage. | `mgmt-strategy-governance` with `bss-financial-advisory` |
| `ontologies/business-support/knowledge-catalog/contracts/security-policy-risk-to-purchasing-outside-services-vendor-check.md` | Must exist with this id; Finance's `outside-service-contracting.yaml` now consumes it. If the id differs, tell the Product Team steward. | `bss-data-management-security` |
| `ontologies/business-support/tools/operations/vendor-security-requirements.yaml` | The emitted event must name `pt:operation/outside-service-contracting/request-contract`'s side (counterpart `pt:subdomain/purchasing-outside-services`). | `bss-data-management-security` |

## Collisions with points to confirm

1. **R-37 against Finance 15 with Finance 7.** Finance 7 (Product Team `decisions-steward-survey.md`) has plans that shape spending stand on the accountable role's approval, and the exit plan was approved by the Team purchasing coordinator. R-37 puts the exit plan, renegotiation and exit with the team's consensus. Applied as given.
2. **P-58 "current members and leavers pro rata" against Finance 3.** Finance 3 has Payroll return as a failing item any allocation for a person who is not a current employee or member. A leaver's pro rata bonus would fail that check. Not applied to the check; `pt.undecided.bonus-coverage-on-membership-change` kept.
3. **P-58 "structure and per-member split by consensus" against Finance 1.** Finance 1 has per-member allocations follow by rule from the standing structure, with no consensus of their own. If P-58 means each period's per-member split needs consensus, Finance 1 changes. Not applied; recorded in the policy entry's open question 1.
4. **P-20 "lowers revenue" against Finance 10 "a cost".** Finance 10 books an issued credit or refund as a cost reducing net subscription profit; P-20 and P-49 treat it as lowering revenue. The effect on profit is the same. Worded as P-20.

## Open points

1. `pt.not-ready.above-limit-item-not-decided` could also replace "New code needed" in `contracts/operating-budget-planning.md` (an item above a limit not decided). No source names that file, so it was not done.
2. "Each team's budget steward" (R-09) is read as `pt:role/team-finance-steward`; no Product Team role is called budget steward. The steward should confirm.
3. R-10 (who may read a product's P&L view outside Financial Advisory) may bear on `pt.undecided.p-l-reading-handover-not-agreed` in `product-p-l-review`; not applied, since R-10 is about Business Support's view.
4. P-37 (late invoices booked within 90 days; the team's participation finalised after that window) and P-56 (incubation criteria) touch Finance at a product's wind-down and start; no Finance file names the window or the envelope figure, and neither source names one, so nothing was written.
5. pt3-032: the approved exit plan should reach DevOps on the new row. No event or cross-domain contract carries it yet; once the row is drawn, `approve-vendor-exit-plan` would emit it (both ends are in the Product Team).
6. bss3-034: Business Support's budget-and-limit guidance now reads only the budget line and amount the team shares with its request. No Finance operation sends that request today; whether one is needed is open.
7. The Proposal in `team-vendor-management.yaml` to name a new code for a renewal beyond the coordinator's authority waits on the steward.
8. Whether a renegotiated vendor contract is checked against the limits again, as a new contract, is not stated anywhere.
9. Checks not run from this pass: `validate_tools.py` (new operation, new consumed events, `approver` in words), `validate_catalog.py`, `generate_tools.py` (new permission for `record-vendor-renewal-decision`).

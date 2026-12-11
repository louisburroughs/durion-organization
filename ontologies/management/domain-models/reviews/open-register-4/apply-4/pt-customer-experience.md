---
id: review/open-register-4/apply-4/pt-customer-experience
status: draft
owner: pt-customer-experience
---

# Apply 4, step 1: Customer Experience (Product Team)

These notes cover the changes in the Customer Experience domain's own files, made from BOARD-ANSWERS.md, FINAL-SET.md, the README W rows and ROUND-2-OUTCOME section 6. Nothing was committed or pushed. **No check was run**: this agent has no shell. The main session must run `generate_tools.py` and all eight checks.

All paths below are under `ontologies/product-team/` unless they say otherwise.

## Changed

**Service credits and refunds (P-17, P-03, pt4-057, mgmt4-011 / pt4-023)**
- `knowledge-catalog/policies/team-decides-service-credits-and-refunds.md`: the policy gains two points. Point 9 (P-17) says "one month's fees" means the current monthly fee for the product concerned. Point 10 (P-03) sets the dollar cap as the lower of 10% of the team's yearly budget and half of the board line in P-39 of the third register (2.5% of the company's annual operating budget). The Management Team sets that cap (K-18), and its dollar amount is not known until the budgets are approved. Point 7 now names the branch `above-limit-credit-or-refund`. The status stays `draft`.
- `knowledge-catalog/capabilities/service-credit-and-refund-decisions.md`: adds Exceptions bullets for P-17, P-03 and the branch. Open question 1 is rewritten, and the entry links the new cross-domain contract.
- `knowledge-catalog/contracts/service-credit-and-refund-decisions.md`: the limit input now carries P-17 and P-03. New guarantee 13 (P-17). Precondition 3 is updated. The error row for `credit-or-refund-against-pricing-limit` now says the code retires once the Management Team sets the cap (C30). The rows for the above-limit route link the new contract, and open questions 1 and 3 are rewritten.
- `knowledge-catalog/specifications/service-credit-and-refund-decisions.feature`: new scenario "One month's fees is the current monthly fee for the product concerned".
- **New:** `knowledge-catalog/contracts/customer-success-accounts-to-governance-above-limit-credit-or-refund.md`. This cross-domain contract runs from Customer success & accounts to Governance and carries the context-map row that already exists (PT line 295, Management line 345). It exposes the request event `pt:event/service-credit-and-refund-decisions/above-limit-credit-or-refund-requested` (*Proposed* id) and requires `mgmt:event/above-limit-price-decision/price-exception-decided`. Needs agreement from `mgmt-strategy-governance`.
- `tools/operations/service-credit-and-refund-decisions.yaml`: the limit note now carries P-17 and P-03, and the propose operation's guarantees include 13. Two events were added on the new contract: the operation request-above-limit-credit-or-refund emits the request, and the operation approve-credit-or-refund-decision consumes `price-exception-decided`.

**Support performance measurement (P-39)**
- `knowledge-catalog/contracts/support-performance-measurement.md`: the measures input is now always present. There are five handling measures and one satisfaction measure, computed monthly. New guarantees 6 (monthly) and 7 (results are totals that name no contact). Precondition 2 is rewritten. The `support-measures-undefined` row is removed, and the `satisfaction-gathering-not-agreed` row is narrowed to the channel.
- `knowledge-catalog/specifications/support-performance-measurement.feature`: 2 new scenarios. `knowledge-catalog/capabilities/support-performance-measurement.md`: updated to match.
- `tools/operations/support-performance-measurement.yaml`: the measures input is always present. The satisfaction results are no longer personal data (they are totals). Guarantees are updated, and the retired code is removed.

**Customer discovery research (P-42, C-03)**
- `knowledge-catalog/contracts/customer-discovery-research.md`: guarantee 7 defines "where agreed" (P-42). Guarantee 8 keeps consent records for as long as the material is kept, plus 12 months (C-03 = P-12). New guarantee 9: any use beyond the safeguards needs fresh, separate consent and the team's consensus. The "Raised by" of `pt.not-permitted.discovery-research-outside-safeguards` is widened.
- `.feature`: the consent-record line is changed and 2 scenarios are added. The capability entry and `tools/operations/customer-discovery-research.yaml` are updated to match.

**Retired, narrowed or settled codes in my files**
- pt4-062: `support-issue-pattern-capture.md` cites the widened row and gains a "Suspected catalog errors" output. The `support-patterns-to-catalog-handover-not-agreed` row is removed from it and from `ontology-grounded-answering.md`. Both tool designs are updated.
- pt4-063: in `customer-training-delivery.md`, `help-content-currency.md` and `user-guide-and-help-content-authoring.md`, the "When" cell of `pt.undecided.publication-outside-the-team` is narrowed to the line between describing the product and publishing catalog content.
- pt4-060: `customer-onboarding.md` (contract and entry) says customer accounts at setup are created in Customer environment and data migration (DevOps), and that Identity & access management covers only Durion people. The `customer-access-on-environment-setup` row and its use in the tool design are removed.
- pt4-022: `stopped-service-customer-handling` (contract, `.feature`, entry, tool design) now rests on P-34 (90 days after the stop) as draft policy. A scenario tells the customer that rule, and `off-boarding-after-non-payment` is removed.
- pt4-020: `feedback-loop-closure` (contract, entry, tool design) cites the drawn row (pt3-046 code 56). `roadmap-outcome-handover-not-agreed` is removed.

**Q-140 fallback (pt4-024)**
- `knowledge-catalog/contracts/feedback-collection-and-consolidation.md`: new output "Feedback evidence on a delivered improvement", new precondition 2 and new guarantee 6. The evidence is aggregated and names no person unless `bss:capability/data-protection-impact-checks` has been done, and it goes only to Improvement outcome review.
- `.feature`: 1 new scenario.
- `tools/operations/feedback-collection-and-consolidation.yaml`: new operation `issue-improvement-feedback-evidence`, an unattended command approved after the effect by the Customer insight steward. It emits `pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued` (*Proposed* id).
- `knowledge-catalog/contracts/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md`: the new event is exposed and the permitted interactions are widened.

**Descriptions (pt4-033)**
- `tools/permissions.yaml`: descriptions written and `described: true` set for the 5 Customer Experience TODOs: 2 for breach notice delivery, 1 for the above-limit request, 2 for support launch readiness.
- `tools/access-capabilities.yaml`: labels and descriptions written for 3 bundles, `pt:access/customer-breach-notice-delivery`, `pt:access/service-credit-and-refund-decisions` and `pt:access/support-launch-readiness-confirmation`.

## Graph changes needed

- **pt4-057, on `pt:journey/service-credit-or-refund`**:
  - Add `props.branches` key `above-limit-credit-or-refund`: it leaves at stage 4 (from_stage 4, to_stage 4) and rejoins at stage 5.
  - Add a branched `uses` edge at stage 4 to `mgmt:capability/above-limit-price-decision` (`adds: true`, branch `above-limit-credit-or-refund`).
  - Add a stage-4 variant with the roles `pt:role/customer-success-partner`, `mgmt:role/chief-executive-officer` and `mgmt:role/corporate-secretary`. Confirm these role ids against the Management graph.
  - Remove the stage-4 gap.
- **New `Document` node** `pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund`, with `documented_by` / `relates_to` edges like the other cross-domain contracts.
- `graph.yaml` line 29863: a `basis` prop still cites `pt.undecided.off-boarding-after-non-payment`. Reword it to cite P-34 / pt4-022.
- pt4-047: if `pt-go-to-market` adds the policy `launch-ready-means-minimum-lists-met`, add `governed_by` from `pt:capability/support-launch-readiness-confirmation` to it.
- No role was added.

## Error codes needed

- **Retire:**
  - `pt.undecided.support-patterns-to-catalog-handover-not-agreed` (pt4-062; no file of mine cites it now)
  - `pt.undecided.customer-access-on-environment-setup` (pt4-060; `customer-environment-and-data-migration.md` no longer cites it either)
  - `pt.undecided.off-boarding-after-non-payment` (pt4-022; still in `errors.md` line 489 and the graph basis above)
  - `pt.undecided.roadmap-outcome-handover-not-agreed` (pt4-020)
  - `pt.undecided.support-measures-undefined` (P-39)
  - Before retiring any of these, check the competency questions (see W rows not done).
- **Narrow:**
  - `pt.undecided.satisfaction-gathering-not-agreed`: to the channel (how and when the question is asked).
  - `pt.undecided.publication-outside-the-team`: to the line between describing the product and publishing catalog content (pt4-063).
- **Widen "Raised by":**
  - `pt.not-permitted.discovery-research-outside-safeguards`: add the P-42 cases (use beyond the safeguards without fresh consent and consensus).
  - `pt.not-ready.above-limit-item-not-decided`, `pt.undecided.credit-or-refund-against-pricing-limit` and `pt.not-found.credit-or-refund-case-not-found`: add the new contract `pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund`.
- **Keep:** `pt.undecided.credit-or-refund-against-pricing-limit`, until the Management Team sets the P-03 dollar cap (K-18; C30).
- **Add:** none.

## Context-map links implied

- pt4-062: widen the PT context-map row at line 141 (Customer support to Catalog stewardship & change control) to read "Recurring questions the approved catalog does not answer, and suspected catalog errors". This is the cartographer's job, and the diagrams must be regenerated afterwards.
- No new rows. The above-limit row already exists in both maps.

## Other domains' files

- `mgmt-strategy-governance`:
  - Agree the new contract.
  - In `ontologies/management/tools/operations/above-limit-price-decision.yaml` (now `events: []`), add a `consumes` entry for `pt:event/service-credit-and-refund-decisions/above-limit-credit-or-refund-requested` and an `emits` entry for `mgmt:event/above-limit-price-decision/price-exception-decided`, both on `pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund`.
- `pt-product-evolution`: add a `consumes` entry for `pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued` in `tools/operations/improvement-outcome-review.yaml`, on `pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs`.
- Main session:
  - Run `python3 scripts/generate_tools.py`. There is a new permission, `pt:permission/feedback-collection-and-consolidation/issue-improvement-feedback-evidence`, and the personal-data flags changed in support performance measurement. Then describe that new permission.
  - Note that `pt:access/service-credit-and-refund-decisions` is now `described: true`, so its permission list is kept as written. If more permissions belong in it, add them by hand.
  - Then run all eight checks.

## W rows done and not done

- **Done:**
  - mgmt4-011 / pt4-023 (my side of the contract)
  - pt4-020 (my part)
  - pt4-022
  - pt4-024
  - pt4-033 (all Customer Experience TODOs)
  - pt4-057 (catalog side; the graph is listed above)
  - pt4-060
  - pt4-062
  - pt4-063
  - P-03, P-17, P-39, P-42 and C-03 in my files
- **Not done:**
  - pt4-017: retest the competency questions that cite retired codes. `domain-models/competency-questions.md` lines 1493, 2586, 2588, 2699, 2700, 2792 and 2810 still cite them, and they were not retested.
  - pt4-048 C needs no Customer Experience change.
  - pt4-042: the code sits only in `pt-go-to-market`'s file.

## Open points

- P-03: the dollar amount of the cap is unset until the budgets are approved.
- P-39: the exact rule for computing each measure is not recorded. The satisfaction channel is open. Survey law is flagged "needs evidence" (US federal and state, Canada).
- P-42: "needs evidence" is kept (pt4-093). Whether P-42 settles `pt.undecided.research-with-non-customers` is not said, so the code is kept.
- pt4-024: what "aggregated" means (a minimum group size) is not recorded.
- pt4-062: no operation yet sends suspected catalog errors on the widened row. Proposed only if the steward wants one.
- The two event ids above are *Proposed*.
- No check was run.

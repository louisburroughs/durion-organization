# Apply notes: pt-customer-experience (fifth open register, step 1, 11 December 2026)

Product Team, Customer Experience (Customer support; Customer success & accounts; Customer feedback & discovery; Customer onboarding & education). Only this domain's files were changed. No commit, push or branch switch.

## Changed

All paths are under `ontologies/product-team/`.

- **pt5-053 (A).** `tools/operations/service-credit-and-refund-decisions.yaml` (event comment; `request-above-limit-credit-or-refund` open_note) and `knowledge-catalog/contracts/customer-success-accounts-to-governance-above-limit-credit-or-refund.md` (Exposed row; open question 1 now settled). The Proposed mark is dropped from `pt:event/service-credit-and-refund-decisions/above-limit-credit-or-refund-requested`. `above-limit-price-decision.yaml` already lists it under `consumes`.
- **pt5-054 (A) and P-26 (A).** `tools/operations/feedback-collection-and-consolidation.yaml` (comment, output note, open_note, open question), `knowledge-catalog/contracts/feedback-collection-and-consolidation.md` (guarantee 6 now defines "aggregated"; open question 7), `knowledge-catalog/contracts/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md` (Exposed row; open question 4), `knowledge-catalog/specifications/feedback-collection-and-consolidation.feature` (header, new scenario "A figure below either minimum is left out of the feedback evidence"). The event id is accepted. The operation id `issue-improvement-feedback-evidence` stays *Proposed*, because pt5-054 accepted only the event id. Both minimums are not yet set ("for The Board to set"). The "needs evidence" flag is kept.
- **pt5-055 (B).** `tools/operations/support-issue-pattern-capture.yaml` adds the new operation `pt:operation/support-issue-pattern-capture/issue-suspected-catalog-error` (*Proposal*): de-identified per P-67, output to Catalog stewardship & change control on row 134, received by `rule-correctness-review/request-rule-review` as a signal. It is unattended, with an approval block after the effect whose approver is given in words. The `list-unanswered-questions` when_not_to_use is updated. `knowledge-catalog/contracts/support-issue-pattern-capture.md` changes the output row "Suspected catalog errors", adds guarantee 6 and an error row (`pt.not-ready.rule-review-evidence-not-de-identified`), and marks open questions 1 and 2 settled for suspected errors. `knowledge-catalog/capabilities/support-issue-pattern-capture.md` gets open question 1. `knowledge-catalog/specifications/support-issue-pattern-capture.feature` gets the new scenario "A suspected catalog error is sent de-identified as a signal for review".
- **pt5-056 and P-27 (A).** `knowledge-catalog/contracts/support-performance-measurement.md`: inputs; guarantee 6 now has the computing rule; guarantee 7 says satisfaction responses are held only as monthly totals; new guarantee 8 gives the channel; the `satisfaction-gathering-not-agreed` error row is removed; open questions 1 and 2. The same changes go to `knowledge-catalog/capabilities/support-performance-measurement.md` (mode; two new Exceptions bullets; open questions 1 and 2; sources), to `tools/operations/support-performance-measurement.yaml` (`record-satisfaction-response` no longer lists `pt.undecided.satisfaction-gathering-not-agreed`; its guarantees are now [1, 7, 8]; notes) and to `knowledge-catalog/specifications/support-performance-measurement.feature` (header; two new scenarios). Kept flags: "30 days" is a figure not sourced; the answer scale and business or calendar hours are not yet set; the channel needs evidence (pt5-089), and the code comes back if survey law rules the channel out.
- **pt5-057 (A).** `knowledge-catalog/contracts/customer-discovery-research.md`: the error row for `pt.undecided.research-with-non-customers` (former row 76) is removed, because row 74, `pt.not-permitted.discovery-research-outside-safeguards`, already covers that case; open question 7 changes. `knowledge-catalog/capabilities/customer-discovery-research.md`: open question 6. `tools/operations/customer-discovery-research.yaml`: in `record-research-question` the code is replaced by `pt.not-permitted.discovery-research-outside-safeguards`, and it is removed from `record-discovery-findings`. The law stays evidence item pt5-083.
- **pt5-058.** New operation `pt:operation/customer-discovery-research/record-new-use-consent` (*Proposal*) in `tools/operations/customer-discovery-research.yaml`. It references the Consensus facilitator's record and is shaped like the operation of the same name in `research-privacy-safeguards`. The contract gets a new input row and guarantee 9. The tool-design open question on consent is updated.
- **pt5-061 and pt5-064.** The contract notes in `customer-discovery-research.md` (Rules enforced) and the tool-design open question now say two things. Disposal of discovery material kept in the product research repository is done by `pt:operation/usability-testing/dispose-research-material`. The periods are stated in Records management & retention's retention schedule, and the contract will cite that entry by id once it is written.
- **pt5-063.** `tools/operations/customer-off-boarding.yaml` (note on the output "The call to end the subscription" and on the input "The ending") and `knowledge-catalog/contracts/customer-off-boarding.md` (output row; guarantee 11). Billing's end date travels to `pt:operation/subscription-order-handling/record-subscription-end`, which records the end and never ends the subscription again.
- **P-18 (A) (bss5-067).** `knowledge-catalog/policies/team-decides-service-credits-and-refunds.md` gets new point 11 (draft; no figure), plus a source and a "Where it comes from" line. `knowledge-catalog/capabilities/service-credit-and-refund-decisions.md` gets an Exceptions bullet. `knowledge-catalog/contracts/service-credit-and-refund-decisions.md` gets guarantee 13 and a source. `tools/operations/service-credit-and-refund-decisions.yaml` gets the limit input note. `knowledge-catalog/specifications/service-credit-and-refund-decisions.feature` gets the new scenario "A credit that concerns several products is split by product".
- **pt5-021.** `knowledge-catalog/contracts/customer-onboarding-education-to-devops-data-migration-and-environment.md`, line 81: the row now reads P-18 with `pt.not-ready.unaccepted-environment-period-not-passed`. `pt.undecided.failed-migration-or-unaccepted-setup` is no longer cited there.
- **pt5-018.** `tools/permissions.yaml` (`pt:permission/feedback-collection-and-consolidation/issue-improvement-feedback-evidence`) and `tools/access-capabilities.yaml` (`pt:access/feedback-collection-and-consolidation`, label and description) now have their descriptions and are marked `described: true`. No other TODO entry is this domain's.

## Graph changes needed

- None to roles. `pt:role/consensus-facilitator` and `pt:role/support-specialist` already exist.
- Operations are not graph nodes. Optional, for `pt-prerelease-01`: a typed edge from `pt:capability/support-issue-pattern-capture` to `pt:capability/bundle-indexing-and-competency-testing`. It is not decided by any source, so it is not asked for here.

## Error codes needed

- **Retire, no replacement:** `pt.undecided.satisfaction-gathering-not-agreed` (pt5-056). This domain no longer cites it. It comes back if pt5-089 rules out the channel.
- **Retire, replacement `pt.not-permitted.discovery-research-outside-safeguards`:** `pt.undecided.research-with-non-customers` (pt5-057). This domain no longer cites it in a table or `errors` list.
- **Retire:** `pt.undecided.failed-migration-or-unaccepted-setup` (pt5-021). It remains only in "no longer cited" prose in `customer-onboarding.md` and `customer-environment-and-data-migration.md`.
- **Widen:** `pt.not-ready.rule-review-evidence-not-de-identified` gets the user `pt:catalog/contract/support-issue-pattern-capture` (pt5-055).
- **Keep:** `pt.undecided.credit-or-refund-against-pricing-limit` (pt5-002, bss5-016). It stays until the Management Team sets the dollar cap.

## Context-map links implied

- None new. pt5-055 uses the existing row 134 ("Customer support → Catalog stewardship & change control", Product Team, inside the team), and pt5-063 uses the existing widened row 112. pt5-051 (the Customer Experience ↔ Product Evolution pair in `domain-coupling.dot`) is the cartographer's.

## Other domains' files

- `ontologies/product-team/tools/operations/improvement-outcome-review.yaml`: add the conditional input and the `consumes` entry for `pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued` (pt5-054; `pt-product-evolution`).
- `ontologies/product-team/tools/permissions.yaml` and `access-capabilities.yaml`: the main session runs `generate_tools.py` for the two new permissions, `pt:permission/support-issue-pattern-capture/issue-suspected-catalog-error` and `pt:permission/customer-discovery-research/record-new-use-consent`. In Stage 2 this domain then writes their descriptions. `validate_tools.py` currently reports only those two as missing.
- `ontologies/product-team/knowledge-catalog/contracts/errors.md`: the rows above (steward).

## W rows done and not done

- pt5-018: done (the one TODO permission and the one TODO bundle).
- pt5-021: done.
- pt5-091 (two-boards sweep, this domain's files): done. A grep of every Customer Experience capability, contract, specification, tool design and policy found "The Board" only in decision citations, which are kept. No human-team step goes "to The Board".
- pt5-017: not done here. The generator run is the main session's, and the descriptions follow in Stage 2.
- pt5-012 (retest, graded against the files as they now stand; `competency-questions.md` not edited, to avoid clashing with parallel edits; the steward may copy these lines):
  - `pt-succession-04` (line 1255): still **partly**. `retirement-step-ownership` is retired: the per-customer case and the environment-closure call are done in off-boarding, and every other step in Product retirement execution (contract `customer-off-boarding.md`, error row "step done where it sits"). Still a gap: who carries out off-boarding when the team itself can no longer run its product.
  - `pt-roadmap-01` (line 1493): now **yes**. The `requires` edge from Feedback loop closure to Feedback collection and consolidation exists, the roadmap-outcome row is drawn, and `roadmap-outcome-handover-not-agreed` is retired.
  - `pt-prerelease-01` (lines 2586, 2588): still **no**. There is only `parallel_with` and no typed edge.
  - `pt-catfix-02` (lines 2699, 2700): now **yes** (draft). Support raises a suspected error itself through `issue-suspected-catalog-error` (a Proposal), and Rule correctness review receives it as a signal. Both retired codes are gone from this domain's files.
  - `pt-complaint-01` (line 2792): now **yes** (draft). The measures come from P-39 and their rules from P-27. Complaints are told apart (Customer Experience 5). Both cited codes are retired.
  - `pt-complaint-03` (line 2810): now **yes**. Measurement no longer stops on an undefined measure; only `pt.not-ready.support-records-not-available` can stop it. The other two routes to a customer signal still hold.

## Open points

1. **pt5-055, the operation name.** The settled name `report-suspected-catalog-error` fails the tool check, which has no verb "report". It is written as `issue-suspected-catalog-error` and labelled as a Proposal. The Board or the team must confirm the name. The pt5-055 outcome also asks to "close open question 2 of `support-issue-pattern-capture.md`", but that question is about customer details. It is closed only for suspected catalog errors (de-identified per P-67); for patterns and unanswered questions it stays open.
2. **pt5-064.** The id of Business Support's retention-schedule entry is not yet known, so `customer-discovery-research.md` names `bss:catalog/contract/retention-schedule-management` and says it will cite the entry once it is written. Add the exact id in Stage 2.
3. **pt5-061.** Where discovery material is kept (inside the product research repository or not) is still undecided. If it is kept outside, this domain needs its own disposal operation.
4. **pt5-063.** Off-boarding does not yet list `mgmt:event/non-payment-service-stop/subscription-ended` under `consumes`. Whether that id is used is the Management Team's to define.
5. **Figures not yet set:** the two P-26 minimums; the P-27 answer scale, and whether times count business or calendar hours; the dollar cap (P-03, set at the first operating budget). P-39's 30-day reopen window stays a figure not sourced.
6. **Evidence still needed:** pt5-081, pt5-083 and pt5-089 (research librarian, under E-01 and E-02; states parked by E-03), and the P-26 privacy-law threshold.

## Stage 2

Paths are under `ontologies/product-team/`.

**Rows applied**
- `pt-product-evolution`, pt5-054: `tools/operations/feedback-collection-and-consolidation.yaml` (the `issue-improvement-feedback-evidence` `open_note` and the first `open_questions` item) and `knowledge-catalog/contracts/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md` (Exposed row "Feedback evidence on a delivered improvement") now say Improvement outcome review consumes the event. `improvement-outcome-review.yaml` already lists it under `consumes`. The event id was already accepted in step 1. (applied)
- This domain's own open point 2, pt5-064: the entry id is now known. `knowledge-catalog/contracts/customer-discovery-research.md` (Rules enforced note, and the end of guarantee 8) and the open question on disposal in `tools/operations/customer-discovery-research.yaml` now cite `bss:catalog/capability/retention-schedule-management`, "Research records". (applied)
- `pt-go-to-market`, pt5-063 (off-boarding carries billing's end date to `record-subscription-end` on row 112): already done in step 1. (applied)
- `pt-product-ontology`, pt5-055 (add the suspected-catalog-error operation to `support-issue-pattern-capture.yaml`): already done in step 1 as `issue-suspected-catalog-error` (a *Proposal*), received by `rule-correctness-review/request-rule-review`. It emits no event, so there is no event id for `pt-product-ontology` to consume. (applied)

**Rows not applied**
- `pt-product-evolution`, pt5-054, "drop the Proposed mark on … the operation": (not applied: pt5-054 option A accepts only the event id (`FINAL-SET.md`, `ROUND-2-OUTCOME.md`). The operation id `issue-improvement-feedback-evidence` stays *Proposed*.)
- `bss-data-management-security`, pt5-064 and pt5-065, `research-privacy-safeguards.md` guarantee 4 and open question 5: (not applied: the file belongs to Knowledge acquisition (`pt-product-ontology`), not to this domain. Open question 5 is already marked settled and guarantee 4 already says the team sets no period of its own. Guarantee 4 still repeats the periods and does not cite the entry id. That is for `pt-product-ontology`.)
- `bss-data-management-security`, pt5-064, `usability-testing.md` guarantee 6: (not applied: the file belongs to Product design & UX (`pt-product-development`). Guarantee 6 already cites the entry.)
- My own note, descriptions for the two new permissions (`support-issue-pattern-capture/issue-suspected-catalog-error` and `customer-discovery-research/record-new-use-consent`): (not applied: `generate_tools.py` has not been run, so neither entry exists yet in `tools/permissions.yaml` or `access-capabilities.yaml`.)

**Checks:** `validate_catalog.py` reports 0 errors. `validate_tools.py` reports 2 errors, neither in this domain's files: `bss quote-comparison` and `mgmt break-glass-access-custody` (verb `reassign`).

**Still needed**
- From the main session: run `generate_tools.py`. After that, this domain or the steward writes the two permission descriptions and marks them `described: true`.
- From the Product Team steward: the error-code retirements listed under "Error codes needed" above, which are unchanged.
- Open points 1 and 3 to 6 above are unchanged.

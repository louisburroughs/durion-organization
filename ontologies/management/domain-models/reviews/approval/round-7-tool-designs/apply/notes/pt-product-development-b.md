# Round 7 apply notes: pt-product-development-b

Files edited: 13 of 16 (no change was needed in `product-design-system-upkeep.yaml`, `recovery-exercising.yaml` and `user-experience-design.yaml`). No check could be run; each edited passage was read again.

Decided after the edits: one operation (`pt:operation/recovery-exercising/approve-recovery-result`) and seven events (`design-system-released`, `programme-version-published`, `recovery-results-reported`, `promised-service-levels`, `security-policy-published`, `security-policy-retired`, `vendor-exit-plan-approved`).

One event moved from proposed (my findings) to decided: `pt:event/customer-contract-register/promised-service-levels`. The only *Proposed* part of its contract row is the personal-data cell, which under A5 does not make an event proposed; the fact and when it is available are decided.

A6: I read no operation narrowly in the review. Every operation my findings call "proposed in part" is in the marks as proposed.

## (a) Changes other files need

Error vocabulary (`ontologies/product-team/knowledge-catalog/contracts/errors.md`, and the Business Support vocabulary for the `bss.` code). The record does not give the new status, so no new text is given: each code is only reported as no longer cited by these files.

- `pt.undecided.classification-review-by-compliance`: no longer cited by `product-trade-classification.yaml` (settled, Legal 15).
- `pt.undecided.classification-handback-not-agreed`: no longer cited by `product-trade-classification.yaml` (settled, Q-032).
- `bss.undecided.retention-schedule-handover-message`: no longer cited by `production-ai-agent-oversight.yaml` (The Board, 14 December 2026). Other files may still cite it.
- `pt.undecided.vulnerability-notice-handover-not-agreed`: no longer cited by `secure-coding.yaml`. It stays defined for `live-product-maintenance.yaml`; whether it is still right there is for that file's review.

Assembled files (`ontologies/product-team/tools/permissions.yaml`), not edited:

- `pt:permission/release-deployment/notify-deployment` and `pt:permission/shipped-component-inventory/record-shipped-components`: `on_behalf_of: not_applicable` -> `on_behalf_of: required` when the file is reassembled (A9, below).
- The worklist's seven description rows (`pt-go-to-market-b:100` to `103`, `pt-management-a:70` to `72`) are on Go-to-Market and Management permissions, outside Product Development. None is mine to note; they belong to `pt-go-to-market` and `pt-management`.
- B38: I found no wrong hand-written description for these 16 files' permissions or access capabilities. I searched for settled wording and did not read each description.

Events with no id in the record (no file change):

- The classification back to Compliance (B18) is a decided row of the accepted Management contract with no event. The event id is for `mgmt-risk-compliance`. Open.
- Lessons to Incident practice guidance, the Records management & retention row to SRE, and the vendor failure notice have context-map rows but no contract between domains or event id. Open.

## (b) Stale text in accepted contracts or entries (later work, not changed)

- `ontologies/technical/knowledge-catalog/contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md`, Exposed table: no row for offered agent observability tooling, though `tech:event/agent-action-observability/agent-observability-tooling-offered` cites the contract (B16).
- `ontologies/product-team/knowledge-catalog/contracts/shipped-component-inventory.md`, Error behaviour: the row for `pt.not-ready.shipped-component-inventory-not-generated` is marked *Proposed* while the pre-check shows the code as accepted.
- `ontologies/product-team/knowledge-catalog/contracts/sre-to-enterprise-risk-risk-from-own-ai-agents.md`, Error behaviour: the note "(to narrow to the event report, third open register)" on `pt.undecided.agent-risk-report-content` is still to be carried out.

Stale text in my own tool designs that no findings row covers, left as it is:

- `vendor-data-recovery.yaml`, comment block: "The approver role is a Proposal (accountable role: the Delivery engineer, 9 December 2026)." The operations and open questions now say the approver role is the Delivery engineer.
- `sandbox-environment-provisioning.yaml`, comment block: "no production or customer data is placed in one while the rule is undecided." The rule is settled (Product Development 15).
- `product-design-system-upkeep.yaml`, first input note of `check-design-system-consistency`: "the cross-domain contract's design system row is open (contract open question 1)", while the event `design-system-released` is decided on that contract's row. Not checked against the contract's open questions.

## (c) Rows not applied, or applied with a difference, and why

- `findings/pt-product-development-b.md`, row on `pt:event/customer-contract-register/promised-service-levels` (kind 1): not marked proposed, because A5 overrides the row (see above). The row's kind 2 fix (the `operation:` line) was applied.
- Same file, the two Technical events on `reliability-monitoring.yaml`: their `operation:` still names `record-reliability-review`. The row says the right operation is not plain from the record. Open, unchanged.
- `product-trade-classification.yaml`, open question 1: whether the hand-over emits an event stays an open question (B18); only the wording was changed, as the row gives.
- `production-ai-agent-oversight.yaml`, open question 2: whether a contract between domains now exists for the Records management & retention row needs agreement from `bss-data-management-security`. Open; the text is the row's.
- `shipped-component-inventory/check-component-shipped`: the open point left in its `open_note` is a missing contract between domains (the row to Security operations & incident response), which A3 would move to `open_questions`. It is already in the file's `open_questions`, item 1. I kept `open: true` and the row's exact note text, because the findings row keeps it and the operation is proposed either way (A2: its error row is *Proposed*). For a decision if the script needs `open: false` here.
- B15: none of the 16 realization notes has a row with agreed text; none was changed. The note in `reliability-monitoring.yaml` ("on open telemetry standards") may read as naming a technology; no row gives a replacement text, so it stays. Open.
- B17, B20 to B30, B1 to B8: none names one of these 16 files.
- Flag review (`findings/flags-pt-d.md`): the three rows on these files (`issue-sandbox`, `hand-over-product-material`, `usability-testing` findings) change nothing; the masked output's flag and the findings' flag stay proposals.

B35, applied to seven lines. Where the line did more than say the flags were unreviewed, I kept the rest of the line and replaced only the stale clause:

- Replaced with the review sentence: `post-incident-review.yaml` open question 2 (whole line); `production-ai-agent-oversight.yaml` open question 3 (second half); `production-infrastructure-operation.yaml` open question 5 (second sentence); `usability-testing.yaml`, `record-new-use-consent` open_note (last sentence).
- Reason reworded to "No decision settles this flag; the round 7 review left it a proposal.": `reliability-monitoring.yaml` open question 3; `usability-testing.yaml` open question 2; `vendor-data-recovery.yaml`, the input note on vendor-held data and open question 4.

A9, two operations fixed beyond the named three. Both had `ai_agent: unattended` with `on_behalf_of: not_applicable`, and I found no recorded exception under rule 9 of the runtime-access policy (`ontologies/business-support/knowledge-catalog/policies/runtime-access-to-a-published-ontology.md`):

- `pt:operation/release-deployment/notify-deployment`: `on_behalf_of: not_applicable` -> `on_behalf_of: required`.
- `pt:operation/shipped-component-inventory/record-shipped-components`: `on_behalf_of: not_applicable` -> `on_behalf_of: required`.

Both run inside a pipeline with no person present. Rule 8 names automated system processes as the kind of case an exception is for, so Security policy & risk may want to record one for each; until then the value follows A9. The first is an operation of kind event; I could not run the tool check to confirm it accepts `required` there.

## (d) `open: true` set to `false`

- `pt:operation/product-trade-classification/hand-over-classification`: Q-032 (the Management contract governs the whole row, including the classification back) and Legal 15 (Compliance records the classification as given). Still proposed: precondition 3 is *Proposed* and its remaining code is draft.
- `pt:operation/product-trade-classification/read-classification`: Q-032. Still proposed: guarantee 2 is *Proposed* and its two codes are draft.

No other `open` value was changed.

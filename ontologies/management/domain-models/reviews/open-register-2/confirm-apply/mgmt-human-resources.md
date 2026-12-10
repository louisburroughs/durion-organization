---
id: mgmt:domain-model/review/open-register-2/confirm-apply/mgmt-human-resources
status: draft
owner: Management Team (Human Resources)
---

# Confirm-apply notes: `mgmt-human-resources` (Step 2, 10 December 2026)

Carries The Board's confirmations of 10 December 2026 ([`../CONFIRMATIONS.md`](../CONFIRMATIONS.md)) into the files of capabilities `part_of` a Human Resources subdomain (Talent acquisition, Talent retention, Organizational well-being, Payroll & benefits, Employment & separation), under [`BRIEF.md`](BRIEF.md) Step 2. Points touching this domain: 1, 2, 3, 16, 20 and 23. Points 5, 9, 10, 13, 14 and 19 change no Human Resources file. Point 15: none of its codes is cited by a Human Resources file (searched 10 December 2026), so nothing is replaced here. No graph, `errors.md`, glossary, domain map, context map or generated file was edited. Nothing here holds personal data. Governance is named as a Management subdomain throughout.

## Changed

| Point | File | Change |
| --- | --- | --- |
| 1 | `ontologies/management/knowledge-catalog/capabilities/new-hire-intake.md` | Exceptions: the "points to confirm" sentence replaced by Confirmation 1: the Management Team states the need, describes the role, screens and proposes candidates and gives its view by consensus; the board chooses and appoints (Governance); the appointee joins through the usual intake; no context-map row yet from Governance to Talent acquisition; to be checked against the founding documents. |
| 1 | `ontologies/management/knowledge-catalog/contracts/new-hire-intake.md` | Guarantee 10 reworded to the same effect; "point to confirm" removed. |
| 1 | `ontologies/management/knowledge-catalog/specifications/new-hire-intake.feature` | Comment updated; scenario "A founder is not hired; the board appoints a successor CEO or CTO" restated with the team's steps and view by consensus; new scenario "An appointed successor CEO or CTO joins through the usual intake" (+1 scenario). |
| 1 | `ontologies/management/tools/operations/new-hire-intake.yaml` | `record-selected-hire` `when_not_to_use` reworded to Confirmation 1; open question added on the missing Governance to Talent acquisition row. |
| 2 | `ontologies/management/knowledge-catalog/contracts/termination-decision.md` | Error row `mgmt.not-ready.original-tmlu-not-obtained`: Governance receives the original from the member's own team once the case starts and the person covering the governance role stores it. Rules enforced: names `mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance` and Confirmation 2. Links: names the existing cross-domain contract `governance-to-employment-separation-original-tmlus` (the text said none was written). |
| 2, 23 | `ontologies/management/tools/operations/termination-decision.yaml` | New `events` block: consumes `mgmt:event/tmlu-procedure-stewardship/original-tmlu-supplied` (Governance's own id) under `governance-to-employment-separation-original-tmlus`, on `record-termination-decision`. `request-original-tmlu` open note and the stale "no event" open question reworded. |
| 3 | `ontologies/management/knowledge-catalog/policies/hiring-within-corporate-procedures.md` | New numbered point 6 "A team's budget-check result binds the vacancy" (text of the invariant entry); footnote 5 cites pt2-024, Board answer 5 and Confirmation 3; `graph_nodes` gains `mgmt:capability/common-operating-budget-planning`; sources gain that contract, FINAL-SET (pt2-024) and CONFIRMATIONS (3); the invariant's open question (where results are recorded, how long "fits" stands; Proposal kept as a Proposal) moved into Open questions. Classification stays `application-policy`. |
| 16 | `ontologies/management/knowledge-catalog/contracts/people-strategy.md`; `tools/operations/people-strategy.yaml` | `mgmt.undecided.people-strategy-reach-over-teams` row removed (guarantee 5 already states Human Resources 15); open question 5 notes the settlement; removed from the `errors` lists of `record-strategy-draft` and `propose-strategy-for-agreement`. |
| 16 | `ontologies/management/knowledge-catalog/contracts/time-recording.md`; `tools/operations/time-recording.yaml` | `mgmt.undecided.time-recording-coverage` row removed (guarantee 6 already says every employee); opening paragraph and open question 1 updated; removed from the `errors` lists of `record-time-worked` and `hand-over-time-worked-for-pay-period`. |
| 16 | `ontologies/management/knowledge-catalog/contracts/corrective-outcome-decisions.md`; `tools/operations/corrective-outcome-decisions.yaml` | `mgmt.undecided.corrective-outcome-decider` row replaced by `mgmt.not-permitted.outcome-decided-by-investigator` (new; guarantee 7, Human Resources 5); opening paragraph and open question 1 updated (which role decides stays a role question); `record-corrective-outcome` `errors` list changed the same way. |
| 16 | `ontologies/management/knowledge-catalog/contracts/retention-risk-review.md`; `tools/operations/retention-risk-review.yaml`; `capabilities/retention-risk-review.md` | `mgmt.undecided.individual-or-aggregate-outcome` row removed: the report of ready members long unselected counts and names nobody (Human Resources 9; Technical Talent Development 5). The input row's personal-data column set to "no"; the first output's note narrowed to exit feedback; open question 2 and entry open question 2 closed; tool input `personal_data: false` with note; code removed from `propose-retention-risk-review`. |
| 16 | `ontologies/management/knowledge-catalog/contracts/advancement-outcome-intake.md`; `tools/operations/advancement-outcome-intake.yaml` | `mgmt.undecided.outcome-effect-on-role-and-pay` row replaced by `mgmt.not-ready.role-after-move-not-stated` (new; Human Resources 10 settles that pay changes only if the role does; a move that does not state the role waits for it); the skills-level mapping question stays entry open question 2. Both `errors` lists changed the same way. Links name the Technical cross-domain contract (the text said none existed). |
| 16 | `ontologies/management/knowledge-catalog/contracts/aggregate-people-risk-reporting.md`; `tools/operations/aggregate-people-risk-reporting.yaml`; `capabilities/aggregate-people-risk-reporting.md` | `mgmt.undecided.team-people-risk-signal-route` row replaced by `mgmt.not-permitted.people-risk-signal-outside-its-route` (new): a team's own people risk reaches Enterprise risk only in its own approved report per cycle (Risk & Compliance 5 and 7); a Technical Team outcome report goes to advancement outcome intake and arrives here only in Talent retention's aggregate trends (Human Resources 9). Input row "A team's own people-risk signal" removed; open question 3 and entry open questions 4 and 5 closed; `propose-people-risk-report` `errors` list and open note changed. |
| 16 (kept) | `ontologies/management/knowledge-catalog/contracts/workplace-health-and-safety.md` | Accommodation row's next step and open question 5 say accommodation sits in Organizational well-being (Human Resources 16) but no capability covers it, so the code is kept; open question 5 also records why `health-and-safety-aggregation-level` is kept. |
| 16 (kept) | `ontologies/management/tools/operations/leave-administration.yaml` | `record-leave` open note: what the team is told of *ordinary* leave stays open; long absence and return settled (Human Resources 16, guarantee 7). |
| 20 | `ontologies/management/knowledge-catalog/contracts/corrective-outcome-decisions.md` | Input row "Findings of an outside fraud investigation" notes Employment & separation as a reader of the findings for whom Confirmation 20 has a row drawn; source CONFIRMATIONS (16, 20) added. |
| 23 | `ontologies/management/tools/operations/new-hire-intake.yaml` | Consumed event id changed from `mgmt:event/new-hire-intake/selected-hire-handed-over` to the Product Team's emitted `pt:event/member-selection-and-hiring/selected-hire-handed-over` (same contract); open question added. |
| 23 | `ontologies/management/tools/operations/offboarding.yaml` | New `events` block on `record-departure`: consumes `pt:event/member-departure-handling/team-members-resignation`, `bss:event/resignation-receipt/team-members-resignation`, `tech:event/membership-change-handling/team-members-resignation` and `mgmt:event/member-resignation-intake/management-team-members-resignation`, each under its team's existing cross-domain contract. Stale "no event is defined" open question replaced. |
| 23 | `ontologies/management/tools/operations/bonus-payout.yaml` | New `events` block: `record-bonus-allocations` consumes `pt:event/bonus-structure-design/bonus-allocations-agreed` under `pt:catalog/contract/profit-participation-allocation-to-payroll-benefits-bonus-allocations`; stale open question replaced. |
| 23 | `ontologies/management/tools/operations/advancement-outcome-intake.yaml` | New `events` block: `record-outcome` consumes `tech:event/advancement-and-transfer-reporting/advancement-or-transfer-outcome-reported` under the Technical cross-domain contract (as the Technical design asks); stale open question replaced. |

The validators were not run from this pass (no shell); the main session runs them after Step 3. The three new codes and the four foreign event ids above need the stewards' rows before `validate_tools.py` and `validate_catalog.py` pass cleanly.

### Point 16: verdict on each code the lists give to this agent

Confirmed (retire):

| Code | Decision | Files changed here |
| --- | --- | --- |
| `mgmt.undecided.payroll-tax-registration-in-new-state` | Human Resources 7 (as amended); `payroll-tax-withholding` guarantee 4 already carries it | none (errors.md only) |
| `mgmt.undecided.people-strategy-reach-over-teams` | Human Resources 15 | people-strategy contract and tool design |
| `mgmt.undecided.workforce-facts-for-benefits-design` | Human Resources 17 | none (already "no longer used") |
| `mgmt.undecided.workforce-needs-exceed-funding-envelopes` | Human Resources 15 | none (errors.md only) |
| `mgmt.undecided.competencies-and-technical-skills-framework` | Human Resources 12 (competencies prevail) | none (prose only). Whether the Management Team must agree the skills framework stays Technical entry open question 1; needs agreement from `tech-talent-development` |
| `mgmt.undecided.bonus-allocation-checks-not-defined` | Human Resources 13 | none (already "no longer used") |
| `mgmt.undecided.loaded-rate-and-current-employees-pay` | Human Resources 11; mgmt-067 | none (already "no longer used") |
| `mgmt.undecided.individual-or-aggregate-outcome` | Human Resources 9; Technical Talent Development 5 | retention-risk-review contract, entry, tool design |
| `mgmt.undecided.move-between-teams-not-a-technical-team-outcome` | Human Resources 10 | none (already "no longer used") |
| `mgmt.undecided.outcome-effect-on-role-and-pay` | Human Resources 10 | advancement-outcome-intake contract, tool design (replaced) |
| `mgmt.undecided.termination-decider-not-named` | domain map DfR "Who decides a termination?"; Human Resources 1; `termination-decision` guarantee 7 | none (errors.md only) |
| `mgmt.undecided.corrective-outcome-decider` | Human Resources 5 (investigator or someone else); which role is a role question | corrective-outcome-decisions contract, tool design (replaced) |
| `mgmt.undecided.time-recording-coverage` | Human Resources 7 (as amended) | time-recording contract, tool design |
| `mgmt.undecided.incident-facts-identifying-a-person` | Human Resources 16; Risk & Compliance 7 | none here; still cited by the Compliance to Organizational well-being cross-domain contract (Other domains' files) |
| `mgmt.undecided.engagement-signals-shared-within-human-resources` | Human Resources 17 | none (already "no longer used") |
| `mgmt.undecided.team-people-risk-signal-route` | Risk & Compliance 5 and 7; Human Resources 9 | aggregate-people-risk-reporting contract, entry, tool design (replaced); still cited by `key-person-dependency-management` (Other domains' files) |
| `mgmt.undecided.original-tmlu-custody-transfer` | Confirmation 2 (B); mgmt2-065 | none here (cited only in Governance's files and the Governance-owned cross-domain contract; `mgmt-strategy-governance` changes them) |

Rejected (kept open; moved to doubtful):

| Code | Why the match is not enough |
| --- | --- |
| `mgmt.undecided.withholding-facts-not-given` | The contract row covers a missing fact *other than* the federal certificate (state facts); Human Resources 7 places only the federal default. What applies under state law is evidence not in the RAG. |
| `mgmt.undecided.pay-and-reward-discretion` | Human Resources 11 (one published rate) settles a rate above the published rate (already `mgmt.declined.pay-outside-published-rates`), but not a reward that is not base pay (contract open question 1), and "a rate between published rates" turns on `published-rate-form`, itself doubtful. |
| `mgmt.undecided.new-role-request` | Human Resources 12 settles that a team may request and the Management Team decides; the contract row is about the parts it leaves open: how fast the request is answered and how "fits" is judged. |
| `mgmt.undecided.absence-notice-to-team` | Human Resources 16 settles the notice of a long absence and the return; the `leave-administration` row is about ordinary leave, which no decision covers. Kept, narrowed (Error codes needed). |
| `mgmt.undecided.engagement-measurement-method` | Human Resources 17 settles anonymous surveys and aggregate sharing; the row asks what the survey asks, of whom and how often, which is not decided. |
| `mgmt.undecided.workplace-accommodation-request` | Human Resources 16 places accommodation in Organizational well-being; no capability there covers it (no graph node), so a request still has nowhere to go. |
| `mgmt.undecided.health-and-safety-aggregation-level` | Risk & Compliance 7 settles what happens to a too-small group (merged or withheld, reason given); the size below which a group is too small is not decided. Same footing as the steward's doubtful `well-being-aggregation-level` and `engagement-signal-aggregation-level`. |
| `mgmt.undecided.people-risk-aggregation-level` | Same reason as above; cited by `aggregate-people-risk-reporting`, `retention-risk-review` and the Organizational well-being to Enterprise risk contract, all unchanged. |

Doubtful list: every code the steward put there for this agent (`hire-outside-procedures-budget-or-rate`, `offer-authority-not-named`, `signing-authority-not-named`, `affected-people-criteria`, `benefits-adviser-not-defined`, `redeployment-before-separation`, `staffing-intentions-collection`, `bonus-allocation-exceeds-bonus-portion`, `bonus-corporate-rules-not-defined`, `published-rate-form`, `access-revocation-before-telling`, `leaver-signal-not-defined`, `outplacement-eligibility-and-scope`, `well-being-aggregation-level`, `well-being-support-recipients-and-content`, `developing-employee-proposal-and-consent`, `placement-effect-on-record-and-pay`, `exit-feedback-aggregation`, `exit-feedback-to-a-team`, `no-return-from-long-absence`, `outcome-decider-named-in-complaint`, `engagement-signal-aggregation-level`, `engagement-signals-to-a-team`) stays open: I agree with the steward's reason for each and found no decision that settles one.

## Graph changes needed

All in `ontologies/management/knowledge-graph/graph.yaml`.

| Point | Change |
| --- | --- |
| 3 | Remove node `mgmt:invariant/budget-check-result-binds-the-vacancy` (type `Rule`) and its edge `mgmt:capability/common-operating-budget-planning` `governed_by` it; add edge `mgmt:capability/common-operating-budget-planning` `governed_by` `mgmt:policy/hiring-within-corporate-procedures`, `props.basis: "ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (3)"`. |
| 16 | `mgmt:journey/mgmt-key-person-dependency` stage 5 gap (a team's people-risk signal) and `tech:journey/advancement-and-transfer-reporting` stage 2 gap (individual or aggregate): both are settled by Risk & Compliance 5 and 7, Human Resources 9 and Talent Development 5; the steward may remove or reword them (the Technical gap is the Technical steward's). |

## Error codes needed

In `ontologies/management/knowledge-catalog/contracts/errors.md` (Management steward).

| Code | Action |
| --- | --- |
| retire `mgmt.undecided.payroll-tax-registration-in-new-state` | Human Resources 7 (as amended) |
| retire `mgmt.undecided.people-strategy-reach-over-teams` | Human Resources 15 |
| retire `mgmt.undecided.workforce-facts-for-benefits-design` | Human Resources 17 |
| retire `mgmt.undecided.workforce-needs-exceed-funding-envelopes` | Human Resources 15 |
| retire `mgmt.undecided.competencies-and-technical-skills-framework` | Human Resources 12; needs agreement from `tech-talent-development` |
| retire `mgmt.undecided.bonus-allocation-checks-not-defined` | Human Resources 13 |
| retire `mgmt.undecided.loaded-rate-and-current-employees-pay` | Human Resources 11; mgmt-067 |
| retire `mgmt.undecided.individual-or-aggregate-outcome` | Human Resources 9; Technical Talent Development 5 |
| retire `mgmt.undecided.move-between-teams-not-a-technical-team-outcome` | Human Resources 10 |
| retire `mgmt.undecided.outcome-effect-on-role-and-pay` | Human Resources 10; replaced by `mgmt.not-ready.role-after-move-not-stated` |
| retire `mgmt.undecided.termination-decider-not-named` | domain map DfR "Who decides a termination?"; Human Resources 1 |
| retire `mgmt.undecided.corrective-outcome-decider` | Human Resources 5; replaced by `mgmt.not-permitted.outcome-decided-by-investigator` |
| retire `mgmt.undecided.time-recording-coverage` | Human Resources 7 (as amended) |
| retire `mgmt.undecided.incident-facts-identifying-a-person` | Human Resources 16; Risk & Compliance 7; once the Compliance to Organizational well-being contract stops citing it |
| retire `mgmt.undecided.engagement-signals-shared-within-human-resources` | Human Resources 17 |
| retire `mgmt.undecided.team-people-risk-signal-route` | Risk & Compliance 5 and 7; Human Resources 9; replaced by `mgmt.not-permitted.people-risk-signal-outside-its-route`; once `key-person-dependency-management` stops citing it |
| retire `mgmt.undecided.original-tmlu-custody-transfer` | Confirmation 2; once Governance's files stop citing it |
| add `mgmt.not-permitted.outcome-decided-by-investigator` | Meaning: an outcome of a complaint not about a Management Team member is to be recorded as decided by the person who investigated it; no outcome is recorded. Raised by `mgmt:catalog/contract/corrective-outcome-decisions`. Next step: put the findings to someone other than the investigator. Retry: after change. Source: steward survey Human Resources 5; contract guarantee 7. |
| add `mgmt.not-permitted.people-risk-signal-outside-its-route` | Meaning: a team's own people-risk signal, or a Technical Team outcome report, is offered to aggregate people-risk reporting; nothing is taken in. Raised by `mgmt:catalog/contract/aggregate-people-risk-reporting`. Next step: the team sends its people risk in its own approved report to Enterprise risk; a Technical Team outcome goes to advancement outcome intake. Retry: after change. Source: Risk & Compliance 5 and 7; Human Resources 9. |
| add `mgmt.not-ready.role-after-move-not-stated` | Meaning: an agreed move between teams reaches intake without the published role the employee holds after it; the move is not completed at intake and no pay change is passed on. Raised by `mgmt:catalog/contract/advancement-outcome-intake`. Next step: ask the source for the role. Retry: after change. Source: Human Resources 10; contract guarantee 6. |
| reword `mgmt.undecided.absence-notice-to-team` | Narrow the meaning to ordinary leave: "What a member's team is told of ordinary leave, by whom or when, is asked; nothing about the person's leave is passed to the team. The notice of a long absence and of the return is settled (Human Resources 16)." |
| reword `mgmt.undecided.workplace-accommodation-request` | "... accommodation sits in Organizational well-being (Human Resources 16), but no capability there covers it ..." |

## Context-map links implied

| Point | Row |
| --- | --- |
| 1 | Governance to Talent acquisition: the board's appointment of a successor CEO or CTO, for the appointee's new-hire intake (Confirmation 1). No row exists; the decision implies one, but names no exact row text, so it is listed for the cartographer and the steward, not drawn here. |
| 20 | Employment & separation as a reader of the fraud findings: the cartographer's row of Confirmation 20 (from Compliance, the existing mgmt2-022 row, or a new one). `corrective-outcome-decisions` reads it as its second input. |

## Domain map

None.

## Other domains' files

| Point | File | Row |
| --- | --- | --- |
| 3 | `ontologies/management/knowledge-catalog/invariants/budget-check-result-binds-the-vacancy.md` (and `invariants/index.md`, regenerated) | Remove the entry (Confirmation 3); its text is now point 6 of `hiring-within-corporate-procedures`. Steward. |
| 3 | `ontologies/management/knowledge-catalog/contracts/common-operating-budget-planning.md`, `capabilities/common-operating-budget-planning.md` | Repoint citations of the invariant to `mgmt:catalog/policy/hiring-within-corporate-procedures` point 6. Owner of the common slot (steward or `mgmt-team-management`). |
| 16 | `ontologies/management/knowledge-catalog/contracts/compliance-to-organizational-well-being-health-and-safety-obligations.md` (line 86) | Stop citing `mgmt.undecided.incident-facts-identifying-a-person`: the decided rule is that nothing identifying a person passes (Risk & Compliance 7); the row could be `mgmt.not-permitted.individual-health-and-safety-data-requested` (already defined). `mgmt-risk-compliance` (provider side); needs agreement from `mgmt-human-resources`, given. |
| 16 | `ontologies/management/knowledge-catalog/contracts/key-person-dependency-management.md` (line 79), `capabilities/key-person-dependency-management.md` (open question 3), `tools/operations/key-person-dependency-management.yaml` | Replace `mgmt.undecided.team-people-risk-signal-route`: the Management Team's aggregate people-risk signal goes in its own approved team report to Enterprise risk (Risk & Compliance 5). `mgmt-team-management`. |
| 16 | `ontologies/management/knowledge-catalog/contracts/responsibility-deputy-cover.md` (line 87), `capabilities/responsibility-deputy-cover.md` (open question 1) | The notice of a long absence is settled (Human Resources 16; `leave-administration` guarantee 7); stop citing `mgmt.undecided.absence-notice-to-team`, which now covers ordinary leave only. `mgmt-team-management`. |
| 16 | `ontologies/product-team/knowledge-catalog/contracts/long-absence-cover.md` (line 110) | Same: `leave-administration` guarantee 7 now promises the notice of a long absence and the return; the `precedes` reason can drop the code. `pt-management`. |
| 16 | `ontologies/technical/knowledge-catalog/contracts/technical-skills-framework.md`, `advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes.md` | Agreement given from this side: `mgmt.undecided.competencies-and-technical-skills-framework` and `mgmt.undecided.individual-or-aggregate-outcome` are retired. `tech-talent-development`. |
| 2 | `ontologies/management/knowledge-catalog/contracts/tmlu-procedure-stewardship.md`, `tools/operations/tmlu-procedure-stewardship.yaml`, `governance-to-employment-separation-original-tmlus.md` | Remove `mgmt.undecided.original-tmlu-custody-transfer` (Confirmation 2). The cross-domain contract already carries Confirmation 2 in its error table. `mgmt-strategy-governance`. |
| 23 | `ontologies/management/tools/operations/enterprise-risk-register.yaml` | Consume `mgmt:event/aggregate-people-risk-reporting/aggregate-people-risk-reported` under `organizational-well-being-to-enterprise-risk-aggregate-people-risk` (that contract names `enterprise-risk-register` as receiver). `mgmt-risk-compliance`. |
| 23 | Enterprise risk's tool design (candidate `insurance-programme-management.yaml`; the contract `enterprise-risk-to-talent-acquisition-conditions-required` says no source capability clearly is) | Emit the condition that insurers or the risk position require. Until the emitting capability is named, the consumed id in `conditions-of-employment-publication.yaml` (`mgmt:event/conditions-of-employment-publication/condition-required-by-insurer-or-risk-position`) names the consumer, not the owner; it is renamed to the emitter's id once `mgmt-risk-compliance` names one. |
| 23 | `ontologies/product-team/tools/operations/member-selection-and-hiring.yaml` | Consume `mgmt:event/hiring-procedures/hiring-procedures-published`, `mgmt:event/role-and-pay-frameworks/roles-and-rates-published`, `mgmt:event/conditions-of-employment-publication/conditions-published`, `mgmt:event/new-hire-intake/hire-approved` and `mgmt:event/new-hire-intake/hire-declined-on-condition`, all under `talent-acquisition-to-membership-hiring-procedures-and-hires`. Its open question 1 says it waits for these ids; they exist. `pt-management`. |
| 23 | `ontologies/product-team/tools/operations/new-member-onboarding.yaml` | Turn the note naming `mgmt:event/new-hire-intake/employee-handed-back` into a consuming `events` entry on `record-member-arrival`. `pt-management`. |
| 23 | `ontologies/business-support/tools/operations/` (People practice training & materials; the capability that receives the frameworks) | Consume `mgmt:event/role-and-pay-frameworks/frameworks-published-for-training` under `talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks`. `bss-people-enablement`. |
| 23 | `ontologies/technical/tools/operations/new-hire-onboarding.yaml` (receiver named by the contract) or `placed-person-admission.yaml` | Consume `mgmt:event/technical-team-placement/person-placed` under `talent-acquisition-to-onboarding-capability-assessment-placed-people`; `graduate-intake.yaml` says only "named as an input fact". Which Technical capability consumes it is for `tech-talent-development`. |
| 23 | `ontologies/management/tools/operations/tmlu-procedure-stewardship.yaml` | No change needed: its emitted `original-tmlu-supplied` now has a consumer (`termination-decision.yaml`). For `mgmt-strategy-governance` to note. |
| 23 | `ontologies/management/tools/operations/member-resignation-intake.yaml`; the Product Team, Business Support and Technical resignation designs; `product-team/tools/operations/bonus-structure-design.yaml`; `technical/tools/operations/advancement-and-transfer-reporting.yaml` | No change needed: their emitted events now have a consumer in Human Resources (`offboarding`, `bonus-payout`, `advancement-outcome-intake`). The Technical design's open question asking for this can be closed (`tech-talent-development`). |

## Open points

| Point | Item |
| --- | --- |
| 1 | No context-map row carries the board's appointment of a successor CEO or CTO from Governance to Talent acquisition, so no event is written for it; to be checked against the founding documents once they are in the RAG. |
| 16 | The eight codes rejected above stay `undecided`; they need policy content (aggregation size, survey content, ordinary-leave notice, state withholding law, reward beyond base pay, request speed) or a capability (accommodation), not a decision already recorded. |
| 16 | Which role decides a corrective outcome is a role question (Management domain map open question 13); the new `not-permitted` code covers only the investigator. |
| 16 | How a Technical Team skills level maps to a published role (`advancement-outcome-intake` entry, open question 2) has no code; a move missing the role now raises `mgmt.not-ready.role-after-move-not-stated`. |
| 20 | Whether the Employment & separation reader row of Confirmation 20 also carries findings of the main-branch investigation (`mgmt:capability/financial-fraud-investigation`, Accounting & financial reporting), or only the outside investigator's, is not stated (mgmt2-033). |
| 23 | `mgmt:event/conditions-of-employment-publication/condition-required-by-insurer-or-risk-position` stays consumed with no emitter until `mgmt-risk-compliance` names the emitting capability. |
| 23 | The consumed `pt:`, `bss:` and `tech:` event ids now in Management tool designs are the emitters' own ids; whether `validate_tools.py` mirrors them as intended is to be checked when the main session runs it. |

## Proposals for The Board

None: points 8 and 21 are not this agent's (they are for `pt-finance`, `pt-product-development` and `mgmt-shared-operations`).

---
id: mgmt:domain-model/review/open-register-2/confirm-apply/bss-people-enablement
status: draft
owner: Management Team (Governance)
---

# Carrying through The Board's confirmations of 10 December 2026: bss-people-enablement

Step 2 of [`BRIEF.md`](BRIEF.md), for People Enablement only (People-practice training & materials, Candidate screening support, Recruiting partner sourcing). Read: [`../CONFIRMATIONS.md`](../CONFIRMATIONS.md), [`../LEFT-OPEN.md`](../LEFT-OPEN.md), the four `lists-*.md` files, and this agent's earlier notes [`../apply/bss-people-enablement.md`](../apply/bss-people-enablement.md).

The only confirmation that changes People Enablement files is **point 13** (B: the additions beyond the decision text go). Points 1, 2, 3, 5, 9, 10, 14, 19 and 20 touch no People Enablement file. **Point 15**: no People Enablement contract, specification, entry or tool design cites any code the point names (checked by search, and as the Business Support list 2 states). **Point 16**: one settled code is confirmed and seven doubtful codes stay open. **Point 23**: six warnings; none can be fixed in this domain's files alone. Points 8 and 21 are not this agent's, so there are no Proposals. No shell: no validator or generator was run. Paths are under `ontologies/business-support/` unless they say otherwise.

**How point 13 was read.** The answer removes "the three added scenarios and the `bss.not-ready.materials-release-under-revision` notice rows". The notice rows are the error-behaviour rows in the three contracts. What the decision text of bss2-047 itself states stays: the code is a notice, not a refusal, on every read of a marked release; the read succeeds and returns the release with its mark; `read-current-materials` in both tool designs lists the code as a notice; the `errors.md` row has Retry "no". So the tool designs are not changed, and the guarantees keep the decision's words without their pointer to a removed scenario. Also kept, because the decision text of bss2-040 and bss2-042 states them: the reworded gap scenario ("names no member and is not measured against any member's assessed need"), the line in the Technical scenario that feedback on a member's own development stays in the Technical Team, and the feedback contract's input from Mentoring & skill growth.

## Changed

| Point | File | What changed |
| --- | --- | --- |
| 13 | `knowledge-catalog/specifications/hiring-and-interviewing-training.feature` | Scenario "A release under revision is read with a notice, not refused" removed (9 scenarios left). |
| 13 | `knowledge-catalog/specifications/onboarding-and-feedback-materials.feature` | Scenario "A release under revision is read with a notice, not refused" removed (8 scenarios left). |
| 13 | `knowledge-catalog/specifications/people-practice-materials-feedback.feature` | Scenario "The Technical Team's aggregated feedback on the materials is received" removed (6 scenarios left). The gap scenario and the Technical Team scenario keep the decision's wording. |
| 13 | `knowledge-catalog/contracts/hiring-and-interviewing-training.md` | Error-behaviour row for `bss.not-ready.materials-release-under-revision` removed. Guarantee 6 keeps the decision's words with no scenario pointer: the read succeeds, returns the release with its mark, and the code is a notice, not a refusal (bss2-047). Open question 5 now points to guarantee 6 and the tool design and says that no error row is written (point 13). |
| 13 | `knowledge-catalog/contracts/onboarding-and-feedback-materials.md` | The same three changes (guarantee 7, open question 4). |
| 13 | `knowledge-catalog/contracts/people-practice-training-materials-to-membership-hiring-training.md` | Error-behaviour row for the code removed. Open question 3 states bss2-047 (the read is not refused; the release comes with its mark, as Exposed shows, and the notice is listed on `read-current-materials`) and point 13. |
| 13 | `knowledge-catalog/contracts/people-practice-materials-feedback.md` | Guarantee 1 no longer cites the removed scenario. The Technical Team's aggregated report rests on bss2-042, with no scenario of its own. |

Not changed, deliberately: both tool designs' `read-current-materials` (the decision text names them); the capability entries `hiring-and-interviewing-training.md` (open question 5) and `onboarding-and-feedback-materials.md` (open question 4), which state only the decision text; and `tools/operations/people-practice-materials-feedback.yaml`.

## Graph changes needed

None. Scenario counts in any totals (CLAUDE.md "Known gaps", review READMEs) drop by 3; that is for the main session.

## Error codes needed

| Point | Team | Code | What is needed |
| --- | --- | --- | --- |
| 16 | Business Support | `bss.undecided.outside-training-adoption-decision` | **Confirmed. Retire** under steward survey People Enablement 9 ("The people-practice trainer role decides fit and buys from the Business Support Team's agreed budget within the Management Team's limits"). No contract or tool design cites it. The entry `external-training-programme-sourcing` (open question 2) and its contract (guarantee 8, open question 2) already state the decision. Replacement: none. The only remaining mention is in `domain-models/competency-questions.md` (history; for the steward to annotate). |
| 13 | Business Support | `bss.not-ready.materials-release-under-revision` | Keep the row as it is: notice, Retry "no", and the caller-next text of bss2-047. Change "Used in" from the three contracts to the tool designs that list it: `bss:tools/operations/hiring-and-interviewing-training` and `bss:tools/operations/onboarding-and-feedback-materials` (`read-current-materials`). Add the source "second open register, points confirmed, point 13: no error-behaviour row in a contract". If the `errors.md` format allows only contract ids in "Used in", write "none (a notice listed on `read-current-materials` only; point 13)". |

Point 16 doubtful codes owned by this agent. All stay open, as the steward's list 1b has them. None is retired, and no file changes.

| Code | Steward's nearest decision | This agent's view |
| --- | --- | --- |
| `bss.undecided.screening-criteria` | Team Management 2 | **Stays open.** The decision settles that criteria are checked against the published hiring practices and US federal equal-employment rules before screening starts, by the screening role. It does not settle who sets the criteria or how. The `errors.md` meaning ("no rule says how they are set or checked") could be narrowed to "set" only. That wording is for the steward; the code is not retired. |
| `bss.undecided.applicant-record-access-rules` | People Enablement 2 | **Stays open.** The decision says who holds the record, not who else may see it. That is policy content of `access-follows-access-policy` (with `bss-data-management-security`). |
| `bss.undecided.candidate-privacy-requirements` | People Enablement 18 | **Stays open.** The decision says the requirements are a separate publication by Privacy & data protection; their content is not written. This agent shares the code with `bss-data-management-security`. |
| `bss.undecided.intake-without-screening-request` | Team Management 1 | **Stays open.** The decision covers only the Business Support Team's own roles (the `errors.md` meaning already says so). Another team's unrequested application is not covered. |
| `bss.undecided.changed-obligation-content-for-materials` | People Enablement 3 | **Stays open, narrowed.** People Enablement 3 settles the route (register read directly, explanation on request), so the clause "nor how Legal's explanation reaches People-practice training & materials" in the `errors.md` meaning is answered and can be dropped by the steward. What the materials must state after a change is not decided; that is evidence (US federal and state law, the states not listed; Canada after). The contract row already has the narrowed wording. |
| `bss.undecided.materials-revised-during-use` | People Enablement 5; point 13 | **Stays open.** The "under revision" mark and the notice say a release is being revised. Neither says which release applies to a team that is mid-training or mid-onboarding. |
| `bss.undecided.vendor-check-required` | People Enablement 10 (and Data Management & Security 12) | **Stays open.** People Enablement 10 makes the checks conditions of engaging a recruiting partner that handles personal data, and a changed requirement starts a re-check. Data Management & Security 12 puts the checks before the team's choice. Neither says whether a re-check is needed before a renewal, or whether adapting a training provider's programme may start before the provider's check. Whether Data Management & Security 12 puts the check before the trainer's fit judgment, which is the adoption decision (People Enablement 9), is a reading this agent does not make. It would change the stage order of external training programme sourcing (fit at stage 2, checks at stage 3; entry `external-training-programme-sourcing`). Shared with `bss-procurement-advisory` (`renewal-and-exit-advice` also cites the code). |

For codes owned by other domains that rest on this domain's decisions: this agent agrees that People Enablement 5 settles `bss.undecided.listing-change-notice-message` and `bss.undecided.materials-publication-and-versioning` (list 1, rows 7 and 8, `bss-service-management`), People Enablement 4 settles `bss.undecided.privacy-check-of-materials` (row 9, `bss-data-management-security`), People Enablement 6 with bss2-040 settles `bss.undecided.screener-feedback-collection` (row 10, `bss-service-management`), and People Enablement 2 settles `bss.undecided.applicant-record-in-restricted-repository` (row 66, `bss-data-management-security`). Confirming and retiring them is the owners' work.

## Context-map links implied

None new. The row from bss2-042 (Technical Mentoring & skill growth to People-practice training & materials, aggregated feedback on the materials) was already listed in the earlier notes for the cartographer. Point 13 does not remove it, because the decision text of bss2-042 names it.

## Domain map

None.

## Other domains' files

Point 23: the six warnings on this domain's tool designs. Each names the missing other side. None is an id mismatch with an existing event on the other side, because no tool design on the other side carries these events at all. So no event id in this domain's files was changed. Changing the `pt:`-prefixed ids without knowing the Product Team operation that emits them would be invention.

| Point | Agent | File | What it needs |
| --- | --- | --- | --- |
| 23 | `pt-management` | `ontologies/product-team/tools/operations/member-selection-and-hiring.yaml` (or whichever Membership & hiring capability the agent names) | **Consumer missing** for `bss:event/hiring-and-interviewing-training/current-materials` and `bss:event/hiring-and-interviewing-training/training-delivered`. Cross-domain contract: `bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training`, counterpart `pt:subdomain/membership-hiring`. The materials are published for any team, and training is offered, not required. So the agent may answer "none meant" for `training-delivered` (it is for the team's own information) rather than design a consumer. That choice is its own. |
| 23 | `pt-management` | same | **Consumer missing** for `bss:event/preliminary-candidate-screening/screened-candidates` (personal data; cross-domain contract `bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates`, Exposed "Screened candidates"). The Product Team's selection receives the shortlist, so a `consumes` row on a Membership & hiring operation is implied. |
| 23 | `pt-management` | same | **Emitter missing** for `pt:event/hiring-and-interviewing-training/training-request` and `pt:event/preliminary-candidate-screening/screening-request` (same two cross-domain contracts, Required "Request for training" and "Screening request"). The Product Team design's open questions say "Asking for screening or training is not an operation here: the requests belong to the Business Support capabilities' own designs", while this domain's designs treat the request as an event from the team. The two readings differ. Either the Product Team adds an emitting operation (and the two ids become `pt:event/<that capability>/…`, which this agent would then mirror), or both sides agree the request is an input with no event, and this domain removes its two `consumes` rows. This agent leaves the ids as they are until `pt-management` answers. Listed as an open point. |
| 23 | `pt-management` | same | **Emitter missing** for `pt:event/non-hire-record-disposal/end-of-hiring` (cross-domain contract `candidate-screening-support-to-membership-hiring-screened-candidates`). The Product Team design (contract open question 7) says no operation tells Business Support that the hiring has ended. Without that signal, `record-end-of-hiring` in `non-hire-record-disposal.yaml` has no trigger, and the retention clock for a non-hire record cannot start from the team's end of hiring (People Enablement 2: Candidate screening support carries out Records management & retention's rules, disposal of a non-hire record included). |
| 13 | Business Support knowledge steward | `knowledge-catalog/contracts/errors.md` | The "Used in" change for `bss.not-ready.materials-release-under-revision` (above), the retirement of `bss.undecided.outside-training-adoption-decision`, and the optional narrowing of the meanings of `screening-criteria` and `changed-obligation-content-for-materials`. |
| 13, 16 | Business Support knowledge steward | `domain-models/competency-questions.md` | Annotate the mention of `bss.undecided.outside-training-adoption-decision` as retired (People Enablement 9). |

## Open points

| Point | What is open |
| --- | --- |
| 23 | Whether a team's request for training or screening is an event the Product Team emits, or an input with no event (the two designs disagree; for `pt-management` and this agent to agree). Until then `pt:event/hiring-and-interviewing-training/training-request` and `pt:event/preliminary-candidate-screening/screening-request` stay "consumed, not emitted". |
| 23 | Which Product Team operation, if any, tells Candidate screening support that a hiring has ended (`pt:event/non-hire-record-disposal/end-of-hiring`). This affects when a non-hire record's retention starts. |
| 15 | Nothing in this domain: no file of People Enablement cites a code point 15 names. |
| 16 | The seven doubtful codes above stay open. `vendor-check-required` turns on whether Data Management & Security 12 puts the provider check before the trainer's fit judgment, a reading this agent does not make (shared with `bss-procurement-advisory` and `bss-data-management-security`). |
| earlier | The earlier open points stand unchanged: bss2-042 (the Technical cross-domain contract is not written, so no event is added to `people-practice-materials-feedback.yaml`), bss2-044 (no realization proposal for two tool designs), bss2-041 and bss2-046 (policy content). |
| checks | No shell: `validate_catalog.py`, `validate_tools.py` and `generate_catalog_index.py` were not run. The index's scenario counts change for the three specifications. |

## Proposals for The Board

None. Points 8 and 21 are not this agent's.

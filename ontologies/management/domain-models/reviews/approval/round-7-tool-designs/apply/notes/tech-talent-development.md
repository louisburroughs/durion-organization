# Round 7 apply notes: tech-talent-development

Files edited: 15 (all in `ontologies/technical/tools/operations/`). After the edits: 62 operations, all proposed; 13 event entries, 1 proposed and 12 decided. No operation or event was removed or added. No `mode`, `provider`, `realization`, `status`, `steward`, `version` or `decision` value was touched. The files could not be parsed here; each edited passage was read again after writing.

What was applied, by file:

- Line 1, " Draft." removed: advancement-and-transfer-reporting, advancement-criteria-definition, experiment-based-learning, graduate-intake, learning-effectiveness-review, member-transfer-handover, readiness-review, transfer-candidate-availability.
- Accepted error code added to an operation's `errors` (at the end of the list): `tech.not-ready.tmlu-not-closed-before-transfer-report` (advancement-and-transfer-reporting/propose-outcome-report), `tech.not-ready.assessment-consent-not-recorded` (capability-assessment/record-assessment), `tech.not-ready.person-not-admitted-by-team` (graduate-intake/record-graduate-received and new-hire-onboarding/record-handover-received), `tech.declined.mentoring-not-requested-by-product-team` (mentor-matching/propose-pairing), `tech.not-ready.readiness-finding-lapsed` (readiness-review/read-readiness-finding), `tech.not-ready.skills-framework-does-not-fit-competencies` (technical-skills-framework/approve-framework-revision).
- `open_note` corrected: advancement-and-transfer-reporting/approve-outcome-report (the measure of a long time is no longer named as open, P-80); experiment-based-learning/record-learning-experiment (the code is in the error vocabulary); learning-effectiveness-review/record-member-feedback (operation names); new-hire-onboarding/record-handover-received (B26: Placed person admission, leftovers L1).
- Wording (a subdomain acting): learning-effectiveness-review/record-feedback-legal-hold `when_to_use`; transfer-candidate-availability/list-available-members input note; member-transfer-handover/propose-hand-over-summary input note. Also learning-effectiveness-review/record-feedback-summary `when_not_to_use` (operation name).
- `open_questions`: items removed as out of date in advancement-and-transfer-reporting (the code still to be added; the Management side consuming no event) and transfer-candidate-availability (the Product Team side consuming no event); reworded in learning-effectiveness-review (items 1 and 4) and member-transfer-handover (item 1).
- B35, the flag-review sentence, in the 13 files that had the "no review" line. Where the line said only that, it was replaced whole. Where it said more (capability-assessment, external-training-and-certification, mentor-capacity-monitoring, new-hire-onboarding), only the "no review" sentence or clause was replaced and the rest of the item kept.

## (a) Changes other files need

- **Assembled files** (`ontologies/technical/tools/permissions.yaml`, `access-capabilities.yaml`, `lexicon.yaml`): no fact, operation id, permission id or event id changed, so nothing but a regeneration is needed. No wrong hand-written description was found in this domain's permissions or access capabilities. They were read with the operations files in the review, not line by line against every contract (B38), and were not read again here. The three description rows at the foot of the worklist are Knowledge Engineering's, not this domain's.
- **Error vocabulary** (`ontologies/technical/knowledge-catalog/contracts/errors.md`): no change needed. The six codes added (in seven places) are all there and `accepted`.
- **Glossary, graph, context map:** no change needed by these edits.
- **Other teams' tool designs, later work (B10, open):** no consumes entry exists for `tech:event/member-transfer-handover/member-declined-move` on the Management side, for either hand-over event on the Business Support side, for `tech:event/member-transfer-handover/hand-over-made-to-receiving-team` on the Product Team side, or for `tech:event/transfer-candidate-availability/members-available-for-forming-or-rebuilding` in Product portfolio management. No source names the consuming operation, so no text is given.

## (b) Stale or doubtful text met in accepted contracts and entries (not changed)

- `ontologies/technical/knowledge-catalog/contracts/advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes.md`, Exposed, row "*Proposed.* For a transfer: the team the member has moved to": Personal data "no", though the fact travels with a named member's outcome (B33). Needs agreement from `mgmt-human-resources` and `bss-data-management-security`.
- `ontologies/technical/knowledge-catalog/contracts/experiment-based-learning.md`, Inputs, "The researcher's agreement to host" (Personal data "yes") against `practical-experimentation.md`, "The researcher's agreement to host a learning member" ("no"): the same fact, marked two ways in two accepted contracts (B33). No decision says which is right. `experiment-based-learning/record-learning-experiment` follows its own contract and was not changed.
- `ontologies/technical/knowledge-catalog/contracts/graduate-intake.md`, Outputs, "Feedback on graduates": Personal data "Open" (B34). See (c).
- `ontologies/technical/knowledge-catalog/contracts/advancement-criteria-definition.md`, error table: `tech.not-ready.selecting-team-views-not-invited` and `tech.not-ready.role-and-pay-framework-not-published` (both `accepted`) are not in `publish-criteria`'s `errors`, and its `open_note` still says "Codes still to add for preconditions 5 and 6 (survey knock-on notes)". This is the tool design lagging, not the contract. No findings row covers it, so it was not applied.

## (c) Rows not applied, and why

- **flags-tech-b:10, `graduate-intake/hand-over-to-onboarding`, output "Feedback on graduates" (`personal_data: false`).** Not changed: the row says open and gives no text, and the contract cell is a bare "Open" (A8: change nothing). The operation's `open_note` already says that what may be shared about a named graduate is open. Later work: the flag once entry open question 5 is decided.
- **`transfer-candidate-availability`, which operation raises `tech.not-ready.readiness-finding-lapsed`.** Open in the findings; the record does not say whether it is approve-listing, list-available-members or withdraw-listing. Nothing added.
- **bss-team-management-a:85, mgmt-team-management-a:76, mgmt-strategy-governance-a:164.** Each says the other side has no consumes entry and that nothing in this domain's file misstates that side. No change to this domain's event entries. `member-transfer-handover` `open_questions` 1 and `transfer-candidate-availability` `open_questions` 1 still say so.
- **B33, advancement outcome intake (role and team).** The file is the Management Team's. On this side nothing changes: the event `advancement-or-transfer-outcome-reported` stays `personal_data: true`.
- **A3, moving an open point out of an operation.** No `open` value was changed. Three operations were re-read because nothing but `open: true` stood against them in the pre-check:
  - `advancement-criteria-definition/read-criteria`: stays proposed whatever A3 says. Its only input, "What is asked about", is a *Proposed* row of the contract (A6).
  - `development-planning/read-development-plan`: kept `open: true`. The note names two points. How long a plan is kept is a period still to be set. And contract open question 5 names only the person, the Mentor and the Capability assessor as settled readers, while the operation lists the Talent pathway steward as a caller, so "who else may read" bears on the operation itself.
  - `mentor-matching/read-pairing`: kept `open: true`. Its note also names how long a pairing is kept, a period still to be set.
  If the coordinator reads A3 as moving the two "who else may read" points regardless, the two operations would become decided: their cited terms (development-planning guarantees 2 and 6; mentor-matching guarantees 2 and 5), their input and output rows and their codes are all decided. This is a judgement call and is flagged for that reason.
  The other operations whose notes name a point that is another capability's or a missing context-map row (for example `mentor-capacity-monitoring/record-mentor-shortfall`, `new-hire-onboarding/hand-over-to-assessment`) are proposed on a *Proposed* term or a draft code as well, so moving the point would not change their mark; their notes were left as they are.
- **A9.** Nothing to fix: every operation with `ai_agent: unattended` in the 15 files already has `on_behalf_of: required`.
- **A6, re-read.** The review read A6 strictly, so no operation was left decided on a part-proposed term. `advancement-criteria-definition/check-criteria-consistency` (guarantee 1, proposed in part) stays proposed.

## (d) `open: true` set to `false`

None.

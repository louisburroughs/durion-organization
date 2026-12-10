---
id: mgmt:review/open-register-2-confirm-apply-2-pt-management
status: draft
owner: pt-management
---

# Apply 2, Step 1: `pt-management` (Product Team, Management domain)

This note covers Consensus decisions & escalation, Membership & hiring, Responsibilities & TMLUs and Project management. I changed only this domain's catalog entries, specifications, contracts and tool designs. Each change rests on `BOARD-ANSWERS.md`, `ROUND-3-OUTCOME.md` or `ROUND-2-OUTCOME.md`, and I name the item each time. No check script was run. The main session runs the generators and the eight checks. Four tool designs have new operations, so `python3 scripts/generate_tools.py` and `python3 scripts/generate_catalog_index.py` must be run, the second because there is a new contract.

## Changed

All paths are under `ontologies/product-team/`.

| File | Item | Change |
| --- | --- | --- |
| `knowledge-catalog/contracts/deadlock-escalation.md` | Q-046, Q-049, Q-086, Q-087; C-02, C-06, C-31 | **Inputs:** each member's position and the board's answer.<br>**Outputs:** the unresolved matter, sent to Governance for the board, and the board's answer as recorded.<br>**Preconditions:** precondition 1 no longer leaves a reserved matter open. New precondition 5: a matter goes to the board only after an escalation's outcome has returned it and the team has sought consensus again.<br>**Guarantees:** new guarantee 9 (the team's step is only the sending; no second escalation; the status quo stands). New guarantee 10 (the board's answer is recorded as the board's answer and binds the team).<br>**Error rows:** the `pt.undecided.escalation-without-failed-consensus` row is replaced by `pt.not-permitted.matter-reserved-outside-team` and `pt.not-ready.consensus-facilitation-not-tried`. The rows for `no-escalated-issue` and `escalation-outcome-not-the-teams-decision` are widened, and a `consensus-not-sought` row is added for precondition 5.<br>**Related capabilities:** `deadlock-escalation` `requires` `bss:capability/consensus-facilitation` replaces the Business Support `precedes`. The request edge keeps `precedes` with the agreed note.<br>**Open questions:** 7 and 8 are settled, and 12 is added. |
| `knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-matters-for-the-board.md` | Q-087, Q-086; C-06 | **New** cross-domain contract for Product Team context-map row 284 (Management row 333). It lets the new event have a contract. Exposed: the matter, each member's position and the recorded outcome. Required: the board's answer. It uses existing codes only. |
| `knowledge-catalog/specifications/deadlock-escalation.feature` | Q-046, Q-086, Q-087; C-02 | Three scenarios added: "A reserved matter is referred, not escalated", "A matter the team still cannot agree after an escalation's outcome is sent to the board through Governance" and "The board's answer binds the team and is recorded as the board's answer". |
| `knowledge-catalog/capabilities/deadlock-escalation.md` | same | Sources, Exceptions (board route, reserved matter) and open question 8 (settled). |
| `tools/operations/deadlock-escalation.yaml` | Q-046, Q-086, Q-087; C-02, C-06 | `propose-escalation` and `hand-over-escalation` now raise `pt.not-permitted.matter-reserved-outside-team` in place of the retired code.<br>`record-escalation-outcome` now takes the board's answer as a second, conditional input, records it as the board's answer and has guarantees 4 and 10.<br>**New command** `pt:operation/deadlock-escalation/hand-over-unresolved-matter`: precondition 5, guarantees 2 and 9, `ai_agent: none`.<br>**New event** `pt:event/deadlock-escalation/unresolved-matter-handed-over` (emits; counterpart `mgmt:subdomain/governance`; the new contract). |
| `knowledge-catalog/contracts/member-selection-and-hiring.md` | Q-052, Q-104, Q-112, Q-113; C-02, C-06 | **Inputs:** the outcome at intake (approval, decline or withdrawal) and the employee handed back.<br>**Outputs:** the screening request, the training request and the end of the hiring.<br>**Guarantees:** new guarantee 10 (screening and training only on request), 11 (the hiring-ended notice names the vacancy only and is never sent at hand-over or on an approval alone) and 12 (the outcome at intake is recorded).<br>**Related capabilities:** the note on the edge to `non-hire-record-disposal` is reworded.<br>**Open questions:** 7 is settled in part and 9 is settled (board route; C-02). New 11: whether a hand-over may follow on the board's answer. |
| `knowledge-catalog/specifications/member-selection-and-hiring.feature` | Q-112, Q-113; C-06 | Two scenarios added: "Screening starts only on the team's request" and "Candidate screening support is told only that the hiring has ended". |
| `knowledge-catalog/capabilities/member-selection-and-hiring.md` | same; C-02 | Source, Exceptions and open question 9. |
| `tools/operations/member-selection-and-hiring.yaml` | Q-052, Q-104, Q-112, Q-113; C-06 | **New commands:**<ul><li>`request-screening`, emitting `pt:event/member-selection-and-hiring/screening-requested`</li><li>`request-training`, emitting `.../training-requested`</li><li>`record-hire-outcome`, which consumes `mgmt:event/new-hire-intake/hire-approved`, `hire-declined-on-condition` and `selected-person-withdrew` (this is the receiving operation named in my Q-104 work item)</li><li>`record-hiring-ended`, emitting `.../hiring-ended` and consuming `mgmt:event/new-hire-intake/employee-handed-back` (C-06 item 3)</li></ul>`list-candidates` now consumes `bss:event/preliminary-candidate-screening/screened-candidates`. The open questions are updated. |
| `knowledge-catalog/contracts/tmlu-record-keeping.md` | Q-033, Q-036, Q-038; C-01 | **Inputs:** Governance's "request for the original" is replaced by Employment & separation's case-start notice (sent after the member is told, its own message, never the grounds). Governance's follow-up is added as a conditional input, used only if the original does not arrive.<br>**Outputs:** the fact and date of the hand-over, and the team's marked copy.<br>**Preconditions:** precondition 4 is reworded.<br>**Guarantees:** new guarantee 10 (the copy is marked as a copy, never sent elsewhere and never offered in place of the original).<br>**Error rows:** a row for the copy.<br>**Related capabilities:** `tmlu-record-keeping` `precedes` `mgmt:capability/tmlu-procedure-stewardship` (Q-038 props).<br>**Open questions:** 1 and 7 are updated. |
| `knowledge-catalog/specifications/tmlu-record-keeping.feature` | Q-033, Q-036; C-01 | The original's scenario now starts on Employment & separation's notice. New scenario: "The team keeps a marked copy of an original it hands over". |
| `knowledge-catalog/capabilities/tmlu-record-keeping.md` | same | Source, Exceptions and open question 7. |
| `tools/operations/tmlu-record-keeping.yaml` | Q-033, Q-036; C-01 | `hand-over-tmlu-original` takes its input from `mgmt:subdomain/employment-separation`, with a conditional Governance follow-up. It gains an output for the marked copy and guarantee 10. No event is written because no cross-domain contract exists for either row. |
| `knowledge-catalog/contracts/long-absence-cover.md` | Q-048 | `long-absence-cover` `requires` `mgmt:capability/leave-administration` replaces the `precedes` row. Precondition 1 names the sender, `record-long-absence`. |
| `tools/operations/mandatory-change-planning.yaml` | Q-052 | Consumes `mgmt:event/mandatory-cross-team-change-coordination/mandatory-change-published` on `propose-plan`. The note "not as a consumed event" is reworded. |
| `tools/operations/consensus-decision-making.yaml` | Q-052; Q-086, C-02 | `request-team-decision` gains the conditional input "The code of conduct in force" and consumes `mgmt:event/code-of-conduct-stewardship/code-in-force-for-product-teams`. This mirrors Business Support's choice under Q-051. `record-consensus-outcome` says the board's answer is never recorded there as "what the team decided". |
| `knowledge-catalog/contracts/consensus-decision-making.md` | Q-086, Q-087; C-02 | Open question 9 now carries the board route and the binding answer. |
| `tools/operations/conflict-of-interest-handling.yaml` | Q-052 | `record-rule-applied` consumes `mgmt:event/conflict-of-interest-rule-setting/rule-in-force-for-product-teams`. The stale "no contract" note is replaced. |
| `tools/operations/tmlu-negotiation.yaml` | Q-052 | `request-facilitation` gains a conditional input and consumes `bss:event/tmlu-commitment-negotiation-support/facilitation-ended`, where the team closes its own request record. It is never an input of `record-negotiated-commitments`, as `bss-coaching-advice` required. |
| `tools/operations/emergency-referral-and-response.yaml` | Q-052 | `record-management-answer` consumes `mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-product-team`. The open questions are updated: the closure sits in Enterprise risk and no event carries it to the team. |
| `knowledge-catalog/contracts/team-risk-reporting.md` | Q-135, Q-078; C-25 | The delivery-risk input row now names stage 7 of `pt:journey/production-release` and the Work coordinator as receiver, and says Enterprise risk gets delivery risk only through the report. |
| `knowledge-catalog/contracts/technical-team-member-selection.md` | Q-126; C-29; C-02 | Guarantee 4 now carries my accepted condition: the view for Product portfolio management never replaces a running team's own selection. Open question 4 now notes Strategy & Governance 7 and C-02 for the steward to match. |

No item touched Project management's other capabilities, `member-removal-from-team`, `member-departure-handling` or `facilitation-and-mediation-requests`. The `pt.undecided.persistent-deadlock-criteria` citations (Q-045) were already removed from this domain's files in the first carry-through.

## Graph changes needed

**Product Team graph:**
- **Add** `pt:capability/deadlock-escalation` `requires` `bss:capability/consensus-facilitation` (Q-049 edge 1; C-31 item 1).
  - `basis`: "deadlock-escalation precondition 3, guarantee 3, error row pt.not-ready.consensus-facilitation-not-tried; Strategy & Governance 7; Business Support Coaching & Advice 1; facilitation-and-mediation-requests guarantee 4 (already reworded for every matter); open register 2, Q-049; C-31".
  - `note`: "Precondition 3: consensus facilitation has been tried (not that it succeeded), for every matter; a reserved matter is referred, not escalated. Consensus facilitation only, not conflict coaching, mediation or escalation-readiness guidance."
- **Reword the note** of `pt:capability/facilitation-and-mediation-requests` `precedes` `pt:capability/deadlock-escalation` (about line 26842) to: "Every request for consensus facilitation goes through this capability (Management 11); the condition on escalation is carried by `deadlock-escalation` `requires` `bss:capability/consensus-facilitation`. Order only."
- **Add** `pt:capability/tmlu-record-keeping` `precedes` `mgmt:capability/tmlu-procedure-stewardship` (Q-038; W-23).
  - `condition`: "Only when a termination case concerning the member starts: the team hands the original before Governance records custody".
  - `basis`: "open-register-2 CONFIRMATIONS.md (2)".
  - `note`: names `pt:operation/tmlu-record-keeping/hand-over-tmlu-original`, then `mgmt:operation/tmlu-procedure-stewardship/record-original-custody`.
- **Add** `pt:capability/long-absence-cover` `requires` `mgmt:capability/leave-administration` (Q-048; W-24). `basis`: "Human Resources 16; open register 2, Q-048". Sender: `mgmt:operation/leave-administration/record-long-absence`.
- **New Document node** for the new contract, `pt:contract/consensus-decisions-escalation-to-governance-matters-for-the-board`, if the steward keeps contracts as graph nodes as for the others. It has `documented_by` from `pt:capability/deadlock-escalation` and `relates_to` `pt:subdomain/consensus-decisions-escalation` and `mgmt:subdomain/governance`.

**Business Support graph:**
- **Remove** `bss:capability/consensus-facilitation` `precedes` `pt:capability/deadlock-escalation` (line 25127; Q-049).

**Management graph:**
- **Remove** `mgmt:capability/leave-administration` `precedes` `pt:capability/long-absence-cover` (line 31919; Q-048).

**Journey stages:**
- No journey stage of this domain changes.
- C-25 (stage 7 of `pt:journey/production-release`) is `pt-product-development`'s journey. I agree that the Work coordinator (`pt:role/work-coordinator`, owner of `pt:capability/team-risk-reporting`) is the receiver, and "Team risk reporting" goes into `hands_to`.

**No new capability node.**

## Error codes needed

Product Team `errors.md` (steward):

**Retire:**
- `pt.undecided.escalation-without-failed-consensus` (Q-046). Replacements: `pt.not-permitted.matter-reserved-outside-team` for a reserved matter, and `pt.not-ready.consensus-facilitation-not-tried` for any other matter. No Product Team contract table or tool-design `errors` list cites it now. The Technical `errors.md` and two competency-question files still mention it (steward to check).

**Widen:**
- `pt.not-permitted.matter-reserved-outside-team`: add `pt:catalog/contract/deadlock-escalation` to "Raised by". Next step: "take it to where it is reserved (referred, not escalated)".
- `pt.not-found.no-escalated-issue`: the meaning now includes "a matter is sent to the board, or the board's answer recorded, and no escalation's outcome has returned it". Add the new cross-domain contract to "Raised by".
- `pt.not-ready.consensus-not-sought`: add `pt:catalog/contract/deadlock-escalation` (precondition 5: "the team has not sought consensus again since the escalation's outcome returned the matter") and the new cross-domain contract.
- `pt.declined.escalation-outcome-not-the-teams-decision`: the meaning now includes the board's answer being recorded as the team's own consensus. Handling: record it as the board's answer. Add the new contract to "Raised by".
- `pt.not-permitted.tmlu-content-stays-in-team`: the meaning now includes the team's copy of an original asked for outside the team's TMLU records or offered in place of the original (Q-033; `tmlu-record-keeping` guarantee 10).

**Add:** none.

**Management codes cited by the new `record-hire-outcome`:** `mgmt.declined.published-condition-not-met` and `mgmt.withdrawn.selected-person-withdrew`. Both are already raised by `member-selection-and-hiring`, so no change is needed.

## Context-map links implied

Each row rests on a source above and names both subdomains. For `context-map-cartographer`, in both teams' maps:

1. **Employment & separation (Management Team) to Responsibilities & TMLUs (Product Team), Into the Product Team** (Q-036, ROUND-3-OUTCOME "Leaves for the apply"; C-01). Label: "Notice that a termination case under the TMLU procedures concerning the member has started, after the member has been told, and that the original TMLU is to be handed to Governance; never the grounds".
   - It is its own row. The departure row (Product Team line 281) stays.
   - The Business Support and Technical mirrors are in Q-036 item 4.
2. **Consensus decisions & escalation to Governance, made two-way** (Q-086, option B; W-10; C-02). The Product Team picks the line 284 option: the Product Team map line 284 and the Management map row 333 add "; the board's answer back through Governance".
   - Under Q-086 I could live with line 284 or line 258. The new cross-domain contract is written for row 284, so only row 284 is asked for.
3. **Membership & hiring to Candidate screening support (Business Support), for the screening request and the hiring-ended notice** (Q-112, Q-113). Both events are on `bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates`, whose row is "Membership & hiring | screened candidates | Two-way" (Product Team line 299). No source gives a label for the widening.
   - **Proposal** (wording only, rests on Q-112 and Q-113): widen line 299 and its Business Support mirror to "screened candidates; the team's request for screening and notice that its hiring has ended".
   - If the cartographer prefers to leave the label as it is, the events still travel on the existing two-way row.
4. Line 258 widening (Q-030, W-03) and line 237 removal (Q-078, W-07) are already in ROUND-2-OUTCOME section 3 a. On my side: the team's risk report stays on the Project management row (line 275).

## Other domains' files

| Agent | File | Change |
| --- | --- | --- |
| `bss-people-enablement` | `ontologies/business-support/tools/operations/non-hire-record-disposal.yaml` (events, line 147) | Rename the consumed id `pt:event/non-hire-record-disposal/end-of-hiring` to `pt:event/member-selection-and-hiring/hiring-ended`. Fact "End of the hiring, for the vacancy only". Same contract `bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates`; consuming operation `record-end-of-hiring` (Q-113). Its contract's "Proposed" note on the end-of-hiring message can then cite Q-113 and C-06. |
| `bss-people-enablement` | `preliminary-candidate-screening.yaml`, `hiring-and-interviewing-training.yaml` | No change. They already consume `pt:event/member-selection-and-hiring/screening-requested` and `training-requested`, which now have an emitter. |
| `mgmt-strategy-governance` | `ontologies/management/tools/operations/board-reporting.yaml` | Consume `pt:event/deadlock-escalation/unresolved-matter-handed-over` on `mgmt:operation/board-reporting/propose-board-pack` (Q-087). Contract: `pt:catalog/contract/consensus-decisions-escalation-to-governance-matters-for-the-board`; counterpart `pt:subdomain/consensus-decisions-escalation`. |
| `mgmt-strategy-governance` | `ontologies/management/tools/operations/escalated-deadlock-resolution.yaml`, `hand-over-outcome` | The board's answer becomes a second kind of outcome, with an output to `pt:subdomain/consensus-decisions-escalation` (Q-086). If an event is declared, name it on the new contract. `record-escalation-outcome` takes it as an input fact meanwhile. |
| `mgmt-human-resources` | Employment & separation tool design (the case-start notice) | Name the operation, and any event, that sends the case-start notice to the member's team (Q-036; C-01), with an output `to: pt:subdomain/responsibilities-tmlus` (and the `bss:` and `tech:` equivalents). `pt:operation/tmlu-record-keeping/hand-over-tmlu-original` takes it as an input fact. No event is consumed until a cross-domain contract exists. |
| `mgmt-human-resources` | `ontologies/management/tools/operations/new-hire-intake.yaml` | No change. `selected-person-withdrew`, `hire-approved`, `hire-declined-on-condition` and `employee-handed-back` are now consumed by `pt:operation/member-selection-and-hiring/record-hire-outcome` and `record-hiring-ended`. |
| `mgmt-risk-compliance` | `ontologies/management/tools/operations/emergency-declaration-and-coordination.yaml`, `record-emergency-closure` | Its closure goes to Enterprise risk only, so no event tells the Product Team that a declared emergency is closed. Q-052 asked that the consuming operation (now `record-management-answer`) can act on the closure. An output or event to `pt:subdomain/consensus-decisions-escalation` would meet that. This is not a change I can make. |
| `pt-product-development` | Product Team graph, `pt:journey/production-release` stage 7 | My agreement to the Work coordinator as receiver stands (C-25). |

## Open points

1. **The board's answer on a hiring decision (C-02 against the decision of 5 December 2026).** The hiring decisions say nobody is handed over on an escalation's outcome alone. C-02 makes the board's answer bind the team. The sources do not say whether a board answer that names a candidate is recorded through `record-team-selection` and allows the hand-over, or whether the team must still record a selection itself.
   - This would change a specification's outcome, in the member-selection and common-member-selection scenarios.
   - Listed as `member-selection-and-hiring` contract open question 11, for the steward and The Board.
   - Not chosen here.
2. **The remaining Management events into Membership & hiring have no consumer.** These are `hiring-procedures-published`, `roles-and-rates-published` and `conditions-published`, all on `talent-acquisition-to-membership-hiring-procedures-and-hires`.
   - Their natural consumer is Vacancy definition, which fills a slot and has no tool design.
   - The conditions bind at intake only (Management 2), so no team operation checks them.
   - Left for the tool-check warnings, with no change.
3. **No event for the original's row (line 285) or the case-start notice.** Neither row has a cross-domain contract, so `hand-over-tmlu-original` still writes outputs and input facts only. W-21 (Q-051) covers a contract for the procedures row in the Management map. It does not cover these rows.
4. **`record-hiring-ended` and "nobody selected, vacancy given up".** This case has no end event until `member-selection-and-hiring` open question 8 is answered (Q-113). Non-hire record disposal does not start for it.
5. **Defined but not routed:** `pt:operation/tmlu-negotiation/request-facilitation` still sends its request as an output with no emitted event. Business Support's contract now exists, but no id for the request is agreed with `bss-coaching-advice`.
6. **Role questions (Management domain map open question 13):**
   - who sends a matter to the board and who records the board's answer;
   - who covers the governance role when its holder is the member concerned (Q-037);
   - the callers of the new operations, which are candidate roles only.
7. **Policy content kept parked:** how long the team keeps its copy of an original (Q-033, P); a persistent-deadlock criterion (Q-045, P).
8. **`technical-team-member-selection` open question 4** (failed consensus on a transfer selection) now looks answered by Strategy & Governance 7 and C-02. It is left for the steward to match, as in the first carry-through.
9. **C-03 and C-09:**
   - C-03: nothing in this domain changes; the parked questions stay parked.
   - C-09: `bss.undecided.consensus-facilitation-for-team-without-link` retires. No Product Team contract or tool design cites it. The Product Team `errors.md` "Related" text near line 428 may mention it (steward to check).

## Cross-team conflicts

None new. Open point 1 is a gap between a Board answer (C-02) and an earlier recorded decision (Management domain map, Decisions from review, 5 December 2026), not a conflict between agents. Its answer would change a specification's outcome, so it should go to the steward now and not be parked.

---
id: mgmt:review/open-register-4/apply-4/bss-team-management
status: draft
owner: bss-team-management
---

# Apply 4, step 1: Business Support Team Management (`bss-team-management`)

These are the notes for the Team Management domain of the Business Support Team. Only files in this domain were changed. No graph, generated file or other team's file was edited, no roles were added, and no checks were run because no shell was available. The main session must run `generate_tools.py`, `validate_tools.py`, `validate_catalog.py`, `generate_catalog_index.py` and `validate_graphs.py`.

All paths are under `ontologies/business-support/`.

## Changed

**Escalation to the Management Team** (decisions bss4-059, bss4-060, R-12, P-09, K-03 and K-04)
- `tools/operations/escalation-to-management-team.yaml`:
  - `record-escalation-outcome` now covers both escalation contracts. It takes The Board's answer as a conditional input and records it as "The Board's answer, given on the Management Team's referral". On a hiring decision the outcome is input (K-03, K-04). Guarantees are [4, 9, 10].
  - `hand-over-escalation` names the receiver (R-12, `mgmt:role/management-consensus-facilitator`) and the stall notice (P-09).
  - `hand-over-emergency-referral` notes that its row exists (bss4-060).
  - New emitted event `bss:event/escalation-to-management-team/matter-escalated` on the new contract (below).
- `knowledge-catalog/contracts/escalation-to-management-team.md`:
  - The new input rows are The Board's answer and the stall notice. Rows are two-way, on both contracts.
  - Guarantee 4 says input, not direction.
  - New guarantee 10: The Board's answer is recorded with its label.
  - New guarantee 11: a stall notice changes nothing about the matter.
  - Open questions 1, 8 and 13 are settled; 2 and 12 are rewritten.
- `knowledge-catalog/specifications/escalation-to-management-team.feature`:
  - The hiring scenario now says "input".
  - New scenarios: "The Board's answer on the Management Team's referral is recorded as such" and "A risk that cannot wait for the next quarterly risk report is referred as a possible emergency".
- `knowledge-catalog/capabilities/escalation-to-management-team.md`: matching changes (receiver role, new exceptions, open questions settled).
- `knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md`:
  - Rewritten as two-way. The outcome goes back to the team as input.
  - It includes the stall notice and the roles on both sides (K-02, R-12).
- **New** `knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-escalated-matters.md` (`bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters`):
  - It covers matters other than hiring, a first TMLU that was not agreed included. It realizes context-map rows 359 and 392.
  - A Management decision binds the team. K-05 applies to a TMLU and K-06 to the profit share.
  - Status draft. The event name `matter-escalated` is a proposal by bss-team-management.
- `tools/operations/consensus-decision-making.yaml`: the header uses the bss4-059 recording rule, and the hiring outcome is input.

**K-03 wording sweep ("direction" becomes "input" on a hiring decision)**
- Capabilities: `capabilities/consensus-decision-making.md`, `capabilities/member-selection.md`.
- Contracts: `contracts/consensus-decision-making.md`, `contracts/hiring-under-corporate-procedures.md` (also cites K-04), `contracts/vacancy-definition.md`, `contracts/member-selection.md`.
- Specifications: `specifications/consensus-decision-making.feature`, `member-selection.feature`, `hiring-under-corporate-procedures.feature`, `vacancy-definition.feature`, and the header of `tmlu-negotiation.feature`.
- Tool design: `tools/operations/member-selection.yaml` (`record-team-selection`).

**TMLU record keeping** (P-20, tech4-043, K-05)
- `contracts/tmlu-record-keeping.md`:
  - The retention period is P-20: 3 years after the member leaves or the TMLU is replaced. The record is then disposed of with the approval of the person holding the record keeper role, unless a legal hold applies. Marked "needs evidence" (E-02).
  - New guarantee 12: nobody keeps their own TMLU record. The Corporate secretary (`mgmt:role/corporate-secretary`) covers for the role that keeps originals, and if one person holds both roles the team names another member.
  - A new code replaces the undecided-retention code (see Error codes).
  - K-05 has been added to the consensus row.
- `tools/operations/tmlu-record-keeping.yaml`:
  - `dispose-tmlu-record` takes the approval of the person holding the record keeper role (`bss:role/bss-tmlu-record-keeper`) as an input fact. It is not an approval block, because the capability's mode is deterministic. Guarantees are [3, 4, 5, 12], with the new error code.
  - `hand-over-tmlu-original` adds guarantee 12, and `record-negotiated-tmlu` cites K-05.
- `specifications/tmlu-record-keeping.feature`:
  - The retention scenario is rewritten.
  - New scenarios: "A TMLU record is disposed of three years after the member leaves or it is replaced" and "Nobody keeps the record of their own TMLU".
- `capabilities/tmlu-record-keeping.md`: matching changes.
- `policies/business-support-team-keeps-its-own-tmlu-records.md`: new points 6 (P-20, draft, needs evidence) and 7 (tech4-043).

**Team risk reporting** (P-22, bss4-060, bss4-061, mgmt4-041)
- `contracts/team-risk-reporting.md`:
  - The risk definition is P-22. Each risk is rated low, medium or high for likelihood and for harm. A risk is never about one person, key-person risk is reported only in aggregate, and security risk goes through Security policy & risk.
  - Reporting is quarterly only. A risk that cannot wait for the next quarterly report goes as an emergency referral.
  - New input and output for risk insight coming back from Management.
  - New guarantees 9, 10 and 11.
  - The undecided-definition row is replaced by a row citing the existing `mgmt.declined.team-risk-report-already-received`.
- `tools/operations/team-risk-reporting.yaml`:
  - The undecided code is dropped and reporting is quarterly only.
  - **New** operation `bss:operation/team-risk-reporting/receive-risk-insight` (a Proposal).
  - **New** consumed event `mgmt:event/risk-insight-sharing/risk-insight-issued` on `mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report`.
- `specifications/team-risk-reporting.feature`: new scenarios "Each reported risk is rated for likelihood and harm" and "A new risk between quarters waits for the next report".
- `capabilities/team-risk-reporting.md`: matching changes. C19 stays parked.

**Break-glass access** (R-06, pt4-039, mgmt4-018 BSS side, C-17, R-32)
- `contracts/responsibility-allocation.md`:
  - New input (a critical account whose holder is unavailable) and new output (the request to use emergency access, event `bss:event/responsibility-allocation/emergency-access-requested`).
  - New precondition 4 and guarantee 10.
  - Error rows cite the existing `mgmt.not-found.critical-account-not-registered`, `mgmt.not-ready.emergency-access-not-authorised` and `mgmt.not-permitted.emergency-access-self-authorisation`.
- `tools/operations/responsibility-allocation.yaml`:
  - **New** operation `bss:operation/responsibility-allocation/request-emergency-access`. The caller is `bss:role/bss-tmlu-record-keeper`.
  - It emits the event on `mgmt:catalog/contract/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access`.
- `specifications/responsibility-allocation.feature`: new scenario "Break-glass access is asked for by the record keeper and authorised by the team".
- `capabilities/responsibility-allocation.md`: matching changes.

**Member selection events** (bss4-014, bss4-016, bss4-027)
- `tools/operations/member-selection.yaml`:
  - Emits `bss:event/member-selection/screening-requested` on `bss:catalog/contract/candidate-screening-support-to-bss-membership-hiring-screened-candidates`.
  - Emits `bss:event/member-selection/training-requested` on `bss:catalog/contract/people-practice-training-materials-to-bss-membership-hiring-training`.
  - Consumes `bss:event/preliminary-candidate-screening/screened-candidates`.
  - The two request operations' open notes are settled.
- `contracts/member-selection.md`: links to the two contracts. Open question 9 is settled by K-04.

## Graph changes needed

- Add a Document node for `bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters`, with a `documented_by` edge from `bss:subdomain/consensus-decisions-escalation`. Also link it to `mgmt:subdomain/governance` in the same way as the existing own-hiring escalation contract.
- bss4-018 (from the steward): the `role` prop on the edge from `bss:capability/tmlu-negotiation` to the Consensus facilitation & escalation support capability says "for mediation". It should say facilitation (K-01).
- Role descriptions only, no new roles:
  - `bss:role/bss-tmlu-record-keeper`: asks for break-glass access (R-06), approves disposal (P-20), and never keeps their own record (tech4-043).
  - `bss:role/bss-consensus-steward`: sends the matter and records The Board's answer when it comes back on the Management Team's referral (K-02, bss4-059).
- Optional: an edge from `bss:capability/team-risk-reporting` to `mgmt:capability/risk-insight-sharing` (`relates_to`) for the insight that comes back.
- The mode reason of `bss:capability/tmlu-record-keeping` is outdated: it says a hold needs approval. Under P-20 the person holding the record keeper role approves disposal, and that approval is an input fact.

## Error codes needed

- **Add** `bss.not-permitted.own-tmlu-record-disposal-not-approved` (Business Support `contracts/errors.md`). Raised when a TMLU record is disposed of without the record keeper role's approval, or when the keeper approves disposal of their own record. Cited by `contracts/tmlu-record-keeping.md` and `dispose-tmlu-record`.
- **Retire** `bss.undecided.own-tmlu-record-retention-period` (P-20 settles it), if no other file still cites it.
- **Retire** `bss.undecided.own-team-risk-not-defined` (P-22 settles it), if no other file still cites it.
- **Widen** the "raised by" lists:
  - `mgmt.declined.team-risk-report-already-received` to include `bss:catalog/contract/team-risk-reporting`.
  - `mgmt.not-found.critical-account-not-registered`, `mgmt.not-ready.emergency-access-not-authorised` and `mgmt.not-permitted.emergency-access-self-authorisation` to include `bss:catalog/contract/responsibility-allocation`.
  - The escalation codes already used by `contracts/escalation-to-management-team.md` to include the new escalated-matters contract.

## Context-map links implied

No new links. The changes put existing rows of the Business Support context map into effect:
- Rows 359 and 392: escalation, both ways, now on two contracts.
- Row 393: emergency referral.
- Row 413: break-glass access.
- Row 414: the team risk report and the risk insight that comes back.
- Rows 114 and 115: screening and training.

The note from bss-people-enablement suggests that row 115 could also name "training back". That is for the cartographer.

## Other domains' files

- **mgmt-strategy-governance**:
  - `ontologies/management/tools/operations/escalated-deadlock-resolution.yaml`: the note on `hand-over-outcome` says Business Support receives the outcome in `bss:operation/consensus-decision-making/record-consensus-outcome`. The receiver is `bss:operation/escalation-to-management-team/record-escalation-outcome`.
  - The same file should name the return event, which is Management's to name, and add a consumes entry for `bss:event/escalation-to-management-team/matter-escalated` on `read-escalated-decision`.
  - Its guarantee 15 says "direction" on a hiring decision; under K-03 it should say "input" (C16).
- **mgmt-shared-operations**: `ontologies/management/knowledge-catalog/contracts/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access.md` still has the lines "Source capability ... not yet written" and "Event: none named yet". Both are now outdated: the source is `bss:operation/responsibility-allocation/request-emergency-access`, and the event is `bss:event/responsibility-allocation/emergency-access-requested`. Its tool design should consume that event on `request-emergency-access-use`.
- **mgmt-risk-compliance**: emit `mgmt:event/risk-insight-sharing/risk-insight-issued` in the tool design for risk insight sharing. Add the return direction to `mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report`.
- **bss-people-enablement**: the request event ids it named (`screening-requested`, `training-requested`) are confirmed and used here.
- **Management glossary**: the term "Direction (outcome of an escalation)" should say input on a hiring decision (K-03).

## W rows done and not done

- **Done:**
  - mgmt4-018: the Business Support side of break-glass access.
  - bss4-014: my part.
  - bss4-016.
  - bss4-027: my part. The two request events are emitted, and The Board's answer is recorded with its label. The "line 149" sentence was already gone. The hire-outcome consumes were done in the third register. The case-notice consume sits in tmlu-record-keeping, not hiring-under-corporate-procedures. The facilitation-requested event in tmlu-commitment-negotiation-support belongs to Coaching & Advice.
  - pt4-039: the mirror operation.
  - bss4-059, bss4-060, bss4-061, mgmt4-041 and tech4-043: applied as described above.
- **Not done:**
  - bss4-018: a graph change, for the steward (above).
  - bss4-001: an S row with nothing for this domain to apply.

## Open points

- bss4-056: which role gives the team's member count. No operation on this side gives it, and no source names one.
- bss4-081 and bss4-085: marked E (evidence), but no question is stated for this domain.
- P-20:
  - Does each revision of a TMLU restart the 3-year period? Not stated.
  - The period is still "needs evidence", and E-02 is parked.
- The event ids that carry the outcome back to Business Support on the two escalation contracts are Management's to name and are not named yet.
- Which capability holds the break-glass request: responsibility allocation (where it is put now) or cover planning? No source names one. The event that sends the record of use back is not named either.
- The stall notice (P-09: at once, then after 10 working days, then every 10) has no event or operation defined on either side.
- No cross-domain contract has been written for the emergency-referral row (393).
- P-08 and P-12 (the profit-share base and a leaver's bonus) were not applied to `bss:capability/profit-share-allocation` in this pass. Whether they touch the Business Support Team's own allocation needs checking against the fourth register.
- P-34 and P-35 apply to Product Teams only, so nothing was applied here.
- C19 stays parked.
- The three new operations (`receive-risk-insight`, `request-emergency-access` and the `matter-escalated` emit on `hand-over-escalation`) need their permissions assembled by `generate_tools.py`.

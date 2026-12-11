---
id: mgmt:review/open-register-4-apply-4/pt-management
status: draft
owner: Product Team (Management)
---

# Fourth open register, apply step 1: pt-management

Domain: Management in the Product Team (Consensus decisions & escalation; Membership & hiring; Responsibilities & TMLUs; Project management). Sources: `BOARD-ANSWERS.md`, `FINAL-SET.md`, `ROUND-2-OUTCOME.md` (section 2 and the section 6 apply notes), `ROUND-3-OUTCOME.md`, `CHOICES.md` and the W rows in `README.md`. Only this domain's own files were changed. No roles were added to the graph. No check or generator was run from this pass (no shell); the main session's runs will show any slip.

**Numbering.** P, R and E numbers restart in each register. In the files, the fourth register's numbers are marked "fourth open register" (P-09, P-22, P-34, P-35, P-40, R-06, R-12). K numbers are the third register's confirmations.

## Changed

All paths are under `ontologies/product-team/`.

### Escalating a deadlock (`pt:capability/deadlock-escalation`)

- `tools/operations/deadlock-escalation.yaml`: rewritten.
  - `propose-escalation` now drafts the six items of an escalation and nothing more (P-35). It no longer raises `pt.undecided.escalation-content` and is no longer open.
  - `hand-over-escalation` names the receiver, `mgmt:role/management-consensus-facilitator` (R-12). It carries no test of a "persistent" deadlock (P-34): the team and facilitation having both failed is enough (E-0 to E-3, K-01). No longer open.
  - New operation `pt:operation/deadlock-escalation/withdraw-escalation` (pt4-038, bss4-059, C54): the team withdraws an escalation when it reaches consensus itself. Caller `pt:role/consensus-facilitator`, no AI agent, permission `pt:permission/deadlock-escalation/withdraw-escalation`.
  - `record-escalation-outcome` also records The Board's answer when the Management Team refers the matter on, and the stall notice (P-09). Both are conditional inputs.
  - `read-escalation` shows "stalled" and "withdrawn".
  - New emitted event `pt:event/deadlock-escalation/escalation-withdrawn` on `pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations`, counterpart `mgmt:subdomain/governance`.
- `knowledge-catalog/contracts/deadlock-escalation.md`: sources; inputs and outputs per P-35, R-12, P-34, P-09; new precondition 5 (withdrawal); new guarantees 11 (P-35 six items), 12 (withdrawal), 13 (The Board's answer on a referral), 14 (P-09 stall notice); the `pt.undecided.escalation-content` row removed; the withdrawn row reworded; a not-found row for a withdrawal; open questions 5, 7 and 9 settled. Guarantees 7 and 14 have no scenario (open question 10).
- `knowledge-catalog/specifications/deadlock-escalation.feature`: three scenarios added (six items and nothing more; withdrawal on the team's own consensus; The Board's answer on a referral recorded as such).
- `knowledge-catalog/capabilities/deadlock-escalation.md`: sources; receiving role (R-12); exceptions for P-34, P-35, withdrawal and P-09; the "Not settled" list removed; personal data per P-35; open questions 4, 6 and 7 settled.
- `knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-escalations.md` (cross-domain): exposed and required rows for P-35, P-34, withdrawal, The Board's answer on a referral and the stall notice; Governance receives through R-12 and stops on a withdrawal; the shared-meaning row "Direction" becomes "Input (outcome of an escalated hiring decision)" (K-03); a new shared-meaning row "Persistent deadlock" (P-34: no such test); open questions 3, 6 and 7 settled; new open question 9 (Governance's event ids).
- `knowledge-catalog/capabilities/team-decision-record.md`: "direction" becomes "input" (K-03) and the withdrawal is recorded (pt4-038).
- `domain-models/competency-questions.md`: retest lines on `pt-deadlock-01`, `-02`, `-03` (pt4-017); `pt-deadlock-02` text "direction" becomes "input to the team, K-03" (pt4-018).

### Asking for facilitation (`pt:capability/facilitation-and-mediation-requests`)

- `tools/operations/facilitation-and-mediation-requests.yaml`: second consumed event `bss:event/disagreement-mediation/help-ended` on `bss:catalog/contract/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching`, into `record-help-request-closed` (pt4-036, bss4-041, P-17).
- `knowledge-catalog/contracts/facilitation-and-mediation-requests.md`: the "help has ended" input names both events; Links list both Business Support contracts; open question 5 adds P-34.

### Selecting from the Technical Team (`pt:capability/technical-team-member-selection`)

- Contract: two inputs (the Management Team's input on an escalated selection; a member's decline, no reasons kept); guarantee 8 (pt4-037: the escalation's outcome is input and the team must still agree, K-03, K-04, C-29) and guarantee 9 (tech4-071: a selected member may decline); consensus-not-reached next step rewritten; open questions 2 and 4 updated.
- Specification: two scenarios (escalated selection returns to the team with input; a selected member declines).
- Capability entry: exceptions for pt4-037 and tech4-071.
- Tool design: `record-team-selection` takes the two conditional inputs, guarantees [1,2,3,4,6,8,9]; `hand-over-team-selection` guarantees [1,4,5,8].

### Allocating responsibilities (`pt:capability/responsibility-allocation`)

- Contract: break-glass request (R-06, pt4-039, pt4-040, mgmt4-018). Four inputs (registered critical account, holder unavailable, the team's authorisation, record of use), one output (the request), precondition 3, guarantee 7 (the TMLU steward asks; the team's consensus authorises, through the Consensus facilitator, K-13; no scenario).
- Tool design: new operation `pt:operation/responsibility-allocation/request-emergency-access` (caller `pt:role/tmlu-steward`, no AI agent, on-behalf-of required, open). No event entry: the cross-domain contract for this row does not exist yet (it waits on mgmt4-018).
- Capability entry: sources and an exception on break-glass access.

### Membership & hiring (`pt:capability/member-selection-and-hiring`)

- Contract: new input "Fitting recruiting partners" from Business Support's Recruiting partner sourcing (pt4-041); new guarantee 13 (the list decides nothing; a partner is bought through Outside service contracting under P-31 and P-11; no scenario).
- Tool design: new query `pt:operation/member-selection-and-hiring/read-fitting-recruiting-partners` (caller `pt:role/membership-coordinator`, AI agent with a person, open).
- Capability entry: the recruiting-partner sentence expanded.

### Team risk report (`pt:capability/team-risk-reporting`)

- Contract: P-22 (what a team risk is) and P-40 (cycle as P-32: quarterly, sent within 15 working days) as guarantees 9 and 10, no scenario; new input "Risk insight back" (`mgmt:event/risk-insight-sharing/risk-insight-issued`, mgmt4-041); the `pt.undecided.team-risk-not-defined` row removed; the cycle code kept until an Enterprise risk policy entry states P-32 (none does yet, checked); open questions 1, 2, 5 updated, new 8.
- Tool design: the not-defined code removed from `list-team-risk-inputs` and `propose-team-risk-report`; guarantees updated; `list-team-risk-inputs` no longer open.
- Capability entry: starts-when per P-32 and P-40; open questions updated.

### TMLU record keeping (`pt:capability/tmlu-record-keeping`)

- New cross-domain contract `knowledge-catalog/contracts/responsibilities-tmlus-to-governance-original-tmlu.md` (pt4-029), modelled on the Technical Team's. Proposed event `pt:event/tmlu-record-keeping/tmlu-original-handed-over`, received by `mgmt:operation/tmlu-procedure-stewardship/record-original-custody`. It carries the original for a termination case only, never TMLU content to anyone else.
- `tools/operations/tmlu-record-keeping.yaml`: emitted event on that contract, counterpart `mgmt:subdomain/governance`; open note and open questions updated.
- `knowledge-catalog/contracts/tmlu-record-keeping.md`: Links and open question 1.

## Graph changes needed

No new role nodes.

- Node `pt:contract/responsibilities-tmlus-to-governance-original-tmlu` (type `Document`), with `documented_by` from `pt:subdomain/responsibilities-tmlus` and `mgmt:subdomain/governance`, like the Technical Team's equivalent.
- Scenario counts: `deadlock-escalation` specification +3, `technical-team-member-selection` specification +2.
- `mgmt:role/management-consensus-facilitator` `relates_to` `pt:capability/deadlock-escalation` as the receiving role (R-12), if the steward models receivers this way. Check the existing edges first.
- `pt:role/tmlu-steward` `relates_to` `pt:capability/responsibility-allocation` (R-06), and `pt:role/consensus-facilitator` too (K-13), unless the edges already exist.
- bss4-062 / C-07: stage 7 of `bss:journey/tmlu-commitment-dispute` has sender `pt:role/consensus-facilitator` (Business Support's journey; for the steward).

## Error codes needed

In `ontologies/product-team/knowledge-catalog/contracts/errors.md` (steward):

- **Retire** `pt.undecided.escalation-content` (settled by P-35). Only `errors.md` still cites it (checked).
- **Retire** `pt.undecided.team-risk-not-defined` (settled by P-22). Only `errors.md` still cites it.
- **Reword** `pt.withdrawn.escalated-issue-resolved-in-team`: "The escalation was withdrawn because the team reached consensus itself; a Management Team decision that arrives after the withdrawal is not recorded." Raised by `record-escalation-outcome`; contracts `deadlock-escalation` and `consensus-decisions-escalation-to-governance-escalations`.
- **Widen** `pt.not-found.no-escalated-issue`: also raised when withdrawing an escalation that does not exist or is already closed (`withdraw-escalation`).
- **Widen** "Raised by" of `pt.not-found.tmlu-record-not-found` and `pt.not-permitted.tmlu-content-stays-in-team` to the new contract `responsibilities-tmlus-to-governance-original-tmlu`.
- **Widen** "Raised by" of `mgmt.not-found.critical-account-not-registered` (Management's vocabulary, for mgmt-shared-operations) to the Product Team's `request-emergency-access`.
- **Keep** `pt.undecided.team-risk-reporting-cycle-not-defined` until the Enterprise risk policy entry states P-32.

## Context-map links implied

- tech4-070: widen the label of the row between **Membership & hiring** (Product Team) and **Advancement & transfer pathways** (Technical Team) in both teams' context maps, to name a selected member's decline and the Management Team's input on an escalated selection. The Technical Team holds the wording; the Product Team mirrors it.
- Escalation row, **Consensus decisions & escalation** (Product Team) to **Governance** (Management Team), in both maps: add "withdrawal; The Board's answer on the Management Team's referral" to the label. The Product Team's line already names the stall notice.
- No other new rows: the break-glass, team risk report, original-TMLU and mediation rows already exist.

## Other domains' files

- **mgmt-strategy-governance**: `ontologies/management/tools/operations/escalated-deadlock-resolution.yaml`, consume `pt:event/deadlock-escalation/escalation-withdrawn` and stop work on it (pt4-038 apply note); name the event ids for the decision, The Board's answer on a referral and the stall notice, so the Product Team can add matching consumed events. `tmlu-procedure-stewardship.yaml`, `record-original-custody` consumes `pt:event/tmlu-record-keeping/tmlu-original-handed-over`.
- **mgmt-shared-operations**: write the break-glass cross-domain contract for the Product Team row (mgmt4-018); in `break-glass-access-custody.yaml`, set `from` of `request-emergency-access-use` to `pt:subdomain/responsibilities-tmlus` (beside the other teams) and consume `pt:event/responsibility-allocation/emergency-access-requested`. Then the Product Team steward adds the events entry to `responsibility-allocation.yaml`.
- **mgmt-risk-compliance**: write the Product Team counterpart of `mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report`, and confirm P-22 applies to Product Teams as written. State in the Enterprise risk policy entry that the cycle is P-32, so the cycle code can retire.
- **bss-people-enablement**: a hand-back contract and event for the list of fitting recruiting partners (pt4-041), so the new query can be fed.
- **mgmt-human-resources**: agree the event id `pt:event/tmlu-record-keeping/tmlu-original-handed-over` (the original goes to Governance's custody under the TMLU procedures).
- **pt-product-evolution**: the pt4-044 sentence belongs in its product-handover entry, not here.
- **Product Team steward**: glossary term "Persistent deadlock" (P-34: no such test exists; the team and facilitation having both failed is enough). Domain map open questions: in 2, drop "criteria for persistent deadlock" and note R-12 and P-35; close 9 (pt4-040); update 4 (pt4-037).
- **Management steward**: glossary "Direction", as used for an escalated hiring decision, becomes "input" (K-03).
- **Main session**: run `python3 scripts/generate_tools.py` for the three new permissions (`withdraw-escalation`, `request-emergency-access`, `read-fitting-recruiting-partners`), `python3 scripts/generate_catalog_index.py` for the new contract, then all checks.

## W rows done and not done

- **pt4-029**: done. Contract and event written; the event id is proposed.
- **pt4-036**: done. Checked, and the closing operation now consumes both Business Support events.
- **mgmt4-018**: partly. The Product Team's operation and contract text are added; the contract for the row is mgmt-shared-operations'.
- **pt4-017**: partly. Only `pt-deadlock-01` to `-03` were marked for retest. Hiring, transfer, rebuild, absence and removal questions were not.
- **pt4-018**: partly. The competency questions, the team decision record and the cross-domain shared-meaning row now say "input". Older review notes and the retired board contract were left as records; the steward may choose otherwise.
- **pt4-033**: not done. The TODO descriptions in the generated `permissions.yaml` and `access-capabilities.yaml` were not edited (15 or more in the Product Team's file). The three new operations need `generate_tools.py` first.

## Open points

- **bss4-056 (member count)**: the subdomain is named (`pt:subdomain/membership-hiring`) but no operation, role or contract, so nothing was designed.
- **Risk insight back (mgmt4-041)**: no Product Team operation is named to consume it; the input is in the contract only.
- **P-22 against P-32**: P-22 puts security risks in a team risk; P-32's report has a "security" heading. Whether they mean the same thing is not stated (team-risk-reporting open question 2).
- **bss4-060**: the between-quarters report is stated for Business Support only. Not applied to the Product Team.
- **Governance event ids** for the decision, The Board's answer and the stall notice: not named, so no consumed events were added.
- **A departing holder** of a break-glass account: not covered by any answer.
- **Personal-data flags**: the new inputs and operations are flagged but not reviewed by Data Management & Security.
- **P-48 law evidence** (pt4-090, E-02): still parked; no research was added.
- **pt4-068**: not done; no exact file or stage named.
- No check or generator was run.

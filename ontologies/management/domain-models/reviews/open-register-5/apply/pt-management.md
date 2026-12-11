---
id: mgmt:review/open-register-5-apply/pt-management
status: draft
owner: Durion Product Team
---

# Fifth open register, step 1: `pt-management`

Sources: `BOARD-ANSWERS.md` (R-01, P-31), `FINAL-SET.md` (pt5-042, pt5-044, pt5-046, pt5-051, pt5-066, pt5-067, bss5-054, bss5-058, X2, X23, tech5-035, tech5-036, mgmt5-006, mgmt5-008, mgmt5-035), `ROUND-2-OUTCOME.md` section 5, `README.md` W rows. Paths below are under `ontologies/product-team/` unless stated otherwise.

## Changed

- **pt5-066, mgmt5-035 (risk insight back).** `tools/operations/team-risk-reporting.yaml`: new operation `pt:operation/team-risk-reporting/record-risk-insight` (accountable and approver `pt:role/work-coordinator`, `ai_agent: with_person`, guarantees 8 and 13). It takes in `mgmt:event/risk-insight-sharing/risk-insight-issued` as an input fact. No `consumes` entry yet, because the Product Team's row has no cross-domain contract (mgmt5-035 says the entry follows once the row has one). Open question reworded. `knowledge-catalog/contracts/team-risk-reporting.md`: input row names the operation; new output "The risk insight, as received"; new guarantee 13; open question 5 settled. `knowledge-catalog/capabilities/team-risk-reporting.md`: open question 8 settled.
- **pt5-044 (no report between quarters, option B).** Contract guarantee 12 added. Contract open question 8 and capability open question 9 settled. Tool design open question added.
- **bss5-058 and X2 (one meaning of "security", option A).** Contract guarantee 11 added. Contract open question 2 and capability open question 2 now say how P-22's security route and P-32's "security" heading fit.
- **pt5-042, mgmt5-006, X23 (return events).** `tools/operations/deadlock-escalation.yaml`: three `consumes` entries on `pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations`, each taken in by `record-escalation-outcome`:
  - `mgmt:event/escalated-deadlock-resolution/management-decision-returned`
  - `board-answer-returned`
  - `escalation-stalled`

  The input notes, open note and open question are updated. In `knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-escalations.md`, the Required rows name the three events, and open question 9 is settled.
- **tech5-035 (option B: one contract per team).** Open question 8 of the same cross-domain contract is settled.
- **mgmt5-008 (emergency access used).** `tools/operations/responsibility-allocation.yaml`:
  - New operation `pt:operation/responsibility-allocation/record-emergency-access-use` (a Proposal). The caller is `pt:role/tmlu-steward`, by analogy with R-06; no source names one. `ai_agent: none`.
  - New `events` section: emits `pt:event/responsibility-allocation/emergency-access-requested` and consumes `mgmt:event/break-glass-access-custody/emergency-access-used`, both on `mgmt:catalog/contract/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access`.

  In `knowledge-catalog/contracts/responsibility-allocation.md`, the input row names the event and the operation, guarantee 8 is new (*Proposed*), and open question 7 is updated.
- **bss5-054 (recruiting partners).** `tools/operations/member-selection-and-hiring.yaml`:
  - New operations `request-partner-search` and `request-partner-engagement-help` (caller `pt:role/membership-coordinator`, by analogy with `request-screening`).
  - Emits `pt:event/member-selection-and-hiring/partner-search-requested` and `partner-engagement-help-requested`.
  - `read-fitting-recruiting-partners` consumes `bss:event/recruiting-partner-search/partner-recommendation-approved` (a Proposal id, pt4-041) and `bss:event/recruiting-partner-engagement-support/partner-contract-signed`, and gets a new input for the signed contract.
  - All four events use `bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners`.

  In `knowledge-catalog/contracts/member-selection-and-hiring.md`, the input rows are updated, a "signed contract" input and two request outputs are added, and guarantee 14 is new (*Proposed*).
- **pt5-091 (two-boards sweep, my own files).** Where a human team's step went "to The Board", it now says "the board of directors" (or "the board" once introduced). This covers:
  - the capability entries, contracts and specifications for `consensus-decision-making`, `deadlock-escalation` and `member-selection-and-hiring`;
  - the cross-domain contract `consensus-decisions-escalation-to-governance-escalations`;
  - the tool designs `deadlock-escalation.yaml` and `consensus-decision-making.yaml`.

  Two scenario names in `specifications/deadlock-escalation.feature` changed with their citing contract lines: "The team never sends a matter to the board of directors" and "The board's answer on a referral is recorded as such". Decision citations such as "(The Board, P-35, ...)", "The Board's escalation answers E-0 to E-3" and "The Board's words for C-32" were kept. The retired `consensus-decisions-escalation-to-governance-matters-for-the-board.md` was left unchanged (pt5-067 B).
- **pt5-018 (descriptions).** Wrote the 16 TODO permission descriptions and the 8 TODO access-capability labels and descriptions for my domain in `tools/permissions.yaml` and `tools/access-capabilities.yaml`, and marked each `described: true`.
- **pt5-013 (retests).** Added retest lines to `domain-models/competency-questions.md` for `pt-access-01`, `pt-access-03`, `pt-establishment-03`, `pt-termination-03`, `pt-facilitation-01`, `pt-workplan-03` and `pt-kaizen-01`. These were read again, not re-graded. `pt-readiness-04`, `pt-rebuild-01` and `pt-rebuild-05` cite `pt.undecided.team-side-without-members`, which is still `draft` in `errors.md`, so those are not retired-code cites and were left alone. `pt-deadlock-01` to `-03`, `pt-removal-03`, `pt-termination-01`, `pt-establishment-01` and `pt-rebuild-05` were already retested.
- **pt5-035.** Added "Persistent deadlock" (P-34) to `knowledge-catalog/glossary.md`, after "Deadlock escalation". The shared-meaning row in the escalations contract now points to it.

## Graph changes needed

- None for new roles. Every role used already exists: `pt:role/work-coordinator`, `pt:role/tmlu-steward`, `pt:role/membership-coordinator` and `pt:role/consensus-facilitator`.
- R-01: `pt:role/membership-coordinator` gives the Product Team's member count to `bss:subdomain/service-usage-demand-reporting`. No capability or operation is named for it, so no `owned_by` or `relates_to` edge can be drawn yet.

## Error codes needed

- **Retire:** none. `pt.undecided.team-risk-reporting-cycle-not-defined` stays (pt5-022). No Management policy entry states P-32 yet: `management/knowledge-catalog/policies/` has no entry with the quarterly cycle. It is still cited by `team-risk-reporting.md` and `propose-team-risk-report`.
- **Add:** none.
- **Widen:** none.

## Context-map links implied

- None new. The rows used already exist:
  - Project management (Product Team) to Enterprise risk (Management Team), two-way.
  - Consensus decisions & escalation (Product Team) to Governance (Management Team), two-way since E-0 to E-3.
  - Responsibilities & TMLUs (Product Team) to Workplace technology & support (Management Team), two-way (mgmt3-041).
  - Recruiting partner sourcing (Business Support) to Membership & hiring (Product Team), bss3-025. The cartographer widens its label: "the agreed terms and the signed partner contract back; the team's request for a search or engagement help" (bss5-054, as in `apply/bss-people-enablement.md`).
- R-01 member count: the row Membership & hiring to Service usage & demand reporting already exists in `context-map.md`.

## Other domains' files

- `management/knowledge-catalog/contracts/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access.md` (`mgmt-shared-operations`): in Exposed and open question 1, replace "is `pt-management`'s to name (Proposal: ...)" with "is `pt:operation/responsibility-allocation/record-emergency-access-use` (a Proposal, fifth open register, mgmt5-008)".
- `management/tools/operations/escalated-deadlock-resolution.yaml` (`mgmt-strategy-governance`):
  - The stall operation is named `issue-stall-notice`, but the agreed name was `send-stall-notice` (FINAL-SET pt5-042, mgmt5-006). Confirm which name stands. My files cite the event only, so either works.
  - The open note "the events cite the escalation rows' existing contracts, which do not yet list the return events" is now done for the Product Team's contract.
- Enterprise risk policy entry (`mgmt-risk-compliance`): state P-32 (quarterly, within 15 working days of quarter end) in a `management/knowledge-catalog/policies/` entry. Then the steward retires `pt.undecided.team-risk-reporting-cycle-not-defined` and removes it from `propose-team-risk-report` (pt5-022).
- Enterprise risk (`mgmt-risk-compliance`): a cross-domain contract for the Product Team's row Project management to Enterprise risk is still not written. When it is, `record-risk-insight` gets its `consumes` entry.
- Main session, after `generate_tools.py`: descriptions for the four new permissions.
  - `pt:permission/team-risk-reporting/record-risk-insight`: "Record the risk insight Enterprise risk shares back on the team's reported risks, for the team's own use; it approves nothing."
  - `pt:permission/responsibility-allocation/record-emergency-access-use`: "Record with the team's own records that emergency access was used for the team's critical account and the account handed to an authorised holder. People only; no AI agent."
  - `pt:permission/member-selection-and-hiring/request-partner-search`: "Ask Business Support's Recruiting partner sourcing to find recruiting partners that fit a hiring need."
  - `pt:permission/member-selection-and-hiring/request-partner-engagement-help`: "Ask Business Support's Recruiting partner sourcing for help engaging the recruiting partner the team chose."

  If regrouping clears the labels, re-check `pt:access/team-risk-reporting`, `pt:access/responsibility-allocation` and `pt:access/member-selection-and-hiring`.
- `management/knowledge-catalog/policies/team-failure-determination-reserved-to-the-management-team.md` (Management's owner): add P-31 as `status: draft`. A team is judged failing on signs of poor decision-making, not on its product's results; a failing product (P-30) is not by itself a sign of a failing team. Which signs count is still open.

## W rows done and not done

| Row | State |
| --- | --- |
| pt5-091 two-boards sweep | Done in my own files (above). The steward's grep check is still to run. |
| pt5-013 retests | Done (7 questions noted; 3 are not retired-code cites). Not re-graded: grading is the knowledge steward's. |
| pt5-018 descriptions | Done for the existing TODO entries. The four new permissions wait for `generate_tools.py` (text above). |
| pt5-017 | Not mine to run: the generators are the main session's. My descriptions are done. |
| pt5-022 | Not done. Waits on the Enterprise risk policy entry (Management's). |
| pt5-029 | Nothing to do on this side: the contract and the event are written. The Management side's contract is `mgmt-human-resources`'s. |
| pt5-031 personal-data flags, listed for `bss-data-management-security` | New in this apply: `record-risk-insight` false; `record-emergency-access-use` true (input, output and consumed event); `request-partner-search` and `request-partner-engagement-help` false; the signed-contract input false; `management-decision-returned` and `board-answer-returned` consumed true; `escalation-stalled` false. From the fourth register: `withdraw-escalation` false; `record-help-request-closed`, `record-cover-ended-after-non-return`, `record-departure-notice`, `record-hire-outcome`, `request-emergency-access` and `hand-over-tmlu-original` true; `read-fitting-recruiting-partners` false. To check: `record-hiring-ended` is true, but it names the vacancy only. |
| pt5-035 | Done (glossary entry). |
| bss5-024 | Nothing for my domain. The Product Team consumes `bss:event/team-usage-reporting/usage-report` in `budget-tracking-and-variance.yaml` (`pt-finance`'s). |
| pt5-005 | Settled already. No action. |

## Open points

1. **R-01:** no source names the operation or capability that sends the Product Team's member count. The role is settled (`pt:role/membership-coordinator`). I did not add an operation.
2. **bss5-054 operation names:** the `ROUND-2-OUTCOME.md` apply note says `request-recruiting-partner-search` and `request-recruiting-partner-engagement`. The cross-domain contract, `apply/bss-people-enablement.md` and my round 1 Proposal say `request-partner-search` and `request-partner-engagement-help`. I used the second pair. This needs confirmation.
3. **Callers named by analogy, not by a source:** `record-emergency-access-use` (TMLU steward) and the two partner requests (Membership coordinator).
4. **P-31:** which signs of poor decision-making count is still open (policy). No file in my domain changes.
5. **pt5-046:** the receiving team's consensus is a precondition of stage 1 of `pt:journey/product-transfer` (`pt-product-evolution`'s). My capabilities need no change: the Consensus facilitator records it with the existing operations.
6. **pt5-067:** live-file rewording of "mediation" and "direction" is the knowledge steward's. My live files only use these words as dated records. The capability id `facilitation-and-mediation-requests` stays: ids are stable.
7. **Stage 2 rows already addressed to me:** I left these for stage 2, as the brief says. One is from `apply/tech-talent-development.md`: add a `consumes` entry for `tech:event/member-transfer-handover/member-declined-move` to `technical-team-member-selection.yaml` (tech5-043). The other is the bss5-054 row in `apply/bss-people-enablement.md`, already covered above.
8. **Personal data:** none recorded.

## Stage 2

Paths below are under `ontologies/product-team/` unless stated otherwise.

### Rows applied

- **`apply/mgmt-risk-compliance.md`, `tools/operations/team-risk-reporting.yaml` (mgmt5-081, pt5-022)** (applied). New `events` entries, both on `mgmt:catalog/contract/enterprise-risk-to-pt-project-management-team-risk-report`: emits `pt:event/team-risk-reporting/team-risk-report-handed-over` from `hand-over-team-risk-report` (`mgmt-risk-compliance`'s Proposal id, adopted here by `pt-management`); consumes `mgmt:event/risk-insight-sharing/risk-insight-issued` in `record-risk-insight`. `pt.undecided.team-risk-reporting-cycle-not-defined` removed from `propose-team-risk-report`. Notes, open notes and open questions updated.
- **`apply/mgmt-risk-compliance.md`, `knowledge-catalog/contracts/team-risk-reporting.md`** (applied). The `cycle-not-defined` error row removed, with a dated note (condition of pt5-022 met: the cycle is in `enterprise-risk-register` guarantee 13); open questions 1 and 5 updated; the new contract linked in sources, the input and output rows and Links. Also `knowledge-catalog/capabilities/team-risk-reporting.md` open questions 3 and 8, to match.
- **`apply/tech-talent-development.md`, `tools/operations/technical-team-member-selection.yaml` (tech5-043)** (applied). `consumes` `tech:event/member-transfer-handover/member-declined-move` on `tech:catalog/contract/advancement-transfer-pathways-to-membership-hiring-member-hand-over`, taken in by `record-team-selection` (which already had the decline as an input); personal data true, as the emitter.
- **`apply/mgmt-shared-operations.md`, `responsibility-allocation.yaml`** and **`apply/mgmt-strategy-governance.md`, the escalations contract and `deadlock-escalation.yaml`**, and **`apply/bss-people-enablement.md`, `member-selection-and-hiring.yaml`**: already done in step 1; checked present. No change.

### Rows not applied

- **`apply/bss-service-management.md`, member count to Service usage & demand reporting (R-01)** (not applied: no source names the operation; the role is settled, `pt:role/membership-coordinator`).

### Still needed from a steward or another agent

- **Product Team steward:** retire `pt.undecided.team-risk-reporting-cycle-not-defined` in `errors.md` once Management's `enterprise-risk-to-pt-project-management-team-risk-report.md` open question 2 no longer cites it (`mgmt-risk-compliance`'s file; no Product Team file cites it now).
- **`mgmt-risk-compliance`:** take the Proposal mark off the event id in that contract (adopted here) and close its open question 1; add the `consumes` entry in `mgmt:operation/enterprise-risk-register/record-risk-report`.
- **Open, not addressed to me in this stage:** the Product Team side has no `consumes` entry for `tech:event/member-transfer-handover/hand-over-made-to-receiving-team` (tech4-069); the consuming operation is not named in the sources I read.
- The step 1 items to others still stand (main session descriptions for the four new permissions; P-31 policy entry; `issue-stall-notice` or `send-stall-notice`).

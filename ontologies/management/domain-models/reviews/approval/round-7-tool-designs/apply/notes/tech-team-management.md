# Round 7 apply notes: tech-team-management

Files changed: 14 of 22 (commitment-matching, conduct-and-conflict-of-interest-application, emergency-referral-and-response, escalation-to-management, member-selection, membership-change-handling, placed-person-admission, profit-share-allocation, responsibility-cover-planning, team-decision-record-keeping, team-risk-reporting, tmlu-negotiation, tmlu-record-keeping, tmlu-review). No operation, event, fact name, error code, precondition or guarantee number, flag, caller or approval block was added, removed or changed; only notes, comments, `when_to_use` and `when_not_to_use` text, `open`, `open_note`, `open_questions` and one `realization_note`.

After the edits: 96 operations, 82 proposed and 14 decided; 30 event entries, 7 proposed and 23 decided. No check was run: the YAML was read again after each edit, not parsed.

## (a) Changes other files need

- **`ontologies/management/tools/operations/emergency-declaration-and-coordination.yaml`** (B25; home agent `mgmt-risk-compliance`, which consented), consumes entry for `tech:event/emergency-referral-and-response/emergency-referral`, `fact`: "An emergency referral from the Technical Team, for an incident in its own tooling" -> "An emergency referral from the Technical Team". The emitting entry in `emergency-referral-and-response.yaml` is unchanged ("Emergency referrals to the Management Team").
- **`ontologies/technical/tools/lexicon.yaml`, `permissions.yaml`, `access-capabilities.yaml`**: no fact name, purpose, caller or permission id changed in the 22 files, so reassembly should change nothing for this domain beyond status. B38: the hand-written descriptions for these 22 files were not read in full, and no wrong one was found; they are not to be recorded as reviewed.
- The three rows on `permissions.yaml` in the worklist (`adr-and-ddr-practice`, `ontology-practice-assessment`) are Knowledge Engineering's, not this domain's.
- **Error vocabulary, glossary, graph, context map:** nothing needed from this apply.

## (b) Stale text met in accepted contracts (later work; not changed)

- `ontologies/technical/knowledge-catalog/contracts/conduct-and-conflict-of-interest-application.md`, open question 2: "No cross-domain contract carries the code and the rule from Governance ... It is the Management Team's to write." The contract exists: `mgmt:catalog/contract/governance-to-tech-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule`.
- `ontologies/management/knowledge-catalog/contracts/common-member-selection.md`, guarantee 3 and the error row for `mgmt.declined.consensus-not-reached`: the outcome of an escalation is called "direction". K-03 makes it input for a team other than the Management Team (tech4-030 replaced the word in the Technical contracts).
- `ontologies/technical/knowledge-catalog/contracts/tmlu-negotiation.md`, open question 3, and `tmlu-review.md` (the facilitation row), as the operations files cited them: the context-map row for TMLU facilitation is now in the Technical context map. The contracts were not re-read for this.
- `ontologies/technical/knowledge-catalog/contracts/team-risk-reporting.md`, Inputs row "The work plan and members' commitments", and `responsibility-cover-planning.md`, Inputs row "The team's responsibilities and their holders": each names TMLU records or commitments as a source for an operation an AI agent calls unattended, and does not say whether the agent reads the content (C-04). Open under B31.
- `ontologies/technical/knowledge-catalog/contracts/membership-change-handling.md`, Inputs row "The team's membership": its only *Proposed* part (where the membership is recorded, open question 6) makes `read-membership-change` and `issue-member-count` proposed under A6, although R-01 and bss4-056 decide the member count. A decision on open question 6 would release both.

## (c) Rows not applied, and why

- Findings line 60 (`escalation-to-management`, `open_questions` 7, the personal-data line on the escalated hiring decision): open, no text given; the contract's open question 2 was not re-read. Left as it is.
- Findings line 111 (`tmlu-review`, `open_questions` 5, "no context-map row carries it to the Technical Team"): out of date, but the new text is open (whether an operation is then wanted is not decided). Left as it is.
- Findings line 118 (kind 4, a subdomain written as acting, all 22 files): open; the wording is the accepted contracts'. Nothing changed.
- Findings line 119 and B10: no consumes entry added for `screened-candidates`, `training-delivered` or `current-materials`; no decision names a Technical receiving operation.
- Findings line 120 (B25): the fix is in a Management file; see (a).
- Findings lines 34 and 59, and worklist rows `mgmt-strategy-governance-a:131` and `:132`: not marked proposed. In each contract row the only *Proposed* part is the personal-data cell, so under A5 the events are decided: `tech:event/emergency-referral-and-response/emergency-referral` and the two entries each of `management-decision-returned` and `board-answer-returned`. Row 131 is on a Business Support contract and is not this domain's file.
- Worklist rows `flags-tech-c:11` to `:14` (B31): no `ai_agent` value changed and no input note reworded, as no text is given. Each of the four operations stays `open: true` and proposed, and its `open_note` gained: "How far the rule that no AI agent reads the content of a TMLU (C-04) reaches for this operation is open (approval round 7)." The same sentence was added to `commitment-matching/propose-commitment-match`, which Part B names as raised.
- `mgmt:event/break-glass-access-custody/emergency-access-used` (consumes) is taken as decided: the contract between domains carries the fact in a decided Exposed row and the event id is not marked *Proposed*; only the name of the team's consuming operation is, and that operation (`record-emergency-access-use`) is marked proposed. If the other reading is wanted, it is one more proposed event.
- B15: applied with the text `tech-architecture-standards` gave in its consent file: "the referral itself goes to outside emergency services, not to Durion's systems" -> "the referral itself goes to Enterprise risk (Management Team), not to Durion's systems". The `realization` value is unchanged.
- B35: four lines that only said the flags were unreviewed were replaced with the agreed text (emergency-referral-and-response, escalation-to-management, member-selection, team-risk-reporting). Four lines that also say something else kept that part and had only the stale clause replaced with the agreed text (membership-change-handling, placed-person-admission, tmlu-record-keeping, team-decision-record-keeping).
- A8: no kind 5 row was written on these files; no flag changed.
- A9: every operation with `ai_agent: unattended` in the 22 files already has `on_behalf_of: required`; nothing changed.
- A6, read again: the 18 operations the findings called "proposed in part" are all marked proposed. Three more that the findings left decided on the narrow reading are now marked proposed: `escalation-to-management/withdraw-escalation` (the output row "The withdrawal" carries a *Proposed* event id), `membership-change-handling/read-membership-change` and `membership-change-handling/issue-member-count` (the input row "The team's membership" is *Proposed* in part).
- `escalation-to-management/withdraw-escalation` keeps `open: false`; its note already says the event id is candidate wording.
- `team-risk-reporting/approve-team-risk-report` keeps `open: true`: its note names the Proposed event id, which is not settled.

## (d) `open: true` set to `false`

- `emergency-referral-and-response/record-emergency-outcome` (A4): the note named only a settled point. Cites open register 2, mgmt2-046 (the closure is an input from Enterprise risk; contract open question 4, closed). Now decided.
- `team-risk-reporting/read-team-risk-report` (A4): the note named only settled points. Cites open register tech-068 and fifth open register tech5-034. Still proposed: guarantee 6 and the draft code `tech.not-found.no-team-risk-report`.
- `conduct-and-conflict-of-interest-application/list-declared-interests` (A3): the open point (who beyond the Consensus facilitator may see the declarations, contract open question 4) is about who else may read, not the operation's own; it moved to the file's `open_questions`. No decision settles the point itself. Now decided: precondition 1, guarantee 2 and its code are decided.

Decided operations (14): commitment-matching/approve-commitment-match; conduct-and-conflict-of-interest-application/list-declared-interests; cross-team-improvement-sharing/list-improvements-to-show; emergency-referral-and-response/record-emergency-outcome; escalation-to-management/propose-escalation, record-facilitation-request, hand-over-escalation, record-escalation-outcome, read-escalation; member-selection/request-screening, request-training; placed-person-admission/read-admission-status; responsibility-allocation/record-allocation; tmlu-negotiation/read-negotiation-status.

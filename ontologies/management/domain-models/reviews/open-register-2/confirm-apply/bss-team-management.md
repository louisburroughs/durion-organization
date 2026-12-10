---
id: mgmt:domain-model/review/open-register-2/confirm-apply/bss-team-management
status: draft
owner: Management Team (Governance)
---

# Confirm-apply notes: bss-team-management (step 2)

Carried from [`../CONFIRMATIONS.md`](../CONFIRMATIONS.md), read with [`../LEFT-OPEN.md`](../LEFT-OPEN.md) and the four step 1 lists ([`lists-business-support.md`](lists-business-support.md) and the others). Of the points to apply, only point 2 (original TMLU custody) and point 16 (settled codes) touch this domain's files; point 6 (the route to The Board through Governance) is the cartographer's, but the escalation contract named The Board directly, so its wording was brought into line. Points 1, 3, 5, 9, 10, 13, 14, 19 and 20 change no file of the Team Management domain (point 3: no Team Management file cites the removed invariant `budget-check-result-binds-the-vacancy`). Point 15: none of its codes is cited in a Team Management file (list 2 of the Business Support list). Point 23: the two warnings for this domain were checked against the other side (below). Every changed file stays `status: draft`; each carries the source line `ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point …)`. No file says "Governance team"; no personal data was written.

## Changed

| Point | File | What changed |
| --- | --- | --- |
| 16 | `ontologies/business-support/knowledge-catalog/contracts/consensus-decision-making.md` | Error row `bss.undecided.own-persistent-deadlock-criteria` removed; guarantee 8 ends "No criteria for a persistent deadlock are needed before escalation: any member may escalate once consensus facilitation has failed" (Conflict 4, Coaching & Advice 1, Strategy & Governance 7); open question 2 settled; Related-capabilities row reworded. Sources added. |
| 16 | `ontologies/business-support/tools/operations/consensus-decision-making.yaml` | `record-consensus-outcome`: code removed from `errors`; open_note says the criteria and the route to The Board are settled. |
| 16 | `ontologies/business-support/knowledge-catalog/capabilities/consensus-decision-making.md` | Open question 3 settled (no persistent-deadlock criteria needed). Sources added. |
| 16 | `ontologies/business-support/knowledge-catalog/specifications/consensus-decision-making.feature` | Header: the criteria moved from "undecided" to settled (Conflict 4). |
| 16, 6 | `ontologies/business-support/knowledge-catalog/contracts/escalation-to-management-team.md` | Error row `bss.undecided.own-persistent-deadlock-criteria` removed and the error-section preamble says why (replacement where facilitation was not tried: `bss.not-ready.own-consensus-facilitation-not-tried`); open question 4 settled. Point 6: the output to The Board and guarantee 9 now say "through Governance, which puts the matter to the board". Sources added. |
| 16 | `ontologies/business-support/tools/operations/escalation-to-management-team.yaml` | `hand-over-escalation`: code removed from `errors`; open_note reworded. |
| 16, 6 | `ontologies/business-support/knowledge-catalog/capabilities/escalation-to-management-team.md` | Exceptions: The Board reached through Governance; new settled bullet "No persistent-deadlock criteria are needed"; the open bullet on persistent deadlock removed; open question 4 settled (stage 1 gap listed for the graph). Sources added. |
| 16 | `ontologies/business-support/knowledge-catalog/specifications/escalation-to-management-team.feature` | Header: source for Conflict 4 and points 6 and 16; the criteria removed from "undecided". |
| 16 | `ontologies/business-support/knowledge-catalog/contracts/member-departure-handover.md` | Rows of `bss.undecided.responsibility-no-member-takes`, `bss.undecided.shared-secrets-handover` and `bss.undecided.handover-without-the-member` removed; the `taking-member-not-agreed` row's next step names Team Management 9. New guarantees 11 (no taker: the team's consensus between a staffing need and outside help, after its budget check; TM 9), 12 (sole-held access and shared secrets named, second holder found before removal, Identity & access management changes the secrets at revocation; DMS 9) and 13 (a handover without the member continues from preserved records and break-glass custody; Conflict 2). Output "handover of shared secrets" filled from DMS 9. Open questions 3, 6 and 7 settled; open question 1 narrowed (the internal row to Identity & access management now exists; its reason text reads against Conflict 2). Sources added. |
| 16 | `ontologies/business-support/tools/operations/member-departure-handover.yaml` | `record-responsibility-reallocation`: the two settled codes removed; open_note reworded. `record-work-in-progress-handover`: the two settled codes removed; new conditional input and output "The sole-held access and the shared secrets the departing member holds, named, and the second holder the team has found" (to `bss:subdomain/identity-access-management`); guarantees [2, 3, 7, 9, 12, 13]; `open: false`. `read-handover-status` open_note and the file's open_questions reworded. |
| 16 | `ontologies/business-support/knowledge-catalog/capabilities/member-departure-handover.md` | Exceptions: three settled bullets (DMS 9, Conflict 2, TM 9); open bullets cut to the definition of a shared secret, the notice to the team, and the return. Open questions 3 (in part), 8 and 9 settled. Sources added. |
| 16 | `ontologies/business-support/knowledge-catalog/specifications/member-departure-handover.feature` | Header: the three settled points listed as "settled, no scenario yet". |
| 16 | `ontologies/business-support/knowledge-catalog/contracts/responsibility-allocation.md` | Consensus input `always`; precondition 3 widened to every allocation (TM 4); new guarantees 8 (every allocation by consensus) and 9 (no taker: TM 9). Rows of `bss.undecided.own-allocation-consensus` and `bss.undecided.responsibility-no-member-takes` removed; the consensus row widened to any allocation; the member-not-agreed row's next step names TM 9. Open question 1 settled; 2 narrowed to first responsibilities not agreed. Sources added. |
| 16 | `ontologies/business-support/tools/operations/responsibility-allocation.yaml` | `record-responsibility-allocation`: consensus input `required: always`; guarantees add 8 and 9; the two settled codes removed; open_note reworded. |
| 16 | `ontologies/business-support/knowledge-catalog/capabilities/responsibility-allocation.md` | Exceptions: two settled bullets (TM 4; TM 9); open bullets cut. Open questions 1 and 2 updated. Sources added. |
| 16 | `ontologies/business-support/knowledge-catalog/specifications/responsibility-allocation.feature` | Header: the two settled points; "not covered" list cut. |
| 16 | `ontologies/business-support/knowledge-catalog/contracts/tmlu-negotiation.md` | Row of `bss.undecided.own-tmlu-negotiation-not-concluded` removed; the first-TMLU `own-consensus-not-reached` row's next step names the mediation route for a new hire too; new guarantee 12 (a new hire's first TMLU not agreed follows the Team Management 6 route; rests on TM 6, bss-118 and the two context-map rows that carry "a first TMLU" without limiting it to a transfer; Conflict 20 not cited, Board answer 8). Open question 6 settled. Rules paragraph records the retirement, and that `bss.undecided.first-responsibilities-of-transferred-member` is settled by TM 5 (precondition 3). Source added. |
| 16 | `ontologies/business-support/tools/operations/tmlu-negotiation.yaml` | `record-negotiation-concluded`: code removed; guarantee 12 added; open_note reworded (only the TMLU procedures stay open). |
| 16 | `ontologies/business-support/knowledge-catalog/capabilities/tmlu-negotiation.md` | Exceptions: settled bullet for a new hire's first TMLU; the open bullet removed; open question 6 settled. Source added. |
| 16 | `ontologies/business-support/knowledge-catalog/specifications/tmlu-negotiation.feature` | Header: settled, no scenario yet; "undecided" list cut. |
| 2, 16 | `ontologies/business-support/knowledge-catalog/contracts/tmlu-record-keeping.md` | Input "That a termination case concerning the member has started" (replaces "A request for the original"); two outputs added (the original to Governance; the fact of the hand-over); precondition 4 (a termination case has started); guarantee 2 points to new guarantee 10 (the team keeps its originals and hands one to Governance only when a termination case starts; the person covering the governance role stores it). Row of `bss.undecided.own-original-tmlu-custody` replaced by a row for an original asked before a case has started (`bss.not-permitted.own-tmlu-content-stays-in-team-records`, exists). Open question 7 settled in part (whether a copy stays with the team stays open). Source added. |
| 2 | `ontologies/business-support/tools/operations/tmlu-record-keeping.yaml` | New operation `bss:operation/tmlu-record-keeping/hand-over-tmlu-original` (command; input from `mgmt:subdomain/employment-separation`; outputs to `mgmt:subdomain/governance` and Responsibilities & TMLUs; precondition [4]; guarantees [2, 7, 10]; no AI agent; open for the rows and the copy question). Draft name chosen by this agent (point 17 rule). The open_question on the missing operation replaced. |
| 2 | `ontologies/business-support/knowledge-catalog/capabilities/tmlu-record-keeping.md` | Exceptions bullet on the original rewritten to point 2; open bullet and open question 7 narrowed. Source added. |
| 2 | `ontologies/business-support/knowledge-catalog/specifications/tmlu-record-keeping.feature` | Header records point 2. Two scenarios added, worded from the decision text only: "The original goes to Governance when a termination case starts" and "The original stays in the team while no termination case has started". |
| 2 | `ontologies/business-support/knowledge-catalog/policies/business-support-team-keeps-its-own-tmlu-records.md` | Point 2 of the Statement extended with The Board's answer; open question 1 narrowed to the copy. Source added. |
| 16 | `ontologies/business-support/knowledge-catalog/contracts/cross-team-improvement-sharing.md` | Row of `bss.undecided.own-walk-handover-route` removed (bss-066; internal row "Project management | Team & individual coaching"); inputs, output and Links no longer say "no context-map row"; open question 1 settled (the row is drawn one way only; bss-066 makes it two-way). Sources added. |
| 16 | `ontologies/business-support/tools/operations/cross-team-improvement-sharing.yaml` | Code removed from `propose-improvement-for-walk` and `record-improvement-brought-back`; notes and open_questions reworded. |
| 16 (in part) | `ontologies/business-support/knowledge-catalog/contracts/hiring-under-corporate-procedures.md` | The `own-hire-handover-message` row narrowed to the approval, a decline or a withdrawal coming back; open question 1 settled in part (hand-over row, TM other 18 and bss-067 (b); first-day hand-back row); Links updated. Sources added. |
| 16 (in part) | `ontologies/business-support/tools/operations/hiring-under-corporate-procedures.yaml` | `hand-over-selected-hire`: code removed, open_note reworded. `record-hire-outcome` keeps it. open_questions reworded. |
| 16 (in part) | `ontologies/business-support/knowledge-catalog/capabilities/hiring-under-corporate-procedures.md` | Open question 1 settled in part. Source added. |

## Point 16: the steward's matches for this agent

**Confirmed (20), retire:** list 1 rows 4, 5, 13, 14, 18, 20, 25, 26, 30, 31, 32, 33, 34, 35, 36, 41, 72, 91, 92, 93. Two notes on readings: row 31 (`own-allocation-consensus`) rests on Team Management 4 ("whatever binds the team … is agreed by the team's consensus"), read as covering an allocation; row 26 (`own-tmlu-negotiation-not-concluded`) rests on Team Management 6 and bss-118 and on the context-map rows for "a first TMLU" (not on Conflict 20, which Board answer 8 keeps for the other teams).

**Confirmed in part, kept (1):** row 3, `bss.undecided.own-hire-handover-message`. The hand-over (Team Management other 18; bss-067 (b)) and the first-day hand-back have rows; the hire approval, a decline and a withdrawal coming back have none. The code stays on `record-hire-outcome` only, with its meaning narrowed (below).

**Doubtful, kept open (10):** list 1b rows 1 (`corporate-budget-procedures-not-defined`: cited only in Financial Advisory files; not this agent's to retire), 7 (`own-vacancy-opening-step`: the Management decisions of 5 December 2026 bind the vacancy to the budget check but do not say whether a Management step is needed), 23 (`resignation-receiver-not-defined`: a role question), 24 (`own-cover-and-departure-handover-split`), 25 (`own-first-responsibilities-not-agreed`: Team Management 6 names the route for a first TMLU only), 26 (`own-unmatched-work-next-step`: Team Management 9 speaks of capacity shortfall, not unmatched planned work), 32 (`own-profit-share-allocation-handover-to-payroll`: the internal Management Team row "Team budget & profit-share allocation | Bonus allocations, to Payroll & benefits" exists; whether a profit-share allocation travels as a bonus allocation is not stated), 54 (`own-key-person-dependency-risk-reporting`), 56 (`tmlu-commitment-coaching-for-team-without-link`: confirmed as kept by point 14 A; owner `bss-coaching-advice` for the row; see Other domains' files), 67 (`own-plan-deviation-not-defined`). Management list 1b row 65 (`mgmt.undecided.risk-report-link-not-agreed`): no Team Management file cites it; this domain's `team-risk-reporting` raises `bss.undecided.own-team-risk-report-link-not-agreed` on the same gap, which stays (no row from Project management to Enterprise risk).

## Graph changes needed

| Point | Team graph | Change (exact ids) |
| --- | --- | --- |
| 16 | business-support | `bss:journey/unresolved-issue-escalation`, stage 1 ("Recognition that consensus has failed"): remove the `gap` "The point at which the team treats consensus as failed is not defined." (any member may escalate once consensus facilitation has failed; steward survey, Conflict 4 and Coaching & Advice 1; Strategy & Governance 7). |
| 2 | business-support | `bss:journey/unfulfilled-commitment-resolution`, stage 5: replace the `gap` "How the team passes the original TMLU to the Management Team in a case that leads to termination is not described." with "The team hands the original to Governance only when a termination case starts; whether a copy stays with the team is not decided (open register 2, CONFIRMATIONS point 2)." |
| 16 | business-support | Same journey, stage 3: the `gap` on a conflict coach from the same team is answered by Team Management 16 and the internal row "Responsibilities & TMLUs | Conflict coaching & advice | … by a member not party"; remove it if the steward agrees (not a code of the lists, observed only). |
| 16 | business-support | Edge `bss:capability/responsibility-allocation` `requires` `bss:capability/consensus-decision-making` (already listed by the earlier apply): basis now Team Management 4 and 5 (every allocation), not first responsibilities only. Journeys that use `responsibility-allocation` with no consensus stage (`bss:journey/long-absence-cover`, `key-person-cover-planning`, `member-resignation`, `member-departure-other-separation`, `capacity-shortfall-response`, `new-service-introduction`) are listed for `bss-coaching-advice` and the steward to check; no stage is named by the decision, so none is added here. |
| 16 | business-support | Edge `bss:capability/member-departure-handover` `requires` `bss:capability/consensus-decision-making` and `precedes` `bss:capability/access-revocation` (already listed by the earlier apply) still stand. |

## Error codes needed

| Point | Team | Code | Meaning or action |
| --- | --- | --- | --- |
| 16 | Business Support | `bss.undecided.own-persistent-deadlock-criteria` | retire. Settled by Conflict 4, Coaching & Advice 1 (and Management Strategy & Governance 7): any member may escalate once facilitation has failed. Replacement where facilitation was not tried: `bss.not-ready.own-consensus-facilitation-not-tried`. |
| 16 | Business Support | `bss.undecided.handover-and-revocation-order` | retire (Conflict 2); no file cites it. |
| 16 | Business Support | `bss.undecided.handover-without-the-member` | retire (Conflict 2); no replacement. |
| 16 | Business Support | `bss.undecided.responsibility-no-member-takes` | retire (Team Management 9); replacement `bss.not-ready.taking-member-not-agreed` (departure handover) and `bss.not-ready.own-allocation-member-not-agreed` (allocation), each with the TM 9 next step. The `own-cover-no-member-able` row's "Related" text cites it: retire together. |
| 16 | Business Support | `bss.undecided.shared-secrets-handover` | retire (Data Management & Security 9); no replacement. |
| 16 | Business Support | `bss.undecided.own-allocation-consensus` | retire (Team Management 4 and 5); replacement `bss.declined.own-consensus-not-reached`. |
| 16 | Business Support | `bss.undecided.own-tmlu-negotiation-not-concluded` | retire (Team Management 6; bss-118); replacement `bss.declined.own-consensus-not-reached`. Its row's "Related: bss.undecided.tmlu-negotiation-without-agreement" is Coaching & Advice's and stays. |
| 16 | Business Support | `bss.undecided.first-responsibilities-of-transferred-member` | retire (Team Management 5); no file cites it. |
| 16 | Business Support | `bss.undecided.own-original-tmlu-custody` | retire (CONFIRMATIONS point 2); replacement for an original asked before a case starts: `bss.not-permitted.own-tmlu-content-stays-in-team-records`. |
| 16 | Business Support | `bss.undecided.own-cover-no-member-able` | retire (Team Management 9); no file cites it. |
| 16 | Business Support | `bss.undecided.own-planning-and-matching-order` | retire (Team Management 8); no file cites it. |
| 16 | Business Support | `bss.undecided.own-tmlu-agreement-before-recording` | retire (Team Management 5; Coaching & Advice 12); no file cites it. |
| 16 | Business Support | `bss.undecided.own-tmlu-commitments-for-matching` | retire (Team Management 8; bss2-060); no file cites it. `bss.undecided.own-tmlu-read-by-ai-for-review` names it as "Related"; that row stays. |
| 16 | Business Support | `bss.undecided.own-work-plan-approval-by-team` | retire (Team Management 4); no file cites it. |
| 16 | Business Support | `bss.undecided.own-plan-adjustment-after-divergence` | retire (Team Management 10); no file cites it. |
| 16 | Business Support | `bss.undecided.own-unfulfilled-commitment-not-defined` | retire (Team Management 7: any member may raise a commitment missed by its agreed date); no contract or tool design cites it. |
| 16 | Business Support | `bss.undecided.own-improvement-showable-content` | retire (Team Management 14); no file cites it. |
| 16 | Business Support | `bss.undecided.own-improvement-showing-consent` | retire (Coaching & Advice 10; Team Management 4); no file cites it. |
| 16 | Business Support | `bss.undecided.own-walk-handover-route` | retire (open register bss-066); no replacement. |
| 16 | Business Support | `bss.undecided.own-candidates-screened-by-team-member` | retire (Team Management 3); no file cites it. |
| 16 | Business Support | `bss.undecided.own-hire-handover-message` (existing, kept) | Narrow the meaning: "The hire approval, a decline or the selected person's withdrawal is to come back to the Business Support Team, and no context-map row carries it." Source column: Team Management other 18 and bss-067 settle the hand-over; the first-day hand-back row exists. |

Each retired row: status `retired`, "Settled and retired: …" in the source column, as the earlier retired rows do. Competency questions citing these codes (list 1 "also" column) need the steward's retest.

## Context-map links implied

| Point | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| 2 | Business Support Team, Responsibilities & TMLUs | Management Team, Governance | The original of a Business Support Team member's TMLU, handed over when a termination case concerning the member starts | Customer-supplier (agreed message, not a gate). Both maps. |
| 2 | Management Team (Employment & separation, which opens the case in `mgmt:journey/termination-tmlu-custody`) | Business Support Team, Responsibilities & TMLUs | That a termination case concerning the member has started and the original is needed | Listed, not drawn: the decision says Governance receives the original from the team but does not name who tells the team; `mgmt-human-resources` and `mgmt-strategy-governance` to confirm. |
| 16 (bss-066) | Business Support Team, Project management | Business Support Team, Team & individual coaching | Existing internal row "a process improvement to show at a walk, process only": make it both ways (improvements brought back), as bss-066 asks ("the same as the Two-way walk rows for the other teams"). |  |
| 16 (Conflict 2) | Business Support Team, Responsibilities & TMLUs | Business Support Team, Identity & access management | Existing internal row "the member's handover done": its reason "Access is revoked after the handover" reads against Conflict 2. Suggested reason: "Access is revoked when the departure takes effect; the handover names sole-held access and shared secrets (Data Management & Security 9; Conflict 2)." |  |
| 6 | Business Support Team, Consensus decisions & escalation | Management Team, Governance (to The Board) | The cartographer's row; the escalation contract now says "through Governance, which puts the matter to the board". |  |

## Domain map

| Point | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| 6 | Business Support | Team Management table, row "Consensus decisions & escalation": "if the team still cannot agree, the matter goes to The Board with each member's position" could add "through Governance" (CONFIRMATIONS point 6). Then `generate_agents.py`. |
| 2 | Business Support | Decisions from review, "Who keeps TMLU records?": "The Management Team holds the original copy for cases that lead to termination" stands; The Board's point 2 row in `decisions-steward-survey.md` already records the route. No edit needed unless the steward wants a pointer. |

## Other domains' files

| Point | Agent | File | What it needs |
| --- | --- | --- | --- |
| 16 | `bss-coaching-advice` | `contracts/consensus-facilitation.md`, `contracts/escalation-readiness-guidance.md`, their entries, specifications and tool designs | They keep `pt.undecided.persistent-deadlock-criteria` and "the criteria are still to define". This agent retired its own code on Conflict 4 and Coaching & Advice 1, and `mgmt-strategy-governance` retired `mgmt.undecided.persistent-deadlock-criteria` on the same reading (`escalated-deadlock-resolution.yaml` open_questions). For the owner to check; the `pt.` code is `pt-management`'s. |
| 16 | `pt-management` | Product Team `pt.undecided.persistent-deadlock-criteria` | Same reading (Strategy & Governance 7) may settle it; for the owner. |
| 16 (bss-066) | `bss-coaching-advice` | `tools/operations/kaizen-and-gemba-walk-organization.yaml` | The other side of the walk route from Project management; no event id named on either side. |
| 14(d), 16 | `bss-coaching-advice` | `errors.md` row `bss.undecided.tmlu-commitment-coaching-for-team-without-link` | For the Business Support Team's own case, the internal row "Responsibilities & TMLUs | Conflict coaching & advice | … by a member not party" now exists. This agent's `tmlu-review` still cites the code (kept under point 14 A); if the owner narrows the code to the Technical and Management Teams, `tmlu-review` can stop citing it. |
| 2 | `mgmt-strategy-governance` | `tools/operations/member-tmlu-record-keeping.yaml` or the Governance capability for termination-case originals | No Management operation receives a Business Support original; `hand-over-member-tmlu-original` covers the Management Team's own records. The other side of `bss:operation/tmlu-record-keeping/hand-over-tmlu-original`. |
| 2 | `mgmt-human-resources` | `mgmt:journey/termination-tmlu-custody` files | Who tells the Business Support Team that a termination case has started (see context-map links). |
| 16 (DMS 9) | `bss-data-management-security` | `access-revocation`, `identity-lifecycle-management`, `privileged-access-register` | `record-work-in-progress-handover` now outputs the named sole-held access and shared secrets to Identity & access management; no event is written; check the receiving operation. |
| 16 | Business Support steward | `domain-models/competency-questions.md` | Questions citing the retired codes (list 1 "also" column) need a retest. |

## Point 23: events with no other side

| Tool design | Event | Other side | Status |
| --- | --- | --- | --- |
| `escalation-to-management-team` | `bss:event/escalation-to-management-team/own-hiring-decision-escalated` (emits) | `mgmt:operation/escalated-deadlock-resolution/read-escalated-decision` | The consumer is now in `ontologies/management/tools/operations/escalated-deadlock-resolution.yaml` (added in this pass by the Management side). Nothing to change here. |
| `resignation-receipt` | `bss:event/resignation-receipt/team-members-resignation` (emits) | `ontologies/management/tools/operations/offboarding.yaml` (Employment & separation) | The consumer is now in `offboarding.yaml`. Nothing to change here. |

## Open points

| Point | Why it could not be carried through |
| --- | --- |
| 16 | `bss.undecided.own-hire-handover-message`: no row carries the hire approval, a decline or a withdrawal back to the team. Kept, narrowed. Should a row be drawn (Talent acquisition to Membership & hiring), or is the first-day hand-back row read as covering it? |
| 2 | Whether the team keeps a copy of an original it hands to Governance: the Management Team's own design says it does (mgmt2-065); point 2 does not say so for Business Support. Not chosen. |
| 2 | Who tells the Business Support Team that a termination case has started (Employment & separation or Governance), and on which row. |
| 16 | Ten doubtful codes kept (listed above). |
| 16 | `bss.undecided.own-team-risk-report-link-not-agreed` stays: Risk & Compliance 5 has each team push one report per cycle, but no row runs from Business Support's Project management to Enterprise risk. For the cartographer and `mgmt-risk-compliance`. |
| 16 | "Shared secret" is not a glossary term; guarantee 12 uses "named" (never the secret itself) as the reading of "names … in its handover". |
| — | Observed again, not carried: the escalation contract's open question 2 says no row carries an emergency referral from Consensus decisions & escalation, but the Business Support context map has "Consensus decisions & escalation | Referral of a possible emergency, to Enterprise risk". |
| 17 | The operation id `hand-over-tmlu-original` is a draft name chosen here. Its permission, access capability and lexicon entry need `generate_tools.py`. |

## Proposals for The Board

None: points 8 and 21 are not this agent's.

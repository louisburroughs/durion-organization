---
id: mgmt:domain-model/review/survey-knock-on/pt-management
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, Pass 1: Product Team, Management

Decisions: `ontologies/product-team/domain-models/decisions-steward-survey.md`, Management 1–17 and Management other 18–20. Management other 19 and other 20 needed no change in this domain's files. Management 14 changed one guarantee here; the rest of it is for other domains (below). All changed files stay `status: draft`; mode and provider in the tool designs are unchanged. Paths are relative to `ontologies/product-team/`. New error codes are written in plain text, without backticks, until they are in `errors.md`, and are left out of the tool designs' error lists.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| Management 1 | knowledge-catalog/capabilities/membership-need-identification.md | The Membership coordinator approves the drafted need; open question 1 settled |
| Management 1, 3 | knowledge-catalog/capabilities/vacancy-definition.md | The role description is agreed inside the consensus to open the vacancy; nothing crosses to Talent acquisition; open questions 1 and 2 settled |
| Management 1, 2, 3, 4 | knowledge-catalog/capabilities/member-selection-and-hiring.md | Selection never delegated; Business Support takes no part in it; any reference check is part of the team's selection; a decline at intake or a withdrawal returns to selection, then sourcing; the hand-over carries no applicant record and triggers its transfer |
| Management 1, 2, 3, 4 | knowledge-catalog/specifications/member-selection-and-hiring.feature | Scenarios for the points above |
| Management 1, 2, 3, 4 | knowledge-catalog/contracts/member-selection-and-hiring.md | Input row (decline or withdrawal); output row "Notice of the hand-over" to Candidate screening support; guarantees 6–9; error rows `mgmt.declined.published-condition-not-met` and `mgmt.withdrawn.selected-person-withdrew` replace `pt.undecided.hire-outside-corporate-procedures`; related edge triggers `bss:capability/applicant-record-keeping` |
| Management 1, 3 | tools/operations/member-selection-and-hiring.yaml | check-selection-readiness closed; hand-over output to `bss:subdomain/candidate-screening-support` |
| Management 5 | knowledge-catalog/capabilities/team-rebuild-cooperation.md | Remaining members consulted; they may object with reasons |
| Management 5 | knowledge-catalog/specifications/team-rebuild-cooperation.feature | Scenario "The remaining members are consulted and may object with reasons" |
| Management 5 | knowledge-catalog/contracts/team-rebuild-cooperation.md | Guarantee 6; objection input and output rows |
| Management 5 | tools/operations/team-rebuild-cooperation.yaml | Objection input and output |
| Management 6, 13 | knowledge-catalog/capabilities/cross-team-improvement-sharing.md | An agreed change is offered without a further consensus; coaching content is never shown at a walk |
| Management 6, 13 | knowledge-catalog/specifications/cross-team-improvement-sharing.feature | Two scenarios |
| Management 6, 13 | knowledge-catalog/contracts/cross-team-improvement-sharing.md | Guarantees 6, 7; `pt.undecided.what-team-shows-at-walk` row removed; new code in plain text; confidentiality-wall policy added |
| Management 6, 13 | tools/operations/cross-team-improvement-sharing.yaml | Open operation closed; guarantees |
| Management 6, 13 | knowledge-catalog/capabilities/team-process-improvement.md | Change agreed by consensus; no coaching content passed on |
| Management 6, 13 | knowledge-catalog/specifications/team-process-improvement.feature | Scenario "No coaching content is passed on to show at a walk" |
| Management 6, 13 | knowledge-catalog/contracts/team-process-improvement.md | Guarantee 6; requires-consensus note |
| Management 6, 13 | tools/operations/team-process-improvement.yaml | hand-over-agreed-change-for-sharing closed |
| Management 6, 17 | knowledge-catalog/capabilities/work-planning.md | Work from other journeys is planned; a work plan needs no consensus |
| Management 6, 17 | knowledge-catalog/specifications/work-planning.feature | Two scenarios |
| Management 6, 17 | knowledge-catalog/contracts/work-planning.md | Guarantees 7, 8; input row |
| Management 6, 17 | tools/operations/work-planning.yaml | Input and guarantees |
| Management 17 | knowledge-catalog/contracts/commitment-and-capacity-matching.md | Precondition 1 extended |
| Management 7 | knowledge-catalog/capabilities/team-decision-record.md | Holds received binding decisions with a stable id; reopened only by consensus |
| Management 7 | knowledge-catalog/specifications/team-decision-record.feature | Three scenarios |
| Management 7 | knowledge-catalog/contracts/team-decision-record.md | Guarantees 5, 6; decision-revisiting row replaced by `pt.not-ready.no-consensus-decision-to-record` |
| Management 7 | tools/operations/team-decision-record.yaml | Errors and guarantees |
| Management 7 | knowledge-catalog/capabilities/progress-tracking.md | Status found wrong at review is corrected on record |
| Management 7 | knowledge-catalog/specifications/progress-tracking.feature | Scenario "Status found wrong at the review is corrected on record" |
| Management 7 | knowledge-catalog/contracts/progress-tracking.md | Guarantee 6; tracked-status-found-wrong row removed |
| Management 7 | tools/operations/progress-tracking.yaml | Error removed |
| Management 8 | knowledge-catalog/capabilities/tmlu-negotiation.md | Consensus with the member as a decider; revisions by the same route; disagreement follows the consensus-failure route |
| Management 8 | knowledge-catalog/specifications/tmlu-negotiation.feature | Two scenarios |
| Management 8 | knowledge-catalog/contracts/tmlu-negotiation.md | Guarantees 6, 8; codes `pt.declined.consensus-not-reached`, `pt.not-ready.no-consensus-decision-to-record` |
| Management 8 | tools/operations/tmlu-negotiation.yaml | Errors closed |
| Management 8, 9 | knowledge-catalog/capabilities/tmlu-record-keeping.md | Recorded only after consensus; fact-only notice to TMLU facilitation |
| Management 8, 9 | knowledge-catalog/specifications/tmlu-record-keeping.feature | Scenarios for the points above |
| Management 8, 9 | knowledge-catalog/contracts/tmlu-record-keeping.md | Precondition 3; guarantees 7, 8; input and output rows; related edges |
| Management 8, 9 | tools/operations/tmlu-record-keeping.yaml | Output to `bss:subdomain/tmlu-facilitation` |
| Management 10, 12, other 18 | knowledge-catalog/capabilities/member-removal-from-team.md | TMLU review first; no AI comparison; raising a removal |
| Management 10, 12, other 18 | knowledge-catalog/specifications/member-removal-from-team.feature | Three scenarios |
| Management 10, 12, other 18 | knowledge-catalog/contracts/member-removal-from-team.md | Precondition 3; guarantees 4 (extended) and 6; `pt.not-ready.tmlu-review-not-held` |
| Management 10, 12, other 18 | tools/operations/member-removal-from-team.yaml | record-removal-raised closed; output to Responsibilities & TMLUs |
| Management 8, 10, 12, other 18 | knowledge-catalog/capabilities/tmlu-review.md | Revision route, resolution before removal, stakes |
| Management 8, 10, 12, other 18 | knowledge-catalog/specifications/tmlu-review.feature | Three scenarios |
| Management 8, 10, 12, other 18 | knowledge-catalog/contracts/tmlu-review.md | Guarantees 8–10; output "That resolution was tried"; three undecided rows removed; related edges |
| Management 8, 10, 12, other 18 | tools/operations/tmlu-review.yaml | Errors and outputs |
| Management 10 | knowledge-catalog/capabilities/deadlock-escalation.md | An unfulfilled commitment goes to a TMLU review or renegotiation first; coaching never a condition |
| Management 10 | knowledge-catalog/specifications/deadlock-escalation.feature | Scenario "An unfulfilled commitment is escalated only after a TMLU review or renegotiation" |
| Management 10 | knowledge-catalog/contracts/deadlock-escalation.md | Precondition 4; guarantee 8; `pt.not-ready.tmlu-review-not-held` |
| Management 10 | tools/operations/deadlock-escalation.yaml | hand-over-escalation: precondition 4, guarantee 8, error |
| Management 11 | knowledge-catalog/capabilities/facilitation-and-mediation-requests.md | Every request in a disagreement sits here; any member may ask alone; check of remaining steps; open questions 1 and 4 settled |
| Management 11 | knowledge-catalog/specifications/facilitation-and-mediation-requests.feature | Header; scenarios "Any member may ask for help alone" and "A check of remaining steps is asked for through the same route" |
| Management 11, 14 | knowledge-catalog/contracts/facilitation-and-mediation-requests.md | Fourth kind of help; output to escalation readiness guidance; guarantee 8; guarantee 3 extended to between teams; `pt.undecided.who-may-ask-for-help` row removed; triggers edge |
| Management 11 | tools/operations/facilitation-and-mediation-requests.yaml | request-help: check output, guarantee 8, `pt.undecided.who-may-ask-for-help` removed, open_note |
| Management 15 | knowledge-catalog/capabilities/member-departure-handling.md | Every departure covered, learned from Employment & separation; no leaver signal; open questions 2 and 5 settled |
| Management 15 | knowledge-catalog/specifications/member-departure-handling.feature | Three scenarios (other departure, termination timing, no leaver signal) |
| Management 15 | knowledge-catalog/contracts/member-departure-handling.md | Input from Employment & separation; leaver-signal output removed; precondition 3; guarantees 9, 10; two undecided rows replaced; open questions 2 and 4 settled |
| Management 15 | tools/operations/member-departure-handling.yaml | New operation receive-departure-notice (closed); undecided codes removed |
| Management 16 | knowledge-catalog/capabilities/long-absence-cover.md | Cover stands on non-return until consensus; hand-back sits here |
| Management 16 | knowledge-catalog/specifications/long-absence-cover.feature | Scenario "The cover stands when the member does not return" |
| Management 16 | knowledge-catalog/contracts/long-absence-cover.md | Two input rows; precondition 5; guarantee 8; guarantee 5 extended; error row; related edge; open questions 4 and 8 |
| Management 16 | tools/operations/long-absence-cover.yaml | New operation end-cover-after-non-return (closed); record-hand-back open_note |
| Management other 18 | knowledge-catalog/capabilities/conflict-of-interest-handling.md | Personal stake: declare and stand aside; shared stake: go ahead with every stake declared; open questions 1 and 2 |
| Management other 18 | knowledge-catalog/specifications/conflict-of-interest-handling.feature | Two scenarios |
| Management other 18 | knowledge-catalog/contracts/conflict-of-interest-handling.md | Guarantees 6, 7; output "How the rule was applied"; two undecided rows replaced; open questions 1 and 2 |
| Management other 18 | tools/operations/conflict-of-interest-handling.yaml | record-rule-applied closed; undecided codes removed |
| Management other 18 | knowledge-catalog/capabilities/consensus-decision-making.md | Stake rule stated; open question 5 narrowed |
| Management other 18 | knowledge-catalog/specifications/consensus-decision-making.feature | Header note |
| Management other 18 | knowledge-catalog/contracts/consensus-decision-making.md | Guarantee 9; personal-stake row narrowed to candidates and the member concerned; open question 3 |
| Management other 18 | tools/operations/consensus-decision-making.yaml | Guarantee 9; open_note |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| Management 1, 3 | Product Team | `pt:capability/vacancy-definition` description: "asking for the vacancy to be opened" is the old position |
| Management 6, 17 | Product Team | `pt:capability/work-planning` description: widen beyond roadmap items |
| Management 11 | Product Team | `pt:capability/facilitation-and-mediation-requests` and `pt:role/team-governance-liaison`: "the team's agreed request" is the old position (any member may ask alone) |
| Management 6 | Product Team | Add `pt:capability/team-process-improvement` requires `pt:capability/consensus-decision-making` |
| Management 6 | Product Team | Add consensus `requires` edges for `pt:capability/profit-share-allocation`, `sales-channel-selection`, `new-venture-proposal` (owners to confirm) |
| Management 3 | Product Team | Add `pt:capability/member-selection-and-hiring` triggers `bss:capability/applicant-record-keeping` |
| Management 8 | Product Team | Replace consensus-decision-making precedes tmlu-record-keeping with `pt:capability/tmlu-record-keeping` requires `pt:capability/consensus-decision-making` |
| Management 9 | Product Team | Add `pt:capability/tmlu-record-keeping` triggers `bss:capability/tmlu-commitment-negotiation-support` |
| Management 10 | Product Team | Replace tmlu-review precedes member-removal-from-team with `pt:capability/member-removal-from-team` requires `pt:capability/tmlu-review` |
| Management 12 | Product Team | Add `pt:capability/member-removal-from-team` triggers `pt:capability/tmlu-review` |
| Management 10 | Product Team | Possible: `pt:capability/deadlock-escalation` precedes `pt:capability/tmlu-review` order for an unfulfilled commitment (not `requires`: other matters need no review) |
| Management 11 | Product Team | Add `pt:capability/facilitation-and-mediation-requests` triggers `bss:capability/escalation-readiness-guidance` |
| Management 13 | Product Team | `governed_by` `bss:policy/coaching-content-stays-behind-confidentiality-wall` from cross-team-improvement-sharing and team-process-improvement |
| Management 12 | Product Team | `pt:journey/member-removal`: new raising stage (member-removal-from-team before tmlu-review) |
| Management 8 | Product Team, Management, Business Support | Agreement and recording stages (consensus-decision-making, tmlu-record-keeping) in `mgmt:journey/product-team-rebuild`, `pt:journey/team-rebuild`, `bss:journey/tmlu-establishment-for-new-member`, `pt:journey/responsibility-reallocation`, `pt:journey/member-exchange`, `pt:journey/long-absence-cover` |
| Management 17 | Product Team | `pt:journey/support-service-review` uses work-planning at stage 4 |
| Management 17 | Technical | `tech:journey/shared-vendor-reselection` uses `pt:capability/mandatory-change-planning` at stage 6 |
| Management 15 | Product Team | `pt:capability/member-departure-handling`: relate to `mgmt:subdomain/employment-separation` as the source of departure notices; description to cover every departure |
| Management 15 | Business Support | `bss:journey/person-access-lifecycle` stage 5: whether it still uses member-departure-handling (the team sends no leaver signal) |
| Management 16 | Management | `mgmt:journey/long-absence` stage 6 uses `pt:capability/long-absence-cover` (hand-back) |
| Management 16 | Product Team | Add `pt:capability/consensus-decision-making` precedes `pt:capability/long-absence-cover` (non-return) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| Management 13 | Product Team | pt.declined.coaching-content-not-shown-at-walk | Add: the team declines coaching content offered for a walk; then backtick it in the contract and list it on propose-improvement-to-show |
| Management 15 | Product Team | pt.not-ready.departure-not-notified | Add: a departure other than a resignation is to be handled and Employment & separation has not told the team; then list it on receive-departure-notice |
| Management other 18 | Product Team | pt.not-permitted.member-with-stake-stands-aside | Add: a member who declared a personal stake is to take part in deciding; then list it on record-rule-applied |
| Management 1–4 | Product Team | pt.undecided.hire-outside-corporate-procedures | Withdraw (and the BSS and Technical mirrors) |
| Management 6, 13 | Product Team | pt.undecided.what-team-shows-at-walk | Withdraw |
| Management 7 | Product Team | pt.undecided.tracked-status-found-wrong-at-review | Withdraw (check other uses) |
| Management 7 | Product Team | pt.undecided.decision-revisiting | Withdraw only after pt-go-to-market, pt-finance and pt-product-evolution files stop using it |
| Management 8 | Product Team | pt.undecided.tmlu-acceptance-procedure | Withdraw |
| Management 8 | Product Team | pt.undecided.tmlu-negotiation-without-agreement | Withdraw |
| Management 8 | Product Team | pt.undecided.tmlu-revision-route-not-defined | Withdraw |
| Management 10 | Product Team | pt.undecided.resolution-before-removal | Withdraw |
| Management 11 | Product Team | pt.undecided.who-may-ask-for-help | Withdraw (competency-questions.md still cites it) |
| Management 15 | Product Team | pt.undecided.departure-route-not-defined | Withdraw (competency-questions.md and a BSS review note cite it) |
| Management 15 | Product Team | pt.undecided.team-leaver-signal-not-defined | Withdraw (same) |
| Management other 18 | Product Team | pt.undecided.stake-shared-by-the-deciders | Withdraw |
| Management other 18 | Product Team | pt.undecided.personal-stake-in-decision | Keep; narrow the meaning to a candidate's stake and the member whose own matter it is |
| Human Resources 10 (pass 2) | Product Team | pt.not-ready.member-agreement-to-move-not-given | Add: an agreed exchange is to be recorded and a member who would move has not agreed, or withdrew before the move took effect; nobody moves. Then backtick it in `contracts/member-exchange.md` and list it on record-exchange-outcome |
| Finance 4 (pass 2) | Product Team | pt.not-permitted.member-allocation-not-in-decision-record | Add: an entry would state a named member's bonus allocation; the allocation stays in Profit participation allocation's own record. Then backtick it in `contracts/team-decision-record.md` and list it on propose-decision-entry |
| Finance 4 (pass 2) | Product Team | pt.undecided.named-member-allocation-in-decision-entry | Withdraw (`competency-questions.md` still cites it) |

## Context-map links implied

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| Management 3 | PT Membership & hiring | BSS Candidate screening support | Notice of the hand-over (triggers the applicant-record transfer) | Published language (applied: product-team) (applied: business-support) |
| Management 3 | BSS Candidate screening support | MGMT Human Resources (Talent acquisition, to confirm) | The selected person's applicant record | Customer-supplier (applied: business-support) |
| Management 4 | BSS Recruiting-partner sourcing | PT Membership & hiring | Recruiting-partner services | Customer-supplier (service) (applied: product-team) (applied: business-support) |
| Management 5 | PT Membership & hiring | MGMT Product portfolio management | Members' objections to a rebuild, with reasons; answers on record (two-way) | Partnership (applied: product-team) |
| Management 9 | PT Responsibilities & TMLUs | BSS TMLU facilitation | Fact-only "first TMLU recorded" (may sit on the existing "TMLU negotiation & reviews" row) | Published language (applied: product-team) (applied: business-support) |
| Management 11 | PT Consensus decisions & escalation | BSS Consensus facilitation & escalation support | Requests for consensus facilitation and for a check of remaining steps | Customer-supplier (service) (applied: product-team) (applied: business-support) |
| Management 15 | MGMT Employment & separation | PT Membership & hiring | Notice of any departure (in a termination, when the member is told) | Published language (applied: product-team) |
| Management 16 | MGMT Payroll & benefits (leave administration, to confirm) | PT Responsibilities & TMLUs | Notice of return or non-return, never the reason | Published language (applied: product-team) |

## Domain map

| Decision | Team | Open question closed, or old text |
| --- | --- | --- |
| Management 7 | Product Team | Revisiting a recorded decision: closed (only by consensus) |
| Management 8 | Product Team | How a TMLU is accepted and revised: closed (consensus with the member as a decider) |
| Management 15 | Product Team | Subdomain row Membership & hiring "the team's side of a member's resignation": old text, now every departure |
| Management 16 | Product Team | Responsibilities & TMLUs: add the hand-back on return and non-return to "reallocating responsibilities and planning cover in a member's long absence" |
| Management other 18 | Product Team | Conflict-of-interest content in Consensus decisions & escalation: closed for a personal stake and a shared stake |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| Management 7 | pt-go-to-market | knowledge-catalog/contracts/marketing-goal-setting.md, sales-target-setting.md and their tool designs | Replace `pt.undecided.decision-revisiting` (reopened only by consensus) |
| Management 6 | pt-go-to-market | sales-channel-selection files | Consensus `requires` |
| Management 7 | pt-finance | marketing-fund-allocation, r-d-fund-allocation | Replace `pt.undecided.decision-revisiting` |
| Management other 18 | pt-finance | bonus-structure-design, profit-share-allocation contracts and tools | `pt.undecided.personal-stake-in-decision` now covers only candidates and the member concerned |
| Management 7 | pt-product-evolution | roadmap-prioritization | Replace `pt.undecided.decision-revisiting` (applied) |
| Management 6 | pt-product-evolution | new-venture-proposal | Consensus `requires` (applied) |
| Management 3, 4 | bss-people-enablement | applicant-record-keeping, preliminary candidate screening | Transfer of the applicant record on the hand-over notice; reference checks are not part of screening (applied) |
| Management 9, 11, 13, 14 | bss-coaching-advice | tmlu-commitment-negotiation-support, escalation-readiness-guidance, consensus-facilitation, conflict coaching files | Fact-only TMLU event; check of remaining steps asked by any member or offered after a failed facilitation; no coaching content at a walk; never a go-between between teams; complaints pointed to HR except where law puts the employer on notice |
| Management 3, 14, 15, 16 | mgmt-human-resources | applicant-record receipt, offboarding, termination-execution, leave-administration | Receipt of the applicant record; complaints; departure notice to the team (termination: when the member is told); return and non-return notice; `mgmt.undecided.team-notification-of-departure`, `mgmt.undecided.no-return-from-long-absence` (applied, except the non-return notice to the team: which Management subdomain sends it is not settled) |
| Management 10, other 18 | mgmt-strategy-governance | escalated-deadlock-resolution; code-of-conduct-and-conflict-of-interest-rule-set-in-governance policy | Sending back an unfulfilled-commitment escalation without a TMLU review; rule content (declare and stand aside; shared stake goes ahead) |
| Management 1 | mgmt (common slots) | common-need-identification, common-vacancy-definition | Approval of the drafted need; role description agreed in the consensus to open |
| Management 1–4 | bss-team-management, tech-team-management | Mirror codes of hire-outside-corporate-procedures | Withdraw with the Product Team code |

## Open points

| Decision | Why |
| --- | --- |
| Management other 18 | Whether the member whose own TMLU or removal is decided counts as having a personal stake, and whether a candidate takes part, are not settled; `pt.undecided.personal-stake-in-decision` stays |
| Management 1–4 | The content of corporate personnel and budget procedures is still parked |
| Management 15, 16 | New operations receive-departure-notice and end-cover-after-non-return need `python3 scripts/generate_tools.py` (permissions.yaml, access-capabilities.yaml, lexicon.yaml are shared and were not edited) |
| Management 11, 15 | `ontologies/product-team/domain-models/competency-questions.md` cites withdrawn codes; its answers need re-testing |
| Management 16 | Which Management subdomain sends the return or non-return notice (leave administration or Employment & separation) is not settled |
| Management other 19, other 20 | No Product Team Management change |
| Finance 4 | Its effect on team-decision-record is pt-finance's row, not handled here |
| All | The validators could not be run from this session (no shell); codes and precondition and guarantee numbers in the changed files were checked by hand against `errors.md` and the contracts |

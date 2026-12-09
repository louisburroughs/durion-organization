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
| Management 1, 3 | Product Team | `pt:capability/vacancy-definition` description: "asking for the vacancy to be opened" is the old position (not applied: gives no wording for the description) |
| Management 6, 17 | Product Team | `pt:capability/work-planning` description: widen beyond roadmap items (not applied: gives no wording for the description) |
| Management 11 | Product Team | `pt:capability/facilitation-and-mediation-requests` and `pt:role/team-governance-liaison`: "the team's agreed request" is the old position (any member may ask alone) (not applied: gives no wording for the description) |
| Management 6 | Product Team | Add `pt:capability/team-process-improvement` requires `pt:capability/consensus-decision-making` (applied) |
| Management 6 | Product Team | Add consensus `requires` edges for `pt:capability/profit-share-allocation`, `sales-channel-selection`, `new-venture-proposal` (owners to confirm) (applied) |
| Management 3 | Product Team | Add `pt:capability/member-selection-and-hiring` triggers `bss:capability/applicant-record-keeping` (applied) |
| Management 8 | Product Team | Replace consensus-decision-making precedes tmlu-record-keeping with `pt:capability/tmlu-record-keeping` requires `pt:capability/consensus-decision-making` (applied) |
| Management 9 | Product Team | Add `pt:capability/tmlu-record-keeping` triggers `bss:capability/tmlu-commitment-negotiation-support` (applied) |
| Management 10 | Product Team | Replace tmlu-review precedes member-removal-from-team with `pt:capability/member-removal-from-team` requires `pt:capability/tmlu-review` (applied) |
| Management 12 | Product Team | Add `pt:capability/member-removal-from-team` triggers `pt:capability/tmlu-review` (applied) |
| Management 10 | Product Team | Possible: `pt:capability/deadlock-escalation` precedes `pt:capability/tmlu-review` order for an unfulfilled commitment (not `requires`: other matters need no review) (not applied: only a possible edge, not decided) |
| Management 11 | Product Team | Add `pt:capability/facilitation-and-mediation-requests` triggers `bss:capability/escalation-readiness-guidance` (applied) |
| Management 13 | Product Team | `governed_by` `bss:policy/coaching-content-stays-behind-confidentiality-wall` from cross-team-improvement-sharing and team-process-improvement (applied) |
| Management 12 | Product Team | `pt:journey/member-removal`: new raising stage (member-removal-from-team before tmlu-review) (applied) |
| Management 8 | Product Team, Management, Business Support | Agreement and recording stages (consensus-decision-making, tmlu-record-keeping) in `mgmt:journey/product-team-rebuild`, `pt:journey/team-rebuild`, `bss:journey/tmlu-establishment-for-new-member`, `pt:journey/responsibility-reallocation`, `pt:journey/member-exchange`, `pt:journey/long-absence-cover` (applied: Management graph) (not applied: business-support: names no exact stage or capability to add for `bss:journey/tmlu-establishment-for-new-member`) (not applied: names no stage wording or position for the agreement and recording stages) |
| Management 17 | Product Team | `pt:journey/support-service-review` uses work-planning at stage 4 (applied) |
| Management 17 | Technical | `tech:journey/shared-vendor-reselection` uses `pt:capability/mandatory-change-planning` at stage 6 (applied) |
| Management 15 | Product Team | `pt:capability/member-departure-handling`: relate to `mgmt:subdomain/employment-separation` as the source of departure notices; description to cover every departure (applied: relates_to edge present; description wording not given) |
| Management 15 | Business Support | `bss:journey/person-access-lifecycle` stage 5: whether it still uses member-departure-handling (the team sends no leaver signal) (not applied: a question (whether it still uses the capability), not an exact change) |
| Management 16 | Management | `mgmt:journey/long-absence` stage 6 uses `pt:capability/long-absence-cover` (hand-back) (applied: Management graph) |
| Management 16 | Product Team | Add `pt:capability/consensus-decision-making` precedes `pt:capability/long-absence-cover` (non-return) (applied) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| Management 13 | Product Team | pt.declined.coaching-content-not-shown-at-walk | Add: the team declines coaching content offered for a walk; then backtick it in the contract and list it on propose-improvement-to-show (applied) |
| Management 15 | Product Team | pt.not-ready.departure-not-notified | Add: a departure other than a resignation is to be handled and Employment & separation has not told the team; then list it on receive-departure-notice (applied) |
| Management other 18 | Product Team | pt.not-permitted.member-with-stake-stands-aside | Add: a member who declared a personal stake is to take part in deciding; then list it on record-rule-applied (applied) |
| Management 1–4 | Product Team | pt.undecided.hire-outside-corporate-procedures | Withdraw (and the BSS and Technical mirrors) (applied) |
| Management 6, 13 | Product Team | pt.undecided.what-team-shows-at-walk | Withdraw (applied) |
| Management 7 | Product Team | pt.undecided.tracked-status-found-wrong-at-review | Withdraw (check other uses) (applied) |
| Management 7 | Product Team | pt.undecided.decision-revisiting | Withdraw only after pt-go-to-market, pt-finance and pt-product-evolution files stop using it (applied) |
| Management 8 | Product Team | pt.undecided.tmlu-acceptance-procedure | Withdraw (not applied: the Business Support contract tmlu-procedure-guidance still names `pt.undecided.tmlu-acceptance-procedure` in a rule row) |
| Management 8 | Product Team | pt.undecided.tmlu-negotiation-without-agreement | Withdraw (applied) |
| Management 8 | Product Team | pt.undecided.tmlu-revision-route-not-defined | Withdraw (applied) |
| Management 10 | Product Team | pt.undecided.resolution-before-removal | Withdraw (not applied: the Business Support contract and tool design of disagreement-mediation still list `pt.undecided.resolution-before-removal`) |
| Management 11 | Product Team | pt.undecided.who-may-ask-for-help | Withdraw (competency-questions.md still cites it) (applied) |
| Management 15 | Product Team | pt.undecided.departure-route-not-defined | Withdraw (competency-questions.md and a BSS review note cite it) (applied) |
| Management 15 | Product Team | pt.undecided.team-leaver-signal-not-defined | Withdraw (same) (applied) |
| Management other 18 | Product Team | pt.undecided.stake-shared-by-the-deciders | Withdraw (applied) |
| Management other 18 | Product Team | pt.undecided.personal-stake-in-decision | Keep; narrow the meaning to a candidate's stake and the member whose own matter it is (applied) |
| Human Resources 10 (pass 2) | Product Team | pt.not-ready.member-agreement-to-move-not-given | Add: an agreed exchange is to be recorded and a member who would move has not agreed, or withdrew before the move took effect; nobody moves. Then backtick it in `contracts/member-exchange.md` and list it on record-exchange-outcome (applied) |
| Finance 4 (pass 2) | Product Team | pt.not-permitted.member-allocation-not-in-decision-record | Add: an entry would state a named member's bonus allocation; the allocation stays in Profit participation allocation's own record. Then backtick it in `contracts/team-decision-record.md` and list it on propose-decision-entry (applied) |
| Finance 4 (pass 2) | Product Team | pt.undecided.named-member-allocation-in-decision-entry | Withdraw (`competency-questions.md` still cites it) (applied) |

## Context-map links implied

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| Management 3 | PT Membership & hiring | BSS Candidate screening support | Notice of the hand-over (triggers the applicant-record transfer) | Published language (applied: product-team) (applied: business-support) |
| Management 3 | BSS Candidate screening support | MGMT Human Resources (Talent acquisition, to confirm) | The selected person's applicant record | Customer-supplier (applied: business-support) (applied: management) |
| Management 4 | BSS Recruiting-partner sourcing | PT Membership & hiring | Recruiting-partner services | Customer-supplier (service) (applied: product-team) (applied: business-support) |
| Management 5 | PT Membership & hiring | MGMT Product portfolio management | Members' objections to a rebuild, with reasons; answers on record (two-way) | Partnership (applied: product-team) (applied: management, already present) |
| Management 9 | PT Responsibilities & TMLUs | BSS TMLU facilitation | Fact-only "first TMLU recorded" (may sit on the existing "TMLU negotiation & reviews" row) | Published language (applied: product-team) (applied: business-support) |
| Management 11 | PT Consensus decisions & escalation | BSS Consensus facilitation & escalation support | Requests for consensus facilitation and for a check of remaining steps | Customer-supplier (service) (applied: product-team) (applied: business-support) |
| Management 15 | MGMT Employment & separation | PT Membership & hiring | Notice of any departure (in a termination, when the member is told) | Published language (applied: product-team) (applied: management, already present) |
| Management 16 | MGMT Payroll & benefits (leave administration, to confirm) | PT Responsibilities & TMLUs | Notice of return or non-return, never the reason | Published language (applied: product-team) (applied: management, already present) |

## Domain map

| Decision | Team | Open question closed, or old text |
| --- | --- | --- |
| Management 7 | Product Team | Revisiting a recorded decision: closed (only by consensus) (applied: no such open question is listed in the domain map; nothing to close) |
| Management 8 | Product Team | How a TMLU is accepted and revised: closed (consensus with the member as a decider) (applied: no such open question is listed in the domain map; nothing to close) |
| Management 15 | Product Team | Subdomain row Membership & hiring "the team's side of a member's resignation": old text, now every departure (applied) |
| Management 16 | Product Team | Responsibilities & TMLUs: add the hand-back on return and non-return to "reallocating responsibilities and planning cover in a member's long absence" (applied) |
| Management other 18 | Product Team | Conflict-of-interest content in Consensus decisions & escalation: closed for a personal stake and a shared stake (applied: no such open question is listed in the domain map; nothing to close) |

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

## Pass 2: rows from other domains

Paths are relative to `ontologies/product-team/`. All files stay `status: draft`; modes and providers unchanged. The validators could not be run (no shell); guarantee, precondition and code references were checked by hand. One new operation (`facilitation-and-mediation-requests/record-help-request-closed`) needs `generate_tools.py`.

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| bss-coaching-advice | Coaching & Advice 4 | knowledge-catalog/contracts/facilitation-and-mediation-requests.md; specifications/facilitation-and-mediation-requests.feature; tools/operations/facilitation-and-mediation-requests.yaml | Input "That the help has ended"; guarantee 6 (a person asks, AI only drafts) and new guarantee 9 (the team's request is the request; record closes when Business Support reports the help ended); open questions 2 and 6 narrowed; two scenarios; new operation close-help-request (closed); request-help note. The route through Service request intake is noted; `pt.undecided.facilitation-request-route-not-agreed` stays until the context-map row exists |
| bss-coaching-advice | Coaching & Advice 3 | knowledge-catalog/contracts/tmlu-review.md; tools/operations/tmlu-review.yaml | Coaching is asked only by the member concerned; the team may suggest. Input split, output reworded, guarantee 11; request-review-facilitation reworded |
| bss-coaching-advice | Coaching & Advice 12 | knowledge-catalog/capabilities/tmlu-record-keeping.md; contracts/tmlu-record-keeping.md; tools/operations/tmlu-record-keeping.yaml | Legal hold needs no TMLU-steward approval (guarantee 5; open question 8 settled; record-legal-hold note). Consensus before recording was already carried (Management 8) |
| bss-coaching-advice | Coaching & Advice 8 | None | Not applied: no Product Team Management catalog or tool file cites `tmlu-commitment-mediation` (only the graph and four journey review notes) |
| mgmt-human-resources | Human Resources 15 | knowledge-catalog/capabilities/membership-need-identification.md | Bindings row: the people strategy and workforce plan inform the need and bind the team to nothing |
| mgmt-human-resources | Human Resources 10 | knowledge-catalog/capabilities/member-exchange.md; contracts/member-exchange.md; specifications/member-exchange.feature; tools/operations/member-exchange.yaml | The member must agree and may withdraw before the move takes effect (precondition 4, guarantee 7, new code in plain text); agreed move and any withdrawal reported to Advancement outcome intake (output to `mgmt:subdomain/talent-retention`; `triggers` replaces `precedes`); two scenarios; open questions 1, 3 and 6 narrowed |
| mgmt-human-resources | Human Resources 10 | knowledge-catalog/contracts/technical-team-member-selection.md | Guarantee 7: the member's own agreement and withdrawal; the move is reported by the Technical Team's outcome reporting, not here |
| mgmt-human-resources | Human Resources 10 | team-rebuild-cooperation | Not applied: in a rebuild the move is made in Product portfolio management (`mgmt:capability/product-team-rebuilding`), not in this capability, and which side reports it is not recorded |
| mgmt-human-resources | Human Resources 16 | knowledge-catalog/contracts/long-absence-cover.md; tools/operations/long-absence-cover.yaml | Notices of the absence and the return come from Payroll & benefits, fact only; non-return from Employment & separation; precondition 1 and open questions 1 and 8 updated. `pt.undecided.absence-notice-route` stays until a context-map row carries the notices |
| mgmt-team-management | Team Management 1 | None | Not applied: conflicts with Management 7 (the Team decision record also holds received decisions that are no consensus act) and with pt-finance's and pt-go-to-market's rows; `pt-management` does not agree for the Product Team. Recorded in team-decision-record open question 6 |
| pt-finance | Finance 4 | knowledge-catalog/capabilities/team-decision-record.md; contracts/team-decision-record.md; specifications/team-decision-record.feature; tools/operations/team-decision-record.yaml | Allocations input removed; guarantee 7; undecided error row replaced by a new code in plain text; open questions 5 and 8 settled; scenario added, first scenario reworded ("structure and the split"); operations no longer use `pt.undecided.named-member-allocation-in-decision-entry` |
| pt-finance | Finance 2 | knowledge-catalog/contracts/consensus-decision-making.md | Guarantee 9 states that only a stake particular to one member counts (already consistent from Management other 18) |
| pt-finance | Finance 6, 7 | knowledge-catalog/contracts/commitment-and-capacity-matching.md; tools/operations/commitment-and-capacity-matching.yaml | Output goes to Revenue and cost forecasting, never the budget directly; guarantee 7 rewritten, guarantee 8 (matches stand on acceptance and the Work coordinator's approval, no consensus); open questions 1 and 4 |
| pt-finance | Finance 9 | knowledge-catalog/capabilities/trade-off-reporting.md; contracts/trade-off-reporting.md; specifications/trade-off-reporting.feature; tools/operations/trade-off-reporting.yaml | Leaves `pt:journey/budget-revision`: intro, input, precondition 1, related edges, open question 3, Used by, tool wording. The journey stage itself is for the graph steward |
| pt-go-to-market | Go-to-Market 10, 12 | team-decision-record (entry, contract, specification, tool) | Guarantee 8 and scenario: launch and product-brand consensus held here and readable by Marketing; output to `pt:subdomain/marketing`; `pt:role/product-marketer` may read |
| pt-go-to-market | Go-to-Market 20 | team-decision-record (entry, contract, tool) | Guarantee 9: the business-decision record an architecture decision record links to, by a stable id a check can resolve. The Dependency watch side is not this domain's |
| pt-product-development | Product Development 13 | knowledge-catalog/contracts/work-planning.md; tools/operations/work-planning.yaml | Input "a checked design-system change" from Product design & UX; guarantee 9. Agreed by `pt-management` |
| pt-product-development | Product Development 1 | knowledge-catalog/contracts/emergency-referral-and-response.md; tools/operations/emergency-referral-and-response.yaml | Output and guarantee 8: binding decisions reach the Incident coordinator and prevail; `triggers` `pt:capability/incident-response` row. Confirmed: emergency-referral-and-response is the right Consensus decisions & escalation capability for the graph row in pt-product-development's "Graph changes needed" |
| pt-product-evolution | Product Evolution 13 | knowledge-catalog/contracts/work-planning.md | Guarantee 10: planning schedules retirement steps only |
| pt-product-evolution | Product Evolution 3 | knowledge-catalog/contracts/mandatory-change-planning.md | Guarantee 5 extended (only declared mandatory changes; other imposed changes go through the roadmap with their binding date); open question 6 settled |
| pt-product-ontology | Product Ontology 1 | knowledge-catalog/contracts/consensus-decision-making.md; tools/operations/consensus-decision-making.yaml | Guarantee 10: decision rights (once, in Ontology bundle setup), the first model, the context map and agent tool exposures need team consensus; ordinary entries do not |
| tech-talent-development | Talent Development 10 | knowledge-catalog/capabilities/new-member-onboarding.md; specifications/new-member-onboarding.feature | Agreed: mentor matching is a service on the team's request, not a stage; open question 7 settled. Journey stage and context-map row are the graph steward's and cartographer's |
| tech-team-management | Team Management 4 (Technical) | None | Not applied: a Technical Team decision does not settle the Product Team's design, and Finance 7 (as pt-finance carries it) keeps the accountable role's approval for matching; left in commitment-and-capacity-matching open question 4 for the README's open points |

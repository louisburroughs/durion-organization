---
id: mgmt:domain-model/review/open-register/apply/mgmt-team-management
status: draft
owner: Management Team (Governance)
---

# Open register apply: Team Management (Management Team)

Domain agent `mgmt-team-management`. Items carried through: from `FINAL-SET.md` mgmt-064, mgmt-069, mgmt-085, bss-035 and bss-065 (its Management side); from `register-management.md` the W rows mgmt-025, mgmt-026, mgmt-027, mgmt-028, mgmt-029, mgmt-037 and mgmt-038. mgmt-107 (P) and the other P, R and E items are not answered. Every catalog file edited stays `status: draft`; the source line `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)` was added to each entry and contract changed (a tool design has no `sources` key, so the line is in its comments or its `open_note`). No graph, `errors.md`, glossary, log, index, domain map, context map or generated file was edited. No shell was available: `validate_catalog.py` and `validate_tools.py` were not run.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| mgmt-085, mgmt-038 | knowledge-catalog/capabilities/own-deadlock-handling.md | Which matter falls under which subject stated as settled (Option A with the condition: a matter that fits no subject or two is direction only, never a tie-break); open questions 2 narrowed to weighty-enough |
| mgmt-085, mgmt-037 | knowledge-catalog/specifications/own-deadlock-handling.feature | New scenarios: classification outline, matter fitting no subject, executives disagree on a reserved matter; header "Not covered" corrected |
| mgmt-085, mgmt-037, mgmt-038 | knowledge-catalog/contracts/own-deadlock-handling.md | Guarantees 13 to 15; decider-not-set row narrowed; reserved-matter disagreement now has a named code; open questions 1 and 6 updated |
| mgmt-085, mgmt-037 | tools/operations/own-deadlock-handling.yaml | Guarantees 13 to 15 on the two operations; new code on `record-executive-decision`; open notes reworded |
| mgmt-085, mgmt-038 | knowledge-catalog/capabilities/team-work-planning.md | Subject classification open point closed; `executive-outcome-carrying-out` narrowed to an outcome whose subject the record does not show |
| mgmt-085, mgmt-038 | knowledge-catalog/contracts/team-work-planning.md | Error row narrowed; open question 1 and the "promises nothing" sentence updated |
| mgmt-085, mgmt-038 | tools/operations/team-work-planning.yaml | `when_not_to_use` and `open_note` reworded |
| mgmt-038 | knowledge-catalog/contracts/team-process-improvement.md | Error row for `executive-outcome-carrying-out` states the narrowed meaning |
| mgmt-064 | knowledge-catalog/capabilities/team-decision-recording.md | Mode set to AI-assisted, secondary deterministic, provider in-house, with the decided reason; open question 13 closed |
| mgmt-064 | knowledge-catalog/contracts/team-decision-recording.md | Source line only (the contract states no mode) |
| mgmt-064 | tools/operations/team-decision-recording.yaml | `mode` changed to `ai-assisted` (the approvals stay: a person enters or approves each entry and correction); secondary mode noted in a comment, since no tool-design key holds it |
| mgmt-069 | knowledge-catalog/capabilities/responsibility-allocation.md | "Consider" use at stage 1 of `mgmt:journey/mgmt-member-hiring` added to Starts when and Used by; founder-role deviation noted |
| mgmt-069 | knowledge-catalog/specifications/responsibility-allocation.feature | Scenario "Responsibility allocation is only considered when the need is stated" |
| mgmt-069 | knowledge-catalog/contracts/responsibility-allocation.md | Guarantee 9 |
| mgmt-069 | tools/operations/responsibility-allocation.yaml | Header comment: `propose-allocation` may be used there to consider; nothing recorded or handed over |
| bss-035 | knowledge-catalog/capabilities/member-tmlu-record-keeping.md | New candidate capability entry (conditional on ratification of members' TMLUs) |
| bss-035 | knowledge-catalog/specifications/member-tmlu-record-keeping.feature | New specification (8 scenarios) |
| bss-035 | knowledge-catalog/contracts/member-tmlu-record-keeping.md | New capability contract (8 guarantees, 7 error rows) |
| bss-035 | tools/operations/member-tmlu-record-keeping.yaml | New tool design: 5 operations (4 deterministic, `dispose-member-tmlu-record` with an approval before effect) |
| bss-035, bss-065 | knowledge-catalog/capabilities/member-tmlu-agreement.md | Open question 2 (record keeping) and 3 (facilitation row) closed by stating the decisions |
| bss-035, bss-065 | knowledge-catalog/contracts/member-tmlu-agreement.md | Open questions 1 and 2 closed by stating the decisions |
| mgmt-037 | knowledge-catalog/contracts/code-of-conduct-application.md | Needed code named in the error row |
| mgmt-037 | tools/operations/code-of-conduct-application.yaml | New code added to `hand-over-complaint-referral` |
| mgmt-037 | knowledge-catalog/contracts/cross-team-improvement-sharing.md | Needed code named in the error row; open question 2 reworded |
| mgmt-037 | tools/operations/cross-team-improvement-sharing.yaml | New code added to `propose-improvement-to-show` and `hand-over-improvement-to-walk` |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| mgmt-064 | Management | On `mgmt:capability/team-decision-recording`: `props.mode: ai-assisted`, `props.mode_secondary: [deterministic]`, `props.provider: in-house`; `mode_reason`: "AI can help a person enter a binding decision received from outside the team and prepare a correction; a person enters or approves each; the team's own outcome is already the entry (Team Management 1) and is not drafted here." |
| bss-035 | Management | New node: id `mgmt:capability/member-tmlu-record-keeping`; type `Capability`; label "Member TMLU record keeping"; description "Keeping the Management Team's own TMLU records current and held in the team, and carrying out the retention schedule and any legal hold on them."; `props.status: candidate`; `props.mode: deterministic`; `props.mode_secondary: [ai-led-human-approved]`; `props.provider: in-house`; `props.mode_reason`: "Storing, versioning, access, retention and legal hold are rule-driven; AI only prepares the list of records that may be disposed of, and a person approves each disposal."; `part_of` `mgmt:subdomain/responsibilities-tmlus`; `owned_by` `mgmt:role/management-responsibilities-steward` |
| bss-035 | Management | Edges: `mgmt:capability/member-tmlu-record-keeping` `relates_to` `mgmt:subdomain/governance` ("the TMLU procedures and termination-case originals") and `bss:subdomain/records-management-retention` ("the retention and legal-hold rules the team carries out on the records it keeps"); contributing role: `mgmt:role/governance-rules-steward` `relates_to` the new capability; `mgmt:capability/member-tmlu-agreement` `precedes` `mgmt:capability/member-tmlu-record-keeping` |
| bss-035 | Management | `mgmt:journey/mgmt-member-tmlu`, stage 3 "Agreement and keeping of the TMLU": the stage `uses` `mgmt:capability/member-tmlu-record-keeping`; replace its `gap` with "Whether Management Team members have TMLUs is not ratified; until it is nothing is recorded as established practice." |
| bss-035 | Business Support | `bss:journey/tmlu-establishment-for-new-member`, stage 4: the stage `uses` `mgmt:capability/member-tmlu-record-keeping` for the Management Team's own record; reword its gap on the missing Management record keeping (for `bss-team-management` or the Business Support steward) |
| mgmt-069 | Management | `mgmt:journey/mgmt-member-hiring`, stage 1 (`of: need`): `uses` `mgmt:capability/responsibility-allocation` as a "consider" use only (it informs the need; draw no `precedes`, `requires` or `triggers` edge from it to another capability); add to `props.deviations`: `kind: add-capability`, `stage: need`, `capability: mgmt:capability/responsibility-allocation`, `reason: "The team considers how a new member's responsibilities would be allocated when it states the need; it informs the need and hands nothing on."`, `decision: "Open register mgmt-069, confirmed by The Board 9 December 2026."` |
| mgmt-026 | Management | `mgmt:journey/mgmt-member-hiring`: record the founder-role case as a deviation. Proposed item: `kind: omit-capability`, `stage: need`, `capability: mgmt:capability/membership-needs-assessment`, `reason: "For the CEO and CTO roles the board states the need, defines the vacancy and selects; the team checks the hire against its own budget and gives the board its view (steward survey, Team Management 14). The team's own need, vacancy and selection steps are not used for these roles."`, `decision: "Steward survey Team Management 14; open register mgmt-069 and mgmt-026."` The schema's six kinds (`add-capability`, `omit-capability`, `add-stage`, `omit-stage`, `move-stage`, `slot-unfilled`) describe capabilities and stages and none says "someone else decides"; the steward chooses the kind, and the same item may be repeated for stages `open` and `selection` |
| mgmt-027 | Management | `mgmt:journey/mgmt-own-deadlock` description: "Takes a Management Team decision that cannot reach consensus to coaching from Business Support and, if still unresolved, to the CEO or the CTO, whose answer depends on the matter's subject (Decisions from review, 7 December 2026; open register mgmt-085): on strategy and product direction the CEO's answer settles it, on technical matters the CTO's, on people and hiring and on finance and sales it is direction only and the team must then reach consensus itself, and a reserved matter needs both with no tie-breaker; a matter that fits no subject or two is direction only. The outcome is then recorded and carried out." Also its stage 3 `gap` ("Which domains' matters go to the CEO and which to the CTO is not set") is closed: reword to "Which subject a matter falls under follows the classification of open register mgmt-085; which matters count as weighty enough is not set." Stage 4 `gap` ("Which matters count as weighty enough ... is not set") stays |
| mgmt-028 | Management | `mgmt:journey/mgmt-code-of-conduct-in-team`: restate stage 2 "Referral of a complaint about a member" (and outcome) to Team Management 8 (amended): a concern is settled by the members in conversation and only the fact of closing is recorded; a complaint or an unsettled concern goes to Governance's intake, except one about someone in Governance, which goes to complaint intake in Employment & separation. Proposed stage 2 name: "Settling of the concern in conversation, or referral of a complaint to intake"; roles stay `mgmt:role/governance-rules-steward` and add `mgmt:role/management-consensus-facilitator`; proposed outcome: "The concern is settled by the members in conversation, with only the closing recorded, or the complaint or unsettled concern is referred to Governance's intake (or, for someone in Governance, to complaint intake in Employment & separation)." Also set the journey `trigger`'s hand-over text to match |
| mgmt-029 (optional) | Management | Where a journey stage note still names a separate recording act of a team's own outcome, reword to the one act (the consensus outcome is the entry; Decisions from review, conflict 8): stage 4 of `mgmt:journey/mgmt-consensus-decision` "Recording of the decision and its reasoning" to "Entry of the decision in the record, as the consensus outcome"; stage 5 of `mgmt:journey/mgmt-own-deadlock` "Recording of the outcome" stays (it enters an outcome decided outside the team, which Team decision recording still holds) |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| mgmt-037 | Management | `mgmt.undecided.reserved-matter-executives-disagree` (new) | A reserved matter (debt, equity or a sale of the company) has been answered by only one of the CEO and the CTO, or they do not agree; nothing settles it and no tie-breaker applies. Raised by `own-deadlock-handling` (guarantee 15). Retry after change |
| mgmt-037 | Management | `mgmt.not-permitted.confidential-content-in-shared-improvement` (new) | A process improvement the team would show to other teams holds personnel, investor, legal or deal content; nothing confidential is shown. Raised by `cross-team-improvement-sharing` (guarantee 7). Retry after change |
| mgmt-037 | Management | `mgmt.not-permitted.complaint-about-governance-person-to-governance-intake` (new) | A complaint or unsettled concern about someone working in Governance, or about the whole team, was to be referred to Governance's intake; it goes to complaint intake in Employment & separation. Raised by `code-of-conduct-application` (guarantee 8). Retry after change |
| mgmt-038 | Management | `mgmt.undecided.deadlock-decider-not-set` (reword) | Narrowed: "A deadlocked matter is to be referred and it is not set whether it is weighty enough for the CEO or the CTO to decide. Which subject it falls under is settled (open register mgmt-085): a matter that fits no subject or two is direction only and does not raise this code." |
| mgmt-038 | Management | `mgmt.undecided.executive-outcome-carrying-out` (reword) | Narrowed: "An outcome the CEO or the CTO decided is to be carried out and the record does not show which subject the matter falls under, so it is not known whether the answer settles the matter or is direction; nothing is planned until the subject is shown." Raised by `team-work-planning` and `team-process-improvement` |
| bss-035 | Management | `mgmt.not-ready.member-tmlu-not-agreed-by-team` (new) | A TMLU is to be recorded as a member's TMLU and the member and the team have not agreed it; nothing is recorded. Raised by `member-tmlu-record-keeping` (guarantee 1) |
| bss-035 | Management | `mgmt.not-found.member-tmlu-record-not-found` (new) | A member's TMLU record is asked for, closed, put under a hold or disposed of, and none exists in the team's records |
| bss-035 | Management | `mgmt.declined.member-tmlu-records-under-legal-hold` (new) | A disposal of a TMLU record is asked for while a legal hold covers it; the record is kept |
| bss-035 | Management | `mgmt.undecided.member-tmlu-record-retention-period` (new) | A disposal of a TMLU record is asked for and the retention schedule sets no period for it; the record is kept and the open question is raised |
| bss-035 | Management | `mgmt.undecided.management-tmlu-record-keeping-not-modelled` (retire by the mgmt-099 rule) | Retire once no contract or tool design uses it: `member-tmlu-agreement` contract (error table and `record-tmlu-agreed` operation in its tool design) still cite it, so the capability's owner must replace it first (replacement: the record is now kept by `member-tmlu-record-keeping`); mark its row retired with that replacement and flag any competency question citing it for retest |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| bss-065 | Business Support, TMLU facilitation | Management, Responsibilities & TMLUs | TMLU facilitation (needs identification, procedure guidance, commitment-negotiation support); advice only and no approval | Customer-supplier, between domains; drawn in both teams' maps and diagrams |
| bss-065 | Business Support, TMLU facilitation | Technical, Responsibilities & TMLUs (Team Management) | The same service for the Technical Team's own TMLUs | Customer-supplier, between domains; the Technical side is `tech-team-management`'s to state |
| bss-035 | Business Support, Records management & retention | Management, Responsibilities & TMLUs | Retention schedule and legal-hold notices for the TMLU records the team keeps (the capability's graph relation; no row exists) | Customer-supplier. Not implied by a decision as a row: parked for the cartographer to confirm (the other teams' TMLU record keeping has the same gap) |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| mgmt-085 | Management | Open question 6 (how the Management Team's own deadlocks are decided): close "which matters fall under which subject" by citing the classification (Option A with the condition) and the Board's confirmation of 9 December 2026; leave "which matters count as weighty enough" open. The Decisions-from-review row of 7 December 2026 is not changed |
| bss-035 | Management | The Responsibilities & TMLUs row: members' TMLUs are agreed by consensus (steward survey Coaching & Advice 13) with a record-keeping capability, `member-tmlu-record-keeping`, in the subdomain; open question 2 (ratification) stays open |
| mgmt-069 | Management | No open question closed; the hiring decisions text may note that Responsibility allocation is a "consider" use at the need stage |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| mgmt-085 | `mgmt-strategy-governance` | Executive decision list and consensus-unless policy | Governance keeps the classification on the executive decision list and the board approves a change; whether the reserved list is policy content is that agent's (noted as P in the final set) |
| bss-065 | `bss-coaching-advice`, `tech-team-management` | Business Support and Technical context maps and diagrams; Business Support TMLU facilitation entry and contract | Draw the row; its wording says it carries advice only and no approval |
| bss-035 | `bss-team-management` | `bss:journey/tmlu-establishment-for-new-member` stage 4 and the graph | Use the Management capability and reword the gap (see Graph changes needed) |
| mgmt-037 | `mgmt-human-resources` | `code-of-conduct-application` is this agent's; Employment & separation complaint intake entries | The new code names the route to complaint intake in Employment & separation; no change needed unless its contract cites the code |
| mgmt-069 | `mgmt-human-resources` | `mgmt:journey/mgmt-member-hiring` consumers (Talent acquisition entries that cite stage 1) | Check that no hand-over is expected from Responsibility allocation at stage 1 |

## Open points

| Item | Why it could not be carried through, or what stays open |
| --- | --- |
| mgmt-025 | Closed with no change: no Management file needed a change for SG 12; it belongs to `mgmt-strategy-governance` (pass 1 notes) |
| mgmt-026 | The kind of deviation that records "the board states the need, defines the vacancy and selects" is not among the six kinds the schema lists; the proposed `omit-capability` is a steward's choice (Graph changes needed) |
| mgmt-029 | Optional rewording is only proposed (Graph changes needed); stage 5 of `mgmt-own-deadlock` was judged to stay because it enters an outcome decided outside the team |
| mgmt-085 | Which matters count as weighty enough stays open (domain map open question 6); whether the reserved list is policy content (P) is for Governance; the final set's classification of `Technical Team's standards proposals` and `Standards and Shared services management` depends on the executive decision list, which this agent does not own |
| mgmt-064 | The tool design keeps its approval blocks although the mode is now AI-assisted: the final answer says a person enters or approves each entry; whether the approvals remain required under the AI-assisted rule is for `validate_tools.py` and the steward (the validator's rule per mode was not run) |
| bss-035 | Mode_secondary `ai-led-human-approved` is given the one step "dispose of a TMLU record from an AI-prepared list, with a person's approval"; the final answer states only the secondary mode, so the step it applies to is this agent's reading. The retention period, the role who reads a record, whether an AI agent may read a record and how an original passes to Governance are open (entry, Open questions). Whether the capability is practised depends on the ratification of members' TMLUs (domain map open question 2). Realization is not proposed by Component sourcing |
| bss-065 | No context-map row exists yet; the entry and contract say so until the cartographer draws it |
| mgmt-037 | The names of the three new codes are this agent's, derived from the code scheme of `ontologies/_templates/errors.md`; the final text for `errors.md` is the steward's |
| All | `validate_catalog.py` and `validate_tools.py` could not be run (no shell); the new files and the tool design `mode` change are for the main session to check |

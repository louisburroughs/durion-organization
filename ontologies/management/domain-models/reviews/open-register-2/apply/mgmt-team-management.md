---
id: mgmt:domain-model/review/open-register-2/apply/mgmt-team-management
status: draft
owner: Management Team (Governance)
---

# Second open register apply: Team Management (Management Team)

Domain agent `mgmt-team-management`. Items carried through: from `FINAL-SET.md` mgmt2-011 (Board answer 1), mgmt2-013, mgmt2-060 (changes a file this domain owns), mgmt2-064 and mgmt2-065 (Board answer 10; this domain's side); from `register-management.md` the W rows mgmt2-012, mgmt2-016, mgmt2-066 and mgmt2-067. mgmt2-059 (P) and the other P, R and E items are not answered. Every catalog file edited stays `status: draft`; the source line `ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (<item id>)` was added to each entry and contract changed (a tool design has no `sources` key, so the line is in its comments or its `open_note`). No graph, `errors.md`, glossary, log, index, domain map, context map, competency question or generated file was edited. No shell was available: the checks were not run.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| mgmt2-011 | knowledge-catalog/capabilities/team-hiring-within-procedures.md | C-level exception rewritten: a founder is not hired; the board appoints a successor CEO or CTO (in Governance), the team's hiring journey assists and gives its view; no founder-role branch, variant or deviation; open question 3 lists the points to confirm |
| mgmt2-011 | knowledge-catalog/contracts/team-hiring-within-procedures.md | Precondition 1 loses "or, for the CEO or CTO founder role, the board has selected the person"; guarantee 5 rewritten; open question 6 updated with the points to confirm |
| mgmt2-011 | knowledge-catalog/specifications/team-hiring-within-procedures.feature | Scenario "A founder role's selected person is handed over on the board's selection" replaced by "A founder is not hired; the board appoints a successor CEO or CTO"; header corrected |
| mgmt2-011 | tools/operations/team-hiring-within-procedures.yaml | `open_note` of `check-hire-readiness`, `when_not_to_use` of `hand-over-selected-member` and the Team Management 14 open question reworded (no founder-role hand-over on the board's selection) |
| mgmt2-011 | knowledge-catalog/capabilities/member-selection.md | Open question 1: founder not hired; board appoints a successor; team assists; point to confirm |
| mgmt2-011 | knowledge-catalog/capabilities/membership-needs-assessment.md | Open question 5 likewise |
| mgmt2-011 | knowledge-catalog/capabilities/vacancy-definition.md | Open question 3 likewise; "how the founder-role case is drawn in the journey is for the graph" removed |
| mgmt2-011 | knowledge-catalog/capabilities/consensus-decision-making.md | Open question 2 likewise |
| mgmt2-011 | knowledge-catalog/capabilities/operating-budget-planning.md | Open question 4 likewise |
| mgmt2-011 | knowledge-catalog/capabilities/responsibility-allocation.md | The note added by the first register (mgmt-069) that the founder-role case is the journey's recorded deviation (mgmt-026) is withdrawn |
| mgmt2-013 | knowledge-catalog/capabilities/code-of-conduct-application.md | Ends when and Exceptions state the hand-over routes, including a disputed personal stake of someone in Governance (to Employment & separation) and a C-level subject or mixed complaint (to the board); open question 10 added |
| mgmt2-013 | knowledge-catalog/contracts/code-of-conduct-application.md | Guarantee 8 extended with the same routes; open question 8 added |
| mgmt2-013 | tools/operations/code-of-conduct-application.yaml | `open_note` of `hand-over-complaint-referral`: board route stated, no output written while its route is not recorded |
| mgmt2-060 | knowledge-catalog/capabilities/own-deadlock-handling.md | "What the reserved list holds may be policy content" replaced: the reserved set is a decision list on the executive decision list, not separate policy content; "weighty enough" stays policy content (mgmt2-061) |
| mgmt2-064 | knowledge-catalog/contracts/member-tmlu-record-keeping.md | Fact output widened to the agreed list; guarantee 8 states facts only, never content, a person accountable, two purposes only, other operations closed, the grant lists exactly the facts; error row for an AI agent asking for content; open question 4 closed |
| mgmt2-064 | knowledge-catalog/capabilities/member-tmlu-record-keeping.md | Exception "An AI agent reads facts only"; open question 4 closed |
| mgmt2-064 | knowledge-catalog/specifications/member-tmlu-record-keeping.feature | Scenario "An AI agent reads only the facts of a TMLU record"; header corrected |
| mgmt2-064 | tools/operations/member-tmlu-record-keeping.yaml | `check-member-tmlu-record`: purpose, use notes, two outputs (status, closed, retention status, legal hold; capacity and availability), guarantee 8, `open_note` on the grant; open question on AI agents reworded |
| mgmt2-065 | knowledge-catalog/contracts/member-tmlu-record-keeping.md | Original output to Governance decided (row "Responsibilities & TMLUs -> Governance"); output "That the original was handed over"; precondition 4; guarantee 6 (same route, copy kept, only the fact recorded, Governance is a subdomain of the Management Team, person newly covering the governance role, never kept by the person it concerns); error row with the existing code `mgmt.declined.original-tmlu-for-termination-cases-only`; open question 5 closed |
| mgmt2-065 | knowledge-catalog/capabilities/member-tmlu-record-keeping.md | Exception on originals restated as decided; Used by adds stage 2 of `mgmt:journey/termination-tmlu-custody`; open question 6 closed (role question stays) |
| mgmt2-065 | knowledge-catalog/specifications/member-tmlu-record-keeping.feature | Scenarios "The original passes to Governance when a termination case opens and the team keeps a copy" and "The original is never kept by the person it concerns" |
| mgmt2-065 | tools/operations/member-tmlu-record-keeping.yaml | New operation `mgmt:operation/member-tmlu-record-keeping/hand-over-member-tmlu-original` (command, verb hand-over, deterministic, `ai_agent: none`, no approval; preconditions 1, 2, 4; guarantees 3, 6); open question "No operation hands an original to Governance" removed |
| mgmt2-065 | knowledge-catalog/capabilities/member-tmlu-agreement.md | Open question 8 (originals) closed by stating the decision |
| mgmt2-016 | knowledge-catalog/contracts/member-tmlu-agreement.md | Error row for `mgmt.undecided.management-tmlu-record-keeping-not-modelled` removed (replacement: Member TMLU record keeping and its codes); output 1 names Member TMLU record keeping; related-capabilities row `precedes` Member TMLU record keeping added and the "Not reported" note removed; open question 1 states the code is retired |
| mgmt2-016 | tools/operations/member-tmlu-agreement.yaml | Code removed from `record-tmlu-agreed`; `open_note` and open questions reworded |
| mgmt2-067 | knowledge-catalog/contracts/member-tmlu-agreement.md, tools/operations/member-tmlu-agreement.yaml | "No context-map row" notes on TMLU facilitation replaced: the row is drawn (advice only, no approval); no cross-domain contract yet, so `mgmt.undecided.tmlu-facilitation-for-management-team` stays |
| mgmt2-067 | knowledge-catalog/capabilities/member-tmlu-agreement.md | Open question 3: the row is drawn |
| mgmt2-066 | none | Names checked against `ontologies/_templates/errors.md`: `<prefix>.<class>.<condition-slug>`, one of the seven classes, slug names a condition and no person or value. All three conform: `mgmt.undecided.reserved-matter-executives-disagree` (no rule settles it), `mgmt.not-permitted.confidential-content-in-shared-improvement` (the caller may not show it), `mgmt.not-permitted.complaint-about-governance-person-to-governance-intake` (the caller may not refer it there). For `ontology-consistency-reviewer` to check |
| mgmt2-012 | none | Optional reword proposed only (Graph changes needed) |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| mgmt2-013 | Management | `mgmt:journey/mgmt-code-of-conduct-in-team` `props.hands_to` becomes: `["A complaint, or a conduct concern the members have not settled, to Governance's intake (mgmt-strategy-governance); a complaint or concern about someone working in Governance, a disputed personal stake of someone working in Governance, or about the whole Management Team, to complaint intake in Employment & separation (mgmt-human-resources); a C-level subject, or a mixed complaint, to the board; investigation in Employment & separation"]`. `trigger` and `outcome` unchanged |
| mgmt2-065 | Management | `mgmt:journey/termination-tmlu-custody` stage 2 ("Transfer of the original from the team"): add `mgmt:role/management-responsibilities-steward` to `roles`; remove its `gap` ("When custody passes from the team to Governance is not decided."). Add edge `mgmt:journey/termination-tmlu-custody` `uses` `mgmt:capability/member-tmlu-record-keeping`, `props.stage: 2`. Same change as `mgmt-strategy-governance`'s notes if it lists it: apply once |
| mgmt2-012 (optional W) | Management | `mgmt:journey/mgmt-own-deadlock` stage 5: rename "Recording of the outcome" to "Entry of the outcome in the record (the team's own consensus outcome is the entry; a CEO's or CTO's answer is entered as a received decision)", basis Conflict 8. Stage 4 ("Decision by the CEO or the CTO") does not read as a recording act and stays |
| mgmt2-011 | Management | None to add: `mgmt:journey/mgmt-member-hiring` holds no founder-role branch, variant or deviation (the proposed `omit-capability` of first-register mgmt-026 was never drawn). Confirm none is added. Its stage 3 `gap` ("Where a C-level role is being filled ... how a board-level search joins the team's own selection is not modelled") is left; see Open points |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| mgmt2-016 | Management | `mgmt.undecided.management-tmlu-record-keeping-not-modelled` (retire, first-register mgmt-099 rule) | No contract or tool design uses it now. Keep the row, mark it retired, replacement: the agreed TMLU is kept by `mgmt:capability/member-tmlu-record-keeping` (its codes, for example `mgmt.not-ready.member-tmlu-not-agreed-by-team`). Flag competency question `mgmt-newmembertmlu-02` (Management `competency-questions.md`, near line 1118) for retest |
| mgmt2-065 | Management | `mgmt.declined.original-tmlu-for-termination-cases-only` (exists; "Raised by" widened) | Add `mgmt:catalog/contract/member-tmlu-record-keeping`: the original is to be handed over and no termination case concerning the member has opened; nothing passes to Governance |
| mgmt2-064 | Management | `mgmt.not-permitted.member-tmlu-content-stays-in-team-records` (exists; "Raised by" widened) | Add `mgmt:catalog/contract/member-tmlu-record-keeping` (it already cited the code; the row names only `member-tmlu-agreement`); the meaning also covers an AI agent asking for content or for a fact outside the agreed list or purpose |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| mgmt2-065 | Management, Responsibilities & TMLUs (Team Management) | Management, Governance (Strategy & Governance) | "Responsibilities & TMLUs -> Governance: the original Management TMLU record when a termination case opens (the team keeps a copy)", mirroring row 386 for the Technical Team | Between two domains of the Management Team (not between teams); one row, table and `.dot`. Also named by `mgmt-strategy-governance`: draw once |

## Domain map

None.

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| mgmt2-011 | `mgmt-human-resources` | `new-hire-intake` entry, contract (guarantee 10), specification (scenario "A hire for a CEO or CTO founder role is not taken in through a team's hiring") and tool design | "A hire for the CEO or CTO founder role is handled by the board" becomes: a founder is not hired; the board appoints a successor CEO or CTO (in Governance), the Management Team's hiring journey assisting. That agent carries it in its own files |
| mgmt2-011 | `mgmt-strategy-governance` | Governance's files on the board's appointment of a successor CEO or CTO | The appointment sits in Governance; the team gives the board its view. Where the hand-over to the board sits is a point to confirm |
| mgmt2-065 | `mgmt-strategy-governance` | `tmlu-procedure-stewardship` contract (`mgmt.not-found.original-tmlu-not-held`, `mgmt.undecided.original-tmlu-custody-transfer`); policy `tmlu-procedures-and-originals-sit-in-governance` | For the Management Team's own originals, custody now passes at stage 2 by the route above; the person newly covering the governance role collects and stores the original when its holder is the member concerned |
| mgmt2-064 | `bss-data-management-security` | Identity & access management grant for the AI agent | The grant lists exactly the facts in `check-member-tmlu-record`'s outputs |
| mgmt2-067 | `bss-coaching-advice` (Business Support steward lists) | `bss` capabilities `tmlu-needs-identification`, `tmlu-procedure-guidance`, `tmlu-commitment-negotiation-support`, `quarterly-tmlu-review-facilitation` | Remove the open question on the missing row; on reading, all four already state the row as drawn (decisions row bss-065; bss2-008). Check only |

## Open points

| Item | Why it could not be carried through, or what stays open |
| --- | --- |
| mgmt2-011 | Points to confirm (the record does not settle them): which steps of `mgmt:journey/mgmt-member-hiring` assist the board's appointment of a successor CEO or CTO (stating the need, the budget check, defining the vacancy, screening, proposing candidates); where the hand-over to the board sits; whether the team gives its view by consensus; whether the appointee reaches new-hire intake through `team-hiring-within-procedures`. To be checked against Durion's founding documents once they are in the RAG. Whether the stage 3 `gap` of `mgmt-member-hiring` should be reworded is not named by the decision. Whether `props.branches` may be used beyond the fraud journey is not decided by this item |
| mgmt2-011 | `member-resignation-intake` (entry, contract, specification) still says that for the CEO and CTO founder roles Governance also takes the resignation to the board (Human Resources 2, as amended). It does not say the board hires, so it was left; whether it should add that the board then appoints a successor is a point to confirm |
| mgmt2-013 | What a "mixed complaint" is, and whether it reaches the board directly or through Governance's intake, are not recorded; no output to the board was added to the tool design |
| mgmt2-064 | Conditional, like the capability, on ratification of Management members' TMLUs (domain map open question 2). Which of the facts serve a disposal list and which a commitment match is not split; the tool design gives both to the one query |
| mgmt2-065 | Who covers the governance role when its holder is the member concerned is a role question and stays open. No event is written for the hand-over; no cross-domain contract is written for a row inside one team |
| mgmt2-012 | Optional; applied only if the steward takes the proposed stage name |
| mgmt2-066 | Class of the third code could also be read as `declined` (a rule routes it elsewhere); kept as `not-permitted`, for `ontology-consistency-reviewer` |
| All | `validate_catalog.py` and `validate_tools.py` were not run (no shell); the new operation's permission is for `generate_tools.py` |

---
id: mgmt:domain-model/review/open-register-2/apply/bss-coaching-advice
status: draft
owner: Business Support Team
---

# Second open register apply: bss-coaching-advice

Items carried. From `FINAL-SET.md`: bss2-001 (names `bss-coaching-advice` first); mgmt2-065 (knock-on names `bss-coaching-advice` with `mgmt-strategy-governance`: the stale stage 2 gap); tech2-017 with Board answer 8 (changes files of this domain: the two TMLU renegotiation rules). mgmt2-064 was checked: it changes no file of this domain (TMLU facilitation holds and reads no record). W rows of `register-business-support.md` naming `bss-coaching-advice` first: bss2-002, bss2-006, bss2-010, bss2-061; also bss2-008 (D, duplicate of mgmt2-067, which names `mgmt-team-management` but changes only this domain's four TMLU facilitation entries). Settled rows bss2-009 and bss2-070 needed no change: `issue-walk-invitation` already names `mode: ai-autonomous`; the Management record-keeping owner is `mgmt-team-management`'s file. Source lines added: `ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (<item id>)` for FINAL-SET items, and `ontologies/management/domain-models/reviews/open-register-2/register-business-support.md (<item id>)` for W rows, which are not in FINAL-SET. Paths are under `ontologies/business-support/` unless stated. No file of this domain says "Governance team"; none relies on a founder-role hire.

## Changed

| Item | File | Change |
| --- | --- | --- |
| bss2-001 | knowledge-catalog/capabilities/tmlu-needs-identification.md | The capability now has its own stage 3 in `bss:journey/new-member-onboarding` ("Identification of the needs the member's TMLU must cover", role `bss:role/tmlu-facilitator`), before allocation (4) and negotiation (5); "stages are to be reordered" removed; Roles and Used by updated; source lines |
| bss2-001 | knowledge-catalog/contracts/tmlu-needs-identification.md | Related-capabilities rows: `precedes tmlu-negotiation` is now stage 3 before stage 5; `precedes responsibility-allocation` is stage 3 before stage 4 (no longer "to be reordered"); source lines |
| bss2-001 | knowledge-catalog/specifications/tmlu-needs-identification.feature | Header comment: stage 3, its own needs stage |
| bss2-001 | tools/operations/tmlu-needs-identification.yaml | Header comment: stage 3 |
| bss2-001 | knowledge-catalog/capabilities/tmlu-commitment-negotiation-support.md | Used by: `bss:journey/new-member-onboarding`, stage 5 |
| bss2-008 (mgmt2-067; decisions row bss-065) | knowledge-catalog/capabilities/{tmlu-needs-identification, tmlu-commitment-negotiation-support, quarterly-tmlu-review-facilitation, tmlu-procedure-guidance}.md | The open question on the missing context-map row to the Technical and Management Teams is closed in each (open questions 5, 6, 4 and 5); the Exceptions and "Used by" paragraphs say the request proceeds as for a Product Team, advice only, no approval; source lines |
| bss2-008 | knowledge-catalog/contracts/{tmlu-needs-identification, quarterly-tmlu-review-facilitation, tmlu-procedure-guidance}.md | Input rows and open questions no longer say "no context-map row"; "Links" (needs identification, procedure guidance) say the rows are drawn and no cross-domain contract is written yet; quarterly review: the note on no edge to `tech:capability/tmlu-review` / `bss:capability/tmlu-review` no longer says the service is undecided; source lines |
| bss2-008 | knowledge-catalog/specifications/{tmlu-needs-identification, tmlu-commitment-negotiation-support}.feature | Header comments: a request from the Technical or Management Team is served as a Product Team's |
| bss2-008 | tools/operations/{tmlu-needs-identification, tmlu-commitment-negotiation-support, quarterly-tmlu-review-facilitation}.yaml | Request operation: callers `tech:role/tmlu-steward` and `mgmt:role/management-responsibilities-steward` added (candidate roles); open notes and `open_questions` say the rows exist (no cross-domain contract yet, so no event) |
| bss2-008 | tools/operations/tmlu-procedure-guidance.yaml | `issue-procedure-explanation` open note and `open_questions` say the rows exist; `read-procedure-explanation` callers gain `bss:role/bss-tmlu-record-keeper`, `tech:role/tmlu-steward`, `mgmt:role/management-responsibilities-steward` |
| tech2-017 (Board answer 8) | knowledge-catalog/capabilities/tmlu-commitment-negotiation-support.md | Exception and open question 2: both rules stand; for a Business Support Team member a renegotiation after a held review needs the consensus of the member and the team, failing which mediation by a Coaching & Advice member outside the debate, then Governance, then back to the team (first register bss-118); every other team follows conflict 20; source lines |
| tech2-017 (Board answer 8) | knowledge-catalog/contracts/tmlu-commitment-negotiation-support.md | Guarantee 6 gains the bss-118 exception; error row for `pt.declined.consensus-not-reached` and open question 2 say the same; source lines |
| tech2-017 (Board answer 8) | knowledge-catalog/specifications/tmlu-commitment-negotiation-support.feature | Scenario "A negotiation without agreement of those affected ..." gains "And it is not a Business Support Team member's renegotiation after a held TMLU review"; new scenario "A Business Support Team member's renegotiation after a held review needs the consensus of the member and the team"; header comment |
| tech2-017 (Board answer 8) | tools/operations/tmlu-commitment-negotiation-support.yaml | `record-facilitation-ended` open note states both rules |
| tech2-017 (Board answer 8) | knowledge-catalog/capabilities/quarterly-tmlu-review-facilitation.md | "Ends when": a renegotiation after the review follows bss-118 for a Business Support Team member and conflict 20 for every other team; source lines |
| bss2-002 (CA 7) | tools/operations/quarterly-tmlu-review-facilitation.yaml | New command `bss:operation/quarterly-tmlu-review-facilitation/request-review-reminders`: the team gives its review dates so they are held for reminders (contract input "The team's review dates", guarantee 7); callers the four teams' TMLU roles; `ai_agent: with_person`; open on how long dates are held and whether they can be withdrawn |
| bss2-002 (CA 7) | tools/operations/tmlu-procedure-guidance.yaml | New command `bss:operation/tmlu-procedure-guidance/issue-facilitator-help`, `mode: "ai-assisted"` (the capability's secondary mode; CONFIRMATIONS point 1): the TMLU facilitator's help with an unusual case (contract output "The facilitator's help with an unusual case", guarantee 4); header comment corrected (approval is before effect, not after); `open_questions` entry that said the help could not be expressed replaced |
| bss2-002 (CA 7) | knowledge-catalog/capabilities/tmlu-procedure-guidance.md; knowledge-catalog/contracts/tmlu-procedure-guidance.md | Stale text that the graph still has AI-autonomous replaced: the mode is AI-led and human-approved with AI-assisted secondary, and the help is `issue-facilitator-help`; contract open question 8 states review before the explanation reaches the team; source lines |
| bss2-002 (CA 4) | tools/operations/consensus-facilitation.yaml | New command `bss:operation/consensus-facilitation/issue-facilitation-offer`: a new team is offered facilitation at start-up (input "That a new team has been formed" from `open`, since how Coaching & Advice learns of a new team is not defined; output to `pt:subdomain/consensus-decisions-escalation`; guarantees 6 and 9; open) |
| bss2-002 (CA 4) | knowledge-catalog/contracts/consensus-facilitation.md | New output row "Offer of consensus facilitation at start-up"; source line |
| bss2-061 | tools/permissions.yaml | Descriptions written and `described: true` for this domain's 7 TODO permissions: `consensus-facilitation/record-facilitation-request`, `consensus-facilitation/record-help-ended`, `disagreement-mediation/record-conflict-coaching-request`, `disagreement-mediation/record-help-ended`, `individual-management-coaching/record-help-ended`, `kaizen-and-gemba-walk-organization/request-walk`, `team-coaching/record-help-ended` |
| bss2-061 | tools/access-capabilities.yaml | Labels and descriptions written and `described: true` for this domain's 5 TODO access capabilities: `bss:access/consensus-facilitation`, `bss:access/disagreement-mediation`, `bss:access/individual-management-coaching`, `bss:access/kaizen-and-gemba-walk-organization`, `bss:access/team-coaching` |

## Graph changes needed

| Item | Change (exact ids) |
| --- | --- |
| bss2-001 | `ontologies/business-support/knowledge-graph/graph.yaml`, node `bss:journey/new-member-onboarding`, `props.stages`: insert as the third stage `{name: "Identification of the needs the member's TMLU must cover", roles: ["bss:role/tmlu-facilitator"]}`; the former stages 3, 4 and 5 become 4, 5 and 6, names and roles unchanged |
| bss2-001 | Same journey's `uses` edges: `bss:capability/tmlu-needs-identification` keeps `stage: 3` (now the new stage); `bss:capability/responsibility-allocation` 3 to 4; `bss:capability/consensus-decision-making` 3 to 4; `bss:capability/tmlu-negotiation` 4 to 5; `bss:capability/tmlu-record-keeping` 4 to 5; `bss:capability/tmlu-commitment-negotiation-support` 4 to 5; `bss:capability/work-to-commitment-matching` 5 to 6; `bss:capability/team-work-planning` 5 to 6 |
| bss2-001 | Typed edge `bss:capability/new-member-onboarding precedes bss:capability/tmlu-negotiation`: in `props.note` "negotiation at stage 4" becomes "negotiation at stage 5" |
| bss2-001 | Typed edge `bss:capability/tmlu-needs-identification precedes bss:capability/tmlu-negotiation`: `props.note` "Same order; both in stage 4." becomes "Same order; stage 3 before stage 5 of bss:journey/new-member-onboarding." |
| mgmt2-065 | `ontologies/management/knowledge-graph/graph.yaml`, `mgmt:journey/termination-tmlu-custody`, stage 2 "Transfer of the original from the team": remove `gap: "When custody passes from the team to Governance is not decided."` (also named by `mgmt-strategy-governance`, which carries the rest of mgmt2-065; apply once) |

## Error codes needed

All in `ontologies/business-support/knowledge-catalog/contracts/errors.md` (Business Support steward), by the rule of first-register mgmt-099: no contract or tool design of any team cites these codes now (checked by search of every `knowledge-catalog/` and `tools/`); only competency questions and review notes do, which are to be flagged for retest.

| Item | Code | Meaning / action |
| --- | --- | --- |
| bss2-010 | `bss.undecided.individual-coaching-fact-told-to-team` | Retire; replacement none (settled by Coaching & Advice 2: the people coached may tell their team themselves). Flag the citing competency questions for retest |
| bss2-010 | `bss.undecided.conflict-coaching-without-every-person` | Retire; replacement none (settled by Coaching & Advice 3: any member may ask alone). Raised-by still names `disagreement-mediation` and its cross-domain contract, which no longer cite it |
| bss2-010 | `bss.undecided.individual-coaching-asked-for-someone-else` | Retire; replacement `bss.not-ready.individual-coaching-not-requested` (Coaching & Advice 3: only the member's own request starts it) |
| bss2-010 | `bss.undecided.tmlu-facilitation-of-own-team` | Retire; replacement none (Coaching & Advice 6) |
| bss2-010 | `bss.undecided.consensus-facilitation-of-own-team` | Retire; replacement none (Coaching & Advice 6; domain map decision of 7 December 2026) |
| bss2-010 | `bss.undecided.tmlu-procedure-unusual-case` | Retire; replacement none (Coaching & Advice 7: an uncertain case passes to a person with no stop) |
| bss2-010 | `bss.undecided.walk-cadence` | Retire; replacement none (Coaching & Advice 9: a walk is optional and starts on a team's offer or request) |
| bss2-010 | `bss.undecided.tmlu-negotiation-without-agreement` | Retire; replacement `pt.declined.consensus-not-reached` (Coaching & Advice 12; conflict 20; for Business Support's own members bss-118) |
| bss2-010 | `bss.undecided.outside-coaching-buyer-and-budget` | Retire; replacement none (Service Management 1) |
| bss2-010 | `bss.undecided.outside-coaching-for-capacity-shortfall` | Retire; replacement none (Service Management 1) |
| bss2-006 | `bss.undecided.earlier-steps-before-tmlu-commitment-coaching`, `bss.undecided.tmlu-commitment-coaching-outcome-told`, `bss.undecided.unfulfilled-commitment-hand-over-content` | Already retired (status `retired`, no replacement, mgmt-099, bss-085). Their "Raised by" column still names the deleted `bss:catalog/contract/tmlu-commitment-mediation`; reword it to "none (contract removed with `tmlu-commitment-mediation`, register bss-085)" so no row points at a contract that does not exist |
| bss2-006 | `bss.undecided.tmlu-commitment-coaching-for-team-without-link` | Not retirable: still cited by `bss:catalog/contract/tmlu-review` and `tools/operations/tmlu-review.yaml` (`bss-team-management`). Re-point "Raised by" from the deleted `bss:catalog/contract/tmlu-commitment-mediation` to `bss:catalog/contract/tmlu-review` (the row's text otherwise stands until `bss-team-management` settles it; see Other domains' files) |

## Context-map links implied

| Item | Link |
| --- | --- |
| bss2-008 (decisions row bss-065) | Reword the two rows "TMLU facilitation (needs identification, procedure guidance, commitment-negotiation support) for the team's Responsibilities & TMLUs; advice only and no approval" in the Business Support context map (Technical Team table and Management Team table) and the matching rows in the Technical and Management maps to add "quarterly review facilitation": decisions row bss-065 widened the row as Coaching & Advice 13 widened the code, which covered reviews; `context-map-cartographer` |

## Domain map

None.

## Other domains' files

| Item | Agent / file | What is asked |
| --- | --- | --- |
| bss2-001 | `bss-team-management`: catalog files of `responsibility-allocation`, `tmlu-negotiation`, `tmlu-record-keeping`, `work-to-commitment-matching`, `team-work-planning`, `new-member-onboarding` | Renumber the stages of `bss:journey/new-member-onboarding` they cite (allocation 4, negotiation and recording 5, work plan 6). Several already show the new numbers; `capabilities/responsibility-allocation.md` line 68 still says needs identification "still sits in stage 4, after allocation in stage 3" |
| bss2-001 | Business Support steward | `knowledge-catalog/contracts/errors.md` rows citing the journey's old stage numbers (around lines 228 and 283); `knowledge-catalog/glossary.md` (around line 130); `domain-models/journey-map.md` (generated from the graph: regenerate); `domain-models/reviews/new-member-onboarding.md` and `domain-models/competency-questions.md` rows that cite stages 3 to 5 of this journey (flag for retest under bss2-005) |
| bss2-002 | Main session | Run `python3 scripts/generate_tools.py`: three new operations (`consensus-facilitation/issue-facilitation-offer`, `quarterly-tmlu-review-facilitation/request-review-reminders`, `tmlu-procedure-guidance/issue-facilitator-help`) need permissions, access capabilities and lexicon entries; their descriptions will then be TODO and are this domain's to write. Callers added to request and read operations change permission caller lists |
| bss2-006 | `bss-team-management` | `bss.undecided.tmlu-commitment-coaching-for-team-without-link` in `contracts/tmlu-review.md` (error row, open question 4) and `tools/operations/tmlu-review.yaml`: conflict coaching inside the Business Support Team is settled (Team Management 16, Coaching & Advice 6) and Coaching & Advice 1 widened the facilitation rows to every team; whether that settles the code is for the owner |
| mgmt2-065 | `mgmt-strategy-governance` | Carries the new Management row "Responsibilities & TMLUs -> Governance" and the person-covering rule (Board answer 10); nothing for this domain beyond the stage 2 gap above |

## Open points

| Item | Point |
| --- | --- |
| bss2-002 | From the Coaching & Advice decision rows (CA 1 to 13), the operations still missing were three: the start-up offer (CA 4), the team's request to hold review dates (CA 7) and the facilitator's help with an unusual case (CA 7); all added. No other row names an act without an operation: CA 1, 3, 5, 6, 8, 9 (`request-walk`), 10, 11, 12 and 13 are carried by existing operations or are rules on existing ones; CA 2 ("the people coached may tell their team themselves"; "a removal that is not escalated passes nothing") names acts outside Business Support's tools. Question back: whether a team may withdraw its review dates (no decision says; noted on `request-review-reminders`) |
| bss2-010 | The 49 rows of the first register's bss-071 are not listed in one file: they are the "not applied" rows of every Business Support agent's `survey-knock-on/bss-*.md` "Error codes needed" table. Of this domain's own (survey-knock-on `bss-coaching-advice.md`), ten are retirable now (above), three are already retired (bss2-006), one is re-pointed (bss2-006), and `mgmt.undecided.management-tmlu-not-ratified` stays: it is Management's and is cited by nine Management contracts and seven tool designs (`mgmt-team-management`). The rest belong to the owners of their own rows in `survey-knock-on/bss-data-management-security.md`, `bss-legal.md`, `bss-team-management.md`, `bss-people-enablement.md`, `bss-financial-advisory.md`, `bss-procurement-advisory.md`, `bss-marketing-analytics-enablement.md` and `bss-service-management.md` |
| bss2-010 | `bss.undecided.consensus-facilitation-for-team-without-link` is still cited by `contracts/consensus-facilitation.md` (error row, open question 1), `tools/operations/consensus-facilitation.yaml` and the Product Team's `facilitation-and-mediation-requests` contract, though the survey-knock-on notes record the Coaching & Advice 1 and 4 rows as drawn in the Product Team, Technical and Business Support maps. No item of this register names it; left for the next carry-through (`bss-coaching-advice`, `pt-management`) |
| bss2-008 | `capabilities/tmlu-commitment-negotiation-support.md` open question 1 still says no row names TMLU facilitation for requests, though the Business Support map now has "Service catalog & service levels -> TMLU facilitation: requests for TMLU facilitation" (Coaching & Advice 4). Not in this register's items; not changed |
| bss2-061 | Business Support's other 40 TODO permissions and 22 TODO access capabilities belong to the other Business Support domain agents |
| bss2-009, bss2-070 | Settled; nothing to change in this domain's files |
| mgmt2-064 | Information only: no file of this domain reads a Management TMLU record |
| mgmt2-065 | Who covers the governance role while its holder is in a termination case is a role question (Management open question 13) |

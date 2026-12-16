---
id: bss:catalog/contract/anonymised-pattern-sharing
status: accepted
steward: bss:role/self-management-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/anonymised-pattern-sharing
graph_nodes: [bss:capability/anonymised-pattern-sharing]
sources: [bss:catalog/capability/anonymised-pattern-sharing, bss:catalog/specification/anonymised-pattern-sharing, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/capability/data-protection-impact-checks, mgmt:catalog/contract/retention-risk-review, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/journey-map.md, mgmt:catalog/policy/people-risk-reported-in-aggregate-only, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 11), ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 17), ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-102), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-16), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-063), ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-034, bss5-035)]
---

# Anonymised pattern sharing: capability contract

Promises that recurring themes from coaching can be turned into anonymised patterns, judged by the coach not to identify anyone, and shared where an agreed message carries them; and promises every team that nothing said in coaching, and no person, crosses the confidentiality wall with them. It sits in Team & individual coaching. The grouping of inputs and outputs, and the shape of a pattern, are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Recurring themes from coaching | Themes the coach sees recur across engagements, before they are stripped | Team & individual coaching, held by the Self-management coach; it never leaves the engagement | yes | always |
| Recurring themes from conflict coaching | Themes the Conflict coach sees recur, already without case content (graph, contributing role) | Conflict coaching & advice, `bss:role/mediator` | no, once stripped; whether that holds is the coach's judgement (open question 2) | conditional: when conflict coaching contributes |
| Recurring improvement themes | Themes seen across the kaizen and gemba walks (graph, contributing role) | Team & individual coaching, `bss:role/improvement-walk-host` | no | conditional |
| *Proposed.* Ask for patterns at a review point | That a review of engagement and retention has reached stage 3 (`mgmt:journey/engagement-and-retention-review`) | Open: no context-map row carries it from Talent retention (open question 1) | no | open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Anonymised pattern | A recurring theme, stripped of what was said and of anything naming people, judged by the coach not to identify anyone | Conflict coaching & advice (context map, section 1, both ways); the Management Team's Organizational well-being, after a privacy check (context map, Management Team row; Human Resources 17); held in Team & individual coaching. To Talent retention: open (open question 1) | no |
| *Proposed.* Suggested wording | Wording AI proposes for a pattern the coach has already stripped | `bss:role/self-management-coach` | no |
| Stripped pattern for the privacy check | A pattern the coach has already stripped and judged, handed over for the re-identification check before it leaves Business Support; never a theme, a note or anything said (fifth open register, bss5-034) | Privacy & data protection (`bss:capability/data-protection-impact-checks`, the Privacy officer). No operation is named for the hand-over (open question 3) | no |
| Checked anonymised pattern | A pattern that passed the re-identification check, with the fact that it passed (fifth open register, bss5-035) | Team & individual coaching (`bss:capability/kaizen-and-gemba-walk-organization`, the Improvement walk host), when the host offers it as a theme for a walk | no |
| *Proposed.* That a pattern was withheld | A fact that a distilled pattern was judged able to identify someone and was not shared; nothing of its content | Held in Team & individual coaching | no |

Nothing said in coaching, no engagement or case note, and no person's identity is an output of this capability.

## Preconditions

1. Themes recur across coaching and conflict coaching engagements (scenario "A recurring theme becomes an anonymised pattern shared between the two kinds of coaching"; `bss:journey/anonymised-pattern-sharing`, trigger).
2. *Proposed.* Before AI helps word a pattern, the Self-management coach has stripped the theme of what was said and of anything naming people (scenario "AI helps word only what the coach has already stripped"; graph mode reason).
3. Before a pattern is shared, the coach has judged that it does not identify a person or an engagement (scenario "A pattern that could point to a person is not shared"; graph mode reason). Inside Business Support no separate privacy check is required: the coach's judgement and the rule on what a pattern may hold are enough (The Board, P-16, bss3-063, 10 December 2026; scenario "A pattern is shared inside Business Support without a separate privacy check"). Open: the test for that judgement (open question 2).
4. A pattern leaves Team & individual coaching only to a recipient a context-map row carries it to: today, Conflict coaching & advice (context map, section 1; `CLAUDE.md`, "Between domains, only agreed messages cross"). Patterns also go to the Management Team's Organizational well-being, after a privacy check (Management steward survey, Human Resources 17; context map, Management Team row). No row carries patterns to Talent retention (open question 1).
5. Before a pattern reaches the Management Team's Organizational well-being, it has passed a privacy check (scenario "A pattern reaches Organizational well-being only after a privacy check"; Management steward survey, Human Resources 17). The same check applies before a pattern is used in a kaizen or gemba walk with other teams (fourth open register, bss4-063; fifth open register, bss5-034, bss5-035), *Proposed:* because other teams' members attend the walks: a pattern shown there counts as leaving Business Support (fourth open register, bss4-063). The check is stage 4 of `bss:journey/anonymised-pattern-sharing`, before the walks at stage 5. Data protection impact checks (`bss:capability/data-protection-impact-checks`, the Privacy officer) holds the check (fifth open register, bss5-034).

## Guarantees

1. A shared pattern names no person and holds nothing that was said (scenario "A recurring theme becomes an anonymised pattern shared between the two kinds of coaching"; graph description).
2. A pattern the coach judges could identify a person or an engagement is not shared (scenario "A pattern that could point to a person is not shared").
3. *Proposed.* AI works only from what the coach has already stripped and judges nothing; the judgement of re-identification risk stays with the coach (scenario "AI helps word only what the coach has already stripped"; graph mode reason).
4. Engagement and case notes stay in the subdomain that holds them; between Team & individual coaching and Conflict coaching & advice only patterns cross, both ways (scenario "A recurring theme becomes an anonymised pattern shared between the two kinds of coaching"; context map, sections 1 and 2).
5. Whoever asks, including a review of engagement and retention, nothing said in coaching is passed on, and no outcome; only anonymised patterns and, on escalation to the Management Team, the list of steps already taken cross the confidentiality wall (scenario "A review of engagement and retention learns nothing that was said in coaching"; `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`; steward survey, Coaching & Advice 2).
6. What a pattern may hold follows one rule in Business Support's security and privacy policies, the same for every team (customer, personal and confidential material withheld or redacted), and a pattern is also bound by the Management Team's aggregate-only policy ([`people-risk-reported-in-aggregate-only`](../../../management/knowledge-catalog/policies/people-risk-reported-in-aggregate-only.md)) (steward survey, Coaching & Advice 11). The Business Support rule is not yet written.
7. No pattern reaches the Management Team's Organizational well-being, and none is used in a kaizen or gemba walk with other teams, without a privacy check passed (scenario "A pattern reaches Organizational well-being only after a privacy check"; Management steward survey, Human Resources 17; the walks: fourth open register, bss4-063; the check is held by Data protection impact checks and only a checked pattern reaches a walk, fifth open register, bss5-034 and bss5-035, scenario "A pattern is shown at a walk only after the privacy check" in the walk's specification).
8. A pattern shared inside Business Support (between Team & individual coaching and Conflict coaching & advice) needs no separate privacy check: the coach judges it identifies nobody and it follows the rule on what a pattern may hold (guarantee 6); the check stays only where already decided, before Organizational well-being (scenario "A pattern is shared inside Business Support without a separate privacy check"; The Board, P-16, bss3-063, 10 December 2026). The Canada federal test for personal information is sourced (`bss:rag/research-note-de-identification-standards`); needs evidence on US state law, Canadian provincial law and whether that test reaches these patterns, see open question 3.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No theme recurs across engagements | `bss.not-ready.no-recurring-coaching-theme` (new) | No pattern is distilled | Waits until a theme recurs |
| The coach judges a pattern could identify a person or an engagement | `bss.declined.pattern-could-identify-person` (new) | The pattern is not shared; *Proposed:* only the fact that one was withheld is kept | *Proposed:* The coach rewords it more broadly, or leaves it |
| Somebody outside coaching asks what was said, or about a person or an engagement | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | Nothing said is passed on | Uses anonymised patterns where a row carries them; on escalation, asks for the steps already taken |
| Notes of one engagement are to be passed to the other coaching subdomain | `bss.not-permitted.engagement-notes-stay-in-subdomain` (exists) | Nothing of the engagement is passed | Shares a pattern instead |
| *Proposed.* Something said in coaching, not yet stripped, is to be given to AI | `bss.undecided.coaching-content-given-to-ai` (exists) | Nothing said is given to AI | Raises the open question (policy, open question 4) |
| *Proposed.* It must be known whether a pattern is anonymous enough, beyond the coach's judgement | `bss.undecided.anonymisation-test` (new) | The pattern is not shared on that basis | Raises the open question (open question 2) |
| *Proposed.* A pattern is to go to a recipient no context-map row carries it to, such as Talent retention | `bss.undecided.anonymised-pattern-recipient` (new) | Nothing is handed over | Raises the open question (open question 1) |

## Rules enforced

- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantees 1, 4 and 5; errors `bss.not-permitted.coaching-content-behind-confidentiality-wall` and `bss.not-permitted.engagement-notes-stay-in-subdomain`.
- Graph mode reason for `bss:capability/anonymised-pattern-sharing` (candidate, not a catalog rule): guarantees 2 and 3; error `bss.declined.pattern-could-identify-person`. The error's name is *Proposed* shape.
- Context-map design rule "Between domains, only agreed messages cross" (`CLAUDE.md`; Business Support context map, design principle 4): precondition 4; error `bss.undecided.anonymised-pattern-recipient`.
- The Management Team's aggregate-only policy ([`people-risk-reported-in-aggregate-only`](../../../management/knowledge-catalog/policies/people-risk-reported-in-aggregate-only.md)) and Business Support's security and privacy rule on what may be shown or shared (not yet written): guarantee 6 (steward survey, Coaching & Advice 11).

## Related capabilities

Edges to capabilities of `mgmt:journey/engagement-and-retention-review` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/anonymised-pattern-sharing` | precedes | `mgmt:capability/retention-risk-review` | Stage 3 before stage 4 (Management journey map). Not `requires`: whether the review draws on patterns is open on both sides (`mgmt:catalog/contract/retention-risk-review`, open question 4; open question 1 here) |

No edge to engagement measurement (stage 1), exit feedback collection (stage 2) or the stage 5 decisions is reported: nothing produced there is a precondition here, and only the order of the stages links them.

## Links

- Capability entry: [`../capabilities/anonymised-pattern-sharing.md`](../capabilities/anonymised-pattern-sharing.md)
- Specification: [`../specifications/anonymised-pattern-sharing.feature`](../specifications/anonymised-pattern-sharing.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support domain map, Decisions from review, "What is shared on escalation?" (for guarantee 5).
- Cross-domain contracts it relies on: none exists, and none was written. The exchange with Conflict coaching & advice is inside the Coaching & Advice domain; no context-map row carries patterns to the Management Team's Talent retention.

## Open questions

1. No context-map row, in either team's map, carries anonymised patterns from Team & individual coaching to Talent retention, although the Management journey uses this capability at stage 3 (entry, open question 1).
2. The test for adequate anonymisation, including how few engagements are too few (entry, open question 2).
3. Partly closed: a privacy check is required before patterns reach Organizational well-being (Management steward survey, Human Resources 17). **Closed on the holder (fifth open register, bss5-034, option C):** Data protection impact checks (`bss:capability/data-protection-impact-checks`, Privacy & data protection; the Privacy officer checks) holds the stage 4 re-identification check of `bss:journey/anonymised-pattern-sharing`, for both exits named: Organizational well-being and a kaizen or gemba walk with other teams. The coach hands over the pattern already stripped, never a theme, a note or anything said; the coach's own judgement stays first (guarantee 3). Which operation hands the stripped pattern over, and the check's result back, is not named. Inside Business Support no separate check is required (The Board, P-16, bss3-063, 10 December 2026, guarantee 8), so `bss.undecided.privacy-check-before-pattern-sharing` retires with no replacement, as Q-102 provided. The decision is marked "needs evidence", narrowed on 11 December 2026. For Canada federal law the RAG now holds the test: information is personal if there is a serious possibility that someone could be identified from it, alone or with other data, and removing names alone does not make it anonymous. Whether a stripped pattern passes is a fact for each case, and the risk is higher in small teams (`bss:rag/research-note-de-identification-standards`, findings 1 and 7). Still not in the RAG: US state law for employees (states not known, parked under E-01; the California test is carried, not read again), Canadian provincial private-sector law, and whether the Canada federal test reaches Durion's coaching patterns at all. The point reopens if a context-map row is drawn that carries patterns to a Business Support capability that decides about a person (Membership & hiring, the TMLU capabilities of Team Management, Candidate screening support) (entry, open question 3).
4. What a pattern holds, how long it is kept, and whether a recipient may pass it on (entry, open question 4).
5. Whether patterns go to People-practice training & materials, and on which row (entry, open question 5).

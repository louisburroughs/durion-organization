---
id: bss:catalog/capability/anonymised-pattern-sharing
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/anonymised-pattern-sharing]
sources: [ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/journey-map.md, ontologies/management/domain-models/context-map.md, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, mgmt:catalog/capability/retention-risk-review, mgmt:catalog/contract/retention-risk-review, mgmt:catalog/policy/people-risk-reported-in-aggregate-only, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 11), ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 17), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-16), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-063), ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-034, bss5-035)]
---

# Anonymised pattern sharing

**Proposal.** The capability is in the graph as a candidate (`basis: proposal`) and is not agreed.

Distils recurring themes from coaching into anonymised patterns that can cross the confidentiality wall without naming people.

## Where it sits

Team & individual coaching, in the Coaching & Advice domain of the Business Support Team (graph, `part_of`). A subdomain says where the responsibility lives; it does not act.

The graph relates it to Conflict coaching & advice ("exchange of anonymised patterns, both ways"), matching the context-map row "Team & individual coaching | Conflict coaching & advice (both ways) | anonymised patterns | The two kinds of coaching learn from each other without naming people" (context map, section 1). It also relates it to People-practice training & materials ("reinforcement of coaching with people-practice training"). Inside Coaching & Advice, "Engagement and case notes stay inside each subdomain; only anonymised patterns are shared" (context map, section 2).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Self-management coach (`bss:role/self-management-coach`).
- Contributing: Conflict coach (`bss:role/mediator`), "Anonymised recurring themes from conflict coaching, without case content"; Improvement walk host (`bss:role/improvement-walk-host`), "Recurring improvement themes seen across the kaizen and gemba walks".
- In `mgmt:journey/engagement-and-retention-review`, stage 3, the journey names the Self-management coach only. The Management Team's Reward and retention specialist (`mgmt:role/reward-and-retention-specialist`) uses the review that follows in stage 4; whether that role receives anything from this capability is open (open question 1).

## How it is done

Candidate, from the graph: **AI-assisted**, **in-house**. "Only the coach holds the confidential content and must judge re-identification risk; AI helps word patterns the coach has already stripped." So the coach strips the content and judges whether a pattern could identify anyone; AI only helps with the wording of what is already stripped.

## Starts when

- Recurring themes appear across coaching and conflict coaching engagements (`bss:journey/anonymised-pattern-sharing`, trigger; stage 1, "Distillation of recurring themes").
- In `mgmt:journey/engagement-and-retention-review`: stage 3, "Use of anonymised coaching patterns", after engagement signals (stage 1) and exit feedback (stage 2) have been gathered, during an engagement survey or review point or a rise in departures (journey trigger). What this capability is asked for at that point, and by which message, is not recorded (open question 1).

## Ends when

Anonymised patterns have reached the places that can act on them, with no content or person identifiable (`bss:journey/anonymised-pattern-sharing`, outcome). For the Management journey, whether a pattern reaches Talent retention at all is open (open question 1); until it is decided, the Management journey's stage 3 ends with nothing passed to it.

## Exceptions

Settled by recorded statements:

- **Somebody outside coaching asks what was said, or about a person or an engagement.** Nothing said is passed on, and no outcome; only anonymised patterns and, on escalation to the Management Team, the list of steps already taken cross the wall (steward survey, Coaching & Advice 2; [Coaching content stays behind the confidentiality wall](../policies/coaching-content-stays-behind-confidentiality-wall.md)). This holds for a retention review: the Management Team's own entry records that "Nothing the member said in coaching ... reaches the review" (`mgmt:catalog/capability/retention-risk-review`, Exceptions).
- **A pattern could point to a person.** It is not shared: patterns cross "without naming people" (graph description) and the coach "must judge re-identification risk" (graph mode reason).
- **AI is asked to judge or to work from content.** AI helps word patterns the coach has already stripped and judges nothing (graph mode reason). What AI may be given of coaching content in general is open (policy, open question 4).
- **Notes of one engagement to another Coaching & Advice subdomain.** Not passed: engagement and case notes stay in their subdomain; only patterns cross (context map, section 2).
- **What a pattern may hold.** One rule in Business Support's security and privacy policies governs it for every team (customer, personal and confidential material withheld or redacted), and a pattern is also bound by the Management Team's aggregate-only policy (steward survey, Coaching & Advice 11). The Business Support rule is not yet written.

- **Patterns to the Management Team.** Coaching patterns reach the Management Team's Organizational well-being only after a privacy check (Management steward survey, Human Resources 17). A pattern with no privacy check passed is not handed over.
- **Patterns inside Business Support.** No separate privacy check: the coach judges the pattern identifies nobody and it follows the rule on what a pattern may hold; the check stays only where already decided, before Organizational well-being (The Board, P-16, bss3-063, 10 December 2026). The Canada federal test for personal information is sourced (`bss:rag/research-note-de-identification-standards`); marked "needs evidence" on US state law, Canadian provincial law and whether that test reaches these patterns.

Not settled; each is an open question:

- The test for adequate anonymisation (open question 2).
- Which capability holds the privacy check before Organizational well-being (open question 3).
- The context-map row and message to Organizational well-being (open question 1).

## Rules it depends on

- [Coaching content stays behind the confidentiality wall](../policies/coaching-content-stays-behind-confidentiality-wall.md) (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`, Business Support, draft).
- [People risk is reported in aggregate only](../../../management/knowledge-catalog/policies/people-risk-reported-in-aggregate-only.md) (Management Team, draft): the Management side's rule for what leaves Human Resources. It binds this capability too (steward survey, Coaching & Advice 11); the same small-group question arises (open question 2).
- Business Support's security and privacy rule on what may be shown or shared (steward survey, Coaching & Advice 11). Not yet written; it sits with Data Management & Security.
- Context-map design rule "Between domains, only agreed messages cross" (`CLAUDE.md`; Business Support context map, design principle 4). Not a catalog entry of its own.

## Used by

- `mgmt:journey/engagement-and-retention-review`, stage 3, "Use of anonymised coaching patterns". This entry, its specification and its contract were written for this use.
- `bss:journey/anonymised-pattern-sharing` (home journey), stages 1 and 3. Listed from the graph; covered where its sources are clear. The fourth open register (bss4-063, option (b)) moves the check for re-identification risk from stage 2 to a new stage 4, scoped to patterns that leave Business Support, before the kaizen and gemba walks (stage 5); the graph now follows, and this capability is used at stages 1 and 2 (distillation; exchange between the two kinds of coaching). Treating a pattern shown in a walk with other teams as leaving Business Support is *Proposed*. Data protection impact checks holds the check (fifth open register, bss5-034, option C; contract open question 3).

## Specification

[`../specifications/anonymised-pattern-sharing.feature`](../specifications/anonymised-pattern-sharing.feature)

## Contract

[`../contracts/anonymised-pattern-sharing.md`](../contracts/anonymised-pattern-sharing.md) (draft). No cross-domain contract was written: the exchange with Conflict coaching & advice stays inside the Coaching & Advice domain, and no context-map row carries patterns to the Management Team's Talent retention (open question 1).

## Open questions

1. **No context-map row carries anonymised patterns to the Management Team.** The Management journey uses this capability at stage 3, before Talent retention's review (stage 4), but neither the Business Support nor the Management context map has a row for it; the Management Team's retention-risk review lists the patterns as an input with an open source (`mgmt:catalog/contract/retention-risk-review`, input "Anonymised coaching patterns" and open question 4). Design principle 3 lets anonymised patterns cross the wall; it does not say to whom. Decided since: coaching patterns reach Organizational well-being after a privacy check (Management steward survey, Human Resources 17). The row is not yet in either context map.
2. **The test for adequate anonymisation is not defined** (gap in `bss:journey/anonymised-pattern-sharing`, stage 1). In a small company a theme from few engagements could point to a team or a person; the Management Team has the same undecided point for aggregates (`mgmt:catalog/policy/people-risk-reported-in-aggregate-only`, open questions). Until defined, the coach's judgement is the only test (graph mode reason).
3. **Privacy check.** Partly closed: a privacy check is required before patterns reach the Management Team's Organizational well-being (Management steward survey, Human Resources 17). The home journey puts a re-identification check by the Privacy officer at stage 4 (Data protection impact checks; bss4-063); the Management journey has no such stage. For patterns shared inside Business Support, The Board decided on 10 December 2026 that no separate check is required (P-16, bss3-063), so `bss.undecided.privacy-check-before-pattern-sharing` (split from `bss.undecided.privacy-check-required`, Q-102 option A) retires with no replacement; the vendor and recruiting-partner half of the old code is settled (Data Management & Security 12; People Enablement 10). The home journey's re-identification check by the Privacy officer (stage 2 then, stage 4 now) may then no longer fit a pattern that stays inside Business Support; that is a journey-stage question for The Board (listed in `open-register-3/apply-3/bss-coaching-advice.md`). The point reopens if a context-map row carries patterns to a Business Support capability that decides about a person. The holder of the check is settled (fifth open register, bss5-034, option C): Data protection impact checks (`bss:capability/data-protection-impact-checks`, the Privacy officer) holds the re-identification check before a pattern reaches Organizational well-being or a kaizen or gemba walk; the coach hands over the pattern already stripped. A checked pattern may be offered at a walk as a theme from Business Support's coaching practice (bss5-035). "Needs evidence" on P-16 stays (bss5-075), narrowed on 11 December 2026: the Canada federal test is sourced (`bss:rag/research-note-de-identification-standards`); US state law, Canadian provincial law and whether that test reaches these patterns are not (open question 6).
4. What a pattern holds, how long it is kept, and whether recipients may pass it on: nothing records it. The shape of a pattern in the contract is *Proposed*.
5. Whether patterns go to People-practice training & materials on the row "People-practice training & materials | Team & individual coaching (both ways) | people-practice coaching". The graph relates them; the row names coaching, not patterns. Not needed for the Management journey.
6. Outside evidence is missing: whether any US federal or state law, or Canadian federal or provincial law, bears on drawing anonymised patterns from coaching conversations or on what counts as de-identified information about employees. The US states where people work are not listed. Nothing here states the law. In part now: the Canada federal test for when information is personal, and the California definition of de-identified data (carried, not read again), are in `bss:rag/research-note-de-identification-standards`; US federal law (the FTC test there is from a search summary only), other states and the provinces are not.

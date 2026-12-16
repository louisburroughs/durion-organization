---
id: bss:catalog/contract/quarterly-tmlu-review-facilitation
status: accepted
steward: bss:role/tmlu-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/quarterly-tmlu-review-facilitation
graph_nodes: [bss:capability/quarterly-tmlu-review-facilitation]
sources: [bss:catalog/capability/quarterly-tmlu-review-facilitation, bss:catalog/specification/quarterly-tmlu-review-facilitation, bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, pt:catalog/policy/team-keeps-its-own-tmlu-records, pt:catalog/contract/tmlu-review, bss:catalog/contract/tmlu-commitment-negotiation-support, bss:catalog/contract/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, mgmt:rag/organizational-operating-model, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 3), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 7), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 13), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-065), ontologies/management/domain-models/reviews/open-register-2/register-business-support.md (bss2-008)]
---

# Quarterly TMLU review facilitation: capability contract

Promises a team that asks for it support through the review of a member's TMLU, and promises every team that the support decides no result, holds no TMLU record or record of the review, passes nothing that was said to anyone, and is never a condition of a review. It sits in TMLU facilitation. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for support with a review | That the team wants support with the review of a member's TMLU | Responsibilities & TMLUs (Product Team), `pt:role/tmlu-steward`. It arrives through Service request intake (steward survey, Coaching & Advice 4); what intake may record of it is open (open question 1); from the Business Support, Technical and Management Teams it arrives on the row TMLU facilitation to Responsibilities & TMLUs (decisions row bss-065; open question 4, closed) | yes: it shows that a named member's review is open | always |
| TMLU procedures | The procedures TMLU work follows, including any review interval; content not recorded | Governance (Management Team) | no | always |
| The review conversation | What the member and the team say about the member's commitments | The member and the members who take part; it stays in the review and the team's own TMLU records | yes | always, for support of the conversation |
| The team's review dates | The dates the team gives so that it can be reminded; held only when the team asks for reminders (steward survey, Coaching & Advice 7) | Responsibilities & TMLUs of the team that asks | yes: they are about named members' reviews | only for reminders |
| *Proposed.* Material for an agenda | What the team chooses to share to prepare the review, for example commitments compared with delivered work (`pt:catalog/contract/tmlu-review`, inputs) | Responsibilities & TMLUs (Product Team). What AI may be given of it is open (open question 5) | yes | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Support for the review | The supported conversation itself | Responsibilities & TMLUs (Product Team) | no |
| Reminder that a review is due | A notice to the team that a review falls due | `pt:role/tmlu-steward`. Only on the dates the team gave when it asked for reminders (steward survey, Coaching & Advice 7) | yes: it is about a named member's review |
| *Proposed.* Agenda for the review | Structure for the conversation, for the team to use or leave, prepared with the help of AI | Responsibilities & TMLUs (Product Team), which keeps what it uses | yes, where it concerns a named member |
| *Proposed.* That the support has ended | A fact about the support, never a result or anything said | Responsibilities & TMLUs (Product Team); held in TMLU facilitation | yes: it is about a named member's review |

The result of the review, the TMLU and any revision are **not** outputs of this capability. They are the member's and the team's, in the team's own TMLU records.

## Preconditions

1. A team has asked for support with the review of a member's TMLU (scenario "A team that asks is supported through a member's TMLU review"; entry, "Starts when").
2. The TMLU procedures have reached TMLU facilitation from Governance (specification, Background; context map, section 4, Management Team, "TMLU procedures | Into Business Support").

That a review is due on a set interval is not a precondition any source states; the interval stays Governance's procedure content (open question 2; steward survey, Coaching & Advice 7).

## Guarantees

1. The member and the team are supported through the review and reach their own result: the TMLU confirmed, or a revision needed (scenario "A team that asks is supported through a member's TMLU review"; `pt:catalog/contract/tmlu-review`, guarantee 1).
2. Neither the TMLU facilitator nor AI decides the result of a review or whether a commitment still fits; *Proposed:* an agenda is offered for the team to use or leave (scenario "A team that asks is supported through a member's TMLU review").
3. The TMLU and the result of the review are kept in the team's own TMLU records; Business Support holds no TMLU record and no record of the review (scenario "The review and its record stay in the team").
4. Nothing that was said in the review is passed on; on escalation only the list of steps already taken crosses the confidentiality wall (scenario "What is said in a supported review stays behind the confidentiality wall").
5. Support is never a condition of a review: a team that does not ask holds its review itself and no approval from Business Support is needed (scenario "A team reviews a TMLU without asking for support").
6. A self-management need the review shows is not handed to a coach: individual coaching starts only if the member asks for it, the team or its TMLU steward may only suggest it, and TMLU facilitation passes nothing of the review to Team & individual coaching (scenario "A self-management need found in a review is not handed to a coach"; steward survey, Coaching & Advice 3).
7. Review dates are held only when the team asks for reminders, and a reminder is sent only on a date the team gave; without the request, no date is held and no reminder sent (scenarios "Review dates are held only when the team asks, to send reminders" and "No reminder without the team's request"; steward survey, Coaching & Advice 7).
8. The Business Support Team's own reviews are supported when it asks, by a Coaching & Advice member who is not party to the matter, or by an outside coach the team buys within its limits (steward survey, Coaching & Advice 6).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No team has asked for support with the review | `bss.not-ready.tmlu-review-facilitation-not-requested` | Nothing is supported; the team's own review is unaffected | The team asks, or reviews the TMLU itself |
| The TMLU procedures have not reached TMLU facilitation | `bss.not-ready.tmlu-procedures-not-received` (exists) | No support starts on assumed procedures | Takes it to Governance (Management Team); the team may review without support |
| The facilitator, or AI, is asked to decide the result of a review or whether a commitment still fits | `bss.declined.tmlu-review-result-stays-with-member-and-team` | No result is decided by Business Support | The member and the team reach the result themselves |
| Business Support is asked to keep, hold or supply a TMLU or the result of a review | `bss.not-permitted.tmlu-record-not-held-in-business-support` (exists) | No TMLU record and no record of the review is held | Goes to the team's own TMLU records |
| Another team, or the Management Team, asks what was said in the review | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | Nothing said is passed on | On escalation, asks for the steps already taken (`bss:capability/escalation-process-history`) |
| Something of the review is to be passed to Team & individual coaching, or to another Coaching & Advice subdomain | `bss.not-permitted.engagement-notes-stay-in-subdomain` | Nothing of the review leaves TMLU facilitation | The member or the team asks for coaching themselves |
| *Proposed.* A reminder is to be sent that a review is due, and the team has given no dates and no interval is set in the TMLU procedures | `bss.undecided.tmlu-review-due-date-not-known` | No reminder is sent on a date TMLU facilitation works out itself | The team gives its dates, or keeps them itself (open question 2) |
| *Proposed.* A member's TMLU, or material about the member, is to be given to AI to prepare an agenda | `bss.undecided.tmlu-content-given-to-ai-in-facilitation` | Nothing of a TMLU is given to AI | Raises the open question (open question 5); the agenda is prepared without it |
| *Proposed.* Something of the review is to be noted in TMLU facilitation and it cannot be told whether the note would be a TMLU record in another form | `bss.undecided.tmlu-facilitation-note-content` (exists) | Nothing of the review is noted | Raises the open question (open question 7) |
| The request comes from the Technical Team, or from the Management Team for one of its own members | none: the row exists (FINAL-SET.md, bss-065); `bss.undecided.tmlu-facilitation-for-team-without-link` is retired | Served through the row TMLU facilitation to Responsibilities & TMLUs (customer-supplier, advice only, no approval). Management Team members have TMLUs agreed by consensus (steward survey, Coaching & Advice 13) | Proceeds as for a Product Team (open question 4, closed) |
| *Proposed.* The request is to be recorded at intake as a request for a confidential service | `bss.undecided.confidential-request-record` (exists) | As that code states | Raises the open question |
| *Proposed.* The team withdraws or changes its request | `bss.undecided.service-request-withdrawn-or-changed` (exists) | As that code states | Raises the open question |

The existing `tmlu-facilitation-…` codes were worded for a negotiation; their meaning would have to be widened to a review (reported in the run's notes). A review that shows a commitment not being met is not an error: it leads to `bss:journey/unfulfilled-commitment-resolution`.

## Rules enforced

- `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`: guarantees 2 and 3; errors `bss.declined.tmlu-review-result-stays-with-member-and-team`, `bss.not-permitted.tmlu-record-not-held-in-business-support` and `bss.undecided.tmlu-facilitation-note-content`.
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantees 4 and 6; errors `bss.not-permitted.coaching-content-behind-confidentiality-wall` and `bss.not-permitted.engagement-notes-stay-in-subdomain` (context map, section 2: "Engagement and case notes stay inside each subdomain").
- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 3, for a Product Team.
- The TMLU procedures (Governance, Management Team): precondition 2. Not a catalog entry.
- Context-map design principle 2, "Enable, don't gate": guarantee 5. Not a catalog entry of its own.

## Related capabilities

Edges to capabilities of `bss:journey/quarterly-tmlu-review` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/quarterly-tmlu-review-facilitation` | parallel_with | `bss:capability/tmlu-needs-identification` | Both are in stage 1, "Preparation of the review"; neither produces a precondition of the other (both are services a team may not ask for) |
| `bss:capability/quarterly-tmlu-review-facilitation` | parallel_with | `pt:capability/tmlu-review` | Both are in stage 2, "Review of commitments"; the review does not need the support (guarantee 5; `pt:catalog/contract/tmlu-review`, "Facilitation or coaching that is not asked for, or not available, is not an error") and the support adds nothing to the review's preconditions |
| `bss:capability/quarterly-tmlu-review-facilitation` | precedes | `bss:capability/tmlu-commitment-negotiation-support` | Stage 2 before stage 3, "Renegotiation of commitments that no longer fit". Mere order, and only where the review finds a revision needed and the team asks |
| `bss:capability/quarterly-tmlu-review-facilitation` | precedes | `bss:capability/individual-management-coaching` | Stage 2 before stage 4. Mere order: coaching needs a request of its own and nothing of the review passes to it (guarantee 6) |

No edge to `tech:capability/tmlu-review` or `bss:capability/tmlu-review` (also in stage 2) is reported: TMLU facilitation serves both teams (decisions row bss-065; Coaching & Advice 6), but no source makes either review a precondition of this capability or the reverse, so no typed edge is proposed here. No edge to `pt:capability/tmlu-record-keeping` (stage 5): this capability hands nothing to the record.

## Links

- Capability entry: [`../capabilities/quarterly-tmlu-review-facilitation.md`](../capabilities/quarterly-tmlu-review-facilitation.md)
- Specification: [`../specifications/quarterly-tmlu-review-facilitation.feature`](../specifications/quarterly-tmlu-review-facilitation.feature)
- Rules: [`../policies/tmlu-facilitation-holds-no-tmlu-record.md`](../policies/tmlu-facilitation-holds-no-tmlu-record.md); [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md); [`../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md`](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md)
- Decisions: Business Support domain map, Decisions from review, "Who keeps TMLU records?" and "What is shared on escalation?"; Management domain map, Decisions from review, "Who owns the TMLU procedures?".
- Cross-domain contracts it relies on: [`tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md`](tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md) realizes the row "TMLU negotiation & reviews" to a Product Team; its "Exposed" table does not yet list support with a review (its open question 4), so no event is emitted on it. None exists for "TMLU procedures" from Governance; it is Governance's to write.

## Open questions

1. Partly closed (steward survey, Coaching & Advice 4): a request arrives through Service request intake. What intake may record of it is open (entry, open question 1).
2. What the TMLU procedures require of a review, including its interval; precondition 2 can be checked only as "received" (entry, open question 2).
3. Closed: TMLU facilitation holds a team's review dates only when the team asks, for reminders (steward survey, Coaching & Advice 7).
4. Closed (decisions row bss-065; open register 2, bss2-008): requests from the Technical Team and the Management Team arrive on the drawn row and are served as a Product Team's (entry, open question 4). The Business Support Team's own case proceeds (steward survey, Coaching & Advice 6).
5. What AI may be given to prepare an agenda (entry, open question 5).
6. Whether the cross-domain contract for "TMLU negotiation & reviews" is widened to reviews (entry, open question 6).
7. What a facilitator's note of a review may hold (entry, open question 7).
8. Whether, and how, TMLU facilitation may suggest coaching without passing on what was said (entry, open question 8).

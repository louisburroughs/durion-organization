---
id: bss:catalog/contract/tmlu-review
status: accepted
steward: bss:role/bss-tmlu-record-keeper
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/tmlu-review
graph_nodes: [bss:capability/tmlu-review]
sources:
  - bss:catalog/capability/tmlu-review
  - bss:catalog/specification/tmlu-review
  - bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records
  - bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - bss:catalog/contract/tmlu-negotiation
  - bss:catalog/contract/tmlu-record-keeping
  - bss:catalog/contract/disagreement-mediation
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-073)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-085)
  - bss:catalog/contract/escalation-process-history
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 16)
---

# TMLU review: capability contract

Promises a Business Support Team member and the rest of the team that the member's commitments are reviewed by people, that a review ends with a result about the commitments under review (they stand, or one is to be renegotiated), that a flag raised with the help of AI is never that result, and that the review by itself changes no TMLU, escalates nothing, ends nobody's employment and tells nothing of its content outside the team's own TMLU records. It sits in **Responsibilities & TMLUs** (Business Support Team, Team Management). Written for `bss:journey/unfulfilled-commitment-resolution`, stage 1, Direct discussion within the team. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The member's current TMLU | What the member and the rest of the team last recorded as the member's commitments | Responsibilities & TMLUs (the team's own TMLU records; `bss:capability/tmlu-record-keeping`, its first output) | yes; never leaves the team's own TMLU records | always |
| The occasion for the review | That a member's commitment was missed by its agreed date and a member raised it (journey trigger), that a review falls due under the TMLU procedures or a member or the team asks for one (`bss:journey/tmlu-review-cycle`, trigger), that a member raises a divergence between work and commitments, or that a member returns from a long absence | Responsibilities & TMLUs (Business Support TMLU record keeper). Any member may raise a missed commitment, the member concerned included (steward survey, Team Management 7); the interval of a scheduled review is Open (open question 2) | yes: it is about a named member | always |
| *Proposed.* Evidence of work delivered against the commitments | What has been delivered, set against the member's commitments | Project management (`bss:journey/tmlu-review-cycle`, stage 2, Progress tracking and Work-to-commitment matching), received by the Business Support TMLU record keeper (steward survey, Team Management 8); same domain | yes | Open: no source says a review cannot be held without it |
| *Proposed.* A flag prepared with the help of AI | That a commitment appears not to fit the work, for the people who review (graph mode reason) | Open: what an AI agent may read is not decided (open question 6) | yes | Open |
| *Proposed.* The review between people | That the member and the rest of the team have held the review (for an unfulfilled commitment, the direct discussion), and what they found | The member concerned and the members who take part. Who takes part is Open (open question 2) | yes; held in the team's own TMLU records | always, for a result |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The result of the review | That the commitments under review stand, or that a commitment is to be renegotiated, with what the people found | Responsibilities & TMLUs only (the team's own TMLU records; Business Support TMLU record keeper). Whether it is part of the TMLU record is Open (open question 7) | yes; never leaves the team's own records |
| That a commitment is to be renegotiated | A fact about the review, for the renegotiation | Responsibilities & TMLUs (`bss:capability/tmlu-negotiation`; journey stage 2) | yes |
| *Proposed.* A fact about the review | That a member's commitments were reviewed, or that a direct discussion was held, and which result it had; never the content of the TMLU or what was said | Roles of the team that need it (Business Support work coordinator, Business Support consensus steward). How it reaches Escalation process history, Coaching & Advice, is Open (open question 5) | yes |

## Preconditions

1. The person is a member of the Business Support Team and has a current TMLU in the team's own TMLU records (specification, Background; made true by `bss:capability/tmlu-record-keeping`, its contract's guarantee 1).
2. There is an occasion for the review: a member has raised that a commitment was missed by its agreed date, a review falls due or is asked for, a member raises a divergence between work and commitments, or a member returns from a long absence ("Any member may raise a commitment missed by its agreed date"; "A direct discussion finds that an unmet commitment is being met again"; entry, Starts when). A deviation progress tracking shows is not an occasion until a member raises it ("Progress tracking only shows a deviation and opens no review"; steward survey, Team Management 7).
3. *Proposed.* For a result: the review has been held between people ("A flag raised with the help of AI is not a review"; graph mode reason, a candidate). Who takes part is Open (open question 2).

## Guarantees

1. *Proposed.* A review ends with a result reached by the people in it: the commitments under review stand, or a commitment is to be renegotiated ("A direct discussion finds that an unmet commitment is being met again"; "A commitment the direct discussion does not settle goes to renegotiation").
2. *Proposed:* A flag or other evidence prepared with the help of AI, or shown by progress tracking, is not a review and gives no result ("A flag raised with the help of AI is not a review"; graph mode reason).
3. The review by itself changes no TMLU: the current TMLU stands until a renegotiated one replaces it in TMLU record keeping (first three scenarios; `bss:catalog/contract/tmlu-negotiation`, guarantee 1; `bss:catalog/contract/tmlu-record-keeping`, guarantee 1).
4. *Proposed.* Only a fact about the review leaves Responsibilities & TMLUs: that it was held and which result it had, never the content of the TMLU or what was said ("What is said in a review stays in the team's own records"; `bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records`, point 4, *Proposed* there; domain map, Decisions from review, "What is shared on escalation?").
5. The review escalates nothing and ends nobody's employment: its result is about the commitment only ("A review escalates nothing and ends no employment"; `mgmt:catalog/invariant/only-management-ends-employment`; escalation sits in `bss:capability/escalation-to-management-team`).
6. No Business Support service holds the TMLU or the review: TMLU facilitation holds no TMLU record, and nothing said in conflict coaching comes back into the review (`bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`; `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`). No scenario.
7. *Proposed.* The review changes no allocation of responsibilities, no work plan and no pay (entry; those sit in Responsibility allocation, Team work planning and the Management Team). No scenario.
8. Any member, the member concerned included, may raise a commitment missed by its agreed date; the direct discussion is held as part of the review, and progress tracking opens no review ("Any member may raise a commitment missed by its agreed date"; "Progress tracking only shows a deviation and opens no review"; steward survey, Team Management 7).
9. A held review comes before any renegotiation of a missed commitment ("No renegotiation before a held review"; steward survey, Team Management 7; TMLU negotiation contract, precondition 4).

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A review is asked for a person who is not a member of the Business Support Team | `bss.not-found.own-tmlu-review-person-not-a-team-member` | No review is opened (precondition 1) | Check which person is meant |
| A review is asked for and the team keeps no TMLU record for the member | `bss.not-found.own-tmlu-record-not-found` (exists) | No review is opened | A member with no recorded TMLU has none to review: the first TMLU is negotiated and recorded first |
| *Proposed.* A review, or its result, is looked for and none is recorded for the member | `bss.not-found.own-tmlu-review-not-found` | Nothing changes | Check whether a review has been opened |
| *Proposed.* A flag or other evidence is to stand, or to be recorded, as the result of a review, and no review has been held between people | `bss.not-ready.own-tmlu-review-not-held` | There is no result; the current TMLU stands (guarantee 2) | Hold the review, or the direct discussion |
| A renegotiation is to start and no review of the missed commitment has been held | `bss.not-ready.own-tmlu-review-not-held` (exists) | No renegotiation starts (guarantee 9) | Hold the review first |
| *Proposed.* A scheduled review is to be found due and no review interval is recorded | `bss.undecided.own-tmlu-review-interval-not-set` | Open; no review is opened as a scheduled one | Stop and raise the open question (open question 2). A review that is raised or asked for does not depend on it |
| *Proposed.* It matters who takes part in a review or how its result is reached; or the member disagrees with the result | `bss.undecided.own-tmlu-review-conduct-not-defined` | Open; a recorded result stands as recorded | Stop and raise the open question (open questions 2 and 8) |
| *Proposed.* It matters what the TMLU procedures require of a review | `bss.undecided.own-tmlu-procedures-not-available` (exists) | Open | Stop and raise the open question with Governance (open question 2) |
| *Proposed.* The content of the TMLU or of the review is asked for outside the team's own TMLU records | `bss.not-permitted.own-tmlu-content-stays-in-team-records` (exists) | Nothing of the content is given (guarantee 4) | Ask for a fact about the review only; on escalation, the Management Team asks Business Support for the steps already taken |
| *Proposed.* Another member asks to see the content of the member's TMLU for the review, and no rule says who in the team may see it | `bss.undecided.own-tmlu-record-access-within-the-team` (exists) | Open; nothing is shown | Stop and raise the open question (open question 6) |
| *Proposed.* An AI agent is to read a member's TMLU to prepare a flag, and no rule says what it may read | `bss.undecided.own-tmlu-read-by-ai-for-review` | Open; nothing is read and no flag is prepared | Stop and raise the open question (open question 6) |
| The review is asked to change the TMLU itself, to escalate, to end or settle employment, *Proposed:* or to change the allocation of responsibilities, the work plan or pay | `bss.declined.outside-own-tmlu-review` | None of these changes (guarantees 3, 5 and 7) | TMLU negotiation for a renegotiation; Escalation to Management Team; the Management Team for employment; Responsibility allocation or Team work planning |
| *Proposed.* The team's own members ask for conflict coaching over the unmet commitment | `bss.undecided.tmlu-commitment-coaching-for-team-without-link` (exists) | Open; the review is not held up | Stop and raise the open question (open question 4) |
| *Proposed.* The fact that a direct discussion was held is to be reported on escalation | `bss.undecided.process-history-source-and-matching` (exists) | Open; nothing said is passed on | Stop and raise the open question (open question 5) |
| *Proposed.* A member has a personal stake in another member's review, or it matters whether the reviewed member takes part in a decision on their own TMLU | `bss.undecided.own-personal-stake-in-decision` (exists) | Open | Stop and raise the open question (open question 9) |

Facilitation or coaching that is not asked for is not an error: the review is the member's and the team's.

## Rules enforced

- `bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records`: guarantees 3 and 4, the Personal data columns and the content error row.
- `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record` and `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 6.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5.
- Business Support domain map, Decisions from review, "What is shared on escalation?": guarantee 4.
- The TMLU procedures sit in Governance (Management domain map, Decisions from review, "Who owns the TMLU procedures?"); not in a catalog. They would show as the review interval, who takes part and how a result is reached; Open until they are.

Guarantees 1 and 2 and precondition 3 rest on the graph's mode reason, which is a candidate. Guarantees 8 and 9 rest on the steward survey, Team Management 7.

## Related capabilities

Edges to capabilities of `bss:journey/unfulfilled-commitment-resolution` only. The two Business Support rows are in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/tmlu-negotiation` | requires | `bss:capability/tmlu-review` | Stage 1 before stage 2: a missed commitment is renegotiated only after a held review (guarantee 9; TMLU negotiation contract, precondition 4; steward survey, Team Management 7). Replaces the earlier `precedes` |
| `bss:capability/tmlu-review` | precedes | `bss:capability/disagreement-mediation` | Stage 1 before stage 3 ("after direct discussion and renegotiation", context map, section 1). Mere order, not `requires`. The edge moves from `bss:capability/tmlu-commitment-mediation`, folded into `disagreement-mediation` (steward survey, Coaching & Advice 8; FINAL-SET.md, bss-085). Whether the earlier steps are a condition of conflict coaching stays open (`bss:catalog/capability/disagreement-mediation`, open question 9) |
| `pt:capability/tmlu-review` | precedes | `pt:capability/deadlock-escalation` | For an unfulfilled commitment only, not `requires`; the edge the other way round is not drawn (FINAL-SET.md, pt-073). Direct discussion in the review, then renegotiation, then consensus facilitation and escalation (steward survey, Team Management 7). Listed for the Product Team graph |

Not reported, because the sources show no more than the order of the stages: an edge to `bss:capability/escalation-to-management-team`, `bss:capability/unresolved-issue-handover` or `mgmt:capability/escalated-deadlock-resolution` (stage 4; the review escalates nothing, guarantee 5), to `bss:capability/escalation-process-history` (how it learns that a direct discussion was held is open), or to `bss:capability/tmlu-record-keeping` (stage 5; it records the outcome of the journey, not the review's result, and whether the result is part of the record is open).

## Links

- Capability entry: [`../capabilities/tmlu-review.md`](../capabilities/tmlu-review.md)
- Specification: [`../specifications/tmlu-review.feature`](../specifications/tmlu-review.feature)
- Rules: [`business-support-team-keeps-its-own-tmlu-records`](../policies/business-support-team-keeps-its-own-tmlu-records.md), [`tmlu-facilitation-holds-no-tmlu-record`](../policies/tmlu-facilitation-holds-no-tmlu-record.md), [`coaching-content-stays-behind-confidentiality-wall`](../policies/coaching-content-stays-behind-confidentiality-wall.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Business Support domain map, Decisions from review, "Who keeps TMLU records?", "What is shared on escalation?" and "Does Business Support act as a neutral go-between (a mediator) inside a team?"; Management domain map, Decisions from review, "Who owns the TMLU procedures?".
- Capability contracts it follows or hands to: [`tmlu-record-keeping.md`](tmlu-record-keeping.md), [`tmlu-negotiation.md`](tmlu-negotiation.md), [`disagreement-mediation.md`](disagreement-mediation.md), [`escalation-process-history.md`](escalation-process-history.md).
- Cross-domain contracts it relies on: none exists, and none was written. Internal rows link the team's own Responsibilities & TMLUs with Conflict coaching & advice and with Consensus facilitation & escalation support; the TMLU procedures come on [`governance-to-bss-responsibilities-tmlus-tmlu-procedures`](../../../management/knowledge-catalog/contracts/governance-to-bss-responsibilities-tmlus-tmlu-procedures.md). The links to Project management and Consensus decisions & escalation are inside Team Management, where a model may be shared. The Product Team's capability of the same name is [`pt:catalog/contract/tmlu-review`](../../../product-team/knowledge-catalog/contracts/tmlu-review.md), for comparison.

## Open questions

1. Settled; no longer open: the direct discussion of stage 1 is part of this capability (guarantee 8; steward survey, Team Management 7).
2. What the TMLU procedures (Governance) require: the interval of a scheduled review, who takes part, who may ask for one, how a result is reached. No catalog entry holds their content; they reach Responsibilities & TMLUs on Governance's row and contract (Q-051 B; bss3-012).
3. Settled; no longer open: an unfulfilled commitment is one missed by its agreed date, and any member may raise it (guarantee 8; steward survey, Team Management 7). The glossary term "Unfulfilled TMLU commitment" needs the same wording.
4. Settled: the row 'Responsibilities & TMLUs | Conflict coaching & advice' carries an unmet commitment of the team's own member, for coaching by a member not party (Team Management 16). Still open: whether `bss.undecided.tmlu-commitment-coaching-for-team-without-link` is retired. That Business Support may coach its own team by a member not party to the matter is settled (steward survey, Team Management 16).
5. How the fact that a direct discussion was held reaches Escalation process history on escalation (`bss:catalog/contract/escalation-process-history`, open question 1).
6. What an AI agent may read to prepare a flag, and who in the team may see the content of a member's TMLU (`bss:catalog/contract/tmlu-record-keeping`, open question 3).
7. Where the result of a review is kept and for how long.
8. What follows when the member disagrees with the result, or with the finding that a commitment is not met.
9. Whether the reviewed member takes part in a decision on their own TMLU, and how a personal stake in another member's review is handled.
10. Guarantees 6 and 7 have no scenario.
11. No legal point is stated. Law on a review of an employee's commitments as an employment or performance record (US federal and the states involved, which are not listed; Canada by province) has no source in the RAG.

---
id: tech:catalog/contract/tmlu-review
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/tmlu-review
graph_nodes: [tech:capability/tmlu-review]
sources:
  - tech:catalog/capability/tmlu-review
  - tech:catalog/specification/tmlu-review
  - tech:catalog/contract/tmlu-record-keeping
  - tech:catalog/contract/tmlu-negotiation
  - tech:catalog/contract/responsibility-allocation
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 12)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 12)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 20)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-017)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 1)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
---

# TMLU review: capability contract

Promises a Technical Team member and the team that the member's TMLU is reviewed by people against what was agreed and the responsibilities the member now holds, that the review ends with a result (confirmed, or a revision needed), that evidence gathered is never that result, and that the review by itself changes no TMLU and tells nothing of its content outside the team's own TMLU records. It sits in **Responsibilities & TMLUs** (Technical Team, Team Management domain). In `tech:journey/member-advancement` (stage 5) it is where the TMLU of a member whose advancement has been recognised is reviewed. The grouping of inputs and outputs, and the two names of the result, are *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The member's current TMLU | What the member and the team last agreed as the member's commitments | Responsibilities & TMLUs (the team's own TMLU records; `tech:capability/tmlu-record-keeping`) | yes; never leaves the team's own TMLU records | always |
| The occasion for the review | That a scheduled review falls due, that the member's responsibilities change (`tech:journey/tmlu-review-cycle`, trigger), or that a member or the team has raised a shortfall (Team Management 12) | Responsibilities & TMLUs. The interval of a scheduled review is set by the TMLU procedures, Governance (Management Team), and is not stated; Governance tells the team's Responsibilities & TMLUs of the procedures directly (Team Management 10), a row not yet on the maps (open question 7) | no | always |
| That the member's advancement has been recognised | A fact about the advancement, without the readiness evidence behind it. The Technical Team decides each member's advancement by consensus (Talent Development 1) | Consensus decisions & escalation, after Advancement & transfer pathways' readiness finding (`tech:journey/member-advancement`, stage 2; Technical context map row "Advancement & transfer pathways | Consensus decisions & escalation (both ways)"). No row carries it on to Responsibilities & TMLUs (open question 9) | yes | when the review follows an advancement |
| The responsibilities the member now holds | Which responsibilities the member has agreed to take | Responsibilities & TMLUs (`tech:capability/responsibility-allocation`, its contract's first output) | yes; the team's own record | when responsibilities have changed |
| Evidence of delivered work against the member's commitments | What the member has delivered, set against the commitments | Project management (graph edge of `tech:role/work-coordinator`; which role supplies it stays parked), only on request after a shortfall is raised (Team Management 12) | yes | when a shortfall has been raised; otherwise Open: no source says a review cannot be held without it |
| Evidence of what was agreed, gathered | What an AI agent may gather to prepare the review: facts about the record and the evidence of delivered work, never the content of the TMLU (open question 8) | Responsibilities & TMLUs; Project management | yes | Open: no source says a review needs it |
| The review conversation | That people have held the review, and what they found | The member concerned and the team's members who take part, in person (no role in the graph stands for a member). Who takes part is Open (open question 5) | yes; held in the team's own TMLU records | always, for a result |
| Facilitation of the review | That a TMLU facilitator supports the review | TMLU facilitation, Business Support Team (`tech:journey/tmlu-review-cycle`, stages 1 and 2). Business Support's TMLU facilitation serves the Technical Team, with a row in both maps (Team Management 9), not yet added (open question 9); not a stage of the advancement journey | no | when the team asks for it |
| That evidence used was found wrong | That the recorded status behind evidence of delivered work used in the review has proved wrong | Project management (`tech:catalog/contract/progress-tracking`, guarantee 7) | yes | when it happens: the review is reopened (Team Management 12) |
| The pay and reward decision | Open: whether the review depends on it (open question 4) | Talent retention, Management Team (`tech:journey/member-advancement`, stage 4) | yes | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The result of the review | That the member's TMLU is confirmed, or that a revision is needed, with what the people in the review found | Responsibilities & TMLUs only (the team's own TMLU records; TMLU steward) | yes; never leaves the team's own records |
| That a revision is needed | A fact about the review, for the negotiation of the revised commitments | Responsibilities & TMLUs (`tech:capability/tmlu-negotiation`; `tech:journey/tmlu-review-cycle`, stage 3). Open in the advancement journey, which has no negotiation stage (open question 1) | yes |
| A fact about the review | That the member's TMLU has been reviewed and which result it had; never the content of the TMLU or what was said | Roles of the Technical Team that need it (Work coordinator, Consensus facilitator) | yes |
| That commitments are not met or are disputed | A fact for raising the shortfall in the team | Responsibilities & TMLUs (`tech:journey/tmlu-commitment-shortfall`, stage 1). Open: when a review becomes a shortfall (open question 6) | yes |

## Preconditions

1. The person is a member of the Technical Team and has a current TMLU in the team's own TMLU records (specification, Background; made true by `tech:capability/tmlu-record-keeping`, its contract's guarantee 1).
2. There is an occasion for the review: a scheduled review falls due, or the member's responsibilities change (`tech:journey/tmlu-review-cycle`, trigger; "A review after a change of responsibilities finds that the TMLU is to be revised"). In `tech:journey/member-advancement`: the member's advancement has been recognised by the team's consensus (journey outcome and stage 2; Talent Development 1). Open: the interval of a scheduled review (open question 7).
3. For a result: the review conversation has been held between people ("Evidence that has been gathered is not a review"; graph mode reason). Open: who takes part (open question 5).

## Guarantees

1. A review ends with a result reached by the people in the review conversation: the TMLU is confirmed, or a revision is needed ("A review after a change of responsibilities finds that the TMLU is to be revised"; "A review confirms a TMLU that still matches").
2. Evidence gathered, by an AI agent or given by the Work coordinator, is not a review and gives no result ("Evidence that has been gathered is not a review").
3. The review by itself makes nothing the member's TMLU: the current TMLU stands until an agreed TMLU replaces it in TMLU record keeping (first and second scenarios; `tech:catalog/contract/tmlu-record-keeping`, guarantee 2).
4. Only a fact about the review leaves Responsibilities & TMLUs: that it was held and which result it had, never the content of the TMLU or what was said ("What is said in a review stays in the team's own records"; `pt:catalog/policy/team-keeps-its-own-tmlu-records`, point 4, *Proposed* there). Only the member, the affected colleagues and whoever holds the TMLU record in Responsibilities & TMLUs read the content of a TMLU or of the review (Talent Development other 12); no other member of the team does.
5. The review decides no advancement and sets no role and no pay, and it changes no allocation of responsibilities (capability entry, Exceptions; `mgmt:catalog/policy/published-roles-and-base-pay`). No scenario (open question 10).
6. Where Business Support's TMLU facilitator supports a review, Business Support holds no TMLU record and no record of the review (`bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`). No scenario: facilitation is not a stage of the advancement journey.
7. After a raised shortfall the review takes evidence of delivered work from Project management, and if the recorded status behind it later proves wrong the review is reopened and the member told ("A review after a raised shortfall takes evidence of delivered work from Project management"; "Evidence later found wrong reopens the review"; Team Management 12).
8. A TMLU agreed before the TMLU procedures were in force stands, and is reviewed against them at its next review ("A TMLU agreed before the TMLU procedures were in force is reviewed against them at its next review"; Team Management 9).
9. A renegotiation after a held review needs the agreement of those affected (the member and affected colleagues), recorded in `tech:capability/tmlu-record-keeping`, with whole-team consensus only for a dispute; a dispute the team cannot settle follows the Technical route: Business Support's consensus facilitation (a Coaching & Advice member, outside the debate, helps the team reach consensus), then the Management Team for a decision, which binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03); the decision cannot stand in for a member's own agreement to a TMLU, which is not agreed until the member agrees (K-05); the team never sends the matter to the board of directors itself ("A renegotiation after a held review needs the agreement of those affected"; The Board's escalation answers E-0 to E-3, 10 December 2026, `open-register-3/REVISIT.md`, which supersede the route's last steps in open register 2, tech2-017, and open register tech-066; conflict 20; Team Management 1 and 3). The Technical Team keeps this rule; Business Support's rule for its own members (bss-118) does not apply (Board answer 8).

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md). `tech.not-ready.person-not-a-team-member`, `tech.not-found.tmlu-record-not-found` and `tech.not-permitted.tmlu-content-stays-in-the-team` exist there; the others were new with this contract. `tech.undecided.tmlu-record-access-within-the-team` and `tech.undecided.advancement-decision-not-defined` are no longer used here: Talent Development other 12 and Talent Development 1 settle them (open register 2, confirmation 16).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The person is not a member of the Technical Team | `tech.not-ready.person-not-a-team-member` | No review is held | Wait until the person has joined the team as a member |
| A review is asked for and the team keeps no TMLU record for that member | `tech.not-found.tmlu-record-not-found` | No review is held | A member with no agreed TMLU has no record: the first TMLU is negotiated, agreed and recorded first |
| A review is asked for on a member's advancement and the advancement has not been recognised | `tech.not-ready.advancement-not-recognised` | No review is held on that occasion; the current TMLU stands | Wait for the advancement to be recognised |
| A scheduled review is to be found due and no review interval has reached the team | `tech.undecided.tmlu-review-interval-not-set` | Open; no review is held as a scheduled one | Stop and raise the open question (open question 7). A review on a change of responsibilities does not depend on it |
| Gathered evidence is to stand, or to be recorded or read, as the result of a review and no review conversation has been held between people | `tech.not-ready.tmlu-review-not-held` | There is no result; the current TMLU stands (guarantee 2) | Hold the review conversation |
| The content of the TMLU or of the review is asked for outside the team's own TMLU records | `tech.not-permitted.tmlu-content-stays-in-the-team` | Nothing of the content is given (guarantee 4) | Ask for a fact about the review only |
| Evidence is to be gathered from the content of a member's TMLU by an AI agent, or read by a member who is neither the member, an affected colleague nor whoever holds the TMLU record | `tech.not-permitted.tmlu-content-stays-in-the-team` (open register 2, confirmation 16; replaces `tech.undecided.tmlu-record-access-within-the-team`) | Nothing of the content is given (guarantee 4) | Ask for a fact about the record or the review only (Talent Development other 12) |
| The review is to revise the TMLU itself, or its result is to be recorded as the member's TMLU, without negotiation and the team's agreement | `tech.undecided.tmlu-revision-route-not-defined` | The current TMLU stands (guarantee 3) | Stop and raise the open question (open questions 1 and 3). In `tech:journey/tmlu-review-cycle` the revision goes to TMLU negotiation |
| A review is asked for by someone, or is to be held by people, that no source covers; or the member disagrees with the result | `tech.undecided.tmlu-review-conduct-not-defined` | Open; a recorded result stands as recorded | Stop and raise the open question (open questions 5 and 6) |
| The review is asked to decide an advancement, to set a role or pay, or to change the allocation of responsibilities | `tech.declined.outside-tmlu-review` | Nothing of these changes (guarantee 5) | The advancement decision (journey stage 2); Talent retention for pay; Responsibility allocation for responsibilities |

Facilitation that is not asked for, or not available, is not an error: the review is the member's and the team's.

## Rules enforced

No policy or invariant in the Technical Team's catalog governs this capability.

- `pt:catalog/policy/team-keeps-its-own-tmlu-records` (the Technical domain map states the same for this team): guarantee 4, the Personal data columns and the content error row.
- `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`: guarantee 6.
- `mgmt:catalog/policy/published-roles-and-base-pay`: guarantee 5 (a review sets no role and no pay).
- The TMLU procedures sit in Governance (Management domain map, Decisions from review); not in a catalog. Would show as the review interval, who takes part and how a result is reached; Open until they are.

Guarantees 1 and 2 and precondition 3 rest on the graph's mode reason, which is a candidate.

## Related capabilities

Edges to capabilities of `tech:journey/member-advancement` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/responsibility-allocation` | precedes | `tech:capability/tmlu-review` | Both are in stage 5, "Update of responsibilities and TMLU"; the review is against "the responsibilities the member now holds" (`tech:journey/tmlu-review-cycle`, purpose) and the graph says the TMLU is revised "when responsibilities change". Not `requires`: a scheduled review needs no new allocation |
| `mgmt:capability/pay-and-reward-decisions` | precedes | `tech:capability/tmlu-review` | Stage 4 comes before stage 5; no output of it is named as a precondition (open question 4) |
| `tech:capability/development-planning` | requires | `tech:capability/tmlu-review` | A new development plan requires the TMLU review's result (Team Management 6). Replaces the `precedes` edge from stage order; the graph change is for pass 2 |

No edge to `tech:capability/consensus-decision-making` (stage 2): whether the team's consensus recognises an advancement is the journey's gap. No edge to `tech:capability/advancement-and-transfer-reporting` or `mgmt:capability/advancement-outcome-intake` beyond the order of the stages.

## Links

- Capability entry: [`../capabilities/tmlu-review.md`](../capabilities/tmlu-review.md)
- Specification: [`../specifications/tmlu-review.feature`](../specifications/tmlu-review.feature)
- Rules: [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md); [TMLU facilitation supports the process and holds no TMLU record](../../../business-support/knowledge-catalog/policies/tmlu-facilitation-holds-no-tmlu-record.md); [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions: Technical domain map, Decisions from review: "How does the Technical Team run itself?". Management domain map, Decisions from review: "Who owns the TMLU procedures?". Business Support domain map, Decisions from review: "Who keeps TMLU records?".
- Capability contracts it follows or hands to: [`tmlu-record-keeping.md`](tmlu-record-keeping.md), [`responsibility-allocation.md`](responsibility-allocation.md), [`tmlu-negotiation.md`](tmlu-negotiation.md).
- Cross-domain contracts it relies on: none exists, and none was written. No context-map row links Responsibilities & TMLUs (Technical Team) with TMLU facilitation (Business Support Team), with Governance for the TMLU procedures, with Advancement & transfer pathways for a recognised advancement, or with Project management for the evidence of delivered work (inside the Team Management domain, which may share a model).

## Open questions

1. Where the revised TMLU is negotiated, agreed and recorded after an advancement: stage 5 of `tech:journey/member-advancement` has TMLU review and Responsibility allocation only, and the journey does not lead to `tech:journey/tmlu-review-cycle`. The second output has no receiver in this journey until it is decided.
2. *Closed (Talent Development 1; open register 2, confirmation 16):* the Technical Team decides each member's advancement by consensus, after inviting views from Product Teams and Business Support; the Management Team is informed by report.
3. Whether the review may itself revise a TMLU (graph description "revising it"; `tech:journey/long-absence-cover`, stage 4, has no negotiation and no team agreement), against the TMLU record keeping contract, which records only an agreed TMLU.
4. Whether the review waits for the pay and reward decision (stage 4).
5. Who takes part in the review conversation, who may ask for a review, and how its result is reached. For the TMLU procedures, which are not in a catalog.
6. What follows when the member disagrees with the result, and when a review that shows commitments not met becomes a shortfall (`tech:journey/tmlu-commitment-shortfall`). A shortfall is raised by a member or the team, not by tracking (Team Management 12). A dispute in the renegotiation that follows a held review is settled (guarantee 9; open register 2, tech2-017); whether a disagreement with the result itself is such a dispute is not stated, and The Board parked it as open (open register 2, confirmation 19).
7. The review interval: set by Management's TMLU procedures, not stated. Governance tells each team's Responsibilities & TMLUs of the procedures directly (Team Management 10); the context-map row is not yet added.
8. *Closed (Talent Development other 12; open register 2, confirmation 16):* only the member, the affected colleagues and whoever holds the TMLU record in Responsibilities & TMLUs read the content of a member's TMLU (the role is parked, Management open question 7); an AI agent gathering evidence gets no content of the TMLU (TMLU record keeping contract, open question 3). The input "Evidence of what was agreed, gathered" is therefore limited to facts about the record.
9. No context-map row carries Business Support's review facilitation to the Technical Team (the Business Support map's row "TMLU negotiation & reviews" is with Product Teams only), the TMLU procedures from Governance, or a recognised advancement from Advancement & transfer pathways. The first two are decided (Team Management 9 and 10) and wait for pass 2; the third is open.
10. Guarantees 5 and 6 have no scenario in the specification.
11. Where the result of a review is recorded and for how long: the TMLU record keeping contract covers the TMLU itself; whether a review's result is part of the TMLU record, and under the same retention, is not stated.
12. Employment-record law for a record of a review (US federal and the states involved, not listed; Canada by province): none is stated. The RAG holds no source.

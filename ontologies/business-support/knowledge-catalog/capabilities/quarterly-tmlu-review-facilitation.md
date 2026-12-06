---
id: bss:catalog/capability/quarterly-tmlu-review-facilitation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/quarterly-tmlu-review-facilitation]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/journey-map.md, ontologies/product-team/domain-models/context-map.md, bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, pt:catalog/policy/team-keeps-its-own-tmlu-records, pt:catalog/contract/tmlu-review, bss:catalog/contract/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews, mgmt:rag/organizational-operating-model]
---

# Quarterly TMLU review facilitation

Supports teams through the quarterly reviews of each Team Member Letter of Understanding (TMLU).

## Where it sits

TMLU facilitation, in the Coaching & Advice domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.) The graph relates the capability to the Product Team's Responsibilities & TMLUs for "the review and its record"; the review and its record are the team's.

## Roles

Candidates from the graph; none is agreed.

- Accountable: `bss:role/tmlu-facilitator`.
- Contributing: none recorded on the capability. The journey lists, beside the facilitator, the team's own role for its TMLUs: `pt:role/tmlu-steward` (stages 1 and 2), `tech:role/tmlu-steward` and `bss:role/bss-tmlu-record-keeper` (stage 2).

## How it is done

Candidate, from the graph: **AI-assisted**, with **deterministic** as a secondary mode; **in-house**. "Review reminders and agendas are programmable; a person supports the conversation where commitments are examined."

So reminders and an agenda may be prepared by a program or with AI; the review conversation is supported by the TMLU facilitator, and the review itself is the member's and the team's (`pt:catalog/contract/tmlu-review`, guarantees 1 and 2).

## Starts when

A team asks for support with the review of a member's TMLU. It is a service the team requests (context map, section 4: "Every interface is a service they request or a published constraint with help to meet it"; Product Teams, "TMLU facilitation | TMLU negotiation & reviews | Two-way").

In `bss:journey/quarterly-tmlu-review` the trigger is "A quarterly TMLU review is due". The domain map names "the quarterly reviews" in TMLU facilitation; the operating model (a working draft) proposes "quarterly reviews" as an implementation. The TMLU procedures, which sit in Governance (Management Team), are where the interval would be set; their content is not recorded (open question 2). How the request reaches TMLU facilitation is open (open question 1).

## Ends when

The review the team asked to have supported has been held, and the member and the team have their own result: the TMLU confirmed, or a revision needed (`pt:catalog/contract/tmlu-review`, guarantee 1). A revision is renegotiated in the team (stage 3, with `bss:capability/tmlu-commitment-negotiation-support` if the team asks) and recorded by the team (stage 5). Business Support holds no TMLU record and no record of the review.

## Exceptions

- The team does not ask: the team reviews the TMLU itself. Support is a service, never an approval or a condition of a review (context map, design principle 2; `pt:catalog/contract/tmlu-review`: "Facilitation or coaching that is not asked for, or not available, is not an error").
- The facilitator, or AI, is asked to say whether a commitment still fits, or to decide the result of a review: declined. Business Support supports the process only (context map, section 2, "ACL: confidentiality wall"; `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`, point 2).
- The facilitator is asked to keep the TMLU, the review's result or a review schedule that is part of the TMLU record: not permitted (`bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`).
- Another team, the Management Team or the coach asks what was said in the review: not permitted. Engagement and case notes stay inside each subdomain (context map, section 2); on escalation the Management Team learns only the steps already taken (domain map, Decisions from review, "What is shared on escalation?").
- The review shows a self-management need: coaching (stage 4) is a separate service the member or the team asks for in Team & individual coaching; nothing of the review is passed to the coach by TMLU facilitation.
- The review shows a commitment that is not being met: that is `bss:journey/unfulfilled-commitment-resolution` (direct discussion, renegotiation, conflict coaching), which the journey "leads to".
- The request comes from the Business Support Team itself, from the Technical Team or from the Management Team: open (open question 4).

## Rules it depends on

- [`../policies/tmlu-facilitation-holds-no-tmlu-record.md`](../policies/tmlu-facilitation-holds-no-tmlu-record.md) (`bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`).
- [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md) (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- [`../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md`](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (`pt:catalog/policy/team-keeps-its-own-tmlu-records`).
- The TMLU procedures, in Governance (Management Team), flowing into TMLU facilitation (context map, section 4, Management Team: "TMLU facilitation | TMLU procedures | Into Business Support"). Not a catalog entry; content not recorded (open question 2).
- Context-map design principle 2, "Enable, don't gate". Not a catalog entry of its own.

No new rule is written for this capability.

## Used by

- `bss:journey/quarterly-tmlu-review`, stage 1, "Preparation of the review", and stage 2, "Review of commitments"
- `bss:journey/tmlu-procedure-change-rollout`, stage 4
- `bss:journey/tmlu-review-cycle`, stage 3
- `pt:journey/tmlu-review`, stage 2
- `tech:journey/tmlu-review-cycle`, stages 1 and 2
- `mgmt:journey/mgmt-member-tmlu`, stage 4

This entry, its specification and its contract were written for the first of these, and are settled for a Product Team, the only team to which a context-map row carries TMLU facilitation. The others are not covered where they differ (open question 4).

## Specification

[`../specifications/quarterly-tmlu-review-facilitation.feature`](../specifications/quarterly-tmlu-review-facilitation.feature)

## Contract

[`../contracts/quarterly-tmlu-review-facilitation.md`](../contracts/quarterly-tmlu-review-facilitation.md) (draft). The link to the Product Team is the row realized in [`../contracts/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md`](../contracts/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md) (draft), which so far covers negotiation only (its open question 4); no new cross-domain contract was written, and widening that one is open (open question 6).

## Open questions

1. How a request for TMLU facilitation arrives, and what intake may record of it (`bss.undecided.confidential-request-record`). Same question as `bss:catalog/capability/tmlu-commitment-negotiation-support`, open question 1.
2. What the TMLU procedures require of a review: its interval (the domain map and the operating model say "quarterly"; no procedure states it or from when a quarter runs), who takes part and how a result is reached. Needs agreement from `mgmt-strategy-governance`. Until then a reminder that a review is due cannot be sent on a date TMLU facilitation works out itself.
3. Whether TMLU facilitation may hold a team's review dates to send reminders, or whether those dates are part of the team's TMLU record.
4. Other teams. No context-map row carries TMLU facilitation to the Technical Team or to the Business Support Team's own Responsibilities & TMLUs; for its own reviews Business Support would be supporting itself (the like point for a hiring disagreement is parked: domain map, Decisions from review, 5 December 2026); whether Management Team members have TMLUs is not ratified (Management domain map, open question 2).
5. What AI may be given to prepare an agenda: the operating model (a working draft) proposes "restricted AI access for gap/dependency analysis" and says "AI must not make consequential personnel decisions". No recorded decision makes either a rule; no law on AI use in employment matters is in the RAG (US federal and the states involved, which are not listed; Canada).
6. The cross-domain contract for "TMLU negotiation & reviews" exposes the facilitation of a negotiation only. Whether reviews are added to it (it says they "cross the same link") is for its owner to change; this run did not edit it.
7. What a facilitator's engagement note of a review may hold without becoming a TMLU record (`bss.undecided.tmlu-facilitation-note-content`; policy, open question 1).
8. Whether TMLU facilitation may suggest coaching to the member or the team when the review shows a self-management need, and in what words, without passing on what was said.
9. Law: whether a TMLU review is an employment or performance record, and what must be kept or disclosed of it (US federal and the states involved, which are not listed; Canada by province). No source in the RAG.

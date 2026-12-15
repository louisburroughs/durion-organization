---
id: bss:catalog/capability/tmlu-procedure-guidance
status: accepted
steward: bss:role/tmlu-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/tmlu-procedure-guidance]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md, ontologies/technical/domain-models/journey-map.md, bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 7), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 13), ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 11), ontologies/business-support/domain-models/decisions-steward-survey.md (bss-065), ontologies/management/domain-models/reviews/open-register-2/register-business-support.md (bss2-008), ontologies/management/domain-models/reviews/open-register-2/register-business-support.md (bss2-002)]
---

# TMLU procedure guidance

Explains the Management Team's TMLU procedures to teams and helps them apply them.

## Where it sits

TMLU facilitation, in the Coaching & Advice domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.) The procedures themselves sit in Governance (Management Team): Management domain map, Decisions from review, "Who owns the TMLU procedures?".

## Roles

- Accountable: `bss:role/tmlu-facilitator`.
- Contributing: none recorded on the capability. In `tech:journey/first-tmlu-agreement`, stage 2 also lists `tech:role/tmlu-steward` and `tech:role/consensus-facilitator`, which act in the team's own negotiation.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph (basis: proposal): **AI-led and human-approved**, secondarily AI-assisted, **in-house**. "Explaining Management's published TMLU procedures is question answering from a fixed source; a TMLU facilitator approves each explanation before it reaches the team (decision Technical Team Management 11)."

Decided since: the explanation is AI-led and human-approved; a person in the TMLU facilitator role approves each explanation before it reaches the team (Technical Team steward survey, Team Management 11, which belongs to Business Support).
## Starts when

A team asks what the TMLU procedures require, or how to apply them. In `tech:journey/first-tmlu-agreement` that is stage 2, "Negotiation of the TMLU", alongside the team's own negotiation and, where the team asks for it, facilitation.

It is a service the team requests (context map, section 4). A question reaches TMLU facilitation through Service request intake (steward survey, Coaching & Advice 4).

## Ends when

One of three things has happened:

- The team has an explanation of what the procedures say on its question, and applies them itself.
- The case is unusual, or it cannot be told whether it is: it passes with no stop to a person in the TMLU facilitator role, who helps the team apply the procedures (graph, mode reason; steward survey, Coaching & Advice 7). What makes a case unusual is not recorded (open question 4).
- The procedures do not answer the question: nothing is made up, and the question is one for Governance, which owns the procedures. No context-map row carries a question back to Governance (open question 3).

## Exceptions

- The TMLU procedures have not reached TMLU facilitation: no explanation is given on assumed procedures. **This is the present state of the record:** the procedures are in no catalog and not in the RAG, and the context-map row that brings them ("TMLU facilitation | TMLU procedures | Into Business Support") has no cross-domain contract (open question 1).
- The guidance is asked to change, waive or add to a procedure: declined. The procedures are Governance's.
- The guidance is asked to confirm or approve that a TMLU, or a negotiation, follows the procedures: declined. Business Support explains constraints and helps teams meet them; it does not gain "routine veto authority by providing expertise" (domain map, Purpose; context map, design principle 2).
- The guidance is asked to keep or supply a TMLU: not permitted (`bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`).
- The team does not ask: it applies the procedures itself. Guidance is never a condition of a TMLU.
- The question comes from the Business Support Team itself: it proceeds (steward survey, Coaching & Advice 6).
- The question comes from the Technical Team or the Management Team: it proceeds as for a Product Team, on the row from TMLU facilitation to each team's Responsibilities & TMLUs (decisions row bss-065): advice only, no approval. The first is the case of the journey this entry was written for.

## Rules it depends on

- The TMLU procedures (Governance, Management Team). No catalog entry exists for them; `mgmt:capability/tmlu-procedure-stewardship` maintains them (graph).
- [`../policies/tmlu-facilitation-holds-no-tmlu-record.md`](../policies/tmlu-facilitation-holds-no-tmlu-record.md) (`bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`): process only, no TMLU record held.
- Context-map design principle 2, "Enable, don't gate". Not a catalog entry of its own.
- "The same TMLU framework applies to every team" (Business Support domain map, Team Management). Not a catalog entry; whether the procedures are one text for every team is not recorded.

## Used by

- `tech:journey/first-tmlu-agreement`, stage 2, "Negotiation of the TMLU"
- `bss:journey/new-team-self-management-start`, stage 2
- `bss:journey/tmlu-establishment-for-new-member`, stage 2
- `bss:journey/tmlu-procedure-change-rollout`, stages 1, 2 and 3
- `bss:journey/tmlu-review-cycle`, stage 1
- `mgmt:journey/operating-rule-revision`, stages 3 and 6
- `mgmt:journey/mgmt-member-tmlu`, stage 1
- `pt:journey/tmlu-agreement`, stage 2

This entry, its specification and its contract were written for the first of these. The scenarios speak of "a team"; the service is settled for every team (decisions row bss-065; Coaching & Advice 6; open question 5, closed). The roll-out of a changed procedure is not covered (open question 7).

## Specification

[`../specifications/tmlu-procedure-guidance.feature`](../specifications/tmlu-procedure-guidance.feature)

## Contract

[`../contracts/tmlu-procedure-guidance.md`](../contracts/tmlu-procedure-guidance.md) (draft).

## Open questions

1. The TMLU procedures are not recorded: not in a catalog, not in the RAG. Until they reach TMLU facilitation in a form that can be cited, this capability can explain nothing. Needs agreement from `mgmt-strategy-governance`, which also would write the cross-domain contract for the row.
2. Closed (steward survey, Coaching & Advice 4): through Service request intake as a catalog service. What intake may record of it is open (`bss.undecided.confidential-request-record`).
3. How a question the procedures do not answer reaches Governance, and how the answer comes back. The only row is "TMLU procedures | Into Business Support" (Business Support map) / "Out to the team" (Management map); nothing flows the other way.
4. What makes a case "unusual". The graph's mode reason is the only source. Who says so is decided: an uncertain case passes to a person in the TMLU facilitator role with no stop (steward survey, Coaching & Advice 7).
5. Closed (decisions row bss-065; open register 2, bss2-008): the context-map rows carry TMLU facilitation, procedure guidance among it, to the Technical Team's and the Management Team's Responsibilities & TMLUs, advice only and no approval. The Business Support Team's own case proceeds, with help from a Coaching & Advice member not party to the matter or an outside coach the team buys within its limits (steward survey, Coaching & Advice 6). Management Team members have TMLUs agreed by consensus (steward survey, Coaching & Advice 13).
6. Whether an explanation is kept, where and for how long, and whether a team's question (which may describe a named member's case) is personal data held in TMLU facilitation. The retention schedule reaches it; no period is recorded.
7. A change to the procedures: how it reaches TMLU facilitation, and what happens to explanations already given and to TMLUs under negotiation (`bss:journey/tmlu-procedure-change-rollout`).
8. Partly closed: a person in the TMLU facilitator role approves each explanation before it reaches the team, so the mode is AI-led and human-approved (steward survey, Coaching & Advice 7; Technical Team steward survey, Team Management 11). The graph now has AI-led and human-approved, with AI-assisted as a secondary mode; the tool design approves each explanation before effect and gives the facilitator's help with an unusual case in the secondary mode (`issue-facilitator-help`, open register 2, bss2-002). No law on AI use in employment matters is in the RAG (US federal and the states involved, which are not listed; Canada). The operating model (a working draft) says "AI must not make consequential personnel decisions"; an explanation decides nothing, and no recorded decision draws the line.
9. Whether the TMLU procedures have any effect in employment law (US: Delaware for the entity, federal law and the states where members work, which are not listed; Canada by province). No legal source is in the RAG.

---
id: bss:catalog/capability/escalation-readiness-guidance
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/escalation-readiness-guidance]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/domain-map.md, mgmt:rag/organizational-operating-model, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/capability/consensus-facilitation, mgmt:catalog/contract/common-consensus-decision-making, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4)]
---

# Escalation readiness guidance

Helps a deadlocked team check which resolution steps remain before it escalates to the Management Team.

The graph marks this capability `basis: proposal`. It is kept: "escalation readiness guidance is kept and is never itself a condition" (steward survey, Coaching & Advice 1).

## Where it sits

Consensus facilitation & escalation support, in the Coaching & Advice domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

Candidates from the graph; none is agreed.

- Accountable: `bss:role/consensus-facilitator`.
- Contributing: `bss:role/mediator` (label "Conflict coach"): "Advice on whether conflict coaching remains an open step before escalation".

## How it is done

Candidate, from the graph: **AI-autonomous**, with a secondary mode **AI-assisted**; **in-house**. "Checking remaining steps against the published escalation path suits AI; a deadlocked team may still want a person to talk it through."

The route is decided for every matter: a matter a team cannot settle by consensus goes first to consensus facilitation (Consensus facilitation & escalation support), then to escalation to Governance (steward survey, Coaching & Advice 1, which extends the hiring route of 5 December 2026 to every matter). Other earlier steps are information only:

- direct discussion, renegotiation and conflict coaching (domain map, Consensus facilitation & escalation support; Decisions from review, "What is shared on escalation?"); information only;
- consensus facilitation before escalation, for every matter (steward survey, Coaching & Advice 1).

The escalation procedure itself and the "criteria for persistent deadlock" are still "To define" in the operating model (open question 1).

## Starts when

A team that cannot reach consensus on a matter asks which resolution steps remain before it escalates (graph description; `bss:journey/consensus-facilitation`, stage 6, "Check of remaining steps when deadlocked"). In that journey it follows a facilitated discussion that ended without consensus.

When a failed consensus counts as a deadlock is not defined (open question 1). The scenarios take the team's own statement that it cannot reach consensus.

## Ends when

The team knows which of the named steps remain (journey outcome: "knows it is deadlocked and what steps remain"; a candidate). Whether to take a step, and whether to escalate, stay the team's decisions (graph, `relates_to` `pt:subdomain/consensus-decisions-escalation`: "the decision whether to escalate").

## Exceptions

- The team does not ask: no guidance is given, and nothing waits for it. Guidance is a service, never a condition of an escalation (context map, design principle 2).
- The guidance is asked to decide whether the team escalates, or to escalate for it: declined. Escalating is the team's own act (`pt:capability/deadlock-escalation` and its counterparts in the other teams; not written yet).
- No facilitated discussion of the matter has taken place: consensus facilitation is named as the step that remains before escalation to Governance, for any matter, because that route is decided (steward survey, Coaching & Advice 1). Naming it is information; the guidance blocks nothing and is never itself a condition.
- Direct discussion, renegotiation or conflict coaching has not taken place: the guidance may name it, as information only; none is required (same decision).
- The team wants a person to talk it through: the Consensus facilitator takes it up (graph, secondary mode). What the person then does beyond the same check is not recorded (open question 5).
- Somebody asks what was said in conflict coaching or in a facilitated discussion: not permitted (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`). The guidance deals in which steps, never in what was said.
- Whether a step was taken is known only from an engagement of some of the team's members (for example conflict coaching between two of them): whether that fact may be told to the whole team before any escalation is Open (open question 2).
- The team is the Business Support Team itself, the Technical Team or the Management Team: not covered here (open question 6).

## Rules it depends on

- [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md) (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- Business Support domain map, Decisions from review, 5 December 2026 (a failed hiring consensus goes to consensus facilitation first, then to escalation), with the Management domain map's rows of the same day. No policy or invariant in a catalog states it yet.
- Context-map design principle 2, "Enable, don't gate" (`ontologies/business-support/domain-models/context-map.md`). Not a catalog entry of its own.
- No rule states the escalation path. A rule needed and not sourced is an open question, not an entry (open question 1).

## Used by

- `bss:journey/consensus-facilitation`, stage 6, "Check of remaining steps when deadlocked"
- `bss:journey/tmlu-commitment-dispute`, stage 7
- `bss:journey/unresolved-issue-escalation`, stage 1
- `tech:journey/tmlu-commitment-shortfall`, stage 5
- `tech:journey/unresolved-issue-escalation`, stage 1
- `mgmt:journey/escalated-deadlock-resolution`, stage 3
- `mgmt:journey/mgmt-own-deadlock`, stage 3

This entry, its specification and its contract were written for the first of these. The others are not covered where they differ (open question 6).

## Specification

[`../specifications/escalation-readiness-guidance.feature`](../specifications/escalation-readiness-guidance.feature)

## Contract

[`../contracts/escalation-readiness-guidance.md`](../contracts/escalation-readiness-guidance.md) (draft). No cross-domain contract was written: no context-map row carries this guidance to any team (open question 3).

## Open questions

1. The escalation procedure and the criteria for persistent deadlock are "To define" (operating model, "Consensus, not voting"). The graph's mode rests on a "published escalation path" that does not exist. Which steps apply to which kind of matter, in what order, and whether any of them is required before an escalation, is recorded for hiring decisions only.
2. Where the guidance learns which steps have been taken. The team's own account is the only source no rule limits. The facts Coaching & Advice holds about its engagements cross the confidentiality wall "on escalation", to the Management Team; whether they may be shown to the team itself before an escalation, when an engagement involved only some of its members, is not recorded.
3. No context-map row links Consensus facilitation & escalation support with a Product Team at all, and the rows to the Technical Team and to Business Support's own Team Management carry a failed hiring consensus only. The graph's `relates_to` edges are the only source for the teams served.
4. Whether guidance may reach a team before a person has seen it, and what is kept of a check. The mode is AI-autonomous with review afterwards; the matter the team names may hold personal data.
5. What the Consensus facilitator does when a team wants a person, beyond the same check, and how that differs from consensus facilitation or coaching.
6. Other uses: an unfulfilled TMLU commitment (Business Support's journey and the Technical Team's), the Business Support Team's and the Technical Team's own unresolved issues, and the Management Team's own deadlock, where the next step is the CEO or the CTO and not an escalation to the Management Team. None is covered here where it differs. That Business Support would be guiding its own team is the same parked point as facilitating its own disagreement.
7. Whether this capability is kept. It is a proposal; `bss:capability/escalation-process-history` already tells the Management Team, after an escalation, which steps were taken.

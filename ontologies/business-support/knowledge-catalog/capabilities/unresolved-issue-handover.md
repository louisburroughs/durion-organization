---
id: bss:catalog/capability/unresolved-issue-handover
status: accepted
steward: bss:role/mediator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/unresolved-issue-handover]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/journey-map.md, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/capability/disagreement-mediation, bss:catalog/contract/disagreement-mediation, bss:catalog/capability/consensus-facilitation, bss:catalog/contract/consensus-facilitation, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6)]
---

# Unresolved issue handover

Passes a collective issue that the people could not settle with conflict coaching on to consensus facilitation, without passing on what was said.

The graph marks this capability `basis: proposal`. The link it carries out is in the context map (section 1: "Conflict coaching & advice | Consensus facilitation & escalation support | unresolved collective issues | Collective issues that conflict coaching can't settle need consensus facilitation, then escalation"); the capability stands only if the steward keeps it.

## Where it sits

Conflict coaching & advice (`bss:subdomain/mediation-conflict-resolution`), in the Coaching & Advice domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/mediator` (label "Conflict coach").
- Contributing: `bss:role/consensus-facilitator`: "Receipt of the unresolved collective issue, without what was said in conflict coaching".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **human-only**, with a secondary mode **deterministic**; **in-house**. "The coach judges that coaching has not settled it and what may be passed; the handover itself is a fixed content-free message."

What the fixed message holds is not defined (open question 2).

## Starts when

The Conflict coach judges that a matter the people brought to conflict coaching is a collective issue and that conflict coaching has not settled it (graph description and mode reason). When conflict coaching has "not settled" a matter is not defined: when an engagement ends is open (`bss.undecided.conflict-coaching-engagement-end`).

## Ends when

The Consensus facilitator (`bss:role/consensus-facilitator`, in Consensus facilitation & escalation support) has received that an unresolved collective issue exists, and nothing that was said (graph, contributing role). The hand-over starts no facilitated discussion: consensus facilitation is given when the team asks for it (`bss:catalog/contract/consensus-facilitation`). It escalates nothing: escalating is the team's own act.

## Exceptions

- The matter is a disagreement between people and not a collective issue: nothing is handed over. It stays the people's own (`bss:catalog/capability/disagreement-mediation`).
- The matter is a conduct or wage complaint: not handed over here; see `bss:capability/mediation-suitability-screening`.
- The Conflict coach is asked to say, with the hand-over, what was said, who took which position or why coaching did not settle it: not permitted (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- The people coached do not want the issue passed on: Open. The hand-over shows that named people were in conflict coaching and that it did not settle the matter; whether they must agree first is not recorded (open question 1).
- The hand-over is taken as a request for consensus facilitation, or as an escalation: it is neither. The team asks for facilitation; the team escalates.
- The team concerned is the Business Support Team itself: the hand-over goes ahead as for any team, and the facilitation it may lead to is given by a Coaching & Advice member who is not party to the matter, or by an outside coach the team buys within its limits (steward survey, Coaching & Advice 6). The parked point is settled.

## Rules it depends on

- [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md) (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- Context map, section 1, the row quoted above; and section 2, inside each domain, Coaching & Advice: "Engagement and case notes stay inside each subdomain; only anonymised patterns are shared". The two do not fit together without more being said (open question 1).
- Context-map design principle 2, "Enable, don't gate". Not a catalog entry of its own.

## Used by

- `mgmt:journey/escalated-deadlock-resolution`, stage 4, "Consultation on the steps already taken"
- `bss:journey/disagreement-mediation`, stage 6
- `bss:journey/unresolved-issue-escalation`, stage 2
- `bss:journey/unfulfilled-commitment-resolution`, stage 4

This entry, its specification and its contract were written for the first of these. In that journey the hand-over is placed in stage 4, after consensus facilitation (stage 1) and the team's escalation (stage 3); the context map places it before both (open question 3).

## Specification

[`../specifications/unresolved-issue-handover.feature`](../specifications/unresolved-issue-handover.feature)

## Contract

[`../contracts/unresolved-issue-handover.md`](../contracts/unresolved-issue-handover.md) (draft). No cross-domain contract was written: the context-map row links two subdomains of the same domain.

## Open questions

1. Whether the people coached must agree before the issue is passed on, and how a fact about named people passes between subdomains that share "only anonymised patterns". The contract for conflict coaching says the fact that it took place carries "never an outcome"; "could not settle" is an outcome.
2. What the hand-over holds: that an unresolved collective issue exists, for which team, and whether the issue may be named at all without saying what the people said about it.
3. Where the hand-over belongs in `mgmt:journey/escalated-deadlock-resolution`. The context map has it before consensus facilitation and escalation; the journey has it at the Management Team's consultation, after both.
4. What the Consensus facilitator does on receipt, given that facilitation waits for the team's request: whether the team is told that facilitation is available, and by which role.
5. Who judges that an issue is collective: the Conflict coach alone (graph mode reason) or the people coached with the coach.
6. Whether this capability is kept, or is the last act of conflict coaching.
7. Other uses (an unfulfilled TMLU commitment; the Business Support Team's own unresolved issue) are not covered where they differ.

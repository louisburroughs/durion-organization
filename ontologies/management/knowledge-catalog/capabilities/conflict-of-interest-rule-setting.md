---
id: mgmt:catalog/capability/conflict-of-interest-rule-setting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/conflict-of-interest-rule-setting]
sources:
  - ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, code of conduct and conflict-of-interest rule)
  - ontologies/management/domain-models/context-map.md (Governance and the other teams)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - mgmt:catalog/capability/decision-conflict-handling
---

# Conflict-of-interest rule setting

Sets and maintains the conflict-of-interest rule that every team applies in its consensus decisions.

It keeps one rule in force and makes it known. It handles nobody's personal stake: each team applies the rule in its own decisions (for the Management Team, [Decision conflict handling](decision-conflict-handling.md)).

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Decided: "**Governance** sets both. Every team applies them" (Management domain map, Decisions from review).

The graph relates the capability to Consensus decisions & escalation in all four teams ("application of the rule in ... decisions") and to Business Support's Consensus facilitation & escalation support ("facilitation of decisions in which the rule comes into play").

## Roles

Candidates from the graph; none is agreed.

- Accountable: Governance rules steward (`mgmt:role/governance-rules-steward`).
- Contributing: Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`; "Feedback from applying the rule in the Management Team's own decisions").

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "The rule affects every consensus decision, so people set it; AI drafts wording and tests it against example cases."

## Starts when

The rule is to be set, or a change need arises: the rule is due for review, a law changes, an investigation or escalation exposes a gap, or a team asks for a change (`mgmt:journey/operating-rule-revision`, trigger and stage 2).

## Ends when

The rule, or the change, is decided and in force and has been made known to every team; or the draft is not agreed and the rule in force stands. Documenting and publishing it is [Operating procedure documentation](operating-procedure-documentation.md) (same journey, stage 5).

## Exceptions

Settled by a recorded decision or a map:

- A team applies the rule and does not set it; a change a team wants comes to Governance as a change need ([policy](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md), points 1 and 2; journey trigger).

Not settled; each is an open question:

- No rule is in force yet. The teams' catalogs already stop on it (`mgmt.undecided.personal-stake-in-decision` and the codes beside it).
- The rule changes while a decision it bears on is under way.
- A journey asks this capability to check a particular person or decision against the rule (a board nominee; who decides a deadlock; who investigates a complaint). Setting a rule and applying it to a case are different things; no source places the second here.
- Who decides the rule, and whether the board approves it.

## Rules it depends on

- [The code of conduct and the conflict-of-interest rule are set in Governance and applied by every team](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md) (Management Team, draft).
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft): the decisions the rule is applied in.
- No external constraint is linked. Whether corporate or employment law bears on a personal stake in a decision (United States: Delaware for the entity, federal law and the states involved, which are not listed; Canada differs) is not in the RAG.

## Used by

- `mgmt:journey/operating-rule-revision`, stage 2, "Drafting of the revised rule".
- `mgmt:journey/board-membership-change`, stage 2; `mgmt:journey/mgmt-consensus-decision`, stage 2; `mgmt:journey/escalated-deadlock-resolution`, stage 5; `mgmt:journey/management-member-complaint-investigation`, stage 2.
- `bss:journey/consensus-decision`, stage 2; `bss:journey/consensus-facilitation`, stage 4; `pt:journey/member-removal`, stage 2; `tech:journey/team-consensus-decision`, stage 2; `tech:journey/conflict-of-interest-declaration`, stage 1.

## Specification

[`../specifications/conflict-of-interest-rule-setting.feature`](../specifications/conflict-of-interest-rule-setting.feature)

## Contract

[`../contracts/conflict-of-interest-rule-setting.md`](../contracts/conflict-of-interest-rule-setting.md) (draft)

## Open questions

1. **What the rule says.** Not recorded anywhere: what counts as a personal stake, whether a member with one takes part in the discussion or the consensus, whether interests are declared ahead, and what is recorded. Every team's conflict handling waits on it (Decision conflict handling, open question 1).
2. **Who decides the rule** or a change to it: the Management Team's consensus (journey stage 4), with or without the board.
3. **Its reach.** The decision records the rule "for consensus decisions". Several journeys use it for something else: a board nominee, the CEO's or the CTO's decision on a deadlock, the choice of investigator. Whether the rule covers those is not recorded.
4. **Applying the rule to a case.** Those journeys stage a check on this capability. Whether checking a person or a decision against the rule is part of setting it, a capability of its own in Governance, or the applying team's is not recorded.
5. **The Management Team's own decisions.** No context-map row carries the rule from Governance to the Management Team's own Consensus decisions & escalation, and none carries the facilitator's feedback back.
6. **A change during a decision**: which text applies.
7. **Law** (United States first, then Canada): not in the RAG.

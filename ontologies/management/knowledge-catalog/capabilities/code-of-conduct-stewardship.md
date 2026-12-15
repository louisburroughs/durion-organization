---
id: mgmt:catalog/capability/code-of-conduct-stewardship
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/code-of-conduct-stewardship]
sources:
  - ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, code of conduct and conflict-of-interest rule)
  - ontologies/management/domain-models/context-map.md (Governance to Employment & separation; Governance and the other teams)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
---

# Code of conduct stewardship

Sets and maintains the code of conduct that every team applies.

It keeps one code in force and makes it known. It judges nobody's conduct: investigations do that, in Employment & separation.

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Decided: "**Governance** sets both. Every team applies them, and Human Resources uses the code in investigations." (Management domain map, Decisions from review).

The graph relates the capability to Employment & separation ("use of the code in complaint investigations"), Compliance ("source of the legal obligations the code must reflect") and Business Support's People-practice training & materials ("inclusion of the code in training and onboarding materials").

## Roles

- Accountable: Governance rules steward (`mgmt:role/governance-rules-steward`).
- Contributing: Chief executive officer (`mgmt:role/chief-executive-officer`; "Agreement of the code within the Management Team").

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "The code states values people must stand behind and be held to; AI helps draft and compare with good practice."

## Starts when

The code is to be set, or a change need arises: the code is due for review, a law changes, an investigation or escalation exposes a gap, or a team asks for a change (`mgmt:journey/operating-rule-revision`, trigger and stage 2).

## Ends when

The code, or the change, is decided and in force and has been made known to every team and to Employment & separation; or the draft is not agreed and the code in force stands. Documenting and publishing it is [Operating procedure documentation](operating-procedure-documentation.md) (same journey, stage 5).

## Exceptions

Settled by a recorded decision or a map:

- A team applies the code and does not set it; a change a team wants comes to Governance as a change need ([policy](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md), points 1 and 2; journey trigger).
- Investigations measure conduct against the code set in Governance, not against another text (context-map row "Code of conduct").

Not settled; each is an open question:

- No code is in force yet. What a team or an investigation does meanwhile is not recorded.
- The code changes while an investigation is under way.

## Rules it depends on

- [The code of conduct and the conflict-of-interest rule are set in Governance and applied by every team](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md) (Management Team, draft).
- [Obligations are published once, for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): the legal obligations the code must reflect come from Compliance (graph edge).
- No external constraint is linked. No law bearing on a code of conduct (United States, federal and the states involved, which are not listed; Canada) is in the RAG.

## Used by

- `mgmt:journey/operating-rule-revision`, stage 2, "Drafting of the revised rule".
- `mgmt:journey/conduct-complaint`, stage 4; `mgmt:journey/management-member-complaint`, stage 4; `mgmt:journey/mgmt-code-of-conduct-in-team`, stage 1.
- `bss:journey/consensus-decision`, stage 2; `tech:journey/conflict-of-interest-declaration`, stage 3.

## Specification

[`../specifications/code-of-conduct-stewardship.feature`](../specifications/code-of-conduct-stewardship.feature)

## Contract

[`../contracts/code-of-conduct-stewardship.md`](../contracts/code-of-conduct-stewardship.md) (draft)

## Open questions

1. The content of the code is not recorded.
2. *Settled* (Strategy & Governance 3, with Strategy & Governance 1; Confirmation 16 of the second open register, 10 December 2026): the change is drafted in Governance, the Management Team agrees a change by consensus, and it comes into force when Operating procedure documentation publishes it; the code is not in the board's reserved set. The graph gives the CEO "Agreement of the code within the Management Team"; it is not on Governance's CEO/CTO list. `mgmt.undecided.code-of-conduct-decision-authority` is retired.
3. What a team or an investigation does while no code is in force, and which text applies when the code changes during an investigation.
4. How Compliance's legal obligations reach the code: the graph has the edge, no context-map row from Compliance to Governance carries it.
5. How the code reaches Business Support's People-practice training & materials: the Business Support row for the code names Consensus decisions & escalation only.
6. The journeys of other teams use this capability where a team applies the code (for example `bss:journey/consensus-decision`, stage 2). Setting the code and reading it are both covered here; applying it is each team's own capability.
7. What the law requires of a code of conduct, if anything (United States first, then Canada): not in the RAG.

---
id: pt:catalog/contract/conflict-of-interest-handling
status: accepted
steward: pt:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/conflict-of-interest-handling
graph_nodes: [pt:capability/conflict-of-interest-handling]
sources:
  - pt:catalog/capability/conflict-of-interest-handling
  - pt:catalog/specification/conflict-of-interest-handling
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/consensus-decision-making
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management other 18)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-099)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-27, P-40)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-24)
---

# Conflict of interest handling: capability contract

Promises a Product Team that a member's personal stake in a matter is known to the team before it decides, that the rule applied to it is the one Governance sets and no other, and that nothing is recorded as a member's interest that the member has not declared. What the rule requires was decided on 7 December 2026 for a personal stake and for a stake every decider shares (steward survey, Management other 18; guarantees 6 and 7); the rest of its content is not recorded. It sits in **Consensus decisions & escalation** (Product Team, Management domain). `pt:journey/tmlu-agreement` uses it at stage 3. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter before the team | Which collective matter is to be decided, and of what kind (a TMLU agreement or review, a removal, a bonus allocation, another matter) | Consensus decisions & escalation (`pt:capability/consensus-decision-making`); for the kinds named, Responsibilities & TMLUs, Membership & hiring, Profit participation allocation (graph relations) | depends on the matter | always |
| The conflict-of-interest rule | The rule the team applies; content not recorded (open question 1) | Governance, Management Team (context map, "Code of conduct and conflict-of-interest rule", into the Product Team) | no | always |
| A member's declaration | That a member has a personal stake in the matter, and of what kind | The member, for themselves | yes; *Proposed:* held in the team's own records, Consensus decisions & escalation (*Proposed*) | when a member has a stake |
| *Proposed.* Known stakes | Stakes already known for members; Open: what they are and where they are held (open question 4) | Open | yes | Open |
| A stake a role has identified | That a member may have a stake in a matter of the role's kind | Membership coordinator (removals), TMLU steward (TMLU reviews), Profit participation steward (bonus allocations) (graph, contributing roles) | yes | when one is identified |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The declared interests in the matter | That named members have declared a stake in the matter | Consensus decisions & escalation (Consensus facilitator; the team deciding) | yes |
| *Proposed.* A possible stake | That a check shows a member may have a stake the member has not declared | The member; Consensus facilitator | yes |
| How the rule was applied | That a member with a personal stake declared it and stood aside, or that a stake every decider shares was declared by each and the matter went ahead (steward survey, Management other 18) | Consensus decisions & escalation | yes |
| That no stake is known | That no member has declared, and no check has shown, a stake in the matter | Consensus decisions & escalation | no |

## Preconditions

1. A matter is before the team for a consensus decision (specification, Background; `pt:capability/consensus-decision-making`, precondition 1 of its contract).
2. For recording a declared interest: the member has declared the stake themselves ("A member's personal stake is known to the team before it decides"; "A possible stake found by a check is not a declared interest").

## Guarantees

1. A stake a member has declared in a matter is known to the team before it decides the matter ("A member's personal stake is known to the team before it decides").
2. The rule applied is the conflict-of-interest rule set in Governance; the team sets and changes none of its own ("The team applies Governance's rule and sets none of its own"; `mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance`, points 1 and 2).
3. *Proposed.* A possible stake found by a check is put to the member and to the Consensus facilitator, and is never recorded as the member's declared interest unless the member declares it ("A possible stake found by a check is not a declared interest"; graph mode reason, a candidate).
4. Handling a stake decides nothing: the matter is a decision of the team only by consensus, never by a vote or tie-breaker ("Handling a stake does not replace consensus"; `pt:catalog/invariant/consensus-not-voting`).
5. No AI agent declares an interest for a member or judges whether a decision stands (graph mode reason, a candidate). No scenario.
6. A member with a personal stake in a matter declares it and stands aside from the decision; the team decides by consensus without that member (scenario "A member with a personal stake stands aside"; steward survey, Management other 18).
7. A decision every decider shares in, such as a bonus allocation, goes ahead once every decider has declared the stake; nobody stands aside for a shared stake (scenario "A decision every decider shares in goes ahead with every stake declared"; steward survey, Management other 18).
8. A candidate stands aside from the decision on their own selection; the member whose removal is decided declares the stake, stands aside and is heard first (open register, pt-099). A member's own TMLU is a stake: the member declares it, may give facts and views, does not count when the team consents on its side, but still agrees or declines as a party to it, so no member is barred from a TMLU they are party to (P-27, The Board, third open register, 10 December 2026, Governance's conflict-of-interest rule, draft; it replaces the *Proposal* of pt-099 (c) that a member's own TMLU is not a stake). P-40 governs the meeting (a member with a personal stake gives facts when asked, then leaves) and P-27 governs what is recorded; both apply in every team (The Board, K-24, 10 December 2026). Scenarios "A candidate stands aside from the decision on their own selection", "The member whose removal is decided declares the stake, stands aside and is heard first" and "A member's own TMLU is a stake the member declares, and the member still agrees as a party".

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A stake is to be checked or recorded and no matter is before the team for a consensus decision | `pt.not-ready.no-matter-before-the-team` | Nothing is recorded | Bring the matter to the team first (Consensus decision-making) |
| *Proposed.* A possible stake is to be recorded as a declared interest and the member has not declared it | `pt.not-ready.interest-not-declared-by-member` | Nothing is recorded as the member's interest (guarantee 3) | Put the possible stake to the member |
| *Proposed.* Declared interests are looked for and none is recorded for the matter | `pt.not-found.declared-interest-not-found` | Nothing changes | Treat the matter as having no known stake, or run the check |
| The team is asked to set or change the conflict-of-interest rule | `pt.not-permitted.conflict-of-interest-rule-set-in-governance` | No rule of the team's own stands (guarantee 2) | Take it to Governance (Management Team) |
| A member who has declared a personal stake is to take part in deciding the matter | `pt.not-permitted.member-with-stake-stands-aside` | The member stands aside; the team decides without the member (guarantee 6) | Seek consensus among the other members |
| A shared-stake decision is to go ahead and a decider has not declared the stake | `pt.not-ready.interest-not-declared-by-member` (exists) | The decision does not go ahead yet (guarantee 7) | Each decider declares the stake |
| *Proposed.* A member does not declare a stake another has identified, or a stake comes to light after the decision | `pt.undecided.undeclared-or-late-stake` | Open; nothing is recorded as the member's interest and the decision is unchanged | Stop and raise the open question (open question 6) |
| *Proposed.* The check against known stakes is asked for and no source says what known stakes are or where they are held | `pt.undecided.known-stakes-not-defined` | Open; no check result is given | Stop and raise the open question (open question 4) |

The earlier rows for `pt.undecided.personal-stake-in-decision` and `pt.undecided.stake-shared-by-the-deciders` were removed by the steward survey decision Management other 18 (7 December 2026).

## Rules enforced

- `mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance`: guarantee 2 and the error `pt.not-permitted.conflict-of-interest-rule-set-in-governance`.
- `pt:catalog/invariant/consensus-not-voting`: guarantee 4.
- Guarantees 3 and 5 rest on the graph's mode reason, which is a candidate.

## Related capabilities

Edges to capabilities of `pt:journey/tmlu-agreement` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/conflict-of-interest-handling` | precedes | `pt:capability/consensus-decision-making` | Guarantee 1: declared stakes are known to the team before it decides (both in stage 3 of `pt:journey/tmlu-agreement`; `pt:journey/consensus-decision` puts the check at stage 2, the decision at stage 3). Not `requires`: the Consensus decision-making contract has no precondition on it, and what the rule makes of a stake is Open |

No edge to `pt:capability/tmlu-negotiation`: the graph names a TMLU review as a source of matters, not a negotiation. No edge to `pt:capability/tmlu-record-keeping`.

## Links

- Capability entry: [`../capabilities/conflict-of-interest-handling.md`](../capabilities/conflict-of-interest-handling.md)
- Specification: [`../specifications/conflict-of-interest-handling.feature`](../specifications/conflict-of-interest-handling.feature)
- Rules: [`code-of-conduct-and-conflict-of-interest-rule-set-in-governance`](../../../management/knowledge-catalog/policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md); [`consensus-not-voting`](../invariants/consensus-not-voting.md)
- Decisions: Management domain map, Decisions from review, "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?".
- Capability contracts it meets: [`consensus-decision-making.md`](consensus-decision-making.md).
- Cross-domain contracts it relies on: none exists for the row "Code of conduct and conflict-of-interest rule" (Governance to Consensus decisions & escalation, in both context maps). Governance owns what is exposed, so the contract is the Management Team's to write.

## Open questions

1. Settled in part: a member with a personal stake declares it and stands aside (guarantee 6; steward survey, Management other 18). The rest of the rule's content (for example the code of conduct, open question 7) is not recorded; Governance's policy entry is `mgmt-strategy-governance`'s to update.
2. Settled: a decision every decider shares in goes ahead with every stake declared (guarantee 7; steward survey, Management other 18).
3. Settled (pt-099; P-27 for a member's own TMLU): see guarantee 8. P-40 governs the meeting (a member with a personal stake gives facts when asked, then leaves) and P-27 governs what is recorded; both apply in every team (The Board, K-24, 10 December 2026). Governance's conflict-of-interest rule is recorded; the earlier statement that it is "not recorded anywhere" is out of date. P-27 is to be written into Governance's policy entry by `mgmt-strategy-governance`.
4. What "known stakes" are, where they are held and for how long.
5. No context-map row brings bonus allocations to be decided from Profit participation allocation to Consensus decisions & escalation.
6. An undeclared stake, a stake found after the decision, and too few members remaining.
7. Whether the code of conduct is applied in this capability as well as the rule.
8. Guarantee 5 has no scenario.
9. Law on members' interests in a team's decisions: none is stated (US federal, Delaware and the states involved, not listed; Canada by province). The RAG holds no source.

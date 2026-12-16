---
id: mgmt:catalog/contract/conflict-of-interest-rule-setting
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/conflict-of-interest-rule-setting
graph_nodes: [mgmt:capability/conflict-of-interest-rule-setting]
sources:
  - mgmt:catalog/capability/conflict-of-interest-rule-setting
  - mgmt:catalog/specification/conflict-of-interest-rule-setting
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - mgmt:catalog/capability/decision-conflict-handling
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management other 18)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-099)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-27, P-40)
---

# Conflict-of-interest rule setting: capability contract

Promises every team one conflict-of-interest rule in force, changed only by a decision, and never a draft in its place; and promises every member that setting the rule takes in nothing about a person or a stake. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A change need | That the rule is due for review, a law has changed, a gap was exposed or a team asks for a change; never a case about a person | Governance (journey stage 1); a team, as a request | no | when a change starts |
| *Proposed.* Feedback from applying the rule | What applying the rule showed, with no person named | Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`). Open: no context-map row | no | Open |
| A proposed rule, or a change to it | A draft; never the rule | Governance rules steward (`mgmt:role/governance-rules-steward`) | no | when the rule is set or changed |
| The decision on the rule or the change | That the Management Team decided it by consensus (Strategy & Governance 1 and 3) | Management Team (Consensus decisions & escalation) | no | before a change is in force |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The conflict-of-interest rule in force | The rule every team applies in its consensus decisions, before a deadlock decision and before an investigation; content as in the policy, points 4 to 8 | Each team's Consensus decisions & escalation (Product, Business Support and Technical Teams; context-map rows). *Proposed:* The Management Team's own: Open, no row | no |
| That the rule has changed | A fact about the rule | The same | no |
| The decided rule, for documentation | The text to document and publish | Operating procedure documentation (Governance) | no |

## Preconditions

1. For a change to be in force: the Management Team has decided it by consensus ("A drafted change to the rule is not in force until it is decided"; Strategy & Governance 1 and 3).
2. For the rule to be given: a conflict-of-interest rule is in force ("Every team receives the conflict-of-interest rule in force"). Its content is decided (policy, points 4 to 8); its text is not yet published.

## Guarantees

1. There is one conflict-of-interest rule in force, set in Governance, and it is the same for every team ("Every team receives the conflict-of-interest rule in force"; policy, points 1 and 2).
2. A draft is never given as the rule ("A drafted change to the rule is not in force until it is decided").
3. A team's wish for a change is taken as a change need, and the rule in force stands until a change is decided ("A team applies the rule and does not set it").
4. Setting the rule handles nobody's personal stake and takes in no fact about a member or a stake ("Setting the rule handles nobody's personal stake").
5. The rule in force states that a member with a personal stake declares it and stands aside; that a decision every decider shares in goes ahead with every stake declared; that anyone may raise a stake and the handling is recorded only if disputed; where a disputed stake goes; and that the deciding team applies the check before a deadlock decision or an investigation ("The rule says declare and stand aside, and a shared stake goes ahead"; policy, points 4 to 8).
6. A check of a particular person or decision against the rule is made by the deciding team, not here ("Applying the rule to a case is the deciding team's"; Strategy & Governance 3).
7. The rule in force states that a candidate stands aside from the decision on their own selection, and that a member whose removal is decided declares the stake, stands aside and is heard first (open register pt-099). No scenario.
8. The rule in force states that a member's own TMLU is a stake: when the team decides on it, the member declares it, may give facts and views, and does not count when the team consents on its side, but still agrees or declines as a party (The Board, P-27, 10 December 2026, replacing pt-099's Proposal that it was not a stake) ("A member's own TMLU is a stake, and the member stays a party").
9. The rule in force states what standing aside covers: the member may give facts when asked, then leaves the discussion and takes no part in consensus, and the record notes in one line that and why (The Board, P-40) ("Standing aside means facts when asked, then leaving").

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The rule is asked for and none is in force | `mgmt.not-found.conflict-of-interest-rule-not-in-force` | No draft is given in its place (guarantee 2) | Stops; the applying team follows the one shape meanwhile: the member declares the stake and stands aside, and the handling is judged and recorded only if the stake is disputed (Team Management 10; Confirmation 16 of the second open register) |
| A drafted change is to be put in force and no decision on it is recorded | `mgmt.not-ready.conflict-of-interest-rule-change-not-decided` | The rule in force stands | Takes the draft to the decision |
| A team, or anyone outside Governance, sets or changes the rule | `mgmt.not-permitted.conflict-of-interest-rule-set-outside-governance` | The rule in force stands (guarantees 1 and 3) | Brings the wish to Governance as a change need |
| *Proposed.* The rule changes while a decision it bears on is under way | `mgmt.undecided.conflict-of-interest-rule-changed-mid-decision` | Open | Stops and raises the open question (entry, open question 6) |
| This capability is asked to check a particular person or decision against the rule | `mgmt.not-permitted.conflict-of-interest-case-check-outside-deciding-team` | No finding about a person is made or kept here (guarantees 4 and 6) | Applies the check in the deciding team |

## Rules enforced

- `mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance`: guarantees 1 and 3; the not-permitted error.
- Guarantee 2 and precondition 1 rest on Strategy & Governance 1 and 3 and decided scenarios.
- No external constraint is enforced: no law on conflicts of interest is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/operating-rule-revision`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Conflict-of-interest rule setting | precedes | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | The revised rule is drafted (stage 2) before the decision on the revision (stage 4) |
| Operating procedure documentation (`mgmt:capability/operating-procedure-documentation`) | requires | Conflict-of-interest rule setting | A rule is documented and published only once its decided text exists (that contract's precondition 1) |

## Links

- Capability entry: [`../capabilities/conflict-of-interest-rule-setting.md`](../capabilities/conflict-of-interest-rule-setting.md)
- Specification: [`../specifications/conflict-of-interest-rule-setting.feature`](../specifications/conflict-of-interest-rule-setting.feature)
- Rules: [`../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md`](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md)
- Decisions: Management domain map, Decisions from review: "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?"
- Cross-domain contracts it relies on: [`governance-to-pt-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule`](governance-to-pt-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule.md); [`governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule`](governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule.md); [`governance-to-tech-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule`](governance-to-tech-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule.md).

## Open questions

1. *Settled*: the content (policy, points 4 to 10) and who decides (Strategy & Governance 1 and 3), including what standing aside covers (P-40). Left open: whether interests are declared ahead of a matter.
2. *Settled* (Strategy & Governance 3): the deciding team checks a case. The journeys that stage a check on this capability need re-pointing in the graph.
3. No context-map row carries the rule to the Management Team's own Consensus decisions & escalation or to Business Support's Consensus facilitation & escalation support, or feedback from applying it back to Governance.

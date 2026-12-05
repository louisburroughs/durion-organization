---
id: mgmt:catalog/contract/conflict-of-interest-rule-setting
status: draft
steward: TBD
version: 0.1.0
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
---

# Conflict-of-interest rule setting: capability contract

Promises every team one conflict-of-interest rule in force, changed only by a decision, and never a draft in its place; and promises every member that setting the rule takes in nothing about a person or a stake. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A change need | That the rule is due for review, a law has changed, a gap was exposed or a team asks for a change; never a case about a person | Governance (journey stage 1); a team, as a request | no | when a change starts |
| Feedback from applying the rule | What applying the rule showed, with no person named | Management Team consensus facilitator (graph; candidate). Open: no context-map row | no | Open |
| A proposed rule, or a change to it | A draft; never the rule | Governance rules steward (graph; candidate) | no | when the rule is set or changed |
| The decision on the rule or the change | That it is decided. Open: who decides (entry, open question 2) | Open | no | before a change is in force |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The conflict-of-interest rule in force | The rule every team applies in its consensus decisions; content not recorded | Each team's Consensus decisions & escalation (Product, Business Support and Technical Teams; context-map rows). The Management Team's own: Open, no row | no |
| That the rule has changed | A fact about the rule | The same | no |
| The decided rule, for documentation | The text to document and publish | Operating procedure documentation (Governance) | no |

## Preconditions

1. For a change to be in force: it has been decided ("A drafted change to the rule is not in force until it is decided"). Open: by whom.
2. For the rule to be given: a conflict-of-interest rule is in force ("Every team receives the conflict-of-interest rule in force"). Open: none is recorded yet.

## Guarantees

1. There is one conflict-of-interest rule in force, set in Governance, and it is the same for every team ("Every team receives the conflict-of-interest rule in force"; policy, points 1 and 2).
2. A draft is never given as the rule ("A drafted change to the rule is not in force until it is decided").
3. A team's wish for a change is taken as a change need, and the rule in force stands until a change is decided ("A team applies the rule and does not set it").
4. Setting the rule handles nobody's personal stake and takes in no fact about a member or a stake ("Setting the rule handles nobody's personal stake").

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md); all are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The rule is asked for and none is in force | `mgmt.not-found.conflict-of-interest-rule-not-in-force` | No draft is given in its place (guarantee 2) | Stops; the applying team's own code then holds (for example `mgmt.undecided.personal-stake-in-decision`) |
| A drafted change is to be put in force and no decision on it is recorded | `mgmt.not-ready.conflict-of-interest-rule-change-not-decided` | The rule in force stands | Takes the draft to the decision |
| No rule says who decides the conflict-of-interest rule, or whether the board approves it | `mgmt.undecided.conflict-of-interest-rule-decision-authority` | No change comes into force | Stops and raises the open question (entry, open question 2) |
| A team, or anyone outside Governance, sets or changes the rule | `mgmt.not-permitted.conflict-of-interest-rule-set-outside-governance` | The rule in force stands (guarantees 1 and 3) | Brings the wish to Governance as a change need |
| The rule changes while a decision it bears on is under way | `mgmt.undecided.conflict-of-interest-rule-changed-mid-decision` | Open | Stops and raises the open question (entry, open question 6) |
| This capability is asked to check a particular person or decision against the rule | `mgmt.undecided.conflict-of-interest-case-check-not-placed` | No finding about a person is made or kept here (guarantee 4) | Stops and raises the open question (entry, open questions 3 and 4) |

## Rules enforced

- `mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance`: guarantees 1 and 3; the not-permitted error.
- Guarantee 2 and precondition 1 rest on the journey's decision stage (candidate), not on a catalog rule.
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

1. The content of the rule, and who decides it (entry, open questions 1 and 2). Preconditions 1 and 2 cannot be met until both are answered.
2. Whether checking a person or a decision against the rule belongs here (entry, open questions 3 and 4). The contract promises only the rule; the journeys that stage a check on this capability have nothing to call.
3. No context-map row carries the rule to the Management Team's own Consensus decisions & escalation or to Business Support's Consensus facilitation & escalation support, or feedback from applying it back to Governance.
4. Guarantee 2 rests on a candidate journey stage.

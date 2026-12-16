---
id: mgmt:catalog/contract/governance-to-pt-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/governance
  to: pt:subdomain/consensus-decisions-escalation
  carries: "Code of conduct and conflict-of-interest rule"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/governance
  - pt:subdomain/consensus-decisions-escalation
  - mgmt:capability/code-of-conduct-stewardship
  - mgmt:capability/conflict-of-interest-rule-setting
sources:
  - ontologies/management/domain-models/context-map.md (section 3, Other Durion teams, Product Teams and Governance)
  - ontologies/product-team/domain-models/context-map.md (Management Team, Consensus decisions & escalation)
  - ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, code of conduct and conflict-of-interest rule)
  - mgmt:catalog/contract/code-of-conduct-stewardship
  - mgmt:catalog/contract/conflict-of-interest-rule-setting
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - ontologies/management/knowledge-graph/graph.yaml (capabilities and roles)
---

# Code of conduct and conflict-of-interest rule, to a Product Team: cross-domain contract

The code of conduct and the conflict-of-interest rule in force are made known from Governance to each Product Team, which applies them in its own decisions. It promises nothing about any decision a team takes. The file name carries the team prefix because three teams have a subdomain of the same name (*Proposed* naming).

## Context-map link realized

- Management context map, "Other Durion teams" (`ontologies/management/domain-models/context-map.md`): Product Teams | Governance | "Code of conduct and conflict-of-interest rule" | Out to the team.
- Product Team context map (`ontologies/product-team/domain-models/context-map.md`): Consensus decisions & escalation | "Code of conduct and conflict-of-interest rule" | Into the Product Team.

The two maps word the link the same way.

## Owner

Governance subdomain, Strategy & Governance domain, Management Team. It owns the meaning of the code and the rule. The Product Team's Consensus decisions & escalation is its customer. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capabilities: `mgmt:capability/code-of-conduct-stewardship` and `mgmt:capability/conflict-of-interest-rule-setting` (graph edge, "application of the rule in Product Team decisions").

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The code of conduct in force | The code every team applies; content not recorded | no | When a code is in force. Open: none is recorded yet |
| The conflict-of-interest rule in force | The rule every team applies in its consensus decisions; what it requires is the policy's items 4 to 10, and its text is not yet published | no | When the rule's text is published (Operating procedure documentation) |
| That the code or the rule has changed | A fact about the code or the rule | no | When a change is decided |

A draft is never exposed as the code or the rule (both capability contracts, guarantee 2).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as needed from the team on this link | Open (open question 2) | no | Open |

No fact about a member, a personal stake or a decision crosses this link.

## Permitted interactions

Kind of interface: a published constraint, with help to meet it. It is not an approval gate: No decision of the team is approved in Governance through this link. *Note:* the context-map design rules list the constraints a team must accept as they are (Management-approved standards, Business Support's security and privacy policies, legal and financial obligations); the code and the rule are not named in that list, though the decision says every team applies them (open question 3).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Governance | Publish the code and the rule in force and their changes | Pass a draft as the code or the rule; decide, approve or review a team's decision through this link |
| Consensus decisions & escalation (Product Team) | Read the code and the rule and apply them in the team's own decisions; ask Governance for a change | Set or change the code or the rule, or make a rule of its own in their place |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Code of conduct | Management | Content not recorded |
| Conflict-of-interest rule | Management | Content: the policy's items 4 to 10; text not yet published |
| Personal stake | Management | Only a stake particular to one member counts; a stake every decider shares does not stop the decision (policy, items 4 and 5) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The code is asked for and none is in force | `mgmt.not-found.code-of-conduct-not-in-force` | The team stops and makes up no code of its own; what it does meanwhile is open |
| *Proposed.* The rule is asked for and none is in force | `mgmt.not-found.conflict-of-interest-rule-not-in-force` | The same |
| *Proposed.* The rule changes while a decision it bears on is under way | `mgmt.undecided.conflict-of-interest-rule-changed-mid-decision` | Stop and raise the open question |

## Links

- Capability contracts on each side: Governance: [`code-of-conduct-stewardship`](code-of-conduct-stewardship.md), [`conflict-of-interest-rule-setting`](conflict-of-interest-rule-setting.md). Product Team: [`consensus-decision-making`](../../../product-team/knowledge-catalog/contracts/consensus-decision-making.md), [`conflict-of-interest-handling`](../../../product-team/knowledge-catalog/contracts/conflict-of-interest-handling.md).
- Specifications: [`../specifications/code-of-conduct-stewardship.feature`](../specifications/code-of-conduct-stewardship.feature), [`../specifications/conflict-of-interest-rule-setting.feature`](../specifications/conflict-of-interest-rule-setting.feature)
- Rules: [`../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md`](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md)
- Decisions: Management domain map, Decisions from review, "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?".

## Open questions

1. The content of the code is not recorded, and the rule's text (the policy's items 4 to 10) is not yet published, so nothing can yet be exposed.
2. Whether Governance needs anything back on this link, for example feedback from applying the rule. The graph has that feedback from the Management Team's own consensus facilitator only.
3. The code and the rule are not in the context-map design rules' list of constraints a team must accept as they are. Whether they belong there, or count as legal obligations, is not decided.
4. A team's request for a change to the code or the rule has no row of its own; the journey *Revising an operating rule* lists "a team asks for a change" as a trigger.

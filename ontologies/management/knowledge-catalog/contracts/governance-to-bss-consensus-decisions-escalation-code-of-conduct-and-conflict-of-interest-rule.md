---
id: mgmt:catalog/contract/governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/governance
  to: bss:subdomain/consensus-decisions-escalation
  carries: "Code of conduct and conflict-of-interest rule"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/governance
  - bss:subdomain/consensus-decisions-escalation
  - mgmt:capability/code-of-conduct-stewardship
  - mgmt:capability/conflict-of-interest-rule-setting
sources:
  - ontologies/management/domain-models/context-map.md (section 3, Other Durion teams, Business Support Team and Governance)
  - ontologies/business-support/domain-models/context-map.md (Management Team, Consensus decisions & escalation)
  - ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, code of conduct and conflict-of-interest rule)
  - mgmt:catalog/contract/code-of-conduct-stewardship
  - mgmt:catalog/contract/conflict-of-interest-rule-setting
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - ontologies/management/knowledge-graph/graph.yaml (capabilities and roles)
---

# Code of conduct and conflict-of-interest rule, to the Business Support Team: cross-domain contract

The code of conduct and the conflict-of-interest rule in force are made known from Governance to the Business Support Team, which applies them in its own decisions. It promises nothing about any decision the team takes. The file name carries the team prefix because three teams have a subdomain of the same name (*Proposed* naming).

## Context-map link realized

- Management context map, "Other Durion teams" (`ontologies/management/domain-models/context-map.md`): Business Support Team | Governance | "Code of conduct and conflict-of-interest rule" | Out to the team.
- Business Support context map (`ontologies/business-support/domain-models/context-map.md`): Consensus decisions & escalation | "Code of conduct and conflict-of-interest rule" | Into Business Support.

The two maps word the link the same way.

## Owner

Governance subdomain, Strategy & Governance domain, Management Team. It owns the meaning of the code and the rule. Business Support's Consensus decisions & escalation is its customer. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capabilities: `mgmt:capability/code-of-conduct-stewardship` and `mgmt:capability/conflict-of-interest-rule-setting` (graph edge, "application of the rule in Business Support Team decisions").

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

Kind of interface: a published constraint, with help to meet it. No decision of the team is approved in Governance through this link.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Governance | Publish the code and the rule in force and their changes | Pass a draft as the code or the rule; decide, approve or review a team's decision through this link |
| Consensus decisions & escalation (Business Support Team) | Read the code and the rule and apply them in the team's own decisions; ask Governance for a change | Set or change the code or the rule, or make a rule of its own in their place |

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

- Capability contracts on each side: Governance: [`code-of-conduct-stewardship`](code-of-conduct-stewardship.md), [`conflict-of-interest-rule-setting`](conflict-of-interest-rule-setting.md). Business Support: [`consensus-decision-making`](../../../business-support/knowledge-catalog/contracts/consensus-decision-making.md).
- Specifications: [`../specifications/code-of-conduct-stewardship.feature`](../specifications/code-of-conduct-stewardship.feature), [`../specifications/conflict-of-interest-rule-setting.feature`](../specifications/conflict-of-interest-rule-setting.feature)
- Rules: [`../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md`](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md)
- Decisions: Management domain map, Decisions from review, "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?".

## Open questions

1. The content of the code is not recorded, and the rule's text (the policy's items 4 to 10) is not yet published, so nothing can yet be exposed.
2. Whether Governance needs anything back on this link, for example feedback from applying the rule.
3. The graph also relates the rule to Business Support's Consensus facilitation & escalation support ("facilitation of decisions in which the rule comes into play") and the code to People-practice training & materials ("inclusion of the code in training and onboarding materials"). This row names Consensus decisions & escalation only; no row carries either to those two subdomains. Needs agreement from `bss-coaching-advice` and `bss-people-enablement`.
4. The code and the rule are not in the context-map design rules' list of constraints a team must accept as they are; whether they belong there is not decided.

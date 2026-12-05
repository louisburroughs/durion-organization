---
id: mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:capability/code-of-conduct-stewardship, mgmt:capability/conflict-of-interest-rule-setting, mgmt:subdomain/governance]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/technical/domain-models/context-map.md
---

# The code of conduct and the conflict-of-interest rule are set in Governance and applied by every team

Draft. Not agreed until the steward approves it.

1. **Governance sets both.** The code of conduct and the conflict-of-interest rule for consensus decisions are set in Governance.[^1]
2. **Every team applies them.** Each team applies the code and the rule; they reach each team's Consensus decisions & escalation from Governance.[^2]
3. **Investigations use the code.** Human Resources uses the code in investigations: investigations measure conduct against the code Governance sets.[^3]

## Classification

`application-policy`: a choice Durion has made about where two rules are set and who applies them, recorded in the Management domain map's Decisions from review. It says nothing about what either rule contains.

## Open questions

- The content of the code of conduct and of the conflict-of-interest rule is not recorded in a catalog or in the RAG.
- Who decides the code or the rule, or a change to either: the Management Team's consensus (the journey *Revising an operating rule*, stage 4), a role, or with the board ("Which rules need board approval is not decided", same stage).
- The conflict-of-interest rule is recorded "for consensus decisions". Whether it also covers decisions that are not consensus decisions (an approval by one role holder, a board member's seat) is not recorded.
- No context-map row carries the rule to the Management Team's own Consensus decisions & escalation.

[^1]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?"; Governance row ("the code of conduct and the conflict-of-interest rule, which every team applies").
[^2]: Same decision; `ontologies/management/domain-models/context-map.md`, Other Durion teams, Governance, "Code of conduct and conflict-of-interest rule" (Product Teams, Business Support Team, Technical Team; out to the team); each of those teams' context maps, Consensus decisions & escalation, same wording.
[^3]: Same decision; `ontologies/management/domain-models/context-map.md`, section 1, Governance to Employment & separation, "Code of conduct".

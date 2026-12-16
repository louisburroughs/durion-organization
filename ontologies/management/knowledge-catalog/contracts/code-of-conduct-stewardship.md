---
id: mgmt:catalog/contract/code-of-conduct-stewardship
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/code-of-conduct-stewardship
graph_nodes: [mgmt:capability/code-of-conduct-stewardship]
sources:
  - mgmt:catalog/capability/code-of-conduct-stewardship
  - mgmt:catalog/specification/code-of-conduct-stewardship
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1, Strategy & Governance 3)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
---

# Code of conduct stewardship: capability contract

Promises every team, and Employment & separation, one code of conduct in force, changed only by a decision, and never a draft in its place. It promises nothing about any person's conduct. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A change need | That the code is due for review, a law has changed, a gap was exposed or a team asks for a change; never a case about a person | Governance (journey stage 1); a team, as a request | no | when a change starts |
| A proposed code, or a change to it | A draft; never the code | Governance rules steward (`mgmt:role/governance-rules-steward`) | no | when the code is set or changed |
| *Proposed.* The legal obligations the code must reflect | Published obligations | Compliance (graph edge). Open: no context-map row | no | Open |
| The decision on the code or the change | That it is decided: Governance drafts, the Management Team agrees by consensus, and the change comes into force when Operating procedure documentation publishes it (Strategy & Governance 3; Confirmation 16 of the second open register) | Consensus decisions & escalation (Management Team); Operating procedure documentation (Governance) | no | before a change is in force |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The code of conduct in force | The code every team applies; content not recorded | Each team's Consensus decisions & escalation (Product, Business Support and Technical Teams; context-map rows); Employment & separation (context-map row). *Proposed:* The Management Team's own teams domain: Open, no row | no |
| That the code has changed | A fact about the code | The same | no |
| The decided code, for documentation | The text to document and publish | Operating procedure documentation (Governance) | no |

## Preconditions

1. For a change to be in force: the Management Team has agreed it by consensus and Operating procedure documentation has published it ("A drafted change to the code is not in force until it is decided"; Strategy & Governance 3).
2. For the code to be given: a code of conduct is in force ("Every team receives the code of conduct in force"). Open: none is recorded yet.

## Guarantees

1. There is one code of conduct in force, set in Governance, and it is the same for every team ("Every team receives the code of conduct in force"; policy, points 1 and 2).
2. A draft is never given as the code ("A drafted change to the code is not in force until it is decided").
3. The code Employment & separation measures conduct against is the code in force; stewardship decides nothing about a complaint or a person ("Investigations measure conduct against the code Governance sets"; policy, point 3).
4. A team's wish for a change is taken as a change need, and the code in force stands until a change is decided ("A team that wants the code changed brings a change need to Governance").
5. Stewardship holds no fact about a person. No scenario; follows from the Inputs and Outputs.

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md). `mgmt.undecided.code-of-conduct-decision-authority` is no longer raised: the Management Team agrees a change by consensus and it is in force once published (Strategy & Governance 3; the code is not in the board's reserved set, Strategy & Governance 1); it is retired under Confirmation 16 of the second open register (10 December 2026).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The code is asked for and none is in force | `mgmt.not-found.code-of-conduct-not-in-force` | No draft is given in its place (guarantee 2) | *Proposed:* Stops; what a team or an investigation does meanwhile is open (entry, open question 3). A team's own code names the same gap from its side (for example `tech.not-found.conduct-code-or-rule-not-available`) |
| A drafted change is to be put in force and the Management Team has not agreed it, or it has not been published | `mgmt.not-ready.code-of-conduct-change-not-decided` | The code in force stands | Takes the draft to the Management Team's consensus, then to Operating procedure documentation |
| A team, or anyone outside Governance, sets or changes the code | `mgmt.not-permitted.code-of-conduct-set-outside-governance` | The code in force stands (guarantees 1 and 4) | Brings the wish to Governance as a change need |
| *Proposed.* The code changes while an investigation is measuring conduct against it | `mgmt.undecided.code-of-conduct-changed-during-investigation` | Open | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- `mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance`: guarantees 1, 3 and 4; the not-permitted error.
- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: the Inputs row for legal obligations.
- Guarantee 2 and precondition 1 rest on Strategy & Governance 3 and a decided scenario.
- No external constraint is enforced: no law on a code of conduct is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/operating-rule-revision`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Code of conduct stewardship | precedes | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | The revised rule is drafted (stage 2) before the decision on the revision (stage 4) |
| Operating procedure documentation (`mgmt:capability/operating-procedure-documentation`) | requires | Code of conduct stewardship | A rule is documented and published only once its decided text exists (that contract's precondition 1) |

No edge to Legal constraint explanation (`bss:capability/legal-constraint-explanation`) beyond the stage order; no context-map row carries a draft rule from Governance to Business Support's Legal.

## Links

- Capability entry: [`../capabilities/code-of-conduct-stewardship.md`](../capabilities/code-of-conduct-stewardship.md)
- Specification: [`../specifications/code-of-conduct-stewardship.feature`](../specifications/code-of-conduct-stewardship.feature)
- Rules: [`../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md`](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md), [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: Management domain map, Decisions from review: "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?"
- Cross-domain contracts it relies on: [`governance-to-employment-separation-code-of-conduct`](governance-to-employment-separation-code-of-conduct.md); [`governance-to-pt-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule`](governance-to-pt-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule.md); [`governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule`](governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule.md); [`governance-to-tech-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule`](governance-to-tech-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule.md).

## Open questions

1. The content of the code (entry, open question 1); precondition 2 cannot be met until a code is in force. Who decides is settled (Strategy & Governance 3; entry, open question 2).
2. No context-map row carries the code to the Management Team's own teams domain, to Business Support's People-practice training & materials, or the legal obligations from Compliance to Governance (entry, open questions 4 and 5).
3. Guarantee 5 has no scenario.
4. Other teams' journeys use this capability where they apply the code; the contract covers only reading the code in force for that.

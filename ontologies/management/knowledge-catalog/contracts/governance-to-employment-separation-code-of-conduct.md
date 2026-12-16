---
id: mgmt:catalog/contract/governance-to-employment-separation-code-of-conduct
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/governance
  to: mgmt:subdomain/employment-separation
  carries: "Code of conduct"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/governance
  - mgmt:subdomain/employment-separation
  - mgmt:capability/code-of-conduct-stewardship
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Governance to Employment & separation, Code of conduct)
  - ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, code of conduct and conflict-of-interest rule)
  - mgmt:catalog/capability/code-of-conduct-stewardship
  - mgmt:catalog/specification/code-of-conduct-stewardship
  - mgmt:catalog/contract/code-of-conduct-stewardship
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - ontologies/management/knowledge-graph/graph.yaml (capabilities and roles)
---

# Code of conduct, to Employment & separation: cross-domain contract

The code of conduct in force is made known from Governance to Employment & separation, so that investigations measure conduct against it. It promises nothing about any investigation or its outcome.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Governance | Employment & separation | Code of conduct | Investigations measure conduct against the code Governance sets |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team, in different domains (Strategy & Governance; Human Resources).

## Owner

Governance subdomain, Strategy & Governance domain, Management Team. It owns the meaning of the code of conduct. Employment & separation (Human Resources domain) is its customer. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/code-of-conduct-stewardship` (graph edge to Employment & separation, "use of the code in complaint investigations").

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The code of conduct in force | The code conduct is measured against; content not recorded | no | When a code is in force (stewardship contract, guarantee 1). Open: none is recorded yet |
| That the code has changed | A fact about the code | no | When a change is decided |

A draft is never exposed as the code (stewardship contract, guarantee 2).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as needed from Employment & separation on this link | Open (open question 2) | no | Open |

No fact about a complaint, an investigation or a person crosses this link in either direction.

## Permitted interactions

Kind of interface: a published constraint between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Governance | Publish the code of conduct in force and its changes | Pass a draft as the code; take part in or decide an investigation through this link |
| Employment & separation | Read the code and measure conduct against it in investigations | Change the code, or measure conduct against another text as if it were the code |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Code of conduct | Management | Set in Governance; content not recorded |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The code is asked for and none is in force | `mgmt.not-found.code-of-conduct-not-in-force` | Employment & separation stops; what an investigation measures conduct against meanwhile is open |
| *Proposed.* The code changes while an investigation is measuring conduct against it | `mgmt.undecided.code-of-conduct-changed-during-investigation` | Stop and raise the open question |

## Links

- Capability contracts on each side: Governance: [`code-of-conduct-stewardship`](code-of-conduct-stewardship.md). Employment & separation: [`complaint-investigation`](complaint-investigation.md).
- Specifications: [`../specifications/code-of-conduct-stewardship.feature`](../specifications/code-of-conduct-stewardship.feature)
- Rules: [`../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md`](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md)
- Decisions: Management domain map, Decisions from review, "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?".

## Open questions

1. The content of the code is not recorded, so nothing can yet be exposed.
2. Whether Governance needs anything back on this link, for example that investigations exposed a gap in the code (a trigger of `mgmt:journey/operating-rule-revision`). Nothing records it, and it would have to be free of personal data.
3. Which text applies when the code changes during an investigation.

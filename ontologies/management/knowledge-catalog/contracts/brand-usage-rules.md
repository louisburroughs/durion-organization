---
id: mgmt:catalog/contract/brand-usage-rules
status: accepted
steward: mgmt:role/brand-communications-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/brand-usage-rules
graph_nodes: [mgmt:capability/brand-usage-rules]
sources:
  - mgmt:catalog/capability/brand-usage-rules
  - mgmt:catalog/specification/brand-usage-rules
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - mgmt:catalog/capability/corporate-brand-stewardship
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 10)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
---

# Brand usage rules: capability contract

Promises the corporation, and every team that uses the corporate brand, that a use of the corporate brand is checked against the usage rules now current and that the finding is recorded; that the usage rules change only once approved; that no corporate rule is applied to a product brand; and that Business Support sets and holds none of the rules. It states no law and says nothing about what the rules contain, which is not recorded. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The current usage rules | The rules for using the corporate brand now current | Brand & corporate communications | no | always |
| The use to be checked | A drafted marketing method or template, or other material, that uses the corporate brand | Marketing methods & training (Business Support), in this journey; *Proposed:* Open: no context-map row carries it in (entry, open question 3) | no | for a check |
| The current corporate brand | The logos, design system and style guide the rules apply to | Brand & corporate communications (Corporate brand stewardship) | no | when a change to the rules follows a brand change |
| The change to the rules | A drafted change to the usage rules, with its reason (for example a brand change) | Brand & corporate communications | no | for a change |
| The approval of the change, *Proposed:* or the decision not to make it | A decision on the drafted change: the brand role for a refresh, the Management Team by consensus for a new brand element (Strategy & Governance 10) | The brand role or the Management Team | no | before a change takes effect |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The brand use finding | Whether the checked use conforms to the current usage rules, and where it does not | Brand & corporate communications; the Marketing methods steward in this journey (Open: no row carries it back; entry, open question 3) | no |
| The drafted change to the rules | A change to the usage rules, *Proposed:* prepared with AI help; never current until approved | The brand role for a refresh; the Management Team, by consensus, for a new brand element (Strategy & Governance 10) | no |
| The current usage rules | The usage rules last approved | *Proposed:* Brand & corporate communications; the teams that use the corporate brand (Open: no row carries them out; entry, open question 3) | no |

## Preconditions

1. *Proposed.* For a check: usage rules are current ("A use of the corporate brand is checked against the current usage rules"; entry, open question 5: their content is not recorded).
2. For a check: the use is of the corporate brand, not of a product brand only ("The usage rules are not applied to a product brand"; policy, point 2).
3. For a change to take effect: the change has been approved ("A change to the usage rules that has not been approved does not become a rule"; decided scenario).

## Guarantees

1. *Proposed.* A check applies the usage rules current at the time of the check, and the brand use finding is recorded in Brand & corporate communications ("A use of the corporate brand is checked against the current usage rules").
2. *Proposed.* A finding is recorded without case-by-case review before it is recorded, and the Brand and communications steward can review it afterwards ("A use of the corporate brand is checked against the current usage rules"; graph mode reason, candidate). What the finding leads to is settled in guarantee 9 (Marketing & Analytics Enablement 9).
3. No corporate brand usage rule is applied to a product brand, which stays with its Product Team ("The usage rules are not applied to a product brand"; policy, point 2).
4. The usage rules change only once a change is approved; an approved change becomes current and later checks apply it ("A change to the usage rules that has not been approved does not become a rule"; "An approved change to the usage rules becomes current").
5. *Proposed.* AI drafts a change to the rules; it approves none ("An approved change to the usage rules becomes current"; graph mode reason, candidate).
6. Business Support sets and holds none of the usage rules; aligning one of its methods does not move them ("Business Support sets none of the usage rules"; Business Support policy).
7. A brand refresh is approved by the brand role; a new brand element is approved by the Management Team's consensus (Strategy & Governance 10; "A brand refresh is approved by the brand role and a new brand element by consensus").
8. Other teams' methods and design systems point to the brand rules instead of restating them (Strategy & Governance 10; "Other teams' methods and design systems point to the brand rules").
9. A finding of non-conformity is advice unless the rule concerned has been approved as a standard (Marketing & Analytics Enablement 9, recorded in `ontologies/business-support/domain-models/decisions-steward-survey.md`; "A finding of non-conformity is advice unless the rule is an approved standard").

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md) and Business Support's [`errors.md`](../../../business-support/knowledge-catalog/contracts/errors.md). Strategy & Governance 10 and Marketing & Analytics Enablement 9 settled the approver, the consequence of a finding and how methods carry the rules, so `mgmt.undecided.brand-usage-rules-change-approver`, `mgmt.undecided.brand-use-finding-consequence` and `bss.undecided.corporate-brand-in-marketing-methods` are no longer used here.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A check or a read is asked for and no usage rules are current | `mgmt.not-found.brand-usage-rules-not-found` | Nothing is checked; no finding is recorded (precondition 1) | Raises open question 5; waits for the rules |
| A product brand's use is brought to be checked | `mgmt.not-permitted.usage-rules-applied-to-product-brand` | No corporate rule is applied (guarantee 3) | The Product Team keeps its product brand |
| *Proposed.* Material names both the corporation and a product and which brand governs is needed | `mgmt.undecided.corporate-and-product-brand-boundary` | Nothing is checked on an assumed boundary | Stops and raises the open question (entry, open question 6) |
| A change to the rules is asked to take effect and has not been approved | `mgmt.not-ready.brand-usage-rules-change-not-approved` | The current usage rules stay as they were (guarantee 4) | Takes the change to approval |
| *Proposed.* A change to the rules is decided against | `mgmt.declined.brand-usage-rules-change-declined` | The change is not made; the reasons are recorded | Revises the change and proposes it again, or drops it |

## Rules enforced

- `mgmt:catalog/policy/outside-communications-in-the-corporations-name`: precondition 2 and guarantee 3.
- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantee 6.
- Precondition 3 and guarantee 4 rest on decided scenarios; precondition 1 and guarantees 1, 2 and 5 rest on the mode and a @proposed scenario (proposed).
- No external constraint is enforced: no trademark law is in the RAG.

## Related capabilities

Edges inside `bss:journey/marketing-method-lifecycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Marketing template provision (`bss:capability/marketing-template-provision`) | precedes | Brand usage rules | A template drafted at stage 2 is aligned at stage 4. Not `requires`: how far a template carries the rules is undecided (entry, open question 1) |
| Brand usage rules | precedes | Marketing method library (`bss:capability/marketing-method-library`) | Alignment at stage 4, publication in the shared library at stage 5. Order only: whether a finding is a condition of publication is open (entry, open question 2) |

No edge to Marketing compliance guidance, Legal constraint explanation or Privacy requirements publication (stage 3): they build in other constraints and no source links them to the usage rules. No edge to Corporate brand stewardship: it is not in this journey (in `mgmt:journey/corporate-brand-change` it comes at stages 1 and 2, before this capability at stage 3).

## Links

- Capability entry: [`../capabilities/brand-usage-rules.md`](../capabilities/brand-usage-rules.md)
- Specification: [`../specifications/brand-usage-rules.feature`](../specifications/brand-usage-rules.feature)
- Rules: [`../policies/outside-communications-in-the-corporations-name.md`](../policies/outside-communications-in-the-corporations-name.md), [`../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Management domain map, Decisions from review, "Who owns the corporate brand and corporate communications?".
- Cross-domain contracts: none. No context-map row carries the usage rules out, a use in, or a finding back, so none is written on this side.

## Open questions

1. Settled: methods and design systems point to the brand rules (Strategy & Governance 10).
2. Settled: a finding is advice unless approved as a standard (Marketing & Analytics Enablement 9).
3. No context-map row for the usage rules, the use to be checked or the finding (entry, open question 3).
4. Settled: the brand role approves a refresh, the Management Team's consensus a new brand element (Strategy & Governance 10).
5. What the rules say (entry, open question 5).
6. The corporate and product brand on one piece of material (entry, open question 6).
7. The decision not to make a change has no scenario: who decides is open.

---
id: mgmt:catalog/contract/corporate-brand-stewardship
status: accepted
steward: mgmt:role/brand-communications-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/corporate-brand-stewardship
graph_nodes: [mgmt:capability/corporate-brand-stewardship]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 10)
  - mgmt:catalog/capability/corporate-brand-stewardship
  - mgmt:catalog/specification/corporate-brand-stewardship
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/contract/marketing-methods-training-to-brand-corporate-communications-marketing-methods-training
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
---

# Corporate brand stewardship: capability contract

Promises the corporation, and every team that uses the corporate brand, that the current logos, design system and style guide are the ones last approved; promises Product Teams that their product brands are not changed here; and promises Business Support that its methods are used, not made a gate, and that it holds none of the corporate brand. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The change need | That a brand refresh is decided, or that a team asks for a change or new element in the corporate brand | Brand & corporate communications; *Proposed:* any team (Open: no context-map row carries a team's request in; entry, open question 3) | no | always |
| The current corporate brand | The logos, design system and style guide now current | Brand & corporate communications | no | always |
| Published marketing methods and approved marketing training | The shared methods and training the Management Team uses | Marketing methods & training (Business Support), on the row "Marketing methods and training" | no | when used; never a condition (cross-domain contract, Permitted interactions) |
| The approval, *Proposed:* or the decision not to change | A decision on the drafted change. The brand role for a refresh; the Management Team, by consensus, for a new brand element (Strategy & Governance 10) | The Brand and communications steward (`mgmt:role/brand-communications-steward`), or the Management Team (Consensus decisions & escalation) | no | before publication |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted change | A change to a logo, the design system or the style guide, *Proposed:* prepared with AI help; never current | The brand role for a refresh; the Management Team for a new brand element (Strategy & Governance 10) | no |
| The current corporate brand | The approved logos, design system and style guide, published as current | Brand & corporate communications; *Proposed:* the teams that use it (Open: no row carries it out; entry, open question 3) | no |
| *Proposed.* The decision not to change, with reasons | That the change is not made, and why | The role or team that asked | no |

## Preconditions

1. There is a change need concerning the corporate brand, not a product brand ("A change to a product brand is not made in Brand & corporate communications"; policy, point 2).
2. For publication: the change has been approved ("An approved change to the corporate brand is published..."; "A change that has not been approved does not become the corporate brand"; decided scenario).

## Guarantees

1. The current corporate brand is the last approved version; a change becomes current only once approved, and the element it replaces is no longer current ("An approved change to the corporate brand is published ..."; "A change that has not been approved does not become the corporate brand").
2. *Proposed.* AI drafts and maintains brand assets; it approves no change to the corporate brand (second scenario; graph mode reason, candidate).
3. A product brand is not changed here; it stays with its Product Team ("A change to a product brand is not made in Brand & corporate communications").
4. Business Support's published methods and approved training are used without being a condition, and Business Support sets and holds none of the corporate brand ("The Management Team keeps its brand with Business Support's published methods"; Business Support policy; cross-domain contract).
5. A change ends published as current, *Proposed:* or not made with reasons (entry, Ends when). The second half has no scenario.
6. A brand refresh is approved by the brand role; a new brand element is approved by the Management Team's consensus (Strategy & Governance 10).

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md) and Business Support's [`errors.md`](../../../business-support/knowledge-catalog/contracts/errors.md). `bss.not-ready.marketing-method-not-approved` is Business Support's. Strategy & Governance 10 settled the approver and how methods carry the rules, so `mgmt.undecided.brand-change-approver` and `bss.undecided.corporate-brand-in-marketing-methods` are no longer used here.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Publication is asked for and the change has not been approved | `mgmt.not-ready.brand-change-not-approved` | The corporate brand stays as it was (guarantee 1) | Takes the change to approval |
| *Proposed.* The change is decided against | `mgmt.declined.brand-change-declined` | The change is not made; the reasons are recorded (guarantee 5) | Revises the change and proposes it again, or drops it |
| A change to a product brand is brought here | `mgmt.not-permitted.product-brand-change` | Nothing is changed in the corporate brand (guarantee 3) | The Product Team changes its own brand |
| *Proposed.* A change touches the design system and how it relates to the Technical Team's design systems is needed | `mgmt.undecided.corporate-and-technical-design-system-relation` | The corporate design system stays as it was | Stops and raises the open question (entry, open question 2) |
| A drafted Business Support method is to be relied on | `bss.not-ready.marketing-method-not-approved` | Nothing rests on the draft method | Uses a published method, or waits |
| *Proposed.* An element of the corporate brand is asked for and none is current | `mgmt.not-found.corporate-brand-element-not-found` | Nothing is returned | Checks whether the element exists or a change is pending |

## Rules enforced

- `mgmt:catalog/policy/outside-communications-in-the-corporations-name`: precondition 1 and guarantee 3.
- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantee 4.
- Precondition 2 and guarantee 1 rest on decided scenarios; guarantee 2 rests on the mode (proposed).
- No external constraint is enforced: no trademark law is in the RAG.

## Related capabilities

Edges inside `bss:journey/management-team-method-support`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Marketing method library (`bss:capability/marketing-method-library`) | precedes | Corporate brand stewardship | Methods are selected or adapted at stage 2 and used at stage 4. Not `requires`: using a published method is never a condition (cross-domain contract, Permitted interactions) |
| Marketing training delivery (`bss:capability/marketing-training-delivery`) | precedes | Corporate brand stewardship | Training at stage 3, use at stage 4. Order only, for the same reason |

No edge to Corporate communications, Market intelligence gathering or Corporate performance measurement, which share stage 4: no source links them.

## Links

- Capability entry: [`../capabilities/corporate-brand-stewardship.md`](../capabilities/corporate-brand-stewardship.md)
- Specification: [`../specifications/corporate-brand-stewardship.feature`](../specifications/corporate-brand-stewardship.feature)
- Rules: [`../policies/outside-communications-in-the-corporations-name.md`](../policies/outside-communications-in-the-corporations-name.md), [`../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Management domain map, Decisions from review, "Who owns the corporate brand and corporate communications?"; Business Support domain map, Scope decisions, "Marketing and business analytics".
- Cross-domain contracts it relies on: [`marketing-methods-training-to-brand-corporate-communications-marketing-methods-training`](../../../business-support/knowledge-catalog/contracts/marketing-methods-training-to-brand-corporate-communications-marketing-methods-training.md) (Business Support owns it). No row carries the corporate brand out to the other teams, so no cross-domain contract is written on this side.

## Open questions

1. Settled (Strategy & Governance 10): the brand role approves a brand refresh, the Management Team's consensus a new brand element.
2. The corporate and technical design systems (entry, open question 2); needs agreement from `tech-architecture-standards`.
3. No row carries the corporate brand out to the teams, or a team's change request in (entry, open question 3).
4. A registration proposal to Business Support's IP work has no row (entry, open question 4).
5. Guarantee 5's "not made with reasons" has no scenario.

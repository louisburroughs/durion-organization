---
id: pt:catalog/contract/product-brand-management
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/product-brand-management
graph_nodes: [pt:capability/product-brand-management]
sources:
  - pt:catalog/capability/product-brand-management
  - pt:catalog/specification/product-brand-management
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/product-positioning
  - mgmt:catalog/policy/outside-communications-in-the-corporations-name
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - mgmt:catalog/contract/brand-usage-rules
  - mgmt:catalog/contract/corporate-brand-stewardship
  - mgmt:catalog/contract/media-relations
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/contract/marketing-methods-training-to-marketing-marketing-methods-training
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (pt-110)
---

# Product brand management: capability contract

Promises the team, and whoever writes its materials and runs its campaigns, that a product brand they rely on has been agreed by the team by consensus, recorded in the Team decision record, and is the team's own work; that the corporate brand's rules do not bind it; that the corporate brand is not changed in the team; and that no intellectual property is assigned here. It sits in **Marketing** (Product Team, Go-to-Market). Written for `pt:journey/product-positioning`, stage 4, with the team's agreement at stage 5. The grouping of inputs and outputs and the terms "draft product brand" and "the team's product brand" are *Proposed*. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's positioning, or its draft | Who the product is for and how it is described | Marketing (`pt:capability/product-positioning`, same subdomain) | no | *Proposed:* Open: the journey puts the draft at stage 3, before the brand; no source makes it a condition (open question 5) |
| The corporate brand and its usage rules | The Durion Software Solutions logos, design system, style guide and the rules for using them | Brand & corporate communications, Management Team (graph relation). *Proposed:* Open: no context-map row carries them (open question 1) | no | for reference only; they do not bind a product brand (steward survey, Go-to-Market 12) |
| Marketing methods | A shared method for brand work, and training | Marketing methods & training, Business Support Team (row "Marketing / marketing methods, training"; `bss:catalog/contract/marketing-methods-training-to-marketing-marketing-methods-training`) | no | when the team uses one; not a condition |
| The team's consensus decision on the draft | That the team agreed the draft, or did not, as recorded in the Team decision record | Consensus decisions & escalation (`pt:capability/consensus-decision-making`; `pt:capability/team-decision-record`) | no | before the product brand stands |
| *Proposed.* A referred press enquiry about the product brand | What a journalist asks about the product brand | Brand & corporate communications (`mgmt:catalog/contract/media-relations`, output "The referred product-brand enquiry"). Open: no context-map row (open question 4) | yes: the journalist's identity and contact details, held in Brand & corporate communications | Open; not in this journey |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The draft product brand | The product brand as shaped, marked as a draft the team has not agreed | The team, through Consensus decisions & escalation | no |
| The team's product brand | The product brand the team agreed | Marketing (`pt:capability/marketing-materials-production`, `pt:capability/campaign-management`); Sales & customer contracts (Go-to-Market shared kernel) | no |
| A request for a change or new element in the corporate brand | What the team needs from the corporate brand | Brand & corporate communications (`mgmt:journey/corporate-brand-change`, trigger). *Proposed:* Open: no context-map row (open question 1) | no |
| *Proposed.* Notice of a new product brand as a possible IP asset | That the team has created a brand that may be Durion IP | Intellectual property support, Business Support Team (`bss:journey/ip-recording`, stage 1). Open: no obligation and no row (open question 2) | no |

## Preconditions

1. Before a draft is put to the team: a draft product brand has been recorded (scenario "The product brand becomes the team's only by consensus", Given).
2. Before the product brand stands as the team's: the team has reached consensus on the draft and the consensus is recorded in the Team decision record (same scenario, When; `pt:catalog/invariant/consensus-not-voting`; journey outcome; Go-to-Market 12).

## Guarantees

1. A product brand stands only once the team's consensus is recorded in the Team decision record; without it the draft stays a draft, no vote or tie-breaker settles it, and any earlier agreed product brand stays as it was ("The product brand becomes the team's only by consensus"; "Without consensus there is no new product brand").
2. Options produced by AI enter the draft only as the Product marketer chooses them, and none is the team's product brand unagreed ("Options produced by AI are not the product brand"; graph mode reason, candidate).
3. The corporate brand is not changed in the team; a change the product brand needs is asked of Brand & corporate communications ("The corporate brand is changed only in Brand & corporate communications"; Management domain map; `mgmt:journey/corporate-brand-change`, trigger).
4. Nothing is assigned in the team; an assignment of the brand is left to the Management Team, prepared by Intellectual property support ("Looking after the product brand assigns no intellectual property"; `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`).
5. The product brand is the team's own: Business Support provides methods and training and does not shape the brand (`bss:catalog/policy/marketing-and-analytics-methods-and-training-only`). No scenario.
6. The corporate brand's usage rules do not bind the product brand: none is applied to it as a condition ("The corporate brand's rules do not bind the product brand"; Go-to-Market 12).

It promises nothing about which brand's rules govern material naming both the corporation and the product, whether the brand is notified for IP recording, or what a product brand consists of (open questions 1, 2 and 6). Product marketing passes no disclosure gate (Marketing & Analytics Enablement 9).

## Error behaviour

Every code is defined in its team's `contracts/errors.md`; those marked *new* were added with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The draft is to be put to the team and none has been recorded | `pt.not-ready.product-brand-not-drafted` (*new*) | Nothing is put to the team | Shape the draft (precondition 1) |
| The product brand is to be relied on and the team has not agreed it | `pt.not-ready.product-brand-not-agreed` (*new*) | Nothing is given as the team's product brand (guarantee 1) | Take the draft to the team's consensus decision |
| The team did not reach consensus on the draft | `pt.declined.consensus-not-reached` | The draft stays a draft; the earlier product brand stands (guarantee 1) | Keep working on it, ask Business Support for coaching and advice, or escalate as the consensus contract sets out |
| A vote or tie-breaker is proposed to settle the product brand | `pt.declined.vote-or-tie-breaker` | Nothing is agreed (guarantee 1) | Return to seeking consensus |
| *Proposed.* A product brand is looked for and none, agreed or draft, is recorded | `pt.not-found.product-brand-not-found` (*new*) | Nothing is returned | Shape a draft |
| The corporate brand is to be changed in the team | `pt.not-permitted.corporate-brand-changed-in-team` (*new*) | The corporate brand is unchanged (guarantee 3) | Ask Brand & corporate communications for the change |
| The product brand is to be assigned to another party in the team | `pt.not-permitted.product-brand-assigns-no-intellectual-property` (*new*) | Nothing is assigned (guarantee 4) | Take it to Intellectual property support, which prepares it for the Management Team's approval |
| Business Support is asked to shape the product brand | `bss.declined.marketing-and-analysis-stay-with-team` | The team still holds the methods (guarantee 5) | Shape the brand itself; may ask for training or help applying a method |
| *Proposed.* Material names both the corporation and the product, and it must be known which brand's rules govern it | `mgmt.undecided.corporate-and-product-brand-boundary` | Nothing is checked on an assumed boundary | Stop and raise the open question (open question 1) |
| *Proposed.* A request for a corporate brand change, notice of a new brand for IP recording, or a referred press enquiry is to cross between Marketing and another team, and no context-map row carries it | `pt.undecided.product-brand-handover-not-agreed` (*new*) | Nothing passes on an unrecorded link | Stop and raise the open question (open questions 1, 2 and 4) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 2, guarantee 1 and the consensus and vote rows.
- Steward survey, Go-to-Market 12: guarantees 1 and 6.
- `mgmt:catalog/policy/outside-communications-in-the-corporations-name`, points 1 and 2: guarantee 3 (the corporate brand sits in Brand & corporate communications; the product brand stays with the team).
- `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`, points 1 to 4: guarantee 4.
- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantee 5.
- Guarantee 2 rests on the decided scenario "Options produced by AI are not the product brand", not on a catalog rule.

## Related capabilities

Edges within `pt:journey/product-positioning` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/product-positioning` | precedes | `pt:capability/product-brand-management` | Stage 3 (drafting of the positioning) before stage 4. Not `requires`: no source makes the positioning a condition of shaping the brand |
| `pt:capability/product-brand-management` | parallel_with | `mgmt:capability/corporate-brand-stewardship` | Same stage (4); the brand is shaped beside the corporate brand; no agreed message links them |
| `pt:capability/product-brand-management` | parallel_with | `mgmt:capability/brand-usage-rules` | Same stage (4); the rules do not bind the product brand (Go-to-Market 12) |
| `pt:capability/product-brand-management` | requires | `pt:capability/consensus-decision-making` | Precondition 2: the product brand stands only on the team's consensus (stage 5; journey outcome) |
| `pt:capability/product-brand-management` | requires | `pt:capability/team-decision-record` | Precondition 2: the brand stands only once the consensus is recorded there (Go-to-Market 12). Replaces `precedes`; now in the graph |

## Links

- Capability entry: [`../capabilities/product-brand-management.md`](../capabilities/product-brand-management.md)
- Specification: [`../specifications/product-brand-management.feature`](../specifications/product-brand-management.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`outside-communications-in-the-corporations-name`](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md); [`ip-assignment-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md); [`marketing-and-analytics-methods-and-training-only`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Management Team domain map, Decisions from review, "Who owns the corporate brand and corporate communications?" (product brands stay with their Product Teams); Product Team `decisions-steward-survey.md` (Go-to-Market 12, pt-110); Business Support `decisions-steward-survey.md` (Marketing & Analytics Enablement 9)
- Cross-domain contracts it relies on: [`marketing-methods-training-to-marketing-marketing-methods-training`](../../../business-support/knowledge-catalog/contracts/marketing-methods-training-to-marketing-marketing-methods-training.md) (receiving side). No row links Marketing with Brand & corporate communications or with Intellectual property support.

## Open questions

1. Settled in part (Go-to-Market 12): corporate brand rules do not bind a product brand. Still open: which brand's rules govern material naming both, and the context-map row for a corporate brand change request. Needs agreement from `mgmt-strategy-governance`.
2. Whether a new product brand must be notified to Intellectual property support for recording (gap on `bss:journey/ip-recording`, stage 1). Needs agreement from `bss-legal`.
3. Settled (Business Support steward survey, Marketing & Analytics Enablement 9): product marketing passes no disclosure gate. The decision records that it needs agreement from `mgmt-strategy-governance`.
4. Where in the team a press enquiry about the product brand, referred by Media relations, is answered, and on which link; the referral carries the journalist's identity.
5. Whether a positioning (agreed or draft) is a condition of shaping the product brand.
6. What a product brand consists of, and how it relates to the product's own design system in Product design & UX. Needs agreement from `pt-product-development`.
7. Trademark clearance, use and registration (US federal, then the states involved; then Canada): the RAG holds no source.

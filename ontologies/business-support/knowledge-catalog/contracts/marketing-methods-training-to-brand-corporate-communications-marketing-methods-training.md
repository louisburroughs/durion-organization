---
id: bss:catalog/contract/marketing-methods-training-to-brand-corporate-communications-marketing-methods-training
status: accepted
steward: bss:role/marketing-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/marketing-methods-training
  to: mgmt:subdomain/brand-corporate-communications
  carries: marketing methods, templates, training
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/marketing-methods-training, mgmt:subdomain/brand-corporate-communications]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, ontologies/business-support/domain-models/journey-map.md, bss:catalog/capability/marketing-method-library, bss:catalog/contract/marketing-method-library, bss:catalog/capability/marketing-training-delivery, bss:catalog/contract/marketing-training-delivery, bss:catalog/specification/marketing-training-delivery, bss:catalog/policy/marketing-and-analytics-methods-and-training-only, ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 5), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 12)]
---

# Marketing methods & training to Brand & corporate communications, marketing methods and training: cross-domain contract

Promises Brand & corporate communications (Management Team) that the shared marketing methods are published for its own use and that its members can be trained in them, and that Business Support produces none of the Management Team's corporate communications and holds none of its brand.

## Context-map link realized

- Business Support context map, section 4, Management Team: "Marketing methods & training | marketing methods, templates, training | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Management context map: "Business Support Team | Brand & corporate communications | Marketing methods, templates and training | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses almost the same ("marketing methods, templates, training"; "Marketing methods, templates and training"); the front matter copies the Business Support row. Both show it one way. The Business Support row names the Management Team and no subdomain; the Management row names Brand & corporate communications.

## Owner

Marketing methods & training (Business Support Team, Marketing & Analytics Enablement) owns the meaning of the methods and the training that are exposed. Brand & corporate communications (Management Team) is its customer and owns the corporate brand and the corporate communications it produces with them. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Published marketing methods | The shared marketing methods, each approved by the Marketing methods steward | no | Once approved and published (`bss:catalog/contract/marketing-method-library`, guarantee 1) |
| Published marketing templates | Reusable marketing templates, each approved by the Marketing methods steward | no | Once checked and approved (`bss:catalog/contract/marketing-template-provision`, guarantee 1; Marketing & Analytics Enablement 5) |
| Approved marketing training | Marketing training in the shared methods, its method content approved by the Marketing methods steward and its delivery by the Marketing and analytics trainer | no | Once approved (`bss:catalog/contract/marketing-training-delivery`, guarantee 2); delivered to the members who asked (guarantee 1) |
| Training delivered | That the requesting members have received the training; only a count per team and session is kept, in Marketing methods & training | no (Marketing & Analytics Enablement 6) | When the training has been delivered |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| A training request or method need | That the Management Team wants training, or lacks a method | no | *Proposed:* Open: the row is one-way and no row carries the request in. `bss:journey/management-team-method-support`, stage 1, takes it through Service request intake (open question 2). Using a published method or approved training requires nothing |

## Permitted interactions

This is a **service**: an open host service, published once (Business Support context map, section 2, "Marketing & Analytics Enablement → Product Teams and Management Team"). It is not an approval gate in either direction.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Marketing methods & training | Publish, revise and explain the methods and templates; design and deliver training in them; carry the corporate brand's usage rules in them as advice (Marketing & Analytics Enablement 9) | Prepare or approve the Management Team's corporate communications; set or change the corporate brand or its usage rules; make training a condition of the Management Team's work |
| Brand & corporate communications | Use any published method and take any approved training for its own communications; ask for training or a method | *Proposed:* Treat a draft method or unapproved training as shared |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Shared marketing method | Business Support | Draft term |
| Marketing training | Business Support | In the glossary |
| Training request | Business Support | In the glossary |
| Corporate brand | Management | What Brand & corporate communications holds; not carried by this link |
| Corporate communications | Management | What the Management Team produces with the methods; not carried by this link |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A method is looked for and the library holds none for the need | `bss.not-found.no-marketing-method-published` | Raises the method need |
| *Proposed.* A drafted method is to be relied on and has not been approved | `bss.not-ready.marketing-method-not-approved` | Uses a published method, or waits for the approval |
| Training is looked for and none is approved for the need | `bss.not-found.no-marketing-training-published` | Asks for training |
| *Proposed.* Training is to be taken and has not been approved | `bss.not-ready.marketing-training-not-approved` | Takes the last approved training, or waits |
| Business Support is asked to produce the Management Team's corporate communications | `bss.declined.marketing-and-analysis-stay-with-team` | Produces its own with the methods and training |
| A template is looked for and none is published for the need | `bss.not-found.no-marketing-template-published` | Raises the method need |

## Links

- Capability contracts on this side: [`marketing-method-library.md`](marketing-method-library.md); [`marketing-template-provision.md`](marketing-template-provision.md); [`marketing-training-delivery.md`](marketing-training-delivery.md). Management side: `mgmt:catalog/contract/corporate-communications` and `mgmt:catalog/contract/corporate-brand-stewardship`.
- Specifications: [`../specifications/marketing-method-library.feature`](../specifications/marketing-method-library.feature); [`../specifications/marketing-training-delivery.feature`](../specifications/marketing-training-delivery.feature)
- Rules: [`../policies/marketing-and-analytics-methods-and-training-only.md`](../policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Business Support domain map, Scope decisions, "Marketing and business analytics"; Management domain map, Decisions from review, "Who owns the corporate brand and corporate communications?".

## Open questions

1. Market and competitor research methods serve the Management Team in Strategy through a new row (Marketing & Analytics Enablement 12), not through this row, which ends in Brand & corporate communications. The row is in both teams' context maps; it has no cross-domain contract yet.
2. How a training request or method need reaches Business Support from the Management Team: the row is one-way, and no row carries the request from Service request intake to this subdomain.
3. Settled (Marketing & Analytics Enablement 9): methods, templates and training carry the corporate brand's usage rules as advice unless approved as a standard. Agreed by `mgmt-strategy-governance` (consistent with Strategy & Governance 10).
4. Settled (Marketing & Analytics Enablement 5): templates cross on this row; both teams' rows now name templates.

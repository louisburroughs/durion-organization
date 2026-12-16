---
id: bss:catalog/contract/marketing-methods-training-to-marketing-marketing-methods-training
status: accepted
steward: bss:role/marketing-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/marketing-methods-training
  to: pt:subdomain/marketing
  carries: marketing methods, templates, training
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/marketing-methods-training, pt:subdomain/marketing]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, ontologies/business-support/domain-models/journey-map.md, bss:catalog/capability/marketing-method-library, bss:catalog/contract/marketing-method-library, bss:catalog/capability/marketing-template-provision, bss:catalog/contract/marketing-template-provision, bss:catalog/capability/marketing-compliance-guidance, bss:catalog/contract/marketing-compliance-guidance, bss:catalog/capability/marketing-training-delivery, bss:catalog/contract/marketing-training-delivery, bss:catalog/policy/marketing-and-analytics-methods-and-training-only, ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 3), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 4), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 5), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 15), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 8), ontologies/management/domain-models/reviews/open-register-2/register-business-support.md (bss2-035), ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)]
---

# Marketing methods & training to Marketing, marketing methods and training: cross-domain contract

Promises a Product Team's Marketing that the shared marketing methods are published for its own use, that they carry the constraints Legal and Privacy & data protection supplied once approved, and that its members can be trained in them; and that Business Support produces none of the team's marketing, approves none of it and holds none of its product brand.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Marketing methods & training | marketing methods, templates, training | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Marketing | marketing methods, templates, training | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses the same and show it one way. The Business Support row names Product Teams and no subdomain; the Product Team row names Marketing. Both name templates (Marketing & Analytics Enablement 5).

## Owner

Marketing methods & training (Business Support Team, Marketing & Analytics Enablement) owns the meaning of the methods, the templates and the training that are exposed. Marketing (Product Team) is its customer and owns the team's marketing, its adaptations of the templates and its product brand. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Published marketing methods | The shared marketing methods, each approved by the Marketing methods steward | no | Once approved and published (`bss:catalog/contract/marketing-method-library`, guarantee 1) |
| Published marketing templates | Reusable marketing templates the team adapts for its product, each approved by the Marketing methods steward | no | Once checked and approved (`bss:catalog/contract/marketing-template-provision`, guarantee 1; Marketing & Analytics Enablement 5) |
| Constraints the methods and templates carry | The approved advertising, consent and privacy constraints built into a method or template | no | With the method or template, once its check has passed (`bss:catalog/contract/marketing-compliance-guidance`, guarantees 1 to 3 and 6) |
| Superseded-constraint flag | That a published method or template carries a constraint that has changed, until its update is approved; this is how teams using it are told, on this row, and the team re-checks its own material | no | When a built-in rule changes (Marketing & Analytics Enablement 3) |
| Retired method or template | A method or template marked retired at the library's review, still readable for a notice period | no | From the approved review until the notice period ends (Marketing & Analytics Enablement 4) |
| Approved marketing training | Marketing training in the shared methods, its method content approved by the Marketing methods steward and its delivery by the Marketing and analytics trainer | no | Once approved (`bss:catalog/contract/marketing-training-delivery`, guarantee 2); delivered to the members who asked (guarantee 1) |
| Training delivered | That the requesting members have received the training; only a count per team and session is kept, in Marketing methods & training | no (Marketing & Analytics Enablement 6) | When the training has been delivered |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| A method need or training request | That the team lacks a method or template, or wants training | no | *Proposed:* Open: the row is one-way and no row carries the need in from Service request intake (`bss:journey/marketing-method-lifecycle`, stage 1; open question 2). Using a published method, template or approved training requires nothing |

## Permitted interactions

This is a **service**: an open host service, published once (Business Support context map, section 2, "Marketing & Analytics Enablement → Product Teams and Management Team"). It is not an approval gate in either direction. The legal and privacy constraints the methods carry are among those a team accepts as they are, with an explanation and help to meet them (Business Support context map, design principle 2).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Marketing methods & training | Publish, revise and explain methods and templates; build in the constraints Legal explained and Privacy & data protection published; design and deliver training | Produce, check or approve the team's campaigns or material; adapt a template for the team; set or change a product brand; make a method, template or training a condition of the team's marketing |
| Marketing (Product Team) | Use any published method or template and adapt it for its product; take any approved training; ask for a method, template or training; check its own material using the guidance, in its own capability (Marketing & Analytics Enablement 8) | *Proposed:* Treat a draft method, template or unapproved training as shared |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Shared marketing method | Business Support | Draft term |
| Marketing template | Business Support | Draft term |
| Marketing constraints | Business Support | In the glossary as a proposed term |
| Marketing training | Business Support | Draft term |
| Training request | Business Support | Draft term |
| Method need | Business Support | Draft term |
| Product brand | Management | What the team holds; not carried by this link |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A method is looked for and the library holds none for the need | `bss.not-found.no-marketing-method-published` | Raises the method need |
| A template is looked for and none is published for the need | `bss.not-found.no-marketing-template-published` | Raises the method need; its own marketing does not wait |
| *Proposed.* A drafted method is to be relied on and has not been approved | `bss.not-ready.marketing-method-not-approved` | Uses a published method, or waits for the approval |
| *Proposed.* A drafted template is to be relied on and has not been approved | `bss.not-ready.marketing-template-not-approved` | Uses a published template, or waits |
| Training is looked for and none is approved for the need | `bss.not-found.no-marketing-training-published` | Asks for training |
| *Proposed.* Training is to be taken and has not been approved | `bss.not-ready.marketing-training-not-approved` | Takes the last approved training, or waits |
| Business Support is asked to produce the team's marketing | `bss.declined.marketing-and-analysis-stay-with-team` | Produces its own with the methods, templates and training |
| Business Support is asked to approve or check the team's campaign or material | `bss.declined.team-marketing-not-approved-by-business-support` | Checks its own material in Marketing material compliance check using the guidance; the Product marketer approves the campaign within an approach the team agreed by consensus (Marketing & Analytics Enablement 8); for a plan it wants to know is legally possible, may ask for compliant-path design |

## Links

- Capability contracts on this side: [`marketing-method-library.md`](marketing-method-library.md); [`marketing-template-provision.md`](marketing-template-provision.md); [`marketing-compliance-guidance.md`](marketing-compliance-guidance.md); [`marketing-training-delivery.md`](marketing-training-delivery.md). Product Team side: `pt:catalog/contract/campaign-management`, `pt:catalog/contract/marketing-materials-production`, `pt:catalog/contract/product-positioning`, `pt:catalog/contract/product-brand-management` and `pt:catalog/contract/marketing-material-compliance-check`.
- Specifications: [`../specifications/marketing-method-library.feature`](../specifications/marketing-method-library.feature); [`../specifications/marketing-template-provision.feature`](../specifications/marketing-template-provision.feature); [`../specifications/marketing-compliance-guidance.feature`](../specifications/marketing-compliance-guidance.feature); [`../specifications/marketing-training-delivery.feature`](../specifications/marketing-training-delivery.feature)
- Rules: [`../policies/marketing-and-analytics-methods-and-training-only.md`](../policies/marketing-and-analytics-methods-and-training-only.md); [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Business Support domain map, Scope decisions, "Marketing and business analytics"; Management domain map, Decisions from review, "Who owns the corporate brand and corporate communications?" (product brands stay with Product Teams).

## Open questions

1. Settled that the row carries templates (Marketing & Analytics Enablement 5); both teams' context-map rows now read "marketing methods, templates, training", as the front matter and the quotations above do.
2. How a method need or training request reaches Business Support from a Product Team: the row is one-way and no row carries the need from Service request intake to this subdomain.
3. Settled (Marketing & Analytics Enablement 3 and 4; second open register, points confirmed, point 16): teams using a method or template are told that it is flagged, updated or retired on this row, as the superseded-constraint flag and the retired mark exposed above; `bss.undecided.template-update-notice-to-teams` is retired; the reading was confirmed by The Board (second confirmation cycle, C-11 item 6). The gaps in `bss:journey/marketing-rule-change-update`, stage 4, and `bss:journey/marketing-method-lifecycle`, stage 7, are for the steward to close.
4. Settled (Marketing & Analytics Enablement 8): the team's own material is checked in the Product Team's Marketing material compliance check (`pt:capability/marketing-material-compliance-check`).
5. Settled (Marketing & Analytics Enablement 15; first register bss-064; second register bss2-035): one team-level row, Regulatory & compliance advisory to Product Teams and Management Team, carries "compliant alternatives to a legal question raised in method help", delivered to the team subdomain that asked, which is named in the message and not in the row; not one row per asking subdomain. The row is in Business Support's context map; it is drawn in the Product Team's and the Management Team's maps as well. `bss.undecided.compliant-path-handover-message` is settled by bss-064 and retired (second open register, points confirmed, point 16); changing Legal's contract and tool design is for `bss-legal`.

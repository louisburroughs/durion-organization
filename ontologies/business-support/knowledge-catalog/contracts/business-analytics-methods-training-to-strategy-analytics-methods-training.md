---
id: bss:catalog/contract/business-analytics-methods-training-to-strategy-analytics-methods-training
status: accepted
steward: bss:role/analytics-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/business-analytics-methods-training
  to: mgmt:subdomain/strategy
  carries: analytics methods, training
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/business-analytics-methods-training, mgmt:subdomain/strategy]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/journey-map.md, bss:catalog/capability/analytics-method-library, bss:catalog/specification/analytics-method-library, bss:catalog/capability/goal-and-measure-setting-methods, bss:catalog/specification/goal-and-measure-setting-methods, bss:catalog/policy/marketing-and-analytics-methods-and-training-only, bss:catalog/contract/analytics-training-delivery, ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 7), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 12), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-086)]
---

# Business analytics methods & training to Strategy, analytics methods and training: cross-domain contract

Promises Strategy (Management Team) that the shared analytics methods, the goal and measure-setting method among them, are published for its own use, and that Business Support produces none of the Management Team's analysis and sets none of its measures.

## Context-map link realized

- Business Support context map, section 4, Management Team: "Business analytics methods & training | analytics methods, training | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Management context map: "Business Support Team | Strategy | Analytics methods and training | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses almost the same ("analytics methods, training"; "Analytics methods and training"); the front matter copies the Business Support row. Both show it one way. The Business Support row names the Management Team and no subdomain; the Management row names Strategy, and the Management domain map's open question 3, "Which Management subdomain uses Business Support's analytics methods", is closed: it is Strategy (ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-086)).

## Owner

Business analytics methods & training (Business Support Team, Marketing & Analytics Enablement) owns the meaning of the methods that are exposed. Strategy (Management Team) is its customer and owns the analysis, the market intelligence and the corporate performance measures it produces with them. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Published analytics methods | The shared analytics methods, each approved by the Analytics methods steward | no | Once approved and published (`bss:catalog/contract/analytics-method-library`, guarantee 1) |
| The goal and measure-setting method | The method for choosing goals, measures, baselines and targets and for reviewing performance against them | no | Once approved (`bss:catalog/contract/goal-and-measure-setting-methods`, guarantee 1) |
| Analytics training | Training in the shared analytics methods and reporting standards, its method content approved by the Analytics methods steward and its delivery by the Marketing and analytics trainer (Marketing & Analytics Enablement 7); only a count of participants per team and session is recorded (Marketing & Analytics Enablement 6) | no | Once approved, when the Management Team asks for it (`bss:catalog/contract/analytics-training-delivery`, guarantee 1) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| A method need | That the Management Team lacks a method, or one no longer fits | no | *Proposed:* Open: the row is one-way and no row carries the need in (open question 2). Using a published method requires nothing |

## Permitted interactions

This is a **service**: an open host service, published once (Business Support context map, section 2, "Marketing & Analytics Enablement → Product Teams and Management Team"). It is not an approval gate in either direction.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Business analytics methods & training | Publish, revise and explain the methods | Gather or interpret the Management Team's market intelligence; choose, baseline or monitor a corporate performance measure; set a goal or target; approve or refuse what the Management Team does with a method |
| Strategy | Use any published method for its own analysis and its own measures; raise a method need | *Proposed:* Treat a draft that is not approved as a shared method |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Shared analytics method | Business Support | In the glossary |
| Goal and measure-setting method | Business Support | In the glossary |
| Corporate performance measures | Management | What Strategy sets with the method; not carried by this link |
| Corporate themes and goals | Management | Not carried by this link |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A method is looked for and the library holds none for the need | `bss.not-found.no-analytics-method-published` | Raises the method need |
| *Proposed.* A drafted method is to be relied on and has not been approved | `bss.not-ready.analytics-method-not-approved` | Uses a published method, or waits for the approval |
| The goal and measure-setting method is asked for and none is approved | `bss.not-found.no-goal-and-measure-method-published` | Raises the method need; no goal or measure is set for it meanwhile |
| Business Support is asked to produce the Management Team's analysis or market intelligence | `bss.declined.marketing-and-analysis-stay-with-team` | Produces its own with the methods |
| Business Support is asked to choose a corporate goal, measure, baseline or target | `bss.declined.goals-and-targets-stay-with-team` | Chooses its own with the method |

## Links

- Capability contracts on each side: [`analytics-method-library.md`](analytics-method-library.md); [`goal-and-measure-setting-methods.md`](goal-and-measure-setting-methods.md). Management side: `mgmt:capability/market-intelligence-gathering` and `mgmt:capability/corporate-performance-measurement`, whose contracts are [`../../../management/knowledge-catalog/contracts/market-intelligence-gathering.md`](../../../management/knowledge-catalog/contracts/market-intelligence-gathering.md) and [`../../../management/knowledge-catalog/contracts/corporate-performance-measurement.md`](../../../management/knowledge-catalog/contracts/corporate-performance-measurement.md).
- Specifications: [`../specifications/analytics-method-library.feature`](../specifications/analytics-method-library.feature); [`../specifications/goal-and-measure-setting-methods.feature`](../specifications/goal-and-measure-setting-methods.feature)
- Rules: [`../policies/marketing-and-analytics-methods-and-training-only.md`](../policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Business Support domain map, Scope decisions, "Marketing and business analytics".

## Open questions

1. Closed: Management's use of the analytics methods and training sits in Strategy, as the context map shows; reporting standards needed company-wide go to Standards for approval, which is approval and not use (ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-086)). `bss.undecided.management-subdomain-using-analytics-methods` is retired.
2. How a method need reaches Business Support from the Management Team: the row is one-way. `bss:journey/management-team-method-support`, stage 1, takes it through Service request intake, and no row carries it on to this subdomain.
3. Closed: the training half of the row is carried by Analytics training delivery (`bss:catalog/contract/analytics-training-delivery`).
4. Market and competitor research methods sit in Marketing methods & training, whose row to the Management Team goes to Brand & corporate communications. They reach Strategy on their own row (Marketing & Analytics Enablement 12; Business Support context map, Management Team section); this contract does not cover them.
5. Whether the common metric definitions cross on this link: the Management graph names this subdomain as "source of analytics methods and common metric definitions" for corporate performance measurement; the rows name methods and training only.

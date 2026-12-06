---
id: bss:catalog/contract/analytics-training-delivery
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/analytics-training-delivery
graph_nodes: [bss:capability/analytics-training-delivery]
sources: [bss:catalog/capability/analytics-training-delivery, bss:catalog/specification/analytics-training-delivery, bss:catalog/policy/marketing-and-analytics-methods-and-training-only, bss:catalog/policy/privacy-requirements-published-once-for-every-team, bss:catalog/contract/analytics-method-library, bss:catalog/contract/goal-and-measure-setting-methods, bss:catalog/contract/reporting-standards-definition, bss:catalog/contract/business-analytics-methods-training-to-strategy-analytics-methods-training, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md]
---

# Analytics training delivery: capability contract

Promises Product Teams and the Management Team that analytics training in the shared methods and reporting standards is designed, approved and delivered to the team members who asked for it, so that each team produces and interprets its own analysis. It sits in Business analytics methods & training. Business Support produces no team's analysis, sets no goal, measure or target, and neither judges nor corrects a team's numbers.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Training request | That a team wants analytics training, for which methods or standards, as the team worded it | Business analytics (Product Team); Strategy (Management Team, assumed until Management domain map open question 3 is decided). Through Service request intake: Open, no context-map row carries it to this subdomain (entry, open question 1) | no | when training is asked for |
| Published analytics methods | The shared analytics methods to be taught, the goal and measure-setting method among them, each approved | Business analytics methods & training (`bss:capability/analytics-method-library`, guarantee 1; `bss:capability/goal-and-measure-setting-methods`), same subdomain | no | always |
| Published reporting standards | The reporting standards and common metric definitions to be taught | Business analytics methods & training (`bss:capability/reporting-standards-definition`, guarantee 1), same subdomain | no | when the training covers reporting |
| Method content for the training | What the methods and standards mean, for the training's content | Analytics methods steward (`bss:role/analytics-methods-steward`, graph contribution) | no | when training is designed or revised |
| Data-use guidance | How the published data-governance and privacy requirements bear on a team's use of business data in its analysis | Business analytics methods & training (`bss:capability/analytics-data-use-guidance`; `bss:journey/analytics-training-cycle`, stage 2) | no | when the training covers the use of data |
| Outside programme | An analytics programme or materials from a training provider | Open: the context map links Training & coaching providers to Marketing methods & training, not to this subdomain (entry, open question 4) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Proposed training release | Drafted new or revised analytics training, self-paced or for a live session | Marketing and analytics trainer (`bss:role/marketing-analytics-trainer`) | no |
| Approved analytics training | Training whose release the Marketing and analytics trainer approved | Business analytics (Product Team); Strategy (Management Team, assumed) | no |
| Training delivered | That the requesting team's members have received the training | The requesting team. Open: whether it names individuals and which subdomain holds it (entry, open question 5) | Open |
| Feedback on how usable the methods are | What the training showed about a method; nothing about an individual | Analytics methods steward, for `bss:capability/analytics-method-library` (graph contribution of the trainer to that capability) | no |

## Preconditions

1. One of the entry's starting events has occurred (entry, "Starts when"). Taking approved training needs no approval; training is offered, never a condition of a team's analysis (Business Support context map, design principles 1 and 2; entry, Exceptions).
2. For delivery: the Marketing and analytics trainer has approved the training release (scenario "Approved analytics training is delivered to the requesting team"; graph mode, candidate).
3. What is taught as a shared analytics method has been approved and published by Analytics method library (`bss:catalog/contract/analytics-method-library`, guarantee 2); what is taught as a reporting standard has been published (`bss:catalog/contract/reporting-standards-definition`, guarantee 2).

## Guarantees

1. The requesting team members have received training in the analytics methods and reporting standards they need, and the team's analysis stays its own work (scenario "Approved analytics training is delivered to the requesting team").
2. Training that is not approved is never delivered; the last approved release stays the one teams take (scenario "Training that is not approved is not delivered").
3. Management Team members who have received the training gather their own market intelligence and set their own corporate performance measures; Business Support sets no goal, measure or target for them (scenario "Management Team members are trained and produce their own analysis").
4. Training teams to report to a clarified standard leaves their numbers with them; Business Support neither judges nor corrects them (scenario "Helping teams report to a clarified standard leaves their numbers with them").
5. Business Support produces no team's analysis and chooses no team's goals or targets; asked to, it declines and the team still holds the training and the methods (scenario "Business Support trains and does not produce the team's analysis").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Training is to be delivered and the Marketing and analytics trainer has not approved it | `bss.not-ready.analytics-training-not-approved` | Only approved training is delivered | Takes the release to approval, or uses the last approved training |
| The Marketing and analytics trainer declines a proposed training release | `bss.declined.analytics-training-release-not-accepted` | The draft does not stand; the last approved release stays | Changes the draft and proposes it again |
| Training is looked for and none is approved for the need | `bss.not-found.no-analytics-training-published` | Nothing is presented as approved training | Asks for training (a training request) |
| A drafted method is to be taught as a shared method and has not been approved | `bss.not-ready.analytics-method-not-approved` | The draft is not taught as a shared method | Waits for the method's approval, or teaches a published method |
| A drafted reporting standard is to be taught and has not been published | `bss.not-ready.reporting-standard-not-published` | Only published standards are taught | Waits for the standard to be settled |
| Business Support is asked to produce a team's analysis or market intelligence | `bss.declined.marketing-and-analysis-stay-with-team` | The team still holds the training and the methods | Produces its own with them |
| Business Support is asked to choose a team's goal, measure, baseline or target | `bss.declined.goals-and-targets-stay-with-team` | No goal or target is set by Business Support | Chooses its own with the method |
| Business Support is asked to judge or correct a team's reported numbers | `bss.declined.team-figures-not-judged-or-corrected` | The figures stay with the team | Corrects its own figures; asks for the standard to be clarified if it is unclear |
| A training request is to be handed from Service request intake to this subdomain as an agreed message | `bss.undecided.service-request-handover-message` | Open: no context-map row carries it | Stops and raises the open question (entry, open question 1) |
| Something is to be recorded about the people who took part | `bss.undecided.training-participant-record` | Nothing about an individual is recorded | Stops and raises the open question (entry, open question 5) |
| An outside analytics programme is to be brought in or adapted here | `bss.undecided.outside-programme-for-analytics-training` | No outside programme is taken in | Stops and raises the open question (entry, open question 4) |
| A Management subdomain other than Strategy is to be trained on the row to the Management Team | `bss.undecided.management-subdomain-using-analytics-methods` | Open | Stops and raises the open question (Management domain map, open question 3) |

## Rules enforced

- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantees 1, 3, 4 and 5; errors `bss.declined.marketing-and-analysis-stay-with-team`, `bss.declined.goals-and-targets-stay-with-team` and `bss.declined.team-figures-not-judged-or-corrected`.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: the input "Data-use guidance"; how it shows in the training is open.
- Precondition 1 (offered, not a condition) rests on the Business Support context map, design principles 1 and 2 and section 2 (open host service); no policy entry states them yet.
- Guarantee 4 also restates the outcome of `bss:journey/reporting-inconsistency-resolution` (candidate).

## Related capabilities

Edges within `bss:journey/management-team-method-support`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/analytics-training-delivery` | requires | `bss:capability/analytics-method-library` | Precondition 3 holds only because the library approved and published the method (its guarantee 2) |
| `bss:capability/service-request-intake` | precedes | `bss:capability/analytics-training-delivery` | Stage 1 before stage 3. Not `requires`: no context-map row carries the request on (entry, open question 1) |
| `bss:capability/goal-and-measure-setting-methods` | precedes | `bss:capability/analytics-training-delivery` | Stage 2 before stage 3; order only. Not `requires`: the training need not cover goal and measure setting |
| `bss:capability/marketing-training-delivery` | parallel_with | `bss:capability/analytics-training-delivery` | Both at stage 3; no source orders them (reported once, from Marketing training delivery) |
| `bss:capability/analytics-training-delivery` | precedes | `mgmt:capability/market-intelligence-gathering` | Stage 3 before stage 4. Not `requires`: training is offered, never a condition (precondition 1) |
| `bss:capability/analytics-training-delivery` | precedes | `mgmt:capability/corporate-performance-measurement` | Stage 3 before stage 4; same reason |

## Links

- Capability entry: [`../capabilities/analytics-training-delivery.md`](../capabilities/analytics-training-delivery.md)
- Specification: [`../specifications/analytics-training-delivery.feature`](../specifications/analytics-training-delivery.feature)
- Rules: [`../policies/marketing-and-analytics-methods-and-training-only.md`](../policies/marketing-and-analytics-methods-and-training-only.md); [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Business Support domain map, Scope decisions, "Marketing and business analytics".
- Cross-domain contracts it relies on: [`business-analytics-methods-training-to-strategy-analytics-methods-training.md`](business-analytics-methods-training-to-strategy-analytics-methods-training.md). Its "Analytics training" row is still Open (its open question 3) and should now point to this contract; that file was not changed in this run. The Product Teams row "analytics methods, training" (Product Team map: Business analytics) has no cross-domain contract; this journey does not carry it.

## Open questions

1. The training request from Service request intake has no context-map row (entry, open question 1).
2. Whether the Analytics methods steward must also approve the method content of a training (entry, open question 2). The tool design names the trainer as approver, from the graph's `owned_by`.
3. Where live help interpreting a team's analysis stops and producing it begins (entry, open question 3).
4. Outside analytics programmes have no context-map row to this subdomain (entry, open question 4).
5. What is recorded about participants, and where (entry, open question 5). If it is personal data, the Outputs table changes and Data Management & Security must review it.
6. Which Management subdomain is trained (entry, open question 6).
7. Whether common metric definitions are taught on the row to the Management Team (entry, open question 7).
8. Accessibility of training material, and the rules on using market and customer data in training (entry, open questions 8 and 10).

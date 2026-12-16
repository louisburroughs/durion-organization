---
id: bss:catalog/contract/analytics-training-delivery
status: accepted
steward: bss:role/marketing-analytics-trainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/analytics-training-delivery
graph_nodes: [bss:capability/analytics-training-delivery]
sources: [bss:catalog/capability/analytics-training-delivery, bss:catalog/specification/analytics-training-delivery, bss:catalog/policy/marketing-and-analytics-methods-and-training-only, bss:catalog/policy/privacy-requirements-published-once-for-every-team, bss:catalog/contract/analytics-method-library, bss:catalog/contract/goal-and-measure-setting-methods, bss:catalog/contract/reporting-standards-definition, bss:catalog/contract/business-analytics-methods-training-to-strategy-analytics-methods-training, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 5), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 7), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-089), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-086), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-02, P-03, R-04), ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-053; R-04, bss4-077)]
---

# Analytics training delivery: capability contract

Promises Product Teams and the Management Team that analytics training in the shared methods and reporting standards is designed, approved and delivered to the team members who asked for it, so that each team produces and interprets its own analysis. It sits in Business analytics methods & training. Business Support produces no team's analysis, sets no goal, measure or target, and neither judges nor corrects a team's numbers.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Training request | That a team wants analytics training, for which methods or standards, as the team worded it | Business analytics (Product Team); Strategy (Management Team; open register mgmt-086). *Proposed:* Through Service request intake: Open, no context-map row carries it to this subdomain (entry, open question 1) | no | when training is asked for |
| Published analytics methods | The shared analytics methods to be taught, the goal and measure-setting method among them, each approved | Business analytics methods & training (`bss:capability/analytics-method-library`, guarantee 1; `bss:capability/goal-and-measure-setting-methods`), same subdomain | no | always |
| Published reporting standards | The reporting standards and common metric definitions to be taught | Business analytics methods & training (`bss:capability/reporting-standards-definition`, guarantee 1), same subdomain | no | when the training covers reporting |
| Method content for the training | What the methods and standards mean, for the training's content, and the steward's approval of that content | Analytics methods steward (`bss:role/analytics-methods-steward`, graph contribution; approval decided, Marketing & Analytics Enablement 7) | no | when training is designed or revised |
| Data-use guidance | How the published data-governance and privacy requirements bear on a team's use of business data in its analysis | Business analytics methods & training (`bss:capability/analytics-data-use-guidance`; `bss:journey/analytics-training-cycle`, stage 2) | no | when the training covers the use of data |
| *Proposed.* Outside programme | An analytics programme or materials from a training provider | Open: the context map links Training & coaching providers to Marketing methods & training, not to this subdomain (entry, open question 4) | no | Open |
| Delivery evidence for the training offer | What was delivered of the offer since its last review: sessions and the count of participants per team and session; no named participants | Marketing and analytics trainer (`bss:role/marketing-analytics-trainer`; third open register, R-04) | no | at the scheduled review |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Proposed training release | Drafted new or revised analytics training, self-paced or for a live session | Analytics methods steward (method content), then Marketing and analytics trainer (`bss:role/marketing-analytics-trainer`, delivery) | no |
| Approved analytics training | Training whose method content the Analytics methods steward approved and whose delivery the Marketing and analytics trainer approved | Business analytics (Product Team); Strategy (Management Team) | no |
| Training delivered | That the requesting team's members have received the training, with a count of participants per team and session; no named participants | Held in Business analytics methods & training; the requesting team is told its request is met (Marketing & Analytics Enablement 6) | no |
| Review marks | Each training offer marked to keep, to revise or to retire at the library's scheduled review | Service catalog & service levels (Marketing & Analytics Enablement 4 and 5); on the row to Service catalog & service levels (Business Support context map, section 1) | no |
| Feedback on how usable the methods are | What the training showed about a method; nothing about an individual | Analytics methods steward, for `bss:capability/analytics-method-library` (graph contribution of the trainer to that capability) | no |
| Archived training offer | A retired offer after its notice period, kept in the archive and readable for reference only, marked "archived: for reference, not for new work" (fourth open register, bss4-035 and bss4-053) | Business analytics methods & training (the archive); read by Business analytics (Product Team) and Strategy (Management Team) | no |

## Preconditions

1. One of the entry's starting events has occurred (entry, "Starts when"). Taking approved training needs no approval; training is offered, never a condition of a team's analysis (Business Support context map, design principles 1 and 2; entry, Exceptions).
2. *Proposed.* For delivery: the Analytics methods steward has approved the training's method content and the Marketing and analytics trainer has approved the release for delivery (scenarios "Approved analytics training is delivered to the requesting team" and "Training whose method content is not approved is not delivered"; graph mode, candidate; Marketing & Analytics Enablement 7).
3. *Proposed.* What is taught as a shared analytics method has been approved and published by Analytics method library (`bss:catalog/contract/analytics-method-library`, guarantee 2); what is taught as a reporting standard has been published (`bss:catalog/contract/reporting-standards-definition`, guarantee 2).
4. For a review: the scheduled review point is reached (once a year from the offer's publication, or earlier if usage reports show no use for six months; third open register, P-03, draft; the Analytics methods steward records the review date at publication and brings it forward when usage reports show six months without use, and the trainer contributes the delivery evidence, fourth open register, R-04, bss4-077, draft; scenario "The analytics methods steward sets the training offer's review date"), usage and satisfaction evidence has been gathered and the trainer has supplied the delivery evidence (third open register, R-04) (scenario "At the scheduled review the training offer is marked to keep, revise or retire"; `bss:journey/method-library-review`, stage 2; Marketing & Analytics Enablement 4 and 5).

## Guarantees

1. The requesting team members have received training in the analytics methods and reporting standards they need, and the team's analysis stays its own work (scenario "Approved analytics training is delivered to the requesting team").
2. *Proposed.* Training that is not approved is never delivered; the last approved release stays the one teams take (scenario "Training that is not approved is not delivered").
3. Management Team members who have received the training gather their own market intelligence and set their own corporate performance measures; Business Support sets no goal, measure or target for them (scenario "Management Team members are trained and produce their own analysis").
4. Training teams to report to a clarified standard leaves their numbers with them; Business Support neither judges nor corrects them (scenario "Helping teams report to a clarified standard leaves their numbers with them").
5. Business Support produces no team's analysis and chooses no team's goals or targets; asked to, it declines and the team still holds the training and the methods (scenario "Business Support trains and does not produce the team's analysis").
6. Only a count of participants per team and session is recorded, in Business analytics methods & training; no participant is named (scenario "Only a count of participants is recorded"; Marketing & Analytics Enablement 6).
7. *Proposed.* Training whose method content the Analytics methods steward has not approved is never delivered (scenario "Training whose method content is not approved is not delivered"; Marketing & Analytics Enablement 7).
8. At a scheduled review, once the Analytics methods steward, who proposes and approves the marks for the analytics training offer (third open register, R-04), approves it, the analytics training offer is marked to keep, to revise or to retire; training marked to revise stays available as last approved until a revised release is approved; a retired offer stays readable, marked retired, for 90 days after the retirement is approved, then goes to the archive (third open register, P-02, draft); Service catalog & service levels receives all three marks (scenario "At the scheduled review the training offer is marked to keep, revise or retire"; Marketing & Analytics Enablement 4 and 5).
9. An archived training offer can be read for reference, with no request and no approval, marked "archived: for reference, not for new work", with its retirement date and, where one exists, the offer that replaced it; it is never presented as approved training to take (scenario "An archived training offer can be read for reference"; fourth open register, bss4-053). How long the archive keeps it is not decided (open question 8).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Training is to be delivered and the Marketing and analytics trainer has not approved it | `bss.not-ready.analytics-training-not-approved` | Only approved training is delivered | Takes the release to approval, or uses the last approved training |
| *Proposed.* The Marketing and analytics trainer declines a proposed training release | `bss.declined.analytics-training-release-not-accepted` | The draft does not stand; the last approved release stays | Changes the draft and proposes it again |
| Training is looked for and none is approved for the need | `bss.not-found.no-analytics-training-published` | Nothing is presented as approved training | Asks for training (a training request) |
| An archived training offer is asked for and the archive does not hold it (fourth open register, bss4-053) | `bss.not-found.no-analytics-training-published` | Nothing is presented, archived or current | Asks for training (a training request) if it is still wanted |
| A retired training offer is to be moved to the archive before its 90-day notice period has ended (fifth open register, bss5-039) | `bss.not-ready.notice-period-not-ended` | The training offer is not moved; it stays readable, marked retired, until the period ends | Waits for the notice period to end, then confirms the move |
| *Proposed.* A drafted method is to be taught as a shared method and has not been approved | `bss.not-ready.analytics-method-not-approved` | The draft is not taught as a shared method | Waits for the method's approval, or teaches a published method |
| *Proposed.* A drafted reporting standard is to be taught and has not been published | `bss.not-ready.reporting-standard-not-published` | Only published standards are taught | Waits for the standard to be settled |
| Business Support is asked to produce a team's analysis or market intelligence | `bss.declined.marketing-and-analysis-stay-with-team` | The team still holds the training and the methods | Produces its own with them |
| Business Support is asked to choose a team's goal, measure, baseline or target | `bss.declined.goals-and-targets-stay-with-team` | No goal or target is set by Business Support | Chooses its own with the method |
| Business Support is asked to judge or correct a team's reported numbers | `bss.declined.team-figures-not-judged-or-corrected` | The figures stay with the team | Corrects its own figures; asks for the standard to be clarified if it is unclear |
| *Proposed.* A training request is to be handed from Service request intake to this subdomain as an agreed message | `bss.undecided.service-request-handover-message` | Open: no context-map row carries it | Stops and raises the open question (entry, open question 1) |
| *Proposed.* Training is to be delivered and the Analytics methods steward has not approved its method content | `bss.not-ready.training-method-content-not-approved` | The training is not delivered; the last approved release stays | Takes the method content to the steward for approval |
| A participant's name or other detail about an individual is to be recorded | `bss.not-permitted.named-training-participant` | Only the count per team and session is recorded | Records the count only (Marketing & Analytics Enablement 6) |
| *Proposed.* An outside analytics programme is to be brought in or adapted here | `bss.undecided.outside-programme-for-analytics-training` | No outside programme is taken in | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The Analytics methods steward declines the proposed review marks for the training offer | `bss.declined.analytics-training-review-not-accepted` | The marks do not stand; the last approved offer stays | Changes the marks and proposes them again |
| The review marks are to be proposed and the usage and satisfaction evidence has not been gathered | `bss.not-ready.method-review-evidence-not-gathered` | No mark is proposed | Gathers the evidence, then proposes the marks |

## Rules enforced

- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantees 1, 3, 4 and 5; errors `bss.declined.marketing-and-analysis-stay-with-team`, `bss.declined.goals-and-targets-stay-with-team` and `bss.declined.team-figures-not-judged-or-corrected`.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: the input "Data-use guidance"; how it shows in the training is open.
- Precondition 1 (offered, not a condition) rests on the Business Support context map, design principles 1 and 2 and section 2 (open host service); no policy entry states them yet.
- Guarantee 4 also restates the outcome of `bss:journey/reporting-inconsistency-resolution` (candidate).
- Business Support steward-survey decisions (`decisions-steward-survey.md`): Marketing & Analytics Enablement 6 (guarantee 6) and 7 (precondition 2, guarantee 7); 5 (the output "Review marks").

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
- Cross-domain contracts it relies on: [`business-analytics-methods-training-to-strategy-analytics-methods-training.md`](business-analytics-methods-training-to-strategy-analytics-methods-training.md). The Product Teams row "analytics methods, training" (Product Team map: Business analytics) has no cross-domain contract; this journey does not carry it.

## Open questions

1. The training request from Service request intake has no context-map row (entry, open question 1).
2. Where live help interpreting a team's analysis stops and producing it begins (entry, open question 3).
3. Outside analytics programmes have no context-map row to this subdomain (entry, open question 4).
4. Closed: Management's use of the training sits in Strategy (open register mgmt-086; `FINAL-SET.md`). Reporting standards needed company-wide go to Standards for approval, which is approval and not use.
5. Whether common metric definitions are taught on the row to the Management Team (entry, open question 7).
6. Accessibility of training material, and the rules on using market and customer data in training (entry, open questions 8 and 10).
7. Closed: the review marks cross on the row to Service catalog & service levels (Business Support context map, section 1).
8. Settled (third open register, 10 December 2026): a retired offer stays readable for 90 days after the retirement is approved, then goes to the archive (P-02, bss3-050, earlier bss-106); the offer is reviewed once a year from publication, and earlier if usage reports show no use for six months (P-03, bss3-051); the Analytics methods steward proposes and approves its marks and the trainer supplies the delivery evidence (R-04, bss3-072). Fourth open register: the Analytics methods steward sets the offer's review date, and the trainer contributes the delivery evidence (R-04, bss4-077; precondition 4); `withdraw-retired-training-offer` moves a retired offer to the archive when its notice period ends (bss4-035) and `read-archived-training-offer` reads an archived offer for reference (bss4-053; guarantee 9). Settled in part (fifth open register, 11 December 2026; draft): Records management & retention's retention schedule covers the archive and this subdomain keeps it (bss5-036, A); the archive keeps an offer for one retention period for retired reference material, counted from the date it is withdrawn (The Board, P-15, A). The figure is not yet set. The steward still confirms each move before effect (bss5-038), and a move asked for before the notice period ends is refused (bss5-039).

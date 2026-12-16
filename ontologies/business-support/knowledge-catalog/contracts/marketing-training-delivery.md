---
id: bss:catalog/contract/marketing-training-delivery
status: accepted
steward: bss:role/marketing-analytics-trainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/marketing-training-delivery
graph_nodes: [bss:capability/marketing-training-delivery]
sources: [bss:catalog/capability/marketing-training-delivery, bss:catalog/specification/marketing-training-delivery, bss:catalog/policy/marketing-and-analytics-methods-and-training-only, bss:catalog/contract/marketing-method-library, bss:catalog/contract/external-training-programme-sourcing, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 5), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 7), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 12), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-089), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-02, P-03, R-04), ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-053; R-04, bss4-077)]
---

# Marketing training delivery: capability contract

Promises Product Teams and the Management Team that marketing training in the shared methods is designed, approved and delivered to the team members who asked for it, so that each team runs its own marketing. It sits in Marketing methods & training. Business Support produces no team's marketing and no corporate communications.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Training request | That a team wants marketing training, for which methods, as the team worded it | Marketing (Product Team); Brand & corporate communications (Management Team). *Proposed:* Through Service request intake: Open, no context-map row carries it to this subdomain (entry, open question 1) | no | when training is asked for |
| Published marketing methods and templates | The shared marketing methods to be taught, each approved | Marketing methods & training (`bss:capability/marketing-method-library`, guarantee 1), same subdomain | no | always |
| Method content for the training | What the methods and templates mean, for the training's content, and the steward's approval of that content | Marketing methods steward (`bss:role/marketing-methods-steward`, graph contribution; approval decided, Marketing & Analytics Enablement 7) | no | when training is designed or revised |
| *Proposed.* Shared training approach | How training is designed the same way across people and marketing practice | People-practice training & materials (context map, section 1, "training approach", both ways). Its content is Open (entry, open question 3) | no | Open |
| Outside programme | A marketing programme or materials from a training provider | Training & coaching providers (external party, through an anti-corruption layer; context map, section 3) | no | when an outside programme is adapted (`bss:journey/external-programme-adoption`, stage 3) |
| Delivery evidence for the training offer | What was delivered of the offer since its last review: sessions and the count of participants per team and session; no named participants | Marketing and analytics trainer (`bss:role/marketing-analytics-trainer`; third open register, R-04) | no | at the scheduled review |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Proposed training release | Drafted new or revised marketing training, self-paced or for a live session | Marketing methods steward (method content), then Marketing and analytics trainer (`bss:role/marketing-analytics-trainer`, delivery) | no |
| Approved marketing training | Training whose method content the Marketing methods steward approved and whose delivery the Marketing and analytics trainer approved | Marketing (Product Team); Brand & corporate communications (Management Team) | no |
| Training delivered | That the requesting team's members have received the training, with a count of participants per team and session; no named participants | Held in Marketing methods & training; the requesting team is told its request is met (Marketing & Analytics Enablement 6) | no |
| Review marks | Each training offer marked to keep, to revise or to retire at the library's scheduled review | Service catalog & service levels (Marketing & Analytics Enablement 4 and 5); on the row "review marks (keep, revise, retire)" (Business Support context map, section 1) | no |
| Feedback on how usable the methods are | What the training showed about a method; nothing about an individual | Marketing methods steward, for `bss:capability/marketing-method-library` (graph contribution of the trainer to that capability) | no |
| Archived training offer | A retired offer after its notice period, kept in the archive and readable for reference only, marked "archived: for reference, not for new work" (fourth open register, bss4-035 and bss4-053) | Marketing methods & training (the archive); read by Marketing (Product Team) and Brand & corporate communications (Management Team) | no |

## Preconditions

1. One of the entry's starting events has occurred (entry, "Starts when"). Taking approved training needs no approval; training is offered, never a condition of a team's marketing (Business Support context map, design principles 1 and 2; entry, Exceptions).
2. *Proposed.* For delivery: the Marketing methods steward has approved the training's method content and the Marketing and analytics trainer has approved the release for delivery (scenarios "Approved marketing training is delivered to the requesting team" and "Training whose method content is not approved is not delivered"; graph mode, candidate; Marketing & Analytics Enablement 7).
3. *Proposed.* What is taught as a shared marketing method has been approved and published by Marketing method library (scenario "Only approved shared marketing methods are taught as shared methods"; `bss:catalog/contract/marketing-method-library`, guarantee 2).
4. For a review: the scheduled review point is reached (once a year from the offer's publication, or earlier if usage reports show no use for six months; third open register, P-03, draft; the Marketing methods steward records the review date at publication and brings it forward when usage reports show six months without use, and the trainer contributes the delivery evidence, fourth open register, R-04, bss4-077, draft; scenario "The marketing methods steward sets the training offer's review date"), usage and satisfaction evidence has been gathered and the trainer has supplied the delivery evidence (third open register, R-04) (scenario "At the scheduled review the training offer is marked to keep, revise or retire"; `bss:journey/method-library-review`, stage 2; Marketing & Analytics Enablement 4 and 5).

## Guarantees

1. The requesting team members have received training in the marketing methods they need, and the team's marketing stays its own work (scenario "Approved marketing training is delivered to the requesting team").
2. *Proposed.* Training that is not approved is never delivered; the last approved release stays the one teams take (scenario "Training that is not approved is not delivered").
3. *Proposed.* A draft method that is not approved is never taught as a shared marketing method (scenario "Only approved shared marketing methods are taught as shared methods").
4. Management Team members who have received the training prepare their own corporate communications with the shared methods; the corporate brand and corporate communications stay with the Management Team (scenario "Management Team members are trained and produce their own corporate communications").
5. Business Support produces no team's marketing and no corporate communications; asked to, it declines and the team still holds the training and the methods (scenario "Business Support trains and does not produce the team's marketing").
6. Only a count of participants per team and session is recorded, in Marketing methods & training; no participant is named (scenario "Only a count of participants is recorded"; Marketing & Analytics Enablement 6).
7. *Proposed.* Training whose method content the Marketing methods steward has not approved is never delivered (scenario "Training whose method content is not approved is not delivered"; Marketing & Analytics Enablement 7).
8. Training teaches the corporate brand's usage rules only as advice unless they are approved as a standard (scenario "The corporate brand's usage rules are taught as advice"; Marketing & Analytics Enablement 9).
9. At a scheduled review, once the Marketing methods steward, who proposes and approves the marks for the marketing training offer (third open register, R-04), approves it, the marketing training offer is marked to keep, to revise or to retire; training marked to revise stays available as last approved until a revised release is approved; a retired offer stays readable, marked retired, for 90 days after the retirement is approved, then goes to the archive (third open register, P-02, draft); Service catalog & service levels receives all three marks (scenario "At the scheduled review the training offer is marked to keep, revise or retire"; Marketing & Analytics Enablement 4 and 5).
10. An archived training offer can be read for reference, with no request and no approval, marked "archived: for reference, not for new work", with its retirement date and, where one exists, the offer that replaced it; it is never presented as approved training to take (scenario "An archived training offer can be read for reference"; fourth open register, bss4-053). How long the archive keeps it is not decided (open question 7).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The Marketing methods steward declines the proposed review marks for the training offer | `bss.declined.marketing-training-review-not-accepted` | The marks do not stand; the last approved offer stays | Changes the marks and proposes them again |
| The review marks are to be proposed and the usage and satisfaction evidence has not been gathered | `bss.not-ready.method-review-evidence-not-gathered` | No mark is proposed | Gathers the evidence, then proposes the marks |
| *Proposed.* Training is to be delivered and the Marketing and analytics trainer has not approved it | `bss.not-ready.marketing-training-not-approved` | Only approved training is delivered | Takes the release to approval, or uses the last approved training |
| *Proposed.* The Marketing and analytics trainer declines a proposed training release | `bss.declined.marketing-training-release-not-accepted` | The draft does not stand; the last approved release stays | Changes the draft and proposes it again |
| Training is looked for and none is approved for the need | `bss.not-found.no-marketing-training-published` | Nothing is presented as approved training | Asks for training (a training request) |
| An archived training offer is asked for and the archive does not hold it (fourth open register, bss4-053) | `bss.not-found.no-marketing-training-published` | Nothing is presented, archived or current | Asks for training (a training request) if it is still wanted |
| A retired training offer is to be moved to the archive before its 90-day notice period has ended (fifth open register, bss5-039) | `bss.not-ready.notice-period-not-ended` | The training offer is not moved; it stays readable, marked retired, until the period ends | Waits for the notice period to end, then confirms the move |
| *Proposed.* A drafted method is to be taught as a shared method and has not been approved | `bss.not-ready.marketing-method-not-approved` | The draft is not taught as a shared method | Waits for the method's approval, or teaches a published method |
| Business Support is asked to produce a team's marketing or the Management Team's corporate communications | `bss.declined.marketing-and-analysis-stay-with-team` | The team still holds the training and the methods | Produces its own with them |
| *Proposed.* A training request is to be handed from Service request intake to this subdomain as an agreed message | `bss.undecided.service-request-handover-message` | Open: no context-map row carries it | Stops and raises the open question (entry, open question 1) |
| *Proposed.* Training is to be delivered and the Marketing methods steward has not approved its method content | `bss.not-ready.training-method-content-not-approved` | The training is not delivered; the last approved release stays | Takes the method content to the steward for approval |
| A participant's name or other detail about an individual is to be recorded | `bss.not-permitted.named-training-participant` | Only the count per team and session is recorded | Records the count only (Marketing & Analytics Enablement 6) |
| *Proposed.* An outside programme is to be changed in adaptation and what the provider permits is not known | `bss.undecided.adaptation-rights-in-provider-materials` | The provider's material is not changed on a guess | Stops and raises the open question (entry, open question 6) |
| *Proposed.* An outside training provider cannot deliver a programme | `bss.undecided.outside-training-programme-not-delivered` | Open | Raises the open question (entry, open question 6) |
| *Proposed.* The provider's programme needs facts about the people who take part | `bss.undecided.participant-data-for-outside-programme` | Nothing about an individual is passed on | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantees 1, 4 and 5; error `bss.declined.marketing-and-analysis-stay-with-team`.
- Precondition 1 (offered, not a condition) rests on the Business Support context map, design principles 1 and 2 and section 2 (open host service); no policy entry states them yet.
- Guarantee 4 also restates the Management domain map: the corporate brand and corporate communications sit with the Management Team; product brands stay with Product Teams.
- The anti-corruption layer with Training & coaching providers (context map, section 3): the input "Outside programme".
- Business Support steward-survey decisions (`decisions-steward-survey.md`): Marketing & Analytics Enablement 6 (guarantee 6), 7 (precondition 2, guarantee 7) and 9 (guarantee 8); 5 (the output "Review marks").

## Related capabilities

Edges within `bss:journey/management-team-method-support`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/marketing-training-delivery` | requires | `bss:capability/marketing-method-library` | Precondition 3 holds only because the library approved and published the method (its guarantee 2) |
| `bss:capability/service-request-intake` | precedes | `bss:capability/marketing-training-delivery` | Stage 1 before stage 3. Not `requires`: no context-map row carries the request on (entry, open question 1) |
| `bss:capability/market-and-competitor-research-methods` | precedes | `bss:capability/marketing-training-delivery` | Stage 2 before stage 3; order only. Whether research methods are taught to the Management Team on this row is open (entry, open question 8) |
| `bss:capability/marketing-training-delivery` | parallel_with | `bss:capability/analytics-training-delivery` | Both at stage 3; no source orders them |
| `bss:capability/marketing-training-delivery` | precedes | `mgmt:capability/corporate-communications` | Stage 3 before stage 4. Not `requires`: training is offered, never a condition (precondition 1) |
| `bss:capability/marketing-training-delivery` | precedes | `mgmt:capability/corporate-brand-stewardship` | Stage 3 before stage 4; same reason. The brand stays with the Management Team |

## Links

- Capability entry: [`../capabilities/marketing-training-delivery.md`](../capabilities/marketing-training-delivery.md)
- Specification: [`../specifications/marketing-training-delivery.feature`](../specifications/marketing-training-delivery.feature)
- Rules: [`../policies/marketing-and-analytics-methods-and-training-only.md`](../policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Business Support domain map, Scope decisions, "Marketing and business analytics"; Management domain map, Decisions from review, "Who owns the corporate brand and corporate communications?".
- Cross-domain contracts it relies on: [`marketing-methods-training-to-brand-corporate-communications-marketing-methods-training.md`](marketing-methods-training-to-brand-corporate-communications-marketing-methods-training.md) (Management Team); [`marketing-methods-training-to-marketing-marketing-methods-training.md`](marketing-methods-training-to-marketing-marketing-methods-training.md) (Product Teams).

## Open questions

1. The training request from Service request intake has no context-map row (entry, open question 1).
2. The shared training approach with People-practice training & materials has no content and no capability (entry, open question 3).
3. Accessibility of training material (entry, open question 4).
4. Outside programmes: adaptation rights, failure to deliver, buyer and participant data (entry, open question 6).
5. Whether the new row to Strategy also carries training in market and competitor research methods (entry, open question 8).
6. Closed: the review marks cross on the row to Service catalog & service levels (Business Support context map, section 1).
7. Settled (third open register, 10 December 2026): a retired offer stays readable for 90 days after the retirement is approved, then goes to the archive (P-02, bss3-050); the offer is reviewed once a year from publication, and earlier if usage reports show no use for six months (P-03, bss3-051); the Marketing methods steward proposes and approves its marks and the trainer supplies the delivery evidence (R-04, bss3-072). Fourth open register: the Marketing methods steward sets the offer's review date, and the trainer contributes the delivery evidence (R-04, bss4-077; precondition 4); `withdraw-retired-training-offer` moves a retired offer to the archive when its notice period ends (bss4-035) and `read-archived-training-offer` reads an archived offer for reference (bss4-053; guarantee 10). Settled in part (fifth open register, 11 December 2026; draft): Records management & retention's retention schedule covers the archive and this subdomain keeps it (bss5-036, A); the archive keeps an offer for one retention period for retired reference material, counted from the date it is withdrawn (The Board, P-15, A). The figure is not yet set. The steward still confirms each move before effect (bss5-038), and a move asked for before the notice period ends is refused (bss5-039).

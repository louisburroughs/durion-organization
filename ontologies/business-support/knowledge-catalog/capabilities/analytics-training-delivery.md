---
id: bss:catalog/capability/analytics-training-delivery
status: accepted
steward: bss:role/marketing-analytics-trainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/analytics-training-delivery]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/capability/analytics-method-library
  - bss:catalog/capability/goal-and-measure-setting-methods
  - bss:catalog/capability/reporting-standards-definition
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 7)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-089)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-086)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-02, P-03, R-04)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-053; R-04, bss4-077)
---

# Analytics training delivery

Designs and delivers analytics training so team members can produce and interpret their own analysis to the shared methods and reporting standards. Business Support supplies the training; each team, the Management Team included, produces its own analysis.

## Where it sits

Business analytics methods & training subdomain, Marketing & Analytics Enablement domain, Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Marketing and analytics trainer (`bss:role/marketing-analytics-trainer`), who approves delivery.
- Contributing: Analytics methods steward (`bss:role/analytics-methods-steward`): "Content of the analytics methods and reporting standards taught in the training". The steward approves a training's method content (decided, Marketing & Analytics Enablement 7).
- Recipients, not roles of this capability: the Business analyst (`pt:role/business-analyst`) in Product Teams (graph: Business analytics, "recipient of the training"); in `bss:journey/management-team-method-support` the Management Team members who produce market intelligence and corporate performance measures, among them the Portfolio steward (`mgmt:role/portfolio-steward`, stage 4).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with AI-assisted as a secondary mode. Provider: in-house. Reason given in the graph: AI can build and deliver self-paced training once content is approved; live help interpreting a team's analysis still needs a person.

## Starts when

One of these, each from a journey map (candidates):

- A Product Team or the Management Team asks for analytics training, or a new method or reporting standard calls for it (`bss:journey/analytics-training-cycle`, trigger).
- The Management Team asks for methods or training for market intelligence or performance measurement, and its members are to be trained (`bss:journey/management-team-method-support`, trigger and stage 3).
- A newly joined member whose responsibilities include analysis needs follow-on training (`bss:journey/new-member-method-introduction`, stage 3).
- Analytics methods and data-use guidance have been updated after a data-governance or privacy policy change, and teams need refresher training (`bss:journey/data-policy-change-update`, stage 4).
- A reporting standard has been clarified after teams reported the same measure differently, and the teams concerned are helped to report to it (`bss:journey/reporting-inconsistency-resolution`, stage 4).
- An outside analytics training programme has been contracted and is to be adapted to Durion's methods (`bss:journey/external-programme-adoption`, stage 3).
- The library's scheduled review point is reached and the training offer is reviewed (`bss:journey/method-library-review`, stage 2; decided, Marketing & Analytics Enablement 5). The marks are proposed and approved by operations of the tool design (open register bss-089).

## Ends when

The requesting team members have received training in the analytics methods and reporting standards they need (`bss:journey/analytics-training-cycle`, outcome). In `bss:journey/management-team-method-support` the Management Team has the training it needs and produces its own analysis (journey outcome); the use itself is stage 4 and is the Management Team's.

## Exceptions

Settled by recorded text:

- Business Support is asked, in or after a training, to produce a team's analysis or market intelligence, or to choose its goals, measures or targets: it declines; the training stays a training ([Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md)).
- Helping teams report to a clarified standard does not judge or correct their numbers (`bss:journey/reporting-inconsistency-resolution`, outcome).
- Training is a service the team asks for, not a condition of its own analysis (Business Support context map, design principles 1 and 2; section 2, open host service).

Settled by decision (Business Support, `decisions-steward-survey.md`):

- **What is recorded about participants** (Marketing & Analytics Enablement 6): only a count of participants per team and session, held in Business analytics methods & training; no named participants.
- **Who approves** (Marketing & Analytics Enablement 7): the Analytics methods steward approves a training's method content; the Marketing and analytics trainer approves delivery.
- **Review** (Marketing & Analytics Enablement 5): the training offer is reviewed by this capability at the library's scheduled review.
- **Review point, notice period and who marks** (third open register, P-02, P-03 and R-04; draft): the offer is reviewed once a year from its publication, and earlier if usage reports show no use for six months; a retired offer stays readable, marked retired, for 90 days after the retirement is approved, then goes to the archive; the Analytics methods steward proposes and approves the keep, revise or retire mark, and the Marketing and analytics trainer supplies the delivery evidence.
- **Who sets the review date** (fourth open register, R-04, bss4-077; draft): the Analytics methods steward records the offer's yearly review date at publication and brings it forward when usage reports show six months without use; the Marketing and analytics trainer contributes the delivery evidence.
- **The archive** (fourth open register, bss4-035 and bss4-053; draft): when the notice period ends, the retired offer is moved to the archive; an archived offer can still be read for reference, with no request and no approval, marked "archived: for reference, not for new work", with its retirement date and, where one exists, the offer that replaced it. How long the archive keeps it: one retention period from withdrawal, set by the retention schedule for reference material; the figure is not yet set (fifth open register, bss5-036 A, P-15 A; open question below).

Resting on the graph's mode (candidate):

- Training material that the Marketing and analytics trainer has not approved is not delivered; the last approved release stays the one teams take.
- A shared analytics method, or a reporting standard, that is not approved or published is not taught as shared (analytics method library contract, guarantee 2; reporting standards definition contract).

Not settled; each is an open question:

- Where live help interpreting a team's analysis stops and producing the team's analysis begins.
- Bringing in an outside analytics programme: no context-map row links Training & coaching providers to this subdomain.

## Rules it depends on

- [Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft). Its `graph_nodes` do not yet list this capability.
- Business Support context map, design principles 1 and 2, and section 2, "Marketing & Analytics Enablement → Product Teams and Management Team", open host service. No catalog entry states the principles yet.
- [Privacy requirements published once for every team](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): refresher training after a policy change follows the published requirements (`bss:journey/data-policy-change-update`). How they show in the training is open.

## Used by

- `bss:journey/analytics-training-cycle`, stages 2 ("Design of the training") and 3 ("Delivery of the training").
- `bss:journey/management-team-method-support`, stage 3, "Training for Management Team members".
- `bss:journey/new-member-method-introduction`, stage 3, "Follow-on training where needed".
- `bss:journey/data-policy-change-update`, stage 4, "Notice to teams and refresher training".
- `bss:journey/reporting-inconsistency-resolution`, stage 4, "Help for the teams to report to the clarified standard".
- `bss:journey/external-programme-adoption`, stage 3, "Adaptation of the programme to Durion's methods".
- `bss:journey/method-library-review`, stage 2, "Review of methods, templates, standards and training".

## Specification

[`../specifications/analytics-training-delivery.feature`](../specifications/analytics-training-delivery.feature)

## Contract

[`../contracts/analytics-training-delivery.md`](../contracts/analytics-training-delivery.md) (draft). Cross-domain: [`../contracts/business-analytics-methods-training-to-strategy-analytics-methods-training.md`](../contracts/business-analytics-methods-training-to-strategy-analytics-methods-training.md), whose training row is still marked Open (its open question 3).

## Open questions

1. How a training request reaches this subdomain from Service request intake: no context-map row carries it (`bss:journey/management-team-method-support` and `bss:journey/analytics-training-cycle`, stage 1).
2. Settled (Marketing & Analytics Enablement 7): the Analytics methods steward approves the method content; the trainer approves delivery.
3. Where live help interpreting a team's analysis stops and producing it begins is not defined beyond the scope decision (policy open question; gap in `bss:journey/method-application-help`, stage 2).
4. The context map links Training & coaching providers to Marketing methods & training and not to this subdomain, while `bss:journey/external-programme-adoption`, stage 3, adapts outside analytics programmes here. Whether the domain's shared model covers it, or a row is needed, is open.
5. Settled (Marketing & Analytics Enablement 6): only a count of participants per team and session is recorded, in Business analytics methods & training; it is not personal data.
6. Closed: the Management subdomain that uses analytics training is Strategy (open register mgmt-086).
7. Whether common metric definitions are taught on the row to the Management Team: the rows name methods and training only.
8. Accessibility requirements for training material are not set out for this domain. The law that may apply (US federal and the states involved, not listed; then Canada) has no source in the RAG.
9. No Business Support capability reviews whether the training was useful (gap in `bss:journey/analytics-training-cycle`, stage 4).
10. Analytics training for Management Team members may touch market and customer data, personal data among it; the rules for using it (US federal and the states involved; then Canada) have no source in the RAG.
11. How long the archive keeps a retired training offer. Settled in part (fifth open register; draft): Records management & retention's retention schedule covers the archive, and the archive sits in this subdomain, where the rule is carried out (bss5-036, A). The archive keeps a retired training offer for one retention period for retired reference material, counted from the date the training offer is withdrawn: the period the retention schedule sets for reference material (The Board, P-15, A, 11 December 2026). The figure is not yet set; P-15 leaves it to The Board.

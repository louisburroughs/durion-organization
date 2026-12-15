---
id: bss:catalog/capability/marketing-training-delivery
status: accepted
steward: bss:role/marketing-analytics-trainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/marketing-training-delivery]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/capability/marketing-method-library
  - bss:catalog/capability/market-and-competitor-research-methods
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 12)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-089)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-02, P-03, R-04)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-053; R-04, bss4-077)
---

# Marketing training delivery

Designs and delivers marketing training for teams, in-house or through external training providers, so that team members can run their own team's marketing with the shared methods. Business Support supplies the training; each team, the Management Team included, does its own marketing.

## Where it sits

Marketing methods & training subdomain, Marketing & Analytics Enablement domain, Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Marketing and analytics trainer (`bss:role/marketing-analytics-trainer`), who approves delivery.
- Contributing: Marketing methods steward (`bss:role/marketing-methods-steward`): "Content of the marketing methods and templates taught in the training". The steward approves a training's method content (decided, Marketing & Analytics Enablement 7).
- Also named in the journey maps: the People-practice trainer (`bss:role/people-practice-trainer`) at the design of the training (`bss:journey/marketing-training-cycle`, stage 2), because the graph relates this capability to People-practice training & materials for "the shared training approach".
- Recipients, not roles of this capability: the Product marketer (`pt:role/product-marketer`) in Product Teams (graph: Marketing, "recipient of the training"); in `bss:journey/management-team-method-support` the Management Team members who produce corporate communications, among them the Brand and communications steward (`mgmt:role/brand-communications-steward`, stages 1 and 4).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with AI-assisted as a secondary mode. Provider: in-house. Reason given in the graph: AI can build and deliver self-paced training once content is approved; live sessions and choosing outside trainers still need a person.

## Starts when

One of these, each from a journey map (candidates):

- A Product Team or the Management Team asks for marketing training, or a new or changed method calls for it (`bss:journey/marketing-training-cycle`, trigger).
- The Management Team asks for methods, templates or training for its corporate communications, and its members are to be trained (`bss:journey/management-team-method-support`, trigger and stage 3).
- A newly joined member whose responsibilities include marketing needs follow-on training after the introduction to the library (`bss:journey/new-member-method-introduction`, stage 3).
- Methods and templates have been updated after an outside change in advertising, consent or privacy rules, and teams need refresher training (`bss:journey/marketing-rule-change-update`, stage 4).
- An outside marketing training programme has been contracted and is to be adapted to Durion's methods (`bss:journey/external-programme-adoption`, stage 3).
- The library's scheduled review point is reached and the training offer is reviewed (`bss:journey/method-library-review`, stage 2; decided, Marketing & Analytics Enablement 5).

## Ends when

The requesting team members have received training in the marketing methods they need (`bss:journey/marketing-training-cycle`, outcome). In `bss:journey/management-team-method-support` the Management Team has the training it needs and produces its own communications (journey outcome); the use itself is stage 4 and is the Management Team's.

## Exceptions

Settled by recorded text:

- Business Support is asked, in or after a training, to produce a team's marketing or the Management Team's corporate communications: it declines; the training stays a training ([Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md)). The corporate brand and corporate communications stay with the Management Team, product brands with Product Teams (Management domain map, Decisions from review); training moves neither.
- Training is a service the team asks for, not a condition of its own marketing (Business Support context map, design principles 1 and 2; section 2, open host service).

Settled by decision (Business Support, `decisions-steward-survey.md`):

- **What is recorded about participants** (Marketing & Analytics Enablement 6): only a count of participants per team and session, held in Marketing methods & training; no named participants.
- **Who approves** (Marketing & Analytics Enablement 7): the Marketing methods steward approves a training's method content; the Marketing and analytics trainer approves delivery.
- **Corporate brand rules** (Marketing & Analytics Enablement 9): training teaches them as advice unless approved as a standard. Needs agreement from `mgmt-strategy-governance`.
- **Review** (Marketing & Analytics Enablement 5): the training offer is reviewed by this capability at the library's scheduled review.
- **Review point, notice period and who marks** (third open register, P-02, P-03 and R-04; draft): the offer is reviewed once a year from its publication, and earlier if usage reports show no use for six months; a retired offer stays readable, marked retired, for 90 days after the retirement is approved, then goes to the archive; the Marketing methods steward proposes and approves the keep, revise or retire mark, and the Marketing and analytics trainer supplies the delivery evidence.
- **Who sets the review date** (fourth open register, R-04, bss4-077; draft): the Marketing methods steward records the offer's yearly review date at publication and brings it forward when usage reports show six months without use; the Marketing and analytics trainer contributes the delivery evidence.
- **The archive** (fourth open register, bss4-035 and bss4-053; draft): when the notice period ends, the retired offer is moved to the archive; an archived offer can still be read for reference, with no request and no approval, marked "archived: for reference, not for new work", with its retirement date and, where one exists, the offer that replaced it. How long the archive keeps it: one retention period from withdrawal, set by the retention schedule for reference material; the figure is not yet set (fifth open register, bss5-036 A, P-15 A; open question below).

Resting on the graph's mode (candidate):

- Training material that the Marketing and analytics trainer has not approved is not delivered; the last approved release stays the one teams take.
- A shared marketing method that is not approved is not taught as a shared method (marketing method library contract, guarantee 2).

Not settled; each is an open question:

- An outside training provider cannot deliver a programme.
- What may be changed in an outside provider's programme when it is adapted.

## Rules it depends on

- [Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft). Its `graph_nodes` do not yet list this capability.
- Business Support context map, design principles 1 and 2 ("Product Teams are customers", "Enable, don't gate"), and section 2, "Marketing & Analytics Enablement → Product Teams and Management Team", open host service. No catalog entry states the principles yet.
- Business Support context map, section 3: Training & coaching providers connect to Marketing methods & training through an anti-corruption layer (external programmes, two-way).
- No rule on the accessibility of training material is recorded (gap in `bss:journey/marketing-training-cycle`, stage 2).

## Used by

- `bss:journey/marketing-training-cycle`, stages 2 ("Design of the training") and 3 ("Delivery of the training").
- `bss:journey/management-team-method-support`, stage 3, "Training for Management Team members".
- `bss:journey/new-member-method-introduction`, stage 3, "Follow-on training where needed".
- `bss:journey/marketing-rule-change-update`, stage 4, "Notice to teams and refresher training".
- `bss:journey/external-programme-adoption`, stage 3, "Adaptation of the programme to Durion's methods".
- `bss:journey/method-library-review`, stage 2, "Review of methods, templates, standards and training".

## Specification

[`../specifications/marketing-training-delivery.feature`](../specifications/marketing-training-delivery.feature)

## Contract

[`../contracts/marketing-training-delivery.md`](../contracts/marketing-training-delivery.md) (draft). Cross-domain: [`../contracts/marketing-methods-training-to-brand-corporate-communications-marketing-methods-training.md`](../contracts/marketing-methods-training-to-brand-corporate-communications-marketing-methods-training.md) (draft).

## Open questions

1. How a training request reaches this subdomain from Service request intake: no context-map row carries it (`bss:journey/management-team-method-support` and `bss:journey/marketing-training-cycle`, stage 1).
2. Settled (Marketing & Analytics Enablement 7): the Marketing methods steward approves the method content; the trainer approves delivery.
3. The shared training approach with People-practice training & materials (context map, section 1, "training approach", both ways) is not named by any capability, and its content is not recorded (gap in `bss:journey/marketing-training-cycle`, stage 2).
4. Accessibility requirements for training material are not set out (same gap). The law that may apply (US federal and the states involved, not listed; then Canada) has no source in the RAG.
5. Settled (Marketing & Analytics Enablement 6): only a count of participants per team and session is recorded, in Marketing methods & training; it is not personal data.
6. An outside programme: what the provider permits Durion to change, what happens if the provider cannot deliver, who buys it and what may pass to the provider about participants are open on `bss:capability/external-training-programme-sourcing` and are not settled here.
7. Settled (Marketing & Analytics Enablement 9): the corporate brand's usage rules are taught as advice unless approved as a standard.
8. Market and competitor research methods serve the Management Team's Strategy, with a new context-map row to Strategy (decided, Marketing & Analytics Enablement 12). Whether that row also carries training in those methods is not stated.
9. No Business Support capability reviews whether the training was useful (gap in `bss:journey/marketing-training-cycle`, stage 4).
10. How a team using a changed template is reached with refresher training is not set out.
11. How long the archive keeps a retired training offer. Settled in part (fifth open register; draft): Records management & retention's retention schedule covers the archive, and the archive sits in this subdomain, where the rule is carried out (bss5-036, A). The archive keeps a retired training offer for one retention period for retired reference material, counted from the date the training offer is withdrawn: the period the retention schedule sets for reference material (The Board, P-15, A, 11 December 2026). The figure is not yet set; P-15 leaves it to The Board.

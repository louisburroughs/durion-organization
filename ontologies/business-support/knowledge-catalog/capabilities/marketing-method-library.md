---
id: bss:catalog/capability/marketing-method-library
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/marketing-method-library]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 13)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 15)
---

# Marketing method library

Publishes and maintains the shared marketing methods that Product Teams and the Management Team use to run their own marketing. Business Support supplies the methods; each team runs its own marketing with them.

## Where it sits

Marketing methods & training subdomain, Marketing & Analytics Enablement domain, Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

Candidates from the graph; none is agreed.

- Accountable: Marketing methods steward (`bss:role/marketing-methods-steward`).
- Contributing: Marketing and analytics trainer (`bss:role/marketing-analytics-trainer`): feedback from training sessions on how usable the methods are. The same role takes part in the review of the library (`bss:journey/method-library-review`, stage 2).
- Users, not roles of this capability: in Product Team journeys the Product marketer (`pt:role/product-marketer`) and the Business analyst use the methods (journey "Running a marketing campaign", stage 2); in `mgmt:journey/corporate-brand-change`, stage 2, the Brand and communications steward (`mgmt:role/brand-communications-steward`) uses them.

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can draft and maintain method documents from sources; a role holder approves each method before teams rely on it.

## Starts when

One of these, each from a journey map (candidates):

- A Product Team or the Management Team asks for a marketing method the library lacks, or one in use no longer fits (`bss:journey/marketing-method-lifecycle`, trigger and stage 2).
- The domain's scheduled review point is reached and the library's methods are reviewed with usage and satisfaction evidence (`bss:journey/method-library-review`, trigger and stage 2).
- A team shares a practice that is to become a shared method (`bss:journey/team-practice-harvest`, stages 2 and 4).
- A new team member is introduced to the library, or a team asks for help applying a method (`bss:journey/new-member-method-introduction`, stage 2; `bss:journey/method-application-help`, stage 2).
- The Management Team asks for methods for its corporate communications, or a corporate brand change is designed (`bss:journey/management-team-method-support`, stage 2; `mgmt:journey/corporate-brand-change`, stage 2).
- A team picks up a published method for its own marketing, for example to plan a campaign (Product Team journey "Running a marketing campaign", stage 2).

## Ends when

A marketing method is published in the shared library and kept current, and the teams that want it hold it and run their own marketing with it (`bss:journey/marketing-method-lifecycle`, outcome). At a scheduled review, each method has been marked to keep, revise or retire, and Service catalog & service levels receives all three marks (`bss:journey/method-library-review`, outcome; decided, Marketing & Analytics Enablement 4). A method marked to retire stays readable, marked retired, for a notice period, so that teams can move off it. Templates and training are reviewed at the same stage by their own capabilities, Marketing template provision and the two training deliveries (decided, Marketing & Analytics Enablement 5).

## Exceptions

Settled by recorded text:

- Business Support is asked to run a team's marketing or the Management Team's corporate communications: it declines; the team still holds the methods and runs its own marketing ([Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md)). The corporate brand and corporate communications stay with the Management Team and product brands with Product Teams (Management domain map); supplying a method moves neither.

Settled by decision (Business Support, `decisions-steward-survey.md`):

- **Check before publication** (Marketing & Analytics Enablement 1): a new or changed method is published only after its advertising, consent and privacy check (Marketing compliance guidance) has passed; an unchecked or failed method is not published, and what was last published stays.
- **A rule built into a published method changes** (Marketing & Analytics Enablement 3): the method stays available, flagged as carrying a superseded constraint, until a revised release is approved; teams are told, and each team re-checks its own material. A legal obligation binds the team directly, not through the method.
- **Retirement** (Marketing & Analytics Enablement 4): a scheduled review may mark a method to keep, revise or retire. A retired method stays readable, marked retired, for a notice period; Service catalog & service levels receives all three marks.
- **Corporate brand rules** (Marketing & Analytics Enablement 9): a method may carry the corporate brand's usage rules as advice; they bind a method only if approved as a standard. Product marketing passes no disclosure gate. Needs agreement from `mgmt-strategy-governance`.
- **A legal question raised while helping a team apply a method** (Marketing & Analytics Enablement 15): the Marketing methods steward refers it to Legal (Regulatory & compliance advisory); the alternatives go to the team subdomain that asked; if no compliant path is found, the team decides with Legal's advice on record, and legal obligations still bind.

Resting on the graph's mode (candidate):

- A drafted or revised method has not been approved by the Marketing methods steward: it is not published, and the last approved release of a method stays the published one.
- A method marked at review to be revised stays published as last approved until a revised release is approved (Proposed: same rule as above, applied to the review).

Not settled; each is an open question:

- How long the notice period for a retired method is.
- A team's own practice that is product-specific or competitively sensitive is offered for the library.
- A draft method is to be tried with a team before it is published.

## Rules it depends on

- [Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft). Its `graph_nodes` do not yet list this capability.
- [Privacy requirements published once for every team](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): `bss:journey/marketing-method-lifecycle`, stage 3, builds advertising, consent and privacy constraints into a method before it is published (stage 5). Publication waits for that check to pass (Marketing & Analytics Enablement 1).
- Business Support context map, design principles 1 and 2 ("Product Teams are customers", "Enable, don't gate"), and section 2, "Marketing & Analytics Enablement → Product Teams and Management Team", open host service: a team needs no approval to use a published method. No catalog entry states the principles yet.

## Used by

- `bss:journey/marketing-method-lifecycle`, stages 2, 5 and 7.
- `bss:journey/method-library-review`, stage 2, "Review of methods, templates, standards and training".
- `bss:journey/new-member-method-introduction`, stage 2.
- `bss:journey/method-application-help`, stage 2.
- `bss:journey/team-practice-harvest`, stages 2 and 4.
- `bss:journey/management-team-method-support`, stage 2.
- `mgmt:journey/corporate-brand-change`, stage 2, "Design of the change".
- `pt:journey/marketing-campaign`, stage 2, "Campaign planning".

## Specification

[`../specifications/marketing-method-library.feature`](../specifications/marketing-method-library.feature)

## Contract

[`../contracts/marketing-method-library.md`](../contracts/marketing-method-library.md) (draft)

## Open questions

1. Retirement: no capability covers versioning, deprecation notice or retirement of a method, and how teams still using a retired method or template are told is open (gap in `bss:journey/marketing-method-lifecycle`, stage 7). Who in Business Support decides to retire a method is a role question not yet agreed (gap in `bss:journey/method-library-review`, stage 2). No scenario was written for retirement.
2. Stage 2 of `bss:journey/method-library-review` reviews "methods, templates, standards and training", but the stage uses no capability for templates (Marketing template provision) or for training (Marketing training delivery). Whether this capability reviews templates and training, or those capabilities belong in the stage, is not recorded.
3. The usage and satisfaction evidence the review uses comes from Service usage & demand reporting (stage 1), and the review's result is to be reflected in the service catalog (stage 4). No context-map row carries either between Service Management and Marketing methods & training.
4. How far methods and templates carry the corporate brand's usage rules is not decided (gap in `bss:journey/marketing-method-lifecycle`, stage 4; needs agreement from `mgmt-strategy-governance`).
5. Whether a method must pass the advertising, consent and privacy stage before it is published, or only may: the journey orders stage 3 before stage 5, the journey is a candidate and no rule states the order. The law it would carry (advertising and marketing-consent law, US federal and state first, then Canada) has no source in the RAG.
6. How a method need reaches this subdomain from Service request intake, and how a published method is listed in the service catalog: both cross to Service Management and no context-map row carries either (`bss:journey/marketing-method-lifecycle`, stages 1 and 5).
7. Whether a team's practice that is product-specific or competitively sensitive may be shared (gap in `bss:journey/team-practice-harvest`, stage 2).
8. How a draft method is tried with a team before publication is not described (gap in `bss:journey/marketing-method-lifecycle`, stage 2).
9. Where this library ends and Marketing template provision and Market and competitor research methods begin: the lifecycle names all three at drafting and only this library at publication.
10. Whether the Technical Team, or Business Support's own domains, use the library: no context-map row carries marketing methods to the Technical Team.
11. What the scheduled review point is (how often, set by whom) is not recorded.
12. Which published practice the methods are drafted from is not recorded, and the RAG holds no source for marketing methods.

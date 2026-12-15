---
id: bss:catalog/capability/marketing-method-library
status: accepted
steward: bss:role/marketing-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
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
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-02, P-03, R-04)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-053; R-04, bss4-077)
---

# Marketing method library

Publishes and maintains the shared marketing methods that Product Teams and the Management Team use to run their own marketing. Business Support supplies the methods; each team runs its own marketing with them.

## Where it sits

Marketing methods & training subdomain, Marketing & Analytics Enablement domain, Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Marketing methods steward (`bss:role/marketing-methods-steward`).
- Contributing: Marketing and analytics trainer (`bss:role/marketing-analytics-trainer`): feedback from training sessions on how usable the methods are. The same role takes part in the review of the library (`bss:journey/method-library-review`, stage 2).
- Users, not roles of this capability: in Product Team journeys the Product marketer (`pt:role/product-marketer`) and the Business analyst use the methods (journey "Running a marketing campaign", stage 2); in `mgmt:journey/corporate-brand-change`, stage 2, the Brand and communications steward (`mgmt:role/brand-communications-steward`) uses them.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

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
- **Notice period** (third open register, P-02, bss3-050; draft): a retired method stays readable, marked retired, for 90 days after the retirement is approved, then goes to the archive.
- **Review point** (third open register, P-03, bss3-051; draft): each method is reviewed once a year from its publication, and earlier if usage reports show no use for six months.
- **Who marks** (third open register, R-04, bss3-072): the Marketing methods steward proposes and approves the keep, revise or retire mark for marketing methods.
- **Who sets the review date** (fourth open register, R-04, bss4-077; draft): the Marketing methods steward records each method's yearly review date at publication and brings it forward when usage reports show six months without use.
- **The archive** (fourth open register, bss4-035 and bss4-053; draft): when the notice period ends, the retired method is moved to the archive; an archived method can still be read for reference, with no request and no approval, marked "archived: for reference, not for new work", with its retirement date and, where one exists, the method that replaced it. How long the archive keeps it: one retention period from withdrawal, set by the retention schedule for reference material; the figure is not yet set (fifth open register, bss5-036 A, P-15 A; open question below).
- **Corporate brand rules** (Marketing & Analytics Enablement 9): a method may carry the corporate brand's usage rules as advice; they bind a method only if approved as a standard. Product marketing passes no disclosure gate. Needs agreement from `mgmt-strategy-governance`.
- **A legal question raised while helping a team apply a method** (Marketing & Analytics Enablement 15): the Marketing methods steward refers it to Legal (Regulatory & compliance advisory); the alternatives go to the team subdomain that asked; if no compliant path is found, the team decides with Legal's advice on record, and legal obligations still bind.

Resting on the graph's mode (candidate):

- A drafted or revised method has not been approved by the Marketing methods steward: it is not published, and the last approved release of a method stays the published one.
- A method marked at review to be revised stays published as last approved until a revised release is approved (Proposed: same rule as above, applied to the review).

Not settled; each is an open question:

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

1. Settled (third open register, 10 December 2026): the notice period is 90 days after the retirement is approved, then the archive (P-02, bss3-050), and the Marketing methods steward marks a marketing method to retire (R-04, bss3-072).
2. Settled (Marketing & Analytics Enablement 5): templates and training are reviewed at stage 2 of `bss:journey/method-library-review` by Marketing template provision and the training deliveries.
3. The usage and satisfaction evidence the review uses comes from Service usage & demand reporting (stage 1), and the review's marks go to Service catalog & service levels (decided, Marketing & Analytics Enablement 4). Both cross on the rows Service usage & demand reporting -> Marketing methods & training and Marketing methods & training -> Service catalog & service levels (BSS context map, section 1). Service level definition for the method offer waits for an approved review; a declined or pending review keeps the last published level (decided, Marketing & Analytics Enablement 13; carried in Service Management's files).
4. Settled (Marketing & Analytics Enablement 9): the corporate brand's usage rules are advice for the methods unless approved as a standard. Needs agreement from `mgmt-strategy-governance`.
5. Settled (Marketing & Analytics Enablement 1): a method is published only after its check passes. The law the check carries (advertising and marketing-consent law, US federal and state first, then Canada) has one research note in the RAG at federal level only (`bss:rag/research-note-marketing-and-consent`); no state or province is checked (E-01).
6. How a method need reaches this subdomain from Service request intake, and how a published method is listed in the service catalog: both cross to Service Management and no context-map row carries either (`bss:journey/marketing-method-lifecycle`, stages 1 and 5).
7. Whether a team's practice that is product-specific or competitively sensitive may be shared (gap in `bss:journey/team-practice-harvest`, stage 2).
8. How a draft method is tried with a team before publication is not described (gap in `bss:journey/marketing-method-lifecycle`, stage 2).
9. Where this library ends and Marketing template provision and Market and competitor research methods begin: the lifecycle names all three at drafting and only this library at publication.
10. Whether the Technical Team, or Business Support's own domains, use the library: no context-map row carries marketing methods to the Technical Team.
11. Settled (third open register, P-03, bss3-051; fourth open register, R-04, bss4-077): the review point is once a year from publication, and earlier if usage reports show no use for six months; the Marketing methods steward sets the review date.
12. Which published practice the methods are drafted from is not recorded, and the RAG holds no source for marketing methods.
13. How long the archive keeps a retired method. Settled in part (fifth open register; draft): Records management & retention's retention schedule covers the archive, and the archive sits in this subdomain, where the rule is carried out (bss5-036, A). The archive keeps a retired method for one retention period for retired reference material, counted from the date the method is withdrawn: the period the retention schedule sets for reference material (The Board, P-15, A, 11 December 2026). The figure is not yet set; P-15 leaves it to The Board.

---
id: bss:catalog/capability/analytics-method-library
status: accepted
steward: bss:role/analytics-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/analytics-method-library]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 13)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 15)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-089)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-086)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-02, P-03, R-04)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-053; R-04, bss4-077)
---

# Analytics method library

Publishes and maintains the shared analytics methods that Product Teams and the Management Team use to produce their own analysis. Business Support supplies the methods; each team produces its own analysis with them.

## Where it sits

Business analytics methods & training subdomain, Marketing & Analytics Enablement domain, Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Analytics methods steward (`bss:role/analytics-methods-steward`).
- Contributing: Marketing and analytics trainer (`bss:role/marketing-analytics-trainer`): feedback from training sessions on how usable the methods are.
- In `mgmt:journey/corporate-strategy-cycle`, stage 1, the Management Team's Portfolio steward and Chief executive officer use the published methods for their own gathering of market intelligence. In the Product Team journeys the Business analyst uses them.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can draft and maintain analytics methods; a role holder approves each because teams' analysis depends on their soundness.

## Starts when

One of these, each from a journey map (candidates):

- A Product Team or the Management Team asks for an analytics method the library lacks, or a method in use no longer fits (`bss:journey/analytics-method-lifecycle`, trigger).
- A changed data-governance, classification or privacy requirement touches a published method (`bss:journey/data-policy-change-update`, stage 3).
- A reporting standard is to be published (`bss:journey/reporting-standard-lifecycle`, stage 5).
- A team shares a practice that is to become a shared method (`bss:journey/team-practice-harvest`, stages 2 and 4).
- The scheduled review point of the library is reached (`bss:journey/method-library-review`, stage 2).
- A team picks up a published method for its own analysis. In `mgmt:journey/corporate-strategy-cycle`, stage 1, that is the Management Team gathering its own market intelligence.

## Ends when

A shared analytics method is published in the shared library and kept current, and the teams that want it hold it and use it themselves (`bss:journey/analytics-method-lifecycle`, outcome). At a scheduled review each method is marked to keep, revise or retire; a retired method stays readable, marked retired, for a notice period; Service catalog & service levels receives all three marks (decided, Marketing & Analytics Enablement 4).

## Exceptions

Settled by recorded text:

- Business Support is asked to produce a team's analysis, or in the strategy cycle to gather the Management Team's market intelligence: it declines; the team still holds the methods and produces its own analysis ([Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md)).

Settled by decision (Business Support, `decisions-steward-survey.md`):

- **Check before publication** (Marketing & Analytics Enablement 1): a new or changed method is published only after its data-use check (Analytics data-use guidance) passes; an unchecked or failed method is not published.
- **Revision and retirement** (Marketing & Analytics Enablement 4): a scheduled review may mark a method to keep, revise or retire; a method marked to revise stays published as last approved until a revised release is approved; a retired method stays readable, marked retired, for a notice period.
- **Notice period** (third open register, P-02, bss3-050; draft): a retired method stays readable, marked retired, for 90 days after the retirement is approved, then goes to the archive.
- **Review point** (third open register, P-03, bss3-051; draft): each method is reviewed once a year from its publication, and earlier if usage reports show no use for six months.
- **Who marks** (third open register, R-04, bss3-072): the Analytics methods steward proposes and approves the keep, revise or retire mark for analytics methods.
- **Who sets the review date** (fourth open register, R-04, bss4-077; draft): the Analytics methods steward records each method's yearly review date at publication and brings it forward when usage reports show six months without use.
- **The archive** (fourth open register, bss4-035 and bss4-053; draft): when the notice period ends, the retired method is moved to the archive; an archived method can still be read for reference, with no request and no approval, marked "archived: for reference, not for new work", with its retirement date and, where one exists, the method that replaced it. How long the archive keeps it: one retention period from withdrawal, set by the retention schedule for reference material; the figure is not yet set (fifth open register, bss5-036 A, P-15 A; open question below).
- **A legal question raised while helping a team apply a method** (Marketing & Analytics Enablement 15): the Analytics methods steward refers it to Legal (Regulatory & compliance advisory); the alternatives go to the team subdomain that asked; if no compliant path is found, the team decides with Legal's advice on record, and legal obligations still bind.

Resting on the graph's mode (candidate):

- A drafted method has not been approved by the Analytics methods steward: it is not published, and the last approved release of a method stays the published one.

Not settled; each is an open question:

- A team's own practice that is product-specific or competitively sensitive is offered for the library.
- A draft method is to be tried with a team before it is published.

## Rules it depends on

- [Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft).
- [Privacy requirements published once for every team](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): a method that touches personal data is checked against the published privacy requirements (`bss:journey/analytics-method-lifecycle`, stage 3), and publication waits for the check to pass (Marketing & Analytics Enablement 1).
- Business Support context map, design principles 1 and 2 ("Product Teams are customers", "Enable, don't gate"): a team needs no approval to use a published method. No catalog entry states the principles yet.

## Used by

- `mgmt:journey/corporate-strategy-cycle`, stage 1, "Gathering of market intelligence".
- `bss:journey/analytics-method-lifecycle`, stages 2, 4 and 6.
- `bss:journey/reporting-standard-lifecycle`, stage 5.
- `bss:journey/new-member-method-introduction`, stage 2.
- `bss:journey/method-application-help`, stage 2.
- `bss:journey/data-policy-change-update`, stage 3.
- `bss:journey/team-practice-harvest`, stages 2 and 4.
- `bss:journey/method-library-review`, stage 2.
- `bss:journey/management-team-method-support`, stage 2.
- Product Team journey map: "Setting sales and marketing goals", stage 1, "Preparation of baselines".

## Specification

[`../specifications/analytics-method-library.feature`](../specifications/analytics-method-library.feature)

## Contract

[`../contracts/analytics-method-library.md`](../contracts/analytics-method-library.md) (draft)

## Open questions

1. Closed: Management's use of Business Support's analytics methods sits in Strategy, as the context map shows; reporting standards needed company-wide go to Standards for approval, which is approval and not use (open register mgmt-086).
2. Settled (third open register, 10 December 2026): the notice period is 90 days after the retirement is approved, then the archive (P-02, bss3-050); the review point is yearly, early if unused for six months (P-03, bss3-051); the Analytics methods steward marks an analytics method to retire (R-04, bss3-072). The review marks are proposed and approved by operations of the tool design (open register bss-089). The Analytics methods steward sets the review date (fourth open register, R-04, bss4-077).
3. Settled (Marketing & Analytics Enablement 1): a method must pass the data-use check (stage 3) before it is published (stage 4).
4. How a method need reaches this subdomain from Service request intake, and how a published method reaches the service catalog: no context-map row carries either (the review marks cross on the row to Service catalog & service levels, BSS context map, section 1) (`bss:journey/analytics-method-lifecycle`, stages 1 and 4). Service level definition for the method offer waits for an approved review (decided, Marketing & Analytics Enablement 13; carried in Service Management's files).
5. Whether a team's practice that is product-specific or competitively sensitive may be shared (gap in `bss:journey/team-practice-harvest`, stage 2).
6. How a draft method is tried with a team before publication is not described.
7. Where help with applying a method stops and doing the team's analysis begins (gap in `bss:journey/method-application-help`, stage 2). Only the referral of a legal question raised in that help is decided (Marketing & Analytics Enablement 15).
8. Whether the goal and measure-setting method and the reporting standards are published through this library or by their own capabilities: the journey map names this capability at the publication stage of both lifecycles; the graph descriptions do not say.
9. Whether the Technical Team uses the library: the Business Support context map has no row for it.
10. Which published practice the methods are drafted from is not recorded, and the RAG holds no source for analytics methods.
11. How long the archive keeps a retired method. Settled in part (fifth open register; draft): Records management & retention's retention schedule covers the archive, and the archive sits in this subdomain, where the rule is carried out (bss5-036, A). The archive keeps a retired method for one retention period for retired reference material, counted from the date the method is withdrawn: the period the retention schedule sets for reference material (The Board, P-15, A, 11 December 2026). The figure is not yet set; P-15 leaves it to The Board.

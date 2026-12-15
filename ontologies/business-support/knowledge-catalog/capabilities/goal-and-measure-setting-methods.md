---
id: bss:catalog/capability/goal-and-measure-setting-methods
status: accepted
steward: bss:role/analytics-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/goal-and-measure-setting-methods]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-086)
---

# Goal and measure-setting methods

Provides the method teams use to choose their own goals, measures, baselines and targets, and to review performance against them, without setting any goal or target for them.

## Where it sits

Business analytics methods & training subdomain, Marketing & Analytics Enablement domain, Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Analytics methods steward (`bss:role/analytics-methods-steward`).
- Contributing: Marketing methods steward (`bss:role/marketing-methods-steward`): fit of the method with marketing goals and measures. Marketing and analytics trainer (`bss:role/marketing-analytics-trainer`): training in the use of the method.
- In `mgmt:journey/corporate-strategy-cycle`, stage 7, the Management Team's Chief executive officer and Portfolio steward set the corporate performance measures with the method.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI drafts the method and a role holder approves it; teams apply it themselves, so no person acts per case.

## Starts when

One of these, each from a journey map (candidates):

- The method is drafted or revised (`bss:journey/analytics-method-lifecycle`, stage 2).
- A team asks how to apply the method to its own situation, or the Management Team asks for it (`bss:journey/method-application-help`, stage 2; `bss:journey/management-team-method-support`, stage 2).
- A team picks the method up to set its own goals and measures. In `mgmt:journey/corporate-strategy-cycle`, stage 7, that is the Management Team setting corporate performance measures once the corporate themes and goals are set.

## Ends when

The team holds the approved method and chooses its own goals, measures, baselines and targets with it, and reviews its own performance against them. Business Support has set none of them.

## Exceptions

Settled by recorded text:

- Business Support is asked to choose a goal, a measure, a baseline or a target for a team, or to judge a team's performance against them: it declines; the team still holds the method (graph description, "without setting any goal or target for them"; [Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md)).

Settled by decision:

- **Revision and retirement** (Marketing & Analytics Enablement 4; third open register, P-02, P-03, R-04): the method is revised through a new approved release and may be marked keep, revise or retire at the scheduled library review; a retired method stays readable, marked retired, for 90 days after the retirement is approved, then goes to the archive.

Resting on the graph's mode (candidate):

- A drafted method has not been approved by the Analytics methods steward: it is not provided as the method.

## Rules it depends on

- [Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft).
- Business Support context map, design principles 1 and 2 ("Product Teams are customers", "Enable, don't gate"): a team needs no approval to use the method, and the method is not a condition of setting a goal. No catalog entry states the principles yet.

## Used by

- `mgmt:journey/corporate-strategy-cycle`, stage 7, "Setting of corporate performance measures".
- `bss:journey/analytics-method-lifecycle`, stage 2.
- `bss:journey/method-application-help`, stage 2.
- `bss:journey/management-team-method-support`, stage 2.

## Specification

[`../specifications/goal-and-measure-setting-methods.feature`](../specifications/goal-and-measure-setting-methods.feature)

## Contract

[`../contracts/goal-and-measure-setting-methods.md`](../contracts/goal-and-measure-setting-methods.md) (draft)

## Open questions

1. Closed: Management's use of the method sits in Strategy (open register mgmt-086); reporting standards needed company-wide go to Standards for approval, which is approval and not use.
2. Whether the approved method is published through the Analytics method library or by this capability: `bss:journey/analytics-method-lifecycle` names both capabilities at drafting (stage 2) and only the library at publication (stage 4). This entry treats approval here and publication in the library as open, and writes no scenario on publication.
3. Revision and retirement: settled by Marketing & Analytics Enablement 4 (a method is revised through a new approved release and retired by an approved mark at the scheduled method library review, staying readable, marked retired, for a notice period); `bss.undecided.method-revision-or-retirement` is retired (second open register, points confirmed, point 16). The third open register (10 December 2026) set the notice period at 90 days after the retirement is approved, then the archive (P-02, draft), the review point at once a year from publication, earlier if usage reports show no use for six months (P-03, draft), and the Analytics methods steward as the role that proposes and approves the mark (R-04). Which capability marks this method at the review follows open question 2.
4. Where help with applying the method stops and choosing the team's goals for it begins (gap in `bss:journey/method-application-help`, stage 2). No scenario covers giving that help.
5. How the method relates to the reporting standards and common metric definitions (`bss:capability/reporting-standards-definition`): the Management graph names this subdomain as "source of analytics methods and common metric definitions" for corporate performance measurement. Whether a measure a team chooses must use a common metric definition is not recorded.
6. The graph relates the method to the Product Team's Marketing and Sales & customer contracts as well as Business analytics. The context-map row "analytics methods, training" names no receiving subdomain, so which Product Team subdomains it reaches is not recorded.
7. Whether the method is one method or several: the capability's label says "methods", its description "the method".
8. Which published practice the method is drafted from is not recorded, and the RAG holds no source for it.

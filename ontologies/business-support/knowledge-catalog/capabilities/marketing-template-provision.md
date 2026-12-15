---
id: bss:catalog/capability/marketing-template-provision
status: accepted
steward: bss:role/marketing-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/marketing-template-provision]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/capability/marketing-method-library
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-089)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-02, P-03, R-04)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-053; R-04, bss4-077)
---

# Marketing template provision

Provides reusable marketing templates (for example plans, briefs and campaign outlines) that teams adapt for their own products. Business Support supplies the templates; each team adapts them and produces its own marketing.

## Where it sits

Marketing methods & training subdomain, Marketing & Analytics Enablement domain, Business Support Team. The subdomain's responsibility names templates: "Shared marketing methods, templates and training that teams use to run their own marketing" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Marketing methods steward (`bss:role/marketing-methods-steward`).
- Contributing: Marketing and analytics trainer (`bss:role/marketing-analytics-trainer`): "Use of the templates as training material and report of adaptation difficulties".
- Users, not roles of this capability: the Product marketer (`pt:role/product-marketer`) adapts the templates for the team's product (graph: `relates_to` Marketing, "adaptation of the templates to its product"; `pt:journey/marketing-campaign`, stage 2; `bss:journey/marketing-method-lifecycle`, stage 6). In the lifecycle's stage 6 the Brand and communications steward (`mgmt:role/brand-communications-steward`) also uses what is published; templates cross on the rows "marketing methods, templates, training" to Product Teams and to the Management Team (decided, Marketing & Analytics Enablement 5).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: templates are structured documents AI drafts well; a role holder approves each one before publication.

## Starts when

One of these, each from a journey map (candidates):

- A Product Team or the Management Team asks for a marketing template the library lacks, or one in use no longer fits (`bss:journey/marketing-method-lifecycle`, trigger and stage 2, "Drafting of the method or template").
- A change in advertising, consent or privacy law affecting marketing has been identified and the affected templates are to be updated (`bss:journey/marketing-rule-change-update`, stage 3, "Update of methods and templates").
- A team picks up a published template for its own campaign (`pt:journey/marketing-campaign`, stage 2, "Campaign planning"). Picking one up needs no request.
- A checked template is to be published (`bss:journey/marketing-method-lifecycle`, stage 5), or the library's scheduled review point is reached and the templates are reviewed (`bss:journey/method-library-review`, stage 2). Both decided (Marketing & Analytics Enablement 5).

## Ends when

An approved marketing template is published by this capability for teams to adapt for their own products, kept current and, in the end, retired (`bss:journey/marketing-method-lifecycle`, outcome: "A compliant marketing method or template is published in the shared library, kept current and retired when no longer useful"). A template is retired when a scheduled review marks it to retire; it stays readable, marked retired, for 90 days after the retirement is approved, then goes to the archive (Marketing & Analytics Enablement 4; third open register, P-02). After a change in marketing rules: the affected templates stay available, flagged as carrying a superseded constraint, until updated; teams using them are told and each re-checks its own material (`bss:journey/marketing-rule-change-update`, outcome; Marketing & Analytics Enablement 3). They are told by the flag on the published template (Marketing & Analytics Enablement 3 and 5; second open register, points confirmed, point 16).

## Exceptions

Settled by recorded text:

- Business Support is asked to adapt a template for a team's product, or to produce the team's marketing material or campaign: it declines; the team adapts the template and produces its own marketing ([Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md)).
- A team adapts a published template for its own product without approval from Business Support: methods, templates and training are published once and each team produces its own marketing with them (Business Support context map, section 2, open host service; design principles 1 and 2). The product brand the team adapts to stays with the team (Management domain map, Brand & corporate communications row).

Settled by decision (Business Support, `decisions-steward-survey.md`):

- **Check before publication** (Marketing & Analytics Enablement 1): a new or changed template is published only after its advertising, consent and privacy check passes; an unchecked or failed template is not published.
- **A built-in rule changes** (Marketing & Analytics Enablement 3): the template stays available, flagged as carrying a superseded constraint; teams are told and each re-checks its own material.
- **Retirement** (Marketing & Analytics Enablement 4): a scheduled review may mark a template to keep, revise or retire; a retired template stays readable, marked retired, for a notice period.
- **Notice period** (third open register, P-02, bss3-050; draft): a retired template stays readable, marked retired, for 90 days after the retirement is approved, then goes to the archive.
- **Review point** (third open register, P-03, bss3-051; draft): each template is reviewed once a year from its publication, and earlier if usage reports show no use for six months.
- **Who marks** (third open register, R-04, bss3-072): the Marketing methods steward proposes and approves the keep, revise or retire mark for templates.
- **Who sets the review date** (fourth open register, R-04, bss4-077; draft): the Marketing methods steward records each template's yearly review date at publication and brings it forward when usage reports show six months without use.
- **The archive** (fourth open register, bss4-035 and bss4-053; draft): when the notice period ends, the retired template is moved to the archive; an archived template can still be read for reference, with no request and no approval, marked "archived: for reference, not for new work", with its retirement date and, where one exists, the template that replaced it. How long the archive keeps it: one retention period from withdrawal, set by the retention schedule for reference material; the figure is not yet set (fifth open register, bss5-036 A, P-15 A; open question below).
- **Publication and review by this capability** (Marketing & Analytics Enablement 5): this capability publishes templates at lifecycle stage 5 and reviews them at review stage 2; templates cross on the rows "marketing methods, templates, training".
- **Corporate brand rules** (Marketing & Analytics Enablement 9): a template may carry them as advice; they bind only if approved as a standard. Needs agreement from `mgmt-strategy-governance`.

Resting on the graph's mode (candidate):

- A drafted or revised template has not been approved by the Marketing methods steward: it is not published, and the last approved release stays the published one.

Not settled; each is an open question:

- By which route teams using a retired template are told (the route for a flagged or updated one is settled, Marketing & Analytics Enablement 3; see `bss:catalog/capability/marketing-compliance-guidance`, open question 5).
- A draft template is to be tried with a team before it is published.

## Rules it depends on

- [Marketing and analytics: methods and training only](../policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft). Its `graph_nodes` do not yet list this capability.
- Business Support context map, design principles 1 and 2 ("Product Teams are customers", "Enable, don't gate"), and section 2, "Marketing & Analytics Enablement → Product Teams and Management Team", open host service: "Methods, templates and training are published once." No catalog entry states the principles yet.
- Management domain map, Decisions from review, "Who owns the corporate brand and corporate communications?": product brands stay with their Product Teams.

## Used by

- `bss:journey/marketing-method-lifecycle`, stage 2, "Drafting of the method or template", and stage 5, "Publication of the method in the shared library" (stage 5 decided, Marketing & Analytics Enablement 5).
- `bss:journey/method-library-review`, stage 2, "Review of methods, templates, standards and training" (decided, Marketing & Analytics Enablement 5).
- `bss:journey/marketing-rule-change-update`, stage 3, "Update of methods and templates".
- `pt:journey/marketing-campaign`, stage 2, "Campaign planning".

## Specification

[`../specifications/marketing-template-provision.feature`](../specifications/marketing-template-provision.feature)

## Contract

[`../contracts/marketing-template-provision.md`](../contracts/marketing-template-provision.md) (draft). Cross-domain contract for the row that carries the subdomain's methods and training to a Product Team's Marketing: [`../contracts/marketing-methods-training-to-marketing-marketing-methods-training.md`](../contracts/marketing-methods-training-to-marketing-marketing-methods-training.md) (draft).

## Open questions

1. Settled (Marketing & Analytics Enablement 5): this capability publishes templates at stage 5 of `bss:journey/marketing-method-lifecycle` and reviews them at stage 2 of `bss:journey/method-library-review`. (Whether research methods are published through the library is still open in `bss:catalog/capability/market-and-competitor-research-methods`, open question 3.)
2. Settled (third open register, 10 December 2026): the notice period is 90 days after the retirement is approved, then the archive (P-02, bss3-050); the review point is yearly, early if unused for six months (P-03, bss3-051); the Marketing methods steward marks a template to retire (R-04, bss3-072). The Marketing methods steward sets the review date (fourth open register, R-04, bss4-077).
3. Teams using a flagged or updated template are told (Marketing & Analytics Enablement 3), by the flag on the published template (as above), and no register links templates to the obligations they carry (same journey, stage 2).
4. Settled (Marketing & Analytics Enablement 5): templates cross on the rows "marketing methods, templates, training" to Product Teams and to the Management Team. The graph links this capability only to a Product Team's Marketing.
5. Settled (Marketing & Analytics Enablement 9): the corporate brand's usage rules are advice for templates unless approved as a standard.
6. Settled (Marketing & Analytics Enablement 1): a template must pass the advertising, consent and privacy stage before it is published.
7. How a draft template is tried with a team before publication is not described (gap in `bss:journey/marketing-method-lifecycle`, stage 2).
8. How a template need reaches this subdomain from Service request intake: no context-map row carries it (`bss:journey/marketing-method-lifecycle`, stage 1).
9. What the "report of adaptation difficulties" from training holds and whether it names anyone is not recorded; it is treated here as feedback about a template, never about an individual.
10. Which published practice templates are drafted from is not recorded, and the RAG holds no source on marketing templates.
11. How long the archive keeps a retired template. Settled in part (fifth open register; draft): Records management & retention's retention schedule covers the archive, and the archive sits in this subdomain, where the rule is carried out (bss5-036, A). The archive keeps a retired template for one retention period for retired reference material, counted from the date the template is withdrawn: the period the retention schedule sets for reference material (The Board, P-15, A, 11 December 2026). The figure is not yet set; P-15 leaves it to The Board.

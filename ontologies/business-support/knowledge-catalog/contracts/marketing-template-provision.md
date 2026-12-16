---
id: bss:catalog/contract/marketing-template-provision
status: accepted
steward: bss:role/marketing-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/marketing-template-provision
graph_nodes: [bss:capability/marketing-template-provision]
sources: [bss:catalog/capability/marketing-template-provision, bss:catalog/specification/marketing-template-provision, bss:catalog/policy/marketing-and-analytics-methods-and-training-only, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/domain-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 3), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 4), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 5), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-089), ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-02, P-03, R-04), ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-053; R-04, bss4-077)]
---

# Marketing template provision: capability contract

Promises Product Teams and the Management Team that reusable marketing templates are checked and approved before they are published, published once by this capability, reviewed at the library's scheduled review (keep, revise or retire), and free to adapt for their own products. It sits in Marketing methods & training. Business Support adapts no team's template and produces no team's marketing.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Method need | That a team lacks a marketing template, or that one in use no longer fits | Marketing (Product Team); Brand & corporate communications (Management Team). *Proposed:* Through Service request intake: Open, no context-map row carries it to this subdomain (entry, open question 8) | no | when a template is drafted or revised on a team's need |
| Marketing constraints to build in | The advertising, consent and privacy constraints a template must carry, with the result of the check | Marketing compliance guidance (same subdomain, `bss:capability/marketing-compliance-guidance`) | no | for every new or changed template: publication waits for the check to pass (Marketing & Analytics Enablement 1) |
| Usage and satisfaction evidence | How much the templates are used and how satisfied teams are; counts and summaries | Service usage & demand reporting (`bss:journey/method-library-review`, stage 1), on the row "usage evidence for the review" (Business Support context map, section 1) | no | at the scheduled review (Marketing & Analytics Enablement 5) |
| Feedback on adapting the templates | What training showed about adapting a template; about the template, nothing about an individual | Marketing methods & training (candidate role `bss:role/marketing-analytics-trainer`, same subdomain) | no | when there is any (entry, open question 9) |
| Changed constraints after a change in marketing rules | That the constraints a template carries have changed | Marketing compliance guidance (`bss:journey/marketing-rule-change-update`, stages 2 and 3) | no | when a template is updated after a change in marketing rules |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* Template release awaiting approval | A drafted new or revised marketing template | Marketing methods steward | no |
| Published marketing template | A reusable marketing template, each release approved by the candidate role `bss:role/marketing-methods-steward`, published by this capability | Marketing (Product Team); Brand & corporate communications (Management Team), on the rows "marketing methods, templates, training" (Marketing & Analytics Enablement 5) | no |
| Review marks | Each published template marked to keep, to revise or to retire, once approved | Service catalog & service levels receives all three marks (Marketing & Analytics Enablement 4); on the row "review marks (keep, revise, retire)" (Business Support context map, section 1) | no |
| Retired template | A template marked retired, still readable for a notice period | Marketing (Product Team); Brand & corporate communications (Management Team) | no |
| Archived template | A retired template after its notice period, kept in the archive and readable for reference only, marked "archived: for reference, not for new work" (fourth open register, bss4-035 and bss4-053) | Marketing methods & training (the archive); read by Marketing (Product Team) and Brand & corporate communications (Management Team) | no |
| Superseded-constraint flag | That a published template carries a constraint that has changed, with notice to teams | Marketing (Product Team); Brand & corporate communications (Management Team) | no |

## Preconditions

1. One of the entry's starting events has occurred (entry, "Starts when"). Picking up a published template needs no request and no approval (scenario "An approved marketing template is published for teams to adapt"; Business Support context map, design principles 1 and 2).
2. For publication: its advertising, consent and privacy check has passed and, *Proposed:* the Marketing methods steward has approved the drafted template (scenarios "An approved marketing template is published for teams to adapt" and "A template whose check has not passed is not published"; graph mode, candidate; Marketing & Analytics Enablement 1).
3. For a review: the scheduled review point is reached, once a year from the template's publication, or earlier if usage reports show no use for six months (third open register, P-03, draft); the Marketing methods steward records the review date at publication and brings it forward when usage reports show six months without use (fourth open register, R-04, bss4-077, draft; scenario "The marketing methods steward sets a template's review date") (scenario "At the scheduled review each template is marked to keep, revise or retire"; `bss:journey/method-library-review`, stage 2; Marketing & Analytics Enablement 5).

## Guarantees

1. A published marketing template is available to Product Teams and the Management Team for their own marketing, and no team needs an approval to use it (scenario "An approved marketing template is published for teams to adapt").
2. A draft whose check has not passed, or, *Proposed:* that is not approved, is never among the published templates; the last approved release stays the published one (scenarios "A template that is not approved is not published" and "A template whose check has not passed is not published").
3. A team's adaptation of a template to its product is the team's own work: Business Support neither makes nor approves it, and the product brand stays with the team (scenario "The team adapts the template to its own product").
4. Business Support produces no team's campaign or marketing material; the team still holds the template (scenario "Business Support does not produce the team's marketing").
5. At a scheduled review, once the Marketing methods steward, who proposes and approves the marks for templates (third open register, R-04), approves it, each published template is marked to keep, to revise or to retire; Service catalog & service levels receives all three marks; a retired template stays readable, marked retired, for 90 days after the retirement is approved, then goes to the archive (third open register, P-02, draft) (scenario "At the scheduled review each template is marked to keep, revise or retire"; Marketing & Analytics Enablement 4 and 5).
6. When a rule built into a published template changes, the template stays available, flagged as carrying a superseded constraint, until the update is approved; teams are told and each re-checks its own material (scenario "A template whose built-in rule has changed is flagged, not withdrawn"; Marketing & Analytics Enablement 3).
7. A template carries the corporate brand's usage rules only as advice unless they are approved as a standard (scenario "The corporate brand's usage rules are advice in a template"; Marketing & Analytics Enablement 9).
8. An archived template can be read for reference, with no request and no approval, marked "archived: for reference, not for new work", with its retirement date and, where one exists, the template that replaced it; it is never presented as a shared template for new work (scenario "An archived template can be read for reference"; fourth open register, bss4-053). How long the archive keeps it is not decided (open question 1).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A drafted template is to be relied on and the Marketing methods steward has not approved it | `bss.not-ready.marketing-template-not-approved` | Only approved templates are published | Takes the draft to approval, or uses a published template |
| *Proposed.* The Marketing methods steward declines a drafted template | `bss.declined.marketing-template-draft-not-accepted` | The draft does not stand; what was published stays | Changes the draft and proposes it again |
| A template is looked for and none is published for the need | `bss.not-found.no-marketing-template-published` | Nothing is presented as a shared template | Raises the method need; the team's own marketing does not wait on a template |
| Business Support is asked to adapt a template for a team or produce its marketing | `bss.declined.marketing-and-analysis-stay-with-team` | The team still holds the template | Adapts it and produces its own marketing; may ask for training or for help applying a method |
| A template is to be published and its advertising, consent and privacy check has not passed (Marketing & Analytics Enablement 1) | `bss.not-ready.marketing-constraints-not-approved` | The template is not published; the last approved release stays | Takes the template through Marketing compliance guidance, then proposes it again |
| *Proposed.* The Marketing methods steward declines the proposed marks of a scheduled review | `bss.declined.marketing-template-review-not-accepted` | The marks do not stand; what was published stays | Changes the marks and proposes them again |
| The review marks are to be proposed and the usage and satisfaction evidence has not been gathered | `bss.not-ready.method-review-evidence-not-gathered` | No mark is proposed | Gathers the evidence, then proposes the marks |
| A retired template is looked for among the published templates after its notice period has ended | `bss.not-found.no-marketing-template-published` | Nothing is presented as a shared template | Reads it in the archive for reference, or raises the method need if one is still wanted |
| An archived template is asked for and the archive does not hold it (fourth open register, bss4-053) | `bss.not-found.no-marketing-template-published` | Nothing is presented, archived or current | Raises the method need if one is still wanted |
| A retired template is to be moved to the archive before its 90-day notice period has ended (fifth open register, bss5-039) | `bss.not-ready.notice-period-not-ended` | The template is not moved; it stays readable, marked retired, until the period ends | Waits for the notice period to end, then confirms the move |

## Rules enforced

- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantees 3 and 4, error `bss.declined.marketing-and-analysis-stay-with-team`.
- Guarantees 1 and 3 (no approval to use or adapt) rest on the Business Support context map, design principles 1 and 2, and section 2 (open host service); no policy entry states them yet.
- Guarantee 3 also restates the Management domain map: product brands stay with their Product Teams.
- Business Support steward-survey decisions (`decisions-steward-survey.md`): Marketing & Analytics Enablement 1 (precondition 2, guarantee 2), 3 (guarantee 6), 4 and 5 (precondition 3, guarantees 1 and 5) and 9 (guarantee 7).

## Related capabilities

Edges within `bss:journey/marketing-method-lifecycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/service-request-intake` | precedes | `bss:capability/marketing-template-provision` | Stage 1 (intake of the need) before stage 2. Not `requires`: no context-map row carries the need from Service request intake to this subdomain (entry, open question 8) |
| `bss:capability/marketing-template-provision` | parallel_with | `bss:capability/marketing-method-library` | Both at stage 2; no source orders them |
| `bss:capability/marketing-template-provision` | parallel_with | `bss:capability/market-and-competitor-research-methods` | Both at stage 2; no source orders them |
| `bss:capability/marketing-template-provision` | precedes | `pt:capability/marketing-materials-production` | Stage 2 before stage 6, use by teams; in `pt:journey/marketing-campaign`, stage 2 before stage 3. Not `requires`: no team needs a template to produce its material |
| `bss:capability/marketing-template-provision` | precedes | `pt:capability/campaign-management` | Stage 2 before stage 6; campaign outlines are among the templates (graph description). Not `requires`, same reason |
| `bss:capability/marketing-template-provision` | requires | `bss:capability/marketing-compliance-guidance` | Publication at stage 5 waits for the check to pass (precondition 2; Marketing & Analytics Enablement 1 and 5). Replaces the earlier `precedes` row for this pair, as the graph does |
| `bss:capability/marketing-template-provision` | parallel_with | `bss:capability/marketing-method-library` | Also both at stage 5 (publication) and at review stage 2 (Marketing & Analytics Enablement 5); the graph has the edge from stage 2 |
| `bss:capability/marketing-template-provision` | parallel_with | `bss:capability/marketing-training-delivery` | Both at stage 2 of `bss:journey/method-library-review`; neither needs the other's output (Marketing & Analytics Enablement 5) |
| `bss:capability/marketing-template-provision` | parallel_with | `bss:capability/analytics-training-delivery` | Both at stage 2 of `bss:journey/method-library-review`; same reason (Marketing & Analytics Enablement 5) |

## Links

- Capability entry: [`../capabilities/marketing-template-provision.md`](../capabilities/marketing-template-provision.md)
- Specification: [`../specifications/marketing-template-provision.feature`](../specifications/marketing-template-provision.feature)
- Rules: [`../policies/marketing-and-analytics-methods-and-training-only.md`](../policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Business Support domain map, Scope decisions, "Marketing and business analytics"; Management domain map, Decisions from review, "Who owns the corporate brand and corporate communications?".
- Cross-domain contracts it relies on: [`marketing-methods-training-to-marketing-marketing-methods-training.md`](marketing-methods-training-to-marketing-marketing-methods-training.md) (draft; templates cross on it, Marketing & Analytics Enablement 5); [`marketing-methods-training-to-brand-corporate-communications-marketing-methods-training.md`](marketing-methods-training-to-brand-corporate-communications-marketing-methods-training.md) (templates cross on it too).

## Open questions

1. Settled (third open register, 10 December 2026): the notice period is 90 days after the retirement is approved, then the archive (P-02, bss3-050), and the Marketing methods steward marks a template to retire (R-04, bss3-072); the review point is yearly, early if unused for six months (P-03, bss3-051). Fourth open register: the Marketing methods steward sets the review date (R-04, bss4-077; precondition 3); `withdraw-retired-template` moves a retired template to the archive when its notice period ends (bss4-035) and `read-archived-template` reads an archived template for reference (bss4-053; guarantee 8). Settled in part (fifth open register, 11 December 2026; draft): Records management & retention's retention schedule covers the archive and this subdomain keeps it (bss5-036, A); the archive keeps a template for one retention period for retired reference material, counted from the date it is withdrawn (The Board, P-15, A). The figure is not yet set. The steward still confirms each move before effect (bss5-038), and a move asked for before the notice period ends is refused (bss5-039).
2. Settled: teams using a flagged or updated template are told on the published-once row "marketing methods, templates, training", Out to the team, and each re-checks its own material (Marketing & Analytics Enablement 3 and 5); `bss.undecided.template-update-notice-to-teams` is retired (second open register, points confirmed, point 16; reading confirmed by The Board, second confirmation cycle, C-11 item 6). Still open: the missing register of obligations a template carries (entry, open question 3).
3. Settled: the context-map rows now name templates (Business Support, Product Team and Management maps), and the review marks reach Service catalog & service levels on the row "Marketing methods & training → Service catalog & service levels, review marks (keep, revise, retire)" (entry, open question 4).
4. How the template need reaches this subdomain from Service request intake (entry, open question 8).

---
id: bss:catalog/contract/marketing-template-provision
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/marketing-template-provision
graph_nodes: [bss:capability/marketing-template-provision]
sources: [bss:catalog/capability/marketing-template-provision, bss:catalog/specification/marketing-template-provision, bss:catalog/policy/marketing-and-analytics-methods-and-training-only, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/domain-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 3), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 4), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 5), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9)]
---

# Marketing template provision: capability contract

Promises Product Teams and the Management Team that reusable marketing templates are checked and approved before they are published, published once by this capability, reviewed at the library's scheduled review (keep, revise or retire), and free to adapt for their own products. It sits in Marketing methods & training. Business Support adapts no team's template and produces no team's marketing.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Method need | That a team lacks a marketing template, or that one in use no longer fits | Marketing (Product Team); Brand & corporate communications (Management Team). Through Service request intake: Open, no context-map row carries it to this subdomain (entry, open question 8) | no | when a template is drafted or revised on a team's need |
| Marketing constraints to build in | The advertising, consent and privacy constraints a template must carry | Marketing compliance guidance (same subdomain, `bss:capability/marketing-compliance-guidance`) | no | Open: whether it is a condition of publication (entry, open question 6) |
| Feedback on adapting the templates | What training showed about adapting a template; about the template, nothing about an individual | Marketing methods & training (candidate role `bss:role/marketing-analytics-trainer`, same subdomain) | no | when there is any (entry, open question 9) |
| Changed constraints after a change in marketing rules | That the constraints a template carries have changed | Marketing compliance guidance (`bss:journey/marketing-rule-change-update`, stages 2 and 3) | no | when a template is updated after a change in marketing rules |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Template release awaiting approval | A drafted new or revised marketing template | Marketing methods steward | no |
| Published marketing template | A reusable marketing template, each release approved by the candidate role `bss:role/marketing-methods-steward` | Marketing (Product Team). Management Team: Open (entry, open question 4). Through the Marketing method library or directly: Open (entry, open question 1) | no |

## Preconditions

1. One of the entry's starting events has occurred (entry, "Starts when"). Picking up a published template needs no request and no approval (scenario "An approved marketing template is published for teams to adapt"; Business Support context map, design principles 1 and 2).
2. For publication: the Marketing methods steward has approved the drafted template (scenario "An approved marketing template is published for teams to adapt"; graph mode, candidate).

## Guarantees

1. A published marketing template is available to Product Teams for their own marketing, and no team needs an approval to use it (scenario "An approved marketing template is published for teams to adapt").
2. A draft that is not approved is never among the published templates; the last approved release stays the published one (scenario "A template that is not approved is not published").
3. A team's adaptation of a template to its product is the team's own work: Business Support neither makes nor approves it, and the product brand stays with the team (scenario "The team adapts the template to its own product").
4. Business Support produces no team's campaign or marketing material; the team still holds the template (scenario "Business Support does not produce the team's marketing").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A drafted template is to be relied on and the Marketing methods steward has not approved it | `bss.not-ready.marketing-template-not-approved` | Only approved templates are published | Takes the draft to approval, or uses a published template |
| The Marketing methods steward declines a drafted template | `bss.declined.marketing-template-draft-not-accepted` | The draft does not stand; what was published stays | Changes the draft and proposes it again |
| A template is looked for and none is published for the need | `bss.not-found.no-marketing-template-published` | Nothing is presented as a shared template | Raises the method need; the team's own marketing does not wait on a template |
| Business Support is asked to adapt a template for a team or produce its marketing | `bss.declined.marketing-and-analysis-stay-with-team` | The team still holds the template | Adapts it and produces its own marketing; may ask for training or for help applying a method |
| A template is to be published and whether it goes through the Marketing method library, or crosses on the rows "marketing methods, training", is not recorded | `bss.undecided.marketing-template-publication-route` | The approved template stays in Marketing methods & training | Stops and raises the open question (entry, open questions 1 and 4) |
| A template is to be published and no rule says whether it must first pass the advertising, consent and privacy stage | `bss.undecided.method-check-before-publication` | Nothing is published on a guess | Stops and raises the open question (entry, open question 6) |
| A published template is to be retired | `bss.undecided.method-revision-or-retirement` | The published template stays as last approved | Stops and raises the open question (entry, open question 2) |
| A template has been updated and the teams using it are to be told | `bss.undecided.template-update-notice-to-teams` | The updated template is published; no notice is sent on an assumed route | Stops and raises the open question (entry, open question 3) |
| A template is to carry the corporate brand's usage rules | `bss.undecided.corporate-brand-in-marketing-methods` | The template states no corporate brand rule | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantees 3 and 4, error `bss.declined.marketing-and-analysis-stay-with-team`.
- Guarantees 1 and 3 (no approval to use or adapt) rest on the Business Support context map, design principles 1 and 2, and section 2 (open host service); no policy entry states them yet.
- Guarantee 3 also restates the Management domain map: product brands stay with their Product Teams.

## Related capabilities

Edges within `bss:journey/marketing-method-lifecycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/service-request-intake` | precedes | `bss:capability/marketing-template-provision` | Stage 1 (intake of the need) before stage 2. Not `requires`: no context-map row carries the need from Service request intake to this subdomain (entry, open question 8) |
| `bss:capability/marketing-template-provision` | parallel_with | `bss:capability/marketing-method-library` | Both at stage 2; no source orders them |
| `bss:capability/marketing-template-provision` | parallel_with | `bss:capability/market-and-competitor-research-methods` | Both at stage 2; no source orders them |
| `bss:capability/marketing-template-provision` | precedes | `bss:capability/marketing-compliance-guidance` | Stage 2 (drafting) before stage 3 (building in the constraints). Not `requires`: compliance guidance also works on methods from the library, so a template is not its condition |
| `bss:capability/marketing-template-provision` | precedes | `pt:capability/marketing-materials-production` | Stage 2 before stage 6, use by teams; in `pt:journey/marketing-campaign`, stage 2 before stage 3. Not `requires`: no team needs a template to produce its material |
| `bss:capability/marketing-template-provision` | precedes | `pt:capability/campaign-management` | Stage 2 before stage 6; campaign outlines are among the templates (graph description). Not `requires`, same reason |

## Links

- Capability entry: [`../capabilities/marketing-template-provision.md`](../capabilities/marketing-template-provision.md)
- Specification: [`../specifications/marketing-template-provision.feature`](../specifications/marketing-template-provision.feature)
- Rules: [`../policies/marketing-and-analytics-methods-and-training-only.md`](../policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Business Support domain map, Scope decisions, "Marketing and business analytics"; Management domain map, Decisions from review, "Who owns the corporate brand and corporate communications?".
- Cross-domain contracts it relies on: [`marketing-methods-training-to-marketing-marketing-methods-training.md`](marketing-methods-training-to-marketing-marketing-methods-training.md) (draft, written in this run; whether templates cross on it is open); [`marketing-methods-training-to-brand-corporate-communications-marketing-methods-training.md`](marketing-methods-training-to-brand-corporate-communications-marketing-methods-training.md) (open question 5 there).

## Open questions

1. Where a template is published: through the Marketing method library at stage 5 or by this capability (entry, open question 1).
2. Retirement of a template (entry, open question 2).
3. How teams using a template are told of an update, and the missing register of obligations a template carries (entry, open question 3).
4. Whether templates cross on the rows "marketing methods, training" (entry, open question 4).
5. How far templates carry the corporate brand's usage rules (entry, open question 5).
6. Whether the advertising, consent and privacy stage is a condition of publication (entry, open question 6).
7. How the template need reaches this subdomain from Service request intake (entry, open question 8).

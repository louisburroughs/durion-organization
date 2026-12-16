---
id: bss:catalog/contract/marketing-method-library
status: accepted
steward: bss:role/marketing-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/marketing-method-library
graph_nodes: [bss:capability/marketing-method-library]
sources: [bss:catalog/capability/marketing-method-library, bss:catalog/specification/marketing-method-library, bss:catalog/policy/marketing-and-analytics-methods-and-training-only, bss:catalog/policy/privacy-requirements-published-once-for-every-team, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 3), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 4), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 5), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 13), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 15), ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-02, P-03, R-04), ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-053; R-04, bss4-077)]
---

# Marketing method library: capability contract

Promises Product Teams and the Management Team that the shared marketing methods are published once, each checked and approved before it is published, reviewed at the library's scheduled review (keep, revise or retire), and free to use for their own marketing. It sits in Marketing methods & training. Business Support runs no team's marketing and no corporate communications.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Method need | That a team lacks a marketing method, or that one in use no longer fits | Marketing (Product Team); Brand & corporate communications (Management Team). *Proposed:* Through Service request intake: Open, no context-map row carries it to this subdomain (entry, open question 6) | no | when a method is drafted or revised on a team's need |
| Usage and satisfaction evidence | How much the methods and the related services are used, and how satisfied teams are with them; counts and summaries, nothing about an individual | Service usage & demand reporting (`bss:journey/method-library-review`, stage 1); the usage evidence crosses on the context-map row "Service usage & demand reporting → Marketing methods & training, usage evidence for the review", which does not name satisfaction evidence | no | at the scheduled review |
| Feedback on how usable the methods are | What training sessions showed about a method; nothing about an individual | Marketing methods & training (candidate role `bss:role/marketing-analytics-trainer`, same subdomain) | no | when there is any; at the scheduled review |
| Marketing constraints to build in | Advertising, consent and privacy constraints a method must carry, with the result of the check | Marketing compliance guidance (same subdomain), from Regulatory & compliance advisory and Privacy & data protection (`bss:journey/marketing-method-lifecycle`, stage 3) | no | for every new or changed method: publication waits for the check to pass (Marketing & Analytics Enablement 1) |
| Changed constraint | That a constraint built into a published method has changed | Marketing compliance guidance (same subdomain; `bss:journey/marketing-rule-change-update`, stage 2) | no | when a built-in rule changes (Marketing & Analytics Enablement 3) |
| A legal question raised in method help | That a team's question on applying a method turns on a legal constraint | The team subdomain that asked (Marketing, Product Team; Brand & corporate communications or Strategy, Management Team) | no | when a team asks for help applying a method (Marketing & Analytics Enablement 15) |
| *Proposed.* A team's own practice | A practice a team offers for the library | Open (entry, open question 7) | no | when a team shares one |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Published marketing method | A shared marketing method, each release approved by the candidate role `bss:role/marketing-methods-steward` | Marketing (Product Team); Brand & corporate communications (Management Team) | no |
| *Proposed.* Proposed release awaiting approval | A drafted new or revised marketing method | Marketing methods steward | no |
| Proposed review outcome | Each published method marked to keep, to revise or to retire, with the evidence it rests on | Marketing methods steward | no |
| Approved review outcome | The approved marks for the library at a scheduled review: keep, revise or retire | Marketing methods & training (revision through a new release; retirement after the notice period). Service catalog & service levels receives all three marks (Marketing & Analytics Enablement 4), on the context-map row "Marketing methods & training → Service catalog & service levels, review marks (keep, revise, retire)" | no |
| Retired method | A method marked retired, still readable for a notice period | Marketing (Product Team); Brand & corporate communications (Management Team) | no |
| Archived method | A retired method after its notice period, kept in the archive and readable for reference only, marked "archived: for reference, not for new work" (fourth open register, bss4-035 and bss4-053) | Marketing methods & training (the archive); read by Marketing (Product Team) and Brand & corporate communications (Management Team) | no |
| Superseded-constraint flag | That a published method carries a constraint that has changed, with notice to teams | Marketing (Product Team); Brand & corporate communications (Management Team) | no |
| Legal question referral | A legal question raised in method help, referred by the Marketing methods steward | Regulatory & compliance advisory (Legal); Business Support context map, section 1 (legal question referral) | no |

## Preconditions

1. One of the entry's starting events has occurred (entry, "Starts when"). Picking up a published method needs no request and no approval (scenario "An approved marketing method is published for every team"; Business Support context map, design principles 1 and 2).
2. For publication: its advertising, consent and privacy check (Marketing compliance guidance) has passed and, *Proposed:* the Marketing methods steward has approved the drafted method (scenarios "An approved marketing method is published for every team" and "A method whose compliance check has not passed is not published"; graph mode, candidate; Marketing & Analytics Enablement 1).
3. For a review: the scheduled review point is reached (once a year from the method's publication, or earlier if usage reports show no use for six months; third open register, P-03, draft; the Marketing methods steward records the review date at publication and brings it forward when usage reports show six months without use, fourth open register, R-04, bss4-077, draft; scenario "The marketing methods steward sets a method's review date") and usage and satisfaction evidence for the methods has been gathered (scenario "At the scheduled review each method is marked to keep, revise or retire"; `bss:journey/method-library-review`, stage 1 before stage 2).

## Guarantees

1. A published marketing method is available to Product Teams and the Management Team, and no team needs an approval to use it (scenario "An approved marketing method is published for every team").
2. A draft whose compliance check has not passed, or, *Proposed:* that is not approved, is never among the published methods; what was last approved stays published (scenarios "A method that is not approved is not published" and "A method whose compliance check has not passed is not published").
3. At a scheduled review, once the Marketing methods steward, who proposes and approves the marks for marketing methods (third open register, R-04), approves it, each published method is marked to keep, to revise or to retire; *Proposed:* a method marked to revise stays published as last approved until a revised method is approved; Service catalog & service levels receives all three marks (scenario "At the scheduled review each method is marked to keep, revise or retire").
4. Business Support runs no team's marketing; the marketing stays the team's own work (scenario "The team runs its own marketing, Business Support does not").
5. The Management Team prepares its own corporate communications with the published methods; the corporate brand and corporate communications stay with it (scenario "The Management Team runs its own corporate communications with the methods").
6. A method marked to retire stays readable, marked retired, for a notice period of 90 days after the retirement is approved, then goes to the archive (scenario "A retired method stays readable for a notice period"; third open register, P-02, draft).
7. When a rule built into a published method changes, the method stays available, flagged as carrying a superseded constraint, until a revised release is approved; teams are told and each re-checks its own material (scenario "A method whose built-in rule has changed is flagged, not withdrawn").
8. A method carries the corporate brand's usage rules only as advice unless they are approved as a standard; no team's use of a method is conditioned on them (scenario "The corporate brand's usage rules are advice in a method").
9. A legal question raised in method help is referred by the Marketing methods steward to Regulatory & compliance advisory; the alternatives go to the team subdomain that asked; with no compliant path found, the team decides with Legal's advice on record and legal obligations still bind (scenario "A legal question raised in method help is referred to Legal").
10. An archived method can be read for reference, with no request and no approval, marked "archived: for reference, not for new work", with its retirement date and, where one exists, the method that replaced it; it is never presented as a shared method for new work (scenario "An archived method can be read for reference"; fourth open register, bss4-053). How long the archive keeps it is not decided (open question 1).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A drafted method is to be relied on and the Marketing methods steward has not approved it | `bss.not-ready.marketing-method-not-approved` | Only approved methods are published | Takes the draft to approval, or uses a published method |
| *Proposed.* The Marketing methods steward declines a drafted method | `bss.declined.marketing-method-draft-not-accepted` | The draft does not stand; what was published stays | Changes the draft and proposes it again |
| A method is looked for and the library holds none for the need | `bss.not-found.no-marketing-method-published` | Nothing is presented as a shared method | Raises the method need |
| A review is proposed before the usage and satisfaction evidence has been gathered | `bss.not-ready.method-review-evidence-not-gathered` | No method is marked | Waits for the evidence (journey stage 1) |
| *Proposed.* The Marketing methods steward declines a proposed review outcome | `bss.declined.marketing-method-review-not-accepted` | No mark stands; every method stays published as last approved | Changes the proposed marks and proposes them again |
| Business Support is asked to run a team's marketing or the Management Team's corporate communications | `bss.declined.marketing-and-analysis-stay-with-team` | The team still holds the methods | Runs its own marketing with the methods; may ask for training or for help applying a method |
| A method is to be published and its advertising, consent and privacy check has not passed (Marketing & Analytics Enablement 1) | `bss.not-ready.marketing-constraints-not-approved` | The method is not published; what was last published stays | Takes the method through Marketing compliance guidance, then proposes it again |
| A retired method is looked for among the published methods after its notice period has ended | `bss.not-found.no-marketing-method-published` | Nothing is presented as a shared method | Reads it in the archive for reference, or raises the method need if one is still wanted |
| An archived method is asked for and the archive does not hold it (fourth open register, bss4-053) | `bss.not-found.no-marketing-method-published` | Nothing is presented, archived or current | Raises the method need if one is still wanted |
| A retired method is to be moved to the archive before its 90-day notice period has ended (fifth open register, bss5-039) | `bss.not-ready.notice-period-not-ended` | The method is not moved; it stays readable, marked retired, until the period ends | Waits for the notice period to end, then confirms the move |
| *Proposed.* A team's practice that is product-specific or competitively sensitive is offered for the library | `bss.undecided.team-practice-sharing` | The practice is not published | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantees 4 and 5, error `bss.declined.marketing-and-analysis-stay-with-team`.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: the input "Marketing constraints to build in"; publication waits for the check to pass (precondition 2; Marketing & Analytics Enablement 1; error `bss.not-ready.marketing-constraints-not-approved`).
- Business Support steward-survey decisions (`decisions-steward-survey.md`): Marketing & Analytics Enablement 1 (precondition 2, guarantee 2), 3 (guarantee 7), 4 (guarantees 3 and 6), 9 (guarantee 8) and 15 (guarantee 9).
- Guarantee 1 (no approval to use) rests on the Business Support context map, design principles 1 and 2, and section 2 (open host service); no policy entry states them yet.
- Guarantee 5 also restates the Management domain map: the corporate brand and corporate communications sit with the Management Team; product brands stay with Product Teams.

## Related capabilities

Edges within `bss:journey/method-library-review`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/team-usage-reporting` | precedes | `bss:capability/marketing-method-library` | Usage evidence is gathered at stage 1 before the review at stage 2. Not `requires`: the evidence is a condition of the review only, not of the capability; it crosses on the row "usage evidence for the review" |
| `bss:capability/service-satisfaction-measurement` | precedes | `bss:capability/marketing-method-library` | Satisfaction evidence is gathered at stage 1 before the review at stage 2; same reason |
| `bss:capability/marketing-method-library` | parallel_with | `bss:capability/analytics-method-library` | Both at stage 2; no source orders them |
| `bss:capability/marketing-method-library` | parallel_with | `bss:capability/reporting-standards-definition` | Both at stage 2; no source orders them |
| `bss:capability/marketing-method-library` | precedes | `bss:capability/demand-and-capacity-planning` | Stage 2 before stage 3; order only |
| `bss:capability/marketing-method-library` | precedes | `bss:capability/service-catalog-publication` | The reviewed offer is reflected in the service catalog at stage 4; the review marks cross on the context-map row to Service catalog & service levels (Marketing & Analytics Enablement 4). The edge stays `precedes` as in the graph; no decision names another kind |
| `bss:capability/marketing-template-provision` | parallel_with | `bss:capability/marketing-method-library` | Both review at stage 2 (Marketing & Analytics Enablement 5). Written in the graph's direction |
| `bss:capability/marketing-method-library` | parallel_with | `bss:capability/analytics-training-delivery` | Both at stage 2; neither needs the other's output (Marketing & Analytics Enablement 5) |
| `bss:capability/service-level-definition` | requires | `bss:capability/marketing-method-library` | Service level definition for the method offer needs an approved review (Marketing & Analytics Enablement 13). Now in the graph |

Within `bss:journey/marketing-method-lifecycle`: `bss:capability/marketing-method-library` `requires` `bss:capability/marketing-compliance-guidance` (publication waits for the check, Marketing & Analytics Enablement 1), as the graph records.

## Links

- Capability entry: [`../capabilities/marketing-method-library.md`](../capabilities/marketing-method-library.md)
- Specification: [`../specifications/marketing-method-library.feature`](../specifications/marketing-method-library.feature)
- Rules: [`../policies/marketing-and-analytics-methods-and-training-only.md`](../policies/marketing-and-analytics-methods-and-training-only.md); [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Business Support domain map, Scope decisions, "Marketing and business analytics".
- Cross-domain contracts it relies on: [`marketing-methods-training-to-marketing-marketing-methods-training.md`](marketing-methods-training-to-marketing-marketing-methods-training.md) (Product Teams); [`marketing-methods-training-to-brand-corporate-communications-marketing-methods-training.md`](marketing-methods-training-to-brand-corporate-communications-marketing-methods-training.md) (Management Team).

## Open questions

1. Settled (third open register, 10 December 2026): the notice period is 90 days after the retirement is approved, then the archive (P-02, bss3-050; guarantee 6), and the Marketing methods steward marks a marketing method to retire (R-04, bss3-072; guarantee 3). The tool design now has an operation that moves a retired method to the archive when its notice period ends (`withdraw-retired-method`, fourth open register, bss4-035) and one that reads an archived method for reference (`read-archived-method`, bss4-053; guarantee 10). Settled in part (fifth open register, 11 December 2026; draft): Records management & retention's retention schedule covers the archive and this subdomain keeps it (bss5-036, A); the archive keeps a method for one retention period for retired reference material, counted from the date it is withdrawn (The Board, P-15, A). The figure is not yet set. The steward still confirms each move before effect (bss5-038), and a move asked for before the notice period ends is refused (bss5-039).
2. Settled: the review marks reach Service catalog & service levels on the row "Marketing methods & training → Service catalog & service levels, review marks (keep, revise, retire)", and the usage evidence comes in on the row "Service usage & demand reporting → Marketing methods & training, usage evidence for the review" (Marketing & Analytics Enablement 4); `bss.undecided.method-review-service-catalog-handover` is retired (second open register, points confirmed, point 16). No cross-domain contract is written for either row yet.
3. The method need from Service request intake and the listing in the service catalog have no context-map row (entry, open question 6).
4. Sharing of a team's practice (entry, open question 7).
5. Settled (third open register, P-03, bss3-051; fourth open register, R-04, bss4-077): once a year from publication, and earlier if usage reports show no use for six months (precondition 3); the Marketing methods steward records the review date at publication and brings it forward on six months without use.
6. Settled (Marketing & Analytics Enablement 3; second open register, points confirmed, point 16): teams are told that a method carries a superseded constraint by the flag on the published method, on the published-once row "marketing methods, templates, training", Out to the team; `bss.undecided.template-update-notice-to-teams` is retired. No operation sends a separate notice. The reading was confirmed by The Board (second confirmation cycle, 10 December 2026, C-11 item 6).
7. Closed: the referral crosses on the row "legal question referral" (Business Support context map, section 1).

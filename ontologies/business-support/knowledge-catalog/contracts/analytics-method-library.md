---
id: bss:catalog/contract/analytics-method-library
status: accepted
steward: bss:role/analytics-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/analytics-method-library
graph_nodes: [bss:capability/analytics-method-library]
sources: [bss:catalog/capability/analytics-method-library, bss:catalog/specification/analytics-method-library, bss:catalog/policy/marketing-and-analytics-methods-and-training-only, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 4), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 13), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 15), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-089), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-086), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-02, P-03, R-04), ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-053; R-04, bss4-077)]
---

# Analytics method library: capability contract

Promises Product Teams and the Management Team that the shared analytics methods are published once, each checked for data use and approved before it is published, reviewed at the library's scheduled review (keep, revise or retire), and free to use for their own analysis. It sits in Business analytics methods & training. Business Support produces no team's analysis.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Method need | That a team lacks an analytics method, or that one in use no longer fits | Business analytics (Product Team); Strategy (Management Team; open register mgmt-086). *Proposed:* Through Service request intake: Open, no context-map row carries it to this subdomain (entry, open question 4) | no | when a method is drafted or revised on a team's need |
| Changed data-governance or privacy requirement | Which published requirement changed | Data Management & Security (domain coupling: open host service, published language) | no | when a requirement that touches a method changes |
| Feedback on how usable the methods are | What training sessions showed about a method; nothing about an individual | Business analytics methods & training (candidate role `bss:role/marketing-analytics-trainer`, same subdomain) | no | when there is any |
| *Proposed.* A team's own practice | A practice a team offers for the library | Open (entry, open question 5) | no | when a team shares one |
| Result of the data-use check | That a drafted method passed or failed its check against the published data-governance and privacy requirements | Analytics data-use guidance (same subdomain; `bss:journey/analytics-method-lifecycle`, stage 3) | no | for every new or changed method: publication waits for it to pass (Marketing & Analytics Enablement 1) |
| Usage and satisfaction evidence | How much the methods are used and how satisfied teams are; counts and summaries | Service usage & demand reporting (`bss:journey/method-library-review`, stage 1). Business Support context map, section 1 (usage evidence for the review) | no | at the scheduled review |
| A legal question raised in method help | That a team's question on applying a method turns on a legal constraint | The team subdomain that asked | no | when a team asks for help applying a method (Marketing & Analytics Enablement 15) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Published analytics method | A shared analytics method, each release approved by the candidate role `bss:role/analytics-methods-steward` | Business analytics (Product Team); Strategy (Management Team; open register mgmt-086) | no |
| *Proposed.* Proposed release awaiting approval | A drafted new or revised method | Analytics methods steward | no |
| Review marks | Each published method marked to keep, to revise or to retire, once approved | Business analytics methods & training; Service catalog & service levels receives all three marks (Marketing & Analytics Enablement 4); on the row to Service catalog & service levels (Business Support context map, section 1) | no |
| Retired method | A method marked retired, still readable for a notice period | Business analytics (Product Team); Strategy (Management Team) | no |
| Archived method | A retired method after its notice period, kept in the archive and readable for reference only, marked "archived: for reference, not for new work" (fourth open register, bss4-035 and bss4-053) | Business analytics methods & training (the archive); read by Business analytics (Product Team) and Strategy (Management Team) | no |
| Legal question referral | A legal question raised in method help, referred by the Analytics methods steward | Regulatory & compliance advisory (Legal); Business Support context map, section 1 (legal question referral) | no |

## Preconditions

1. One of the entry's starting events has occurred (entry, "Starts when"). Picking up a published method needs no request and no approval (scenario "An approved analytics method is published for every team"; Business Support context map, design principles 1 and 2).
2. For publication: its data-use check has passed and, *Proposed:* the Analytics methods steward has approved the drafted method (scenarios "An approved analytics method is published for every team" and "A method whose data-use check has not passed is not published"; graph mode, candidate; Marketing & Analytics Enablement 1).
3. For a review: the scheduled review point is reached (once a year from the method's publication, or earlier if usage reports show no use for six months; third open register, P-03, draft; the Analytics methods steward records the review date at publication and brings it forward when usage reports show six months without use, fourth open register, R-04, bss4-077, draft; scenario "The analytics methods steward sets a method's review date") and usage and satisfaction evidence has been gathered (scenario "At the scheduled review each method is marked to keep, revise or retire"; `bss:journey/method-library-review`, stage 1 before stage 2).

## Guarantees

1. A published analytics method is available to Product Teams and the Management Team, and no team needs an approval to use it (scenario "An approved analytics method is published for every team").
2. A draft whose data-use check has not passed, or, *Proposed:* that is not approved, is never among the published methods; what was last approved stays published (scenarios "A method that is not approved is not published" and "A method whose data-use check has not passed is not published").
3. Business Support produces no team's analysis; the analysis stays the team's own work (scenario "The team produces its own analysis, Business Support does not").
4. In the strategy cycle the Management Team gathers its own market intelligence with the published methods; Business Support gathers and interprets none (scenario "The Management Team gathers its own market intelligence with the methods").
5. At a scheduled review, once the Analytics methods steward, who proposes and approves the marks for analytics methods (third open register, R-04), approves it, each published method is marked to keep, to revise or to retire; a method marked to revise stays published as last approved until a revised one is approved; a retired method stays readable, marked retired, for 90 days after the retirement is approved, then goes to the archive (third open register, P-02, draft); Service catalog & service levels receives all three marks (scenario "At the scheduled review each method is marked to keep, revise or retire"; Marketing & Analytics Enablement 4).
6. A legal question raised in method help is referred by the Analytics methods steward to Regulatory & compliance advisory; the alternatives go to the team subdomain that asked; with no compliant path found, the team decides with Legal's advice on record and legal obligations still bind (scenario "A legal question raised in method help is referred to Legal"; Marketing & Analytics Enablement 15).
7. An archived method can be read for reference, with no request and no approval, marked "archived: for reference, not for new work", with its retirement date and, where one exists, the method that replaced it; it is never presented as a shared method for new work (scenario "An archived method can be read for reference"; fourth open register, bss4-053). How long the archive keeps it is not decided (open question 2).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A drafted method is to be relied on and the Analytics methods steward has not approved it | `bss.not-ready.analytics-method-not-approved` | Only approved methods are published | Takes the draft to approval, or uses a published method |
| *Proposed.* The Analytics methods steward declines the proposed marks of a scheduled review | `bss.declined.analytics-method-review-not-accepted` | The marks do not stand; what was published stays | Changes the marks and proposes them again |
| The review marks are to be proposed and the usage and satisfaction evidence has not been gathered | `bss.not-ready.method-review-evidence-not-gathered` | No mark is proposed | Gathers the evidence, then proposes the marks |
| *Proposed.* The Analytics methods steward declines a drafted method | `bss.declined.analytics-method-draft-not-accepted` | The draft does not stand; what was published stays | Changes the draft and proposes it again |
| Business Support is asked to produce a team's marketing, research or analysis | `bss.declined.marketing-and-analysis-stay-with-team` | The team still holds the methods | Produces its own work with the methods; may ask for training or for help applying a method |
| A method is looked for and the library holds none for the need | `bss.not-found.no-analytics-method-published` | Nothing is presented as a shared method | Raises the method need |
| A method is to be published and its data-use check has not passed (Marketing & Analytics Enablement 1) | `bss.not-ready.data-use-guidance-not-approved` | The method is not published; what was last published stays | Takes the method through Analytics data-use guidance, then proposes it again |
| A retired method is looked for among the published methods after its notice period has ended | `bss.not-found.no-analytics-method-published` | Nothing is presented as a shared method | Reads it in the archive for reference, or raises the method need if one is still wanted |
| An archived method is asked for and the archive does not hold it (fourth open register, bss4-053) | `bss.not-found.no-analytics-method-published` | Nothing is presented, archived or current | Raises the method need if one is still wanted |
| A retired method is to be moved to the archive before its 90-day notice period has ended (fifth open register, bss5-039) | `bss.not-ready.notice-period-not-ended` | The method is not moved; it stays readable, marked retired, until the period ends | Waits for the notice period to end, then confirms the move |
| *Proposed.* A team's practice that is product-specific or competitively sensitive is offered for the library | `bss.undecided.team-practice-sharing` | The practice is not published | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantees 3 and 4, error `bss.declined.marketing-and-analysis-stay-with-team`.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: the inputs "Changed data-governance or privacy requirement" and "Result of the data-use check"; publication waits for the check to pass (precondition 2; error `bss.not-ready.data-use-guidance-not-approved`).
- Business Support steward-survey decisions (`decisions-steward-survey.md`): Marketing & Analytics Enablement 1 (precondition 2, guarantee 2), 4 (precondition 3, guarantee 5) and 15 (guarantee 6).
- Guarantee 1 (no approval to use) rests on the Business Support context map, design principles 1 and 2; no policy entry states them yet.

## Related capabilities

Edges within `mgmt:journey/corporate-strategy-cycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/analytics-method-library` | precedes | `mgmt:capability/market-intelligence-gathering` | The methods are selected before the Management Team uses them (`bss:journey/management-team-method-support`, stage 2 before stage 4). Not `requires`: no source makes a published method a condition of gathering market intelligence |
| `bss:capability/analytics-method-library` | parallel_with | `bss:capability/market-and-competitor-research-methods` | Both at stage 1; no source orders them |
| `bss:capability/analytics-method-library` | requires | `bss:capability/analytics-data-use-guidance` | In `bss:journey/analytics-method-lifecycle`, publication at stage 4 waits for the data-use check at stage 3 (Marketing & Analytics Enablement 1) |
| `bss:capability/analytics-method-library` | parallel_with | `bss:capability/marketing-template-provision` | Both at stage 2 of `bss:journey/method-library-review`; neither needs the other's output (Marketing & Analytics Enablement 5) |
| `bss:capability/analytics-method-library` | parallel_with | `bss:capability/marketing-training-delivery` | Both at stage 2 of `bss:journey/method-library-review`; same reason (Marketing & Analytics Enablement 5) |
| `bss:capability/analytics-method-library` | parallel_with | `bss:capability/reporting-standards-definition` | Both at stage 2 of `bss:journey/method-library-review`; same reason (Marketing & Analytics Enablement 5) |
| `bss:capability/analytics-method-library` | precedes | `pt:capability/analytics-data-preparation` | Publication at stage 4 before use at stage 5; not requires, a team adopts a method on demonstrated value |

Within `bss:journey/method-library-review`: `bss:capability/service-level-definition` `requires` `bss:capability/analytics-method-library` (Marketing & Analytics Enablement 13). The graph records it.

## Links

- Capability entry: [`../capabilities/analytics-method-library.md`](../capabilities/analytics-method-library.md)
- Specification: [`../specifications/analytics-method-library.feature`](../specifications/analytics-method-library.feature)
- Rules: [`../policies/marketing-and-analytics-methods-and-training-only.md`](../policies/marketing-and-analytics-methods-and-training-only.md); [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Business Support domain map, Scope decisions, "Marketing and business analytics".
- Cross-domain contracts it relies on: [`business-analytics-methods-training-to-strategy-analytics-methods-training.md`](business-analytics-methods-training-to-strategy-analytics-methods-training.md) (Management Team). The row "analytics methods, training", Out to the team, for Product Teams has no cross-domain contract yet.

## Open questions

1. Closed: Management's use of the methods sits in Strategy (open register mgmt-086; `FINAL-SET.md`).
2. Settled (third open register, 10 December 2026): the notice period is 90 days after the retirement is approved, then the archive (P-02, bss3-050, earlier bss-106); the review point is yearly, early if unused for six months (P-03, bss3-051); the Analytics methods steward marks an analytics method to retire (R-04, bss3-072). The review marks are proposed and approved by operations of the tool design (open register bss-089). Fourth open register: the Analytics methods steward sets the review date (R-04, bss4-077; precondition 3); `withdraw-retired-method` moves a retired method to the archive when its notice period ends (bss4-035) and `read-archived-method` reads an archived method for reference (bss4-053; guarantee 7). Settled in part (fifth open register, 11 December 2026; draft): Records management & retention's retention schedule covers the archive and this subdomain keeps it (bss5-036, A); the archive keeps a method for one retention period for retired reference material, counted from the date it is withdrawn (The Board, P-15, A). The figure is not yet set. The steward still confirms each move before effect (bss5-038), and a move asked for before the notice period ends is refused (bss5-039).
3. The method need from Service request intake, the listing in the service catalog and the review marks have no context-map row (entry, open question 4).
4. The legal question referral to Regulatory & compliance advisory has no context-map row.
5. Sharing of a team's practice (entry, open question 5).
6. Whether the goal and measure-setting method and the reporting standards are published through this library (entry, open question 8).
7. Help with applying a method: only the legal referral is defined (guarantee 6); where help stops is not (entry, open question 7).

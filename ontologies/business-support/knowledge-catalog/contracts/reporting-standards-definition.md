---
id: bss:catalog/contract/reporting-standards-definition
status: accepted
steward: bss:role/analytics-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/reporting-standards-definition
graph_nodes: [bss:capability/reporting-standards-definition]
sources: [bss:catalog/capability/reporting-standards-definition, bss:catalog/specification/reporting-standards-definition, bss:catalog/policy/marketing-and-analytics-methods-and-training-only, bss:catalog/contract/product-p-l-reporting, bss:catalog/contract/cost-allocation, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/domain-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 10)]
---

# Reporting standards definition: capability contract

Promises Product economics & profit participation and the teams that the reporting standards and common metric definitions are published once, each settled before it is published and free to use, so that results compare like with like. It sits in Business analytics methods & training. Business Support produces no team's report and judges or corrects no team's figures. Written for `bss:journey/product-pl-explanation`, stage 3; the inconsistency and lifecycle journeys are drawn on where they settle an outcome.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Standard need | That a common metric is needed, or that a standard in use should change | A team or Product economics & profit participation (`bss:journey/reporting-standard-lifecycle`, trigger). *Proposed:* Through Service request intake: Open, no context-map row carries it to this subdomain (open question 7) | no | when a standard is drafted or changed |
| Report of an inconsistency | That two teams report the same measure differently | Product economics & profit participation, the Management Team or a team (`bss:journey/reporting-inconsistency-resolution`, trigger) | no | when there is one |
| *Proposed.* Feedback from teaching the standards | What training showed about a standard; nothing about an individual | Candidate role `bss:role/marketing-analytics-trainer` (same subdomain) | no | when there is any |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Published reporting standard | A reporting standard with its common metric definitions, settled by the candidate role `bss:role/analytics-methods-steward` | Product economics & profit participation (context-map row "reporting standards"); *Proposed:* Business analytics (Product Team; graph `relates_to`, no context-map row names it: open question 6) | no |
| *Proposed.* Draft reporting standard | A new, changed or clarified standard not yet settled | Analytics methods steward | no |
| Archived reporting standard | A retired standard after its notice period, kept in the archive and readable for reference only, marked "archived: for reference, not for new work" (fifth open register, bss5-037; Proposal) | Business analytics methods & training (the archive); read by Product economics & profit participation and Business analytics (Product Team) | no |
| Standard for company-wide reporting, for approval | A settled standard needed for company-wide reporting, put forward for approval as a Management-approved standard | Standards (Management Team; `mgmt:capability/standards-publication-and-versioning`, `bss:journey/reporting-standard-lifecycle`, stage 4; Marketing & Analytics Enablement 10), on the row "Reporting standards needed for company-wide reporting, for Standards' approval" (Business Support context map, Management Team section) | no |

## Preconditions

1. One of the entry's starting events has occurred (entry, "Starts when"). Using a published standard needs no request and no approval (scenario "A published reporting standard is available to every team without an approval"; Business Support context map, design principles 1 and 2).
2. For publication as a shared definition: *Proposed:* the Analytics methods steward has settled the drafted standard (scenario "A draft standard is not presented as a published one"; graph mode, a person leads). No teams' agreement or Management approval is needed (Marketing & Analytics Enablement 10).
3. For a standard to bind teams: it is needed for company-wide reporting and the Management Team's Standards has approved it (scenario "A standard needed for company-wide reporting binds once Standards approves it"; Marketing & Analytics Enablement 10).

## Guarantees

1. A published reporting standard is available to every team and to Product economics & profit participation, and no team needs an approval to use it (scenario "A published reporting standard is available to every team without an approval").
2. *Proposed.* A draft that is not settled is never among the published standards; what was last published stays (scenario "A draft standard is not presented as a published one").
3. *Proposed.* Product economics & profit participation holds the same published standard the teams report by; the standard decides no team's figures and changes nothing in the books (scenario "Product economics holds the same standard the teams report by").
4. A reporting inconsistency is cleared by clarifying or correcting the standard; Business Support neither judges nor corrects a team's numbers (scenario "An inconsistency is cleared by clarifying the standard, not by correcting a team's numbers").
5. Business Support produces no team's report or figures (scenario "The team produces its own report, Business Support does not").
6. A published reporting standard is a shared definition a team adopts by choice; Business Support does not require a team to conform (scenario "A shared reporting standard is adopted by choice"; Marketing & Analytics Enablement 10).
7. A standard needed for company-wide reporting binds every team once Standards has approved it, and binds none before (scenario "A standard needed for company-wide reporting binds once Standards approves it"; Marketing & Analytics Enablement 10).
8. A retired standard stays readable, marked retired, for 90 days after the retirement is approved; once that notice period has ended and the Analytics methods steward confirms the move, it is no longer among the published standards and is kept in the archive (P-02, bss3-050; bss5-037, bss5-038; scenario "A retired reporting standard goes to the archive after its notice period"). The archive keeps it for one retention period for retired reference material, counted from the date it is withdrawn, as Records management & retention's retention schedule sets; the figure is not yet set (bss5-036 A; The Board, P-15, A).
9. An archived standard can be read for reference, with no request and no approval, marked "archived: for reference, not for new work", with its retirement date and, where one exists, the standard that replaced it; it is never presented as a published standard for new reporting (scenario "An archived reporting standard can be read for reference"; bss5-037).

## Error behaviour

Codes are new unless marked existing; the new ones are in this run's notes for [`errors.md`](errors.md).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A standard or metric definition is looked for and none is published for the measure | `bss.not-found.no-reporting-standard-published` | Nothing is presented as a shared standard | Raises the standard need |
| *Proposed.* A drafted standard is to be relied on and has not been settled | `bss.not-ready.reporting-standard-not-published` | Only published standards are given out (guarantee 2) | Uses what is published, or waits for the draft to be settled |
| Business Support is asked to produce a team's report, analysis or figures | `bss.declined.marketing-and-analysis-stay-with-team` (existing) | The team still holds the standards (guarantee 5) | Produces its own report; may ask for training |
| Business Support is asked to judge or correct a team's numbers | `bss.declined.team-figures-not-judged-or-corrected` | The numbers stay the team's (guarantee 4) | Corrects its own figures; asks for the standard to be clarified if it is unclear |
| A standard needed for company-wide reporting is relied on as binding before Standards has approved it | `bss.not-ready.reporting-standard-awaiting-standards-approval` | The standard stays a shared definition; no team is bound by it | Waits for the Standards approval, or uses it by choice meanwhile |
| *Proposed.* A standard is to go to Standards and no one has said whether it is needed for company-wide reporting | `bss.undecided.reporting-standard-company-wide-scope` | The standard is published as a shared definition only | Stops and raises the open question (open question 1) |
| A retired standard is to be moved to the archive before its 90-day notice period has ended (fifth open register, bss5-039) | `bss.not-ready.notice-period-not-ended` | The standard is not moved; it stays readable, marked retired, until the period ends | Waits for the notice period to end, then confirms the move |
| An archived standard is asked for and the archive does not hold it (fifth open register, bss5-037) | `bss.not-found.no-reporting-standard-published` | Nothing is presented, archived or current | Raises the standard need if one is still wanted |
| *Proposed.* An inconsistency may come from a team's data rather than from the standard | `bss.undecided.reporting-inconsistency-cause` | The standard is not changed on a guess; no team's data is judged | Stops and raises the open question (open question 3) |

## Rules enforced

- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantees 3 to 5, errors `bss.declined.marketing-and-analysis-stay-with-team` and `bss.declined.team-figures-not-judged-or-corrected`.
- Guarantee 1 (no approval to use) rests on the Business Support context map, design principles 1 and 2; no policy entry states them yet.
- Guarantee 4 also rests on the outcome of `bss:journey/reporting-inconsistency-resolution` (a candidate journey, not a rule).
- Business Support steward-survey decision Marketing & Analytics Enablement 10: preconditions 2 and 3, guarantees 6 and 7. Needs agreement from `mgmt-shared-operations`.

## Related capabilities

Edges within `bss:journey/product-pl-explanation`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/reporting-standards-definition` | precedes | `bss:capability/product-p-l-reporting` | The context-map row carries the standards into Product economics & profit participation, and the Product P&L reporting contract names them as an input. Not `requires`: that contract leaves whether the input is needed Open (its open question 3) |
| `bss:capability/reporting-standards-definition` | precedes | `bss:capability/cost-driver-analysis` | Stage 3 before stage 4; order only |
| `bss:capability/reporting-standards-definition` | parallel_with | `bss:capability/marketing-template-provision` | In `bss:journey/method-library-review`, both at stage 2; neither needs the other's output (Marketing & Analytics Enablement 5) |
| `bss:capability/reporting-standards-definition` | parallel_with | `bss:capability/marketing-training-delivery` | Same journey and stage; same reason (Marketing & Analytics Enablement 5) |
| `bss:capability/reporting-standards-definition` | parallel_with | `bss:capability/analytics-training-delivery` | Same journey and stage; same reason (Marketing & Analytics Enablement 5) |

The Cost allocation contract also names the reporting standards as an input (Open), while the journey puts Cost allocation at stage 2, before this capability; no edge is reported for that pair (entry, open question 4).

Within `bss:journey/reporting-standard-lifecycle`, the graph's edge `bss:capability/reporting-standards-definition` `precedes` `mgmt:capability/standards-publication-and-versioning` stands: approval at stage 4 applies only to standards needed for company-wide reporting (Marketing & Analytics Enablement 10), so it is not a `requires` for every standard.

## Links

- Capability entry: [`../capabilities/reporting-standards-definition.md`](../capabilities/reporting-standards-definition.md)
- Specification: [`../specifications/reporting-standards-definition.feature`](../specifications/reporting-standards-definition.feature)
- Rules: [`../policies/marketing-and-analytics-methods-and-training-only.md`](../policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Business Support domain map, Scope decisions, "Marketing and business analytics".
- Cross-domain contracts it relies on: [`business-analytics-methods-training-to-product-economics-profit-participation-reporting-standards.md`](business-analytics-methods-training-to-product-economics-profit-participation-reporting-standards.md) (written in this run).

## Open questions

1. Which standards are needed for company-wide reporting, and who says so; the route itself is decided (entry, open question 1). The hand-over to Standards crosses on the row "Reporting standards needed for company-wide reporting, for Standards' approval".
2. No reporting standard has content (entry, open question 2).
3. The cause of an inconsistency and the hand-off to Data governance & stewardship (entry, open question 3).
4. The order of this capability and Cost allocation in the P&L cycle (entry, open question 4).
5. Publication through this capability or through the Analytics method library (entry, open question 5).
6. Only the row for Standards' approval carries standards to the Management Team; no row names them to Product Teams or to Strategy (entry, open question 6).
7. The standard need from Service request intake has no context-map row (entry, open question 7).
8. How the retirement of a standard Standards has approved for company-wide reporting works (entry, "Not settled"; Marketing & Analytics Enablement 10). Guarantees 8 and 9 apply to shared definitions; this question is not changed by bss5-037.

---
id: bss:catalog/contract/analytics-data-use-guidance
status: accepted
steward: bss:role/analytics-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/analytics-data-use-guidance
graph_nodes: [bss:capability/analytics-data-use-guidance]
sources: [bss:catalog/capability/analytics-data-use-guidance, bss:catalog/specification/analytics-data-use-guidance, bss:catalog/policy/privacy-requirements-published-once-for-every-team, bss:catalog/policy/marketing-and-analytics-methods-and-training-only, bss:catalog/contract/privacy-requirements-publication, bss:catalog/contract/analytics-method-library, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 11)]
---

# Analytics data-use guidance: capability contract

Promises a team that asks guidance on using business data in its own analysis, resting on the data-governance and privacy requirements Data Management & Security publishes, with new or privacy-sensitive guidance approved before it is issued. It sits in Business analytics methods & training. It sets no requirement, approves no team's data use and does no team's analysis. Written for `bss:journey/analytics-method-lifecycle`, stage 3; the Product Team journeys are drawn on for who asks.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Question on data use | The kind of data a team wants to use and for what purpose; never a record about a person | Business analytics (Product Team; `pt:journey/analysis-request`, stage 2). *Proposed:* The Management Team may ask too; through Service request intake: Open, no context-map row (open question 6) | no | when a team asks |
| Published privacy requirements | The requirements every team must meet, each with its jurisdiction | Privacy & data protection (open host service, published language; `bss:catalog/contract/privacy-requirements-publication`, guarantee 1) | no | always |
| Data catalog and classification | Which kinds of data Durion holds and how each is classified | Data governance & stewardship (graph `relates_to`, "source of data catalog and quality rules") | no | when the question concerns a kind of data they cover |
| Changed data-governance or privacy requirement | Which published requirement changed | Data Management & Security (`bss:journey/data-policy-change-update`, trigger) | no | when a requirement guidance rests on changes |
| Draft analytics method to be checked | A drafted method, before publication | Analytics method library (same subdomain; `bss:journey/analytics-method-lifecycle`, stage 3) | no | when a method is checked |
| *Proposed.* Feedback from training | What training showed about the guidance; nothing about an individual | Candidate role `bss:role/marketing-analytics-trainer` (same subdomain) | no | when there is any |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Data-use guidance | How the published requirements bear on the team's use of a kind of data, and why | The team that asked: Business analytics (Product Team). *Proposed:* Route Open (open question 4) | no |
| *Proposed.* Draft data-use guidance | New, revised or privacy-sensitive guidance, or the data-use check of a draft method, awaiting approval | Candidate role `bss:role/analytics-methods-steward` | no |
| Result of the data-use check | That a drafted method passed its check (approved) or did not; publication of the method waits for it to pass | Analytics method library (same subdomain; Marketing & Analytics Enablement 1) | no |
| A matter no requirement covers | That a question is not covered by any published requirement | Data Management & Security (Privacy & data protection or Data governance & stewardship) | no |

The guidance concerns kinds of data, never records about people: no input or output is personal data.

## Preconditions

1. One of the entry's starting events has occurred (entry, "Starts when"). A team's question is an input fact, never something this capability approves (scenario "A team's question is answered from the published requirements").
2. For guidance on a matter: a published privacy or data-governance requirement covers it (scenario "Guidance never sets or changes a requirement"). Made true by Privacy requirements publication (`bss:catalog/contract/privacy-requirements-publication`, guarantee 1) or by Data governance & stewardship.
3. *Proposed.* For issuing new, revised or privacy-sensitive guidance: the Analytics methods steward has approved it (scenario "New or privacy-sensitive guidance is not issued until it is approved"; graph mode, candidate).

## Guarantees

1. A team that asks receives the guidance, the published requirements it rests on and why they apply, and needs no approval to receive it (scenario "A team's question is answered from the published requirements").
2. *Proposed.* New, revised or privacy-sensitive guidance is not issued until the Analytics methods steward has approved it; guidance already approved stands (scenario "New or privacy-sensitive guidance is not issued until it is approved").
3. Guidance never sets, changes or waives a requirement; a matter no published requirement covers is raised with Data Management & Security (scenario "Guidance never sets or changes a requirement").
4. Guidance is never an approval or refusal of a team's data use or analysis; the team prepares its own data and produces its own analysis (scenario "Guidance is not an approval of the team's analysis").
5. *Proposed.* When a published requirement that guidance rests on changes, the affected guidance is revised to match and issued only once approved (scenario "Guidance is revised after a published requirement changes").
6. A drafted analytics method whose data-use check the Analytics methods steward has not approved is not published (scenario "A draft method whose data-use check has not passed is not published"; Marketing & Analytics Enablement 1).
7. Guidance on customer data states the default: de-identified data, and identifiable customer data only where the customer contract and the applicable US state or Canadian province law allow, under Business Support's privacy policy (scenario "Guidance gives de-identified data as the default for customer data"; Marketing & Analytics Enablement 11).

It does not guarantee what holds between the change and the revised guidance (open question 5), or which US state or Canadian province law applies to a given customer's data (open question 1).

## Error behaviour

Codes are new unless marked existing; the new ones are in this run's notes for [`errors.md`](errors.md).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A question is asked and no approved guidance covers it | `bss.not-found.no-data-use-guidance-published` | Nothing is issued as guidance on a guess | New guidance is proposed for approval; the team waits or asks again |
| A matter no published requirement covers | `bss.not-found.no-privacy-requirement-published` (existing) | No requirement is stated in guidance (guarantee 3) | Raises the need with Data Management & Security |
| *Proposed.* Drafted guidance is to be relied on and has not been approved | `bss.not-ready.data-use-guidance-not-approved` | The draft is not issued; approved guidance stands (guarantee 2) | Takes the draft to approval; uses what is approved meanwhile |
| *Proposed.* The Analytics methods steward declines drafted guidance | `bss.declined.data-use-guidance-draft-not-accepted` | The draft does not stand; approved guidance stands | Changes the draft and proposes it again |
| A team asks for its data use or analysis to be approved or refused | `bss.declined.data-use-guidance-is-not-an-approval` | Nothing is approved or refused (guarantee 4) | Decides itself within the published requirements; for a planned feature, process or vendor, asks for a data protection impact check (`bss:capability/data-protection-impact-checks`) |
| Business Support is asked to prepare a team's data or do its analysis | `bss.declined.marketing-and-analysis-stay-with-team` (existing) | The team keeps the guidance (guarantee 4) | Prepares its own data and produces its own analysis |
| *Proposed.* The answer depends on a US state or Canadian province that is not recorded | `bss.undecided.privacy-jurisdictions-in-scope` (existing) | The de-identified default stands; no state or province is chosen for the team | Uses de-identified data, or stops and raises the open question (open question 1) |
| *Proposed.* A requirement has changed and the revised guidance is not yet approved | `bss.undecided.data-use-guidance-after-requirement-change` | The changed requirement stands as published; the guidance is not stated as current against it | Stops and raises the open question (open question 5) |

## Rules enforced

- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: precondition 2, guarantee 3, error `bss.not-found.no-privacy-requirement-published`.
- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantee 4, error `bss.declined.marketing-and-analysis-stay-with-team`.
- Business Support context map, design principle 2 (no catalog entry yet): guarantees 1 and 4, error `bss.declined.data-use-guidance-is-not-an-approval`.
- Graph mode reason (candidate, not a rule): precondition 3, guarantee 2.
- Business Support steward-survey decisions (`decisions-steward-survey.md`): Marketing & Analytics Enablement 1 (guarantee 6) and 11 (guarantee 7).

## Related capabilities

Edges within `bss:journey/analytics-method-lifecycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/analytics-data-use-guidance` | requires | `bss:capability/privacy-requirements-publication` | Precondition 2 holds only because the privacy requirements are published (its guarantee 1) |
| `bss:capability/analytics-method-library` | requires | `bss:capability/analytics-data-use-guidance` | A method is drafted (stage 2) and checked (stage 3), and is published (stage 4) only after the check passes (Marketing & Analytics Enablement 1). The graph holds this pair as `requires`, not `precedes` |
| `bss:capability/goal-and-measure-setting-methods` | precedes | `bss:capability/analytics-data-use-guidance` | Stage 2 before stage 3; order only |
| `bss:capability/analytics-data-use-guidance` | parallel_with | `bss:capability/data-catalog-maintenance` | Same stage 3; no written source yet makes its output a precondition here |
| `bss:capability/analytics-data-use-guidance` | parallel_with | `bss:capability/data-classification` | Same stage 3; as above |
| `bss:capability/analytics-data-use-guidance` | precedes | `bss:capability/service-catalog-publication` | Stage 3 before stage 4; order only |
| `bss:capability/analytics-data-use-guidance` | precedes | `pt:capability/analytics-data-preparation` | Stage 3 before stage 5; the graph names the guidance as a source; no row makes it a condition |

The check now binds publication (Marketing & Analytics Enablement 1): `bss:capability/analytics-method-library` `requires` this capability for publication at stage 4, as the graph records.

## Links

- Capability entry: [`../capabilities/analytics-data-use-guidance.md`](../capabilities/analytics-data-use-guidance.md)
- Specification: [`../specifications/analytics-data-use-guidance.feature`](../specifications/analytics-data-use-guidance.feature)
- Rules: [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md); [`../policies/marketing-and-analytics-methods-and-training-only.md`](../policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Business Support domain map, Scope decisions, "Marketing and business analytics" and "Data management & security".
- Cross-domain contracts it relies on: none. The published requirements come through the domain coupling "Data Management & Security → other domains" (open host service); no subdomain-level row or contract carries them to this subdomain. The row "analytics methods, training", Out to Product Teams, has no cross-domain contract.

## Open questions

1. Which US states and Canadian provinces apply to a customer's data; the default is decided (entry, open question 1).
2. Where Privacy requirements publication's explanation ends and this guidance begins (entry, open question 2). Needs agreement from `bss-data-management-security`.
3. Settled (Marketing & Analytics Enablement 1): the data-use check binds a method's publication.
4. The route of the guidance to teams (entry, open question 4).
5. What holds between a requirement change and the revised guidance (entry, open question 5).
6. The question from Service request intake has no context-map row (entry, open question 6).

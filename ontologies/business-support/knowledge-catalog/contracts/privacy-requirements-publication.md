---
id: bss:catalog/contract/privacy-requirements-publication
status: accepted
steward: bss:role/privacy-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/privacy-requirements-publication
graph_nodes: [bss:capability/privacy-requirements-publication]
sources: [bss:catalog/capability/privacy-requirements-publication, bss:catalog/specification/privacy-requirements-publication, bss:catalog/policy/privacy-requirements-published-once-for-every-team, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/product-team/domain-models/context-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)", "ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 4)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 2)", bss:catalog/policy/one-exception-route-for-security-and-privacy-policies]
---

# Privacy requirements publication: capability contract

Promises every team that the privacy requirements it must meet are published once, only after the Privacy officer has approved them, each naming the jurisdiction it comes from; and promises a team that asks an explanation of a requirement and help to meet it. It sits in Privacy & data protection. It publishes and explains; it never checks, approves or refuses a team's plan or materials.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The legal requirements | What privacy law requires of Durion, and the jurisdiction of each requirement, as read from Compliance's obligations register | Compliance (Management Team), obligations register, which Privacy & data protection reads; Regulatory & compliance advisory passes changes in the law to Compliance, not here (Business Support steward survey, Legal 14). The context-map row "legal requirements" from Regulatory & compliance advisory states an old position | no | when requirements are drafted or changed |
| *Proposed.* Privacy obligations | The privacy obligations exchanged with the Management Team | Compliance (Management Team); both context maps, "privacy obligations", two-way. Open: which side publishes what (entry, open question 4) | no | Open |
| *Proposed.* The data inventory | Which kinds of data Durion holds | Data governance & stewardship (context map, section 1, "data inventory"; same domain, shared model) | no | Open: whether publication waits on it (entry, open question 9) |
| *Proposed.* The jurisdictions in scope | Which US states, and whether Canada and which provinces, the requirements must cover | Open: not recorded anywhere | no | when known; where it is not, see guarantee 3 |
| A question about a requirement | What the team or role wants to know about a published requirement, or what help it asks for | The team that asks; in `bss:journey/people-practice-materials-upkeep`, the People-practice trainer (People-practice training & materials). Open: no context-map row carries it there (open question 2) | no | when an explanation or help is given |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The published privacy requirements | The requirements every team must meet, each with the jurisdiction of the law behind it and any point left open | Every team. A context-map row carries them to Product Teams (Knowledge acquisition & practitioner research) and, inside Business Support, to Marketing methods & training: "published privacy requirements; the Privacy officer's help on request", by the same event `bss:event/privacy-requirements-publication/privacy-requirements-published`, with no separate hand-over message (third open register, bss3-041; both subdomains are in Business Support, different domains, and no cross-domain contract is written for that row). For every other destination, Open (open question 2) | no |
| The approved explanation | Which published requirements bear on what was asked, why, and that help to meet them is offered | The team or role that asked; in that journey, the People-practice trainer and the Candidate screener | no |
| Retention rules | What the privacy requirements mean for how long records are kept | Records management & retention (context map, section 1, "retention rules"; same domain, shared model) | no |
| *Proposed.* The record of the approval | That the Privacy officer approved the requirements, or the explanation, before it was published or passed on | Privacy & data protection | no |

The requirements are rules, not records about people: no input or output of this capability is personal data.

## Preconditions

1. For drafting or changing requirements: the obligation is in Compliance's obligations register, which Privacy & data protection reads (scenario "Privacy requirements are published for every team once the Privacy officer has approved them"; policy, point 6; Business Support steward survey, Legal 14).
2. For an explanation or help: a team or role has asked about a published requirement and has said what its question concerns (scenario "A requirement comes with an explanation and help to meet it"). The request is the team's; it is an input fact, never something this capability approves.
3. For an explanation or help: a requirement that covers the matter has been approved and published (scenarios "A draft that is not approved is not a privacy requirement" and "People-practice materials are revised against the published privacy requirements").

## Guarantees

1. Approved privacy requirements are published once, for every team, including the Technical Team (scenario "Privacy requirements are published for every team once the Privacy officer has approved them").
2. Nothing is a privacy requirement, and no explanation is passed on, until the Privacy officer has reviewed and approved it. *Proposed:* A draft binds nobody; what was already published still stands (scenario "A draft that is not approved is not a privacy requirement").
3. Each requirement names the jurisdiction of the law it comes from. Where a requirement depends on a US state or Canadian province that is not recorded, it names that as an open point and none is chosen for the teams (scenario "A jurisdiction that is not known is named as an open point").
4. A team that asks is told why a requirement applies and is offered help to meet it; the requirement stands as published (scenario "A requirement comes with an explanation and help to meet it").
5. Publication and explanation never approve or refuse a team's plan or materials (same scenario; entry, Exceptions).
6. It changes only what is published: people-practice materials, screening guides, methods, the retention schedule and contracts are changed where they sit (scenario "People-practice materials are revised against the published privacy requirements").
7. The people-practice trainer checks a release of the materials against the published requirements at approval, and may ask the Privacy officer when unsure; revision goes ahead while no requirement is published, and the Privacy officer gives no result on the materials ("People-practice materials are revised against the published privacy requirements"; "Revision does not wait for a requirement to be published"; Business Support steward survey, People Enablement 4).
8. When a marketing or analytics method, template or data-use guidance is new or changed, Privacy & data protection confirms the privacy constraints built into it; reuse of constraints already confirmed needs no second confirmation; the method steward approves the method ("Privacy constraints in a new or changed method are confirmed once"; Business Support steward survey, Marketing & Analytics Enablement 2).

## Error behaviour

All codes below but one are new and proposed in this run; `bss.undecided.candidate-privacy-requirements` is already in `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Requirements are to be drafted and the obligation is not in Compliance's obligations register | `bss.not-ready.privacy-legal-requirements-not-received` | Nothing is drafted on a guess. *Proposed shape:* no scenario covers it | Waits for Compliance to record the obligation in its obligations register, then starts again |
| *Proposed.* A drafted requirement or explanation is to be relied on and the Privacy officer has not approved it | `bss.not-ready.privacy-requirements-not-approved` | The draft binds nobody; what was already published still stands (guarantee 2) | Takes the draft to approval; uses what is published meanwhile |
| *Proposed.* The Privacy officer declines a drafted requirement or explanation | `bss.declined.privacy-requirements-draft-not-accepted` | The draft does not stand; what was already published still stands. Open: what happens beyond a new draft | Changes the draft and proposes it again |
| A team asks for its plan or materials to be checked, approved or refused | `bss.declined.privacy-publication-is-not-a-check` | Nothing is approved or refused (guarantee 5); the published requirements and the offer of help stand | For a planned feature, process or vendor, asks for a data protection impact check (`bss:capability/data-protection-impact-checks`); otherwise decides itself, within the requirements |
| *Proposed.* A team or role asks about a matter that no published requirement covers | `bss.not-found.no-privacy-requirement-published` | No requirement is stated in an explanation that has not been published as one (guarantee 2) | Raises the need with the Privacy officer |
| *Proposed.* The matter is candidate data (what may be collected, what a candidate is told, what an applicant record must meet) and no requirement for it is written | `bss.undecided.candidate-privacy-requirements` | Open | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A requirement cannot be completed because the US states or Canadian provinces in scope are not recorded | `bss.undecided.privacy-jurisdictions-in-scope` | The requirement names the open point; no state or province is chosen (guarantee 3) | Stops and raises the open question (entry, open question 5) |
| *Proposed.* The requirements or an explanation are to pass to a subdomain or team that no context-map row carries them to | `bss.undecided.privacy-requirements-handover-message` | Open | Stops and raises the open question (open question 2) |
| A team asks for an exception to a published requirement | *Proposed:* Open: no code is defined yet | The requirement stands as published (guarantee 4) while the request is decided in Security policy & risk using one exception record (`bss:catalog/policy/one-exception-route-for-security-and-privacy-policies`) | Takes the request to Security policy & risk |
| *Proposed.* A team disagrees with a published requirement | `bss.undecided.privacy-requirement-exception` | The requirement stands as published (guarantee 4) | Stops and raises the open question (entry, open question 8) |
| The Privacy officer is asked to check revised people-practice materials and give a result | `bss.declined.privacy-publication-is-not-a-check` | No result is given; the trainer checks the release against the published requirements at approval, with the Privacy officer's help on request (guarantee 7; People Enablement 4) | The trainer checks the release and asks the Privacy officer about any point that is unclear |

## Rules enforced

- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: guarantees 1 and 4, precondition 1, and the requirement standing as published in every error row.
- `bss:catalog/policy/one-exception-route-for-security-and-privacy-policies`: an exception request is decided in Security policy & risk (Error behaviour).
- *Proposed.* Graph mode reason ("a role approves what binds every team"; candidate): guarantee 2 and the two approval errors. Not a catalog rule.
- `CLAUDE.md`, context-map design rules (interfaces to Product Teams are never routine approval gates) and the Business Support context map, design principle 2: guarantee 5. Not a catalog rule yet.
- Repository jurisdiction convention (`CLAUDE.md`: name the jurisdiction of every rule; an unknown US state stays an open question): guarantee 3. Not a catalog rule.

## Related capabilities

Only edges to capabilities of `bss:journey/people-practice-materials-upkeep`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/hiring-procedures` | precedes | `bss:capability/privacy-requirements-publication` | Stage 2 before stage 3 |
| `mgmt:capability/role-and-pay-frameworks` | precedes | `bss:capability/privacy-requirements-publication` | Stage 2 before stage 3 |
| `bss:capability/privacy-requirements-publication` | parallel_with | `bss:capability/legal-constraint-explanation` | Both at stage 3, "Legal and privacy check"; no source orders them |

Removed (contract-table review G1-021 to G1-024): the rows Role and pay framework alignment `precedes` this capability, and this capability `precedes` Hiring and interviewing training, Onboarding and feedback materials and Screening criteria definition. People Enablement 4 removed those edges: the trainer reads the published requirements and revision does not wait for publication (survey knock-on, `bss-people-enablement.md`, People Enablement 4, applied).

## Links

- Capability entry: [`../capabilities/privacy-requirements-publication.md`](../capabilities/privacy-requirements-publication.md)
- Specification: [`../specifications/privacy-requirements-publication.feature`](../specifications/privacy-requirements-publication.feature)
- Rules: [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md); related, the Management Team's [`obligations-published-once-for-every-domain.md`](../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md)
- Decisions: none recorded on this capability. Business Support domain map, Scope decisions, "Data management & security" ("In scope, all of it").
- Cross-domain contracts it relies on: [`privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements.md`](privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements.md), written with this contract for the row "privacy requirements", Out to the team. No contract exists for "legal requirements" from Regulatory & compliance advisory (the Legal domain's to write) or for "privacy obligations", two-way, with the Management Team's Compliance.

## Open questions

1. Decided (People Enablement 4): the privacy step of the materials-upkeep journey is use of the published requirements with help on request, and the trainer's check of a release at approval (guarantee 7). The stage still precedes the revision it is named after; that is a journey question.
2. No context-map row carries the requirements or an explanation to People-practice training & materials, Candidate screening support, the Technical Team, or any Product Team subdomain other than Knowledge acquisition & practitioner research (entry, open question 2). No cross-domain contract was written for those.
3. Requirement text is in the accepted policy (points 7 to 17), to be published by the Privacy officer; for any other matter, precondition 3 cannot hold until a requirement is published (entry, open question 3).
4. Decided (Legal 14): the obligations register is the single source and Privacy & data protection reads it (Inputs). The context-map row "legal requirements" now states an old position (entry, open question 4).
5. What the Privacy officer's approval covers and whether anything more is needed before a requirement binds every team (entry, open question 6).
6. Settled: an exception is decided in Security policy & risk using one exception record. Still open: what happens when a team disagrees (entry, open question 8).
7. Where the requirements are published, how a change is versioned and how teams are told (entry, open question 7).
8. Outside law: which privacy laws apply to Durion. United States first (federal, and the states involved, which are not listed), then Canada (federal and provincial). The RAG holds two Canadian federal guidance documents on employee records and retention and nothing else on privacy law.

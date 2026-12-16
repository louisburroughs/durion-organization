---
id: tech:catalog/contract/standards-publication-and-guidance
status: accepted
steward: tech:role/standards-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/standards-publication-and-guidance
graph_nodes: [tech:capability/standards-publication-and-guidance]
sources:
  - tech:catalog/capability/standards-publication-and-guidance
  - tech:catalog/specification/standards-publication-and-guidance
  - tech:catalog/contract/technical-standards-to-product-engineering-technical-standards
  - tech:catalog/contract/standards-proposal-drafting
  - mgmt:catalog/contract/standards-publication-and-versioning
  - mgmt:catalog/contract/standards-to-product-engineering-approved-standards
  - pt:catalog/contract/architecture-and-framework-selection
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 5)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-047)
---

# Standards publication and guidance: capability contract

Promises the Product Teams help to meet every approved standard, and promises every team that no proposal is shown as anything but advice and that guidance adds no requirement and gates no choice. Written for `tech:journey/technical-standard-proposal`, stages 6 and 8; the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved standard | The standard and version in force, as Standards published it | Standards (`mgmt:capability/standards-publication-and-versioning`; row "proposed ⇄ approved standards (Standards)") | no | always, for guidance |
| The testable checks for the standard | The checks teams can run against the approved standard | Technical standards, same subdomain (`tech:capability/standards-check-definition`) | no | always, for guidance (steward survey, Architecture & Standards 5) |
| A proposed standard | The Technical Team's proposal, not yet decided in Standards | Technical standards, same subdomain (`tech:capability/standards-proposal-drafting`) | no | when a proposal is shown to teams, from its submission to Standards until Standards decides (precondition 2; tech3-047) |
| Standards' return of a proposal | That Standards returned a proposal, with its reasons | Standards (`mgmt:role/standards-steward`), on the row "proposed ⇄ approved standards (Standards)" | no | when a proposal shown as advice is returned |
| Reference architectures and patterns as help | Proven patterns that help meet the standard | Reference architectures & patterns, same domain; Reference architect | no | when they help |
| Guidance on approved accessibility and design standards | Help to meet an approved design or accessibility standard | Design systems & UX practices, same domain; Design system steward | no | when the standard is one |
| *Proposed.* A team's question on meeting an approved standard | What the team wants to know | Product engineering (Product Team). Open: no row carries it in (entry, open question 2) | no | Open |
| *Proposed.* The Standards proposer's review | That guidance and answers given since the last review have been looked at | Standards proposer (`tech:role/standards-proposer`) | no | afterwards, never before guidance is given |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Guidance to meet an approved standard | Help to meet the standard, naming the approved standard and version it helps with and its testable checks | Product Teams (Product engineering), on the row "technical standards"; Technical Team | no |
| A proposal marked as advice | A proposed standard, shown with the marking that it is advice and binds nobody; marked "returned" with the reason once Standards returns it | Product Teams (Product engineering), on the row "technical standards" | no |
| *Proposed.* An answer to a team's question | Help on meeting an approved standard | The team that asked (Product engineer). Open: route (entry, open question 2) | no |
| *Proposed.* The standards guidance in force | Which approved standards have guidance, and which proposals are shown as advice | Anyone who asks | no |

The approved text itself is not an output here: Standards publishes it (steward survey, Architecture & Standards 5).

## Preconditions

1. For guidance: Standards has approved the standard and it is published, and its testable checks are defined (scenarios "An approved standard is given guidance to meet it" and "Nothing unapproved is given guidance as a standard"; `mgmt:catalog/contract/standards-publication-and-versioning`, precondition 1 and guarantee 1; steward survey, Architecture & Standards 5).
2. For showing a proposal to teams: it is a proposed standard that has been submitted to Standards and that Standards has not yet decided; it may be shown, marked as advice ("proposed, not approved"), from its submission until Standards decides (third open register, tech3-047, 10 December 2026).
3. *Proposed.* For an answer: the question has reached Technical standards by an agreed route. Open (entry, open question 2).
4. For guidance or an answer to be read or reviewed: it has been given (guarantee 1).
5. For advice to be marked "returned": the proposal was shown as advice and Standards has returned it with reasons (scenario "Advice for a returned proposal is marked \"returned\" with the reason").

## Guarantees

1. Guidance to meet an approved, published standard is available to the Product Teams, naming the standard and version it helps with ("An approved standard is given guidance to meet it").
2. Guidance adds no requirement to the approved standard ("An approved standard is given guidance to meet it"; `CLAUDE.md`, context-map design rules).
3. A proposal shown to teams is marked as advice and binds no team ("A proposal is shown to teams only as advice"; Technical context map, section 2).
4. No guidance is published as a standard for anything Standards has not approved ("Nothing unapproved is given guidance as a standard"; `mgmt:catalog/contract/standards-publication-and-versioning`, guarantee 2).
5. *Proposed.* Guidance and answers are given without waiting for a person, and every one given since the last review is in the Standards proposer's next review ("Guidance is given without waiting for a person and reviewed afterwards"; graph mode and mode reason, candidate).
6. Guidance approves, refuses or gates no team's choice; the team makes and records its own ("Guidance is help, not an approval of the team's choice"; `pt:catalog/contract/architecture-and-framework-selection`, guarantee 1). It decides no exception, and approves, versions or retires no standard (entry, Exceptions).
7. Guidance names the testable checks for the standard it helps to meet; the approved text is published by Standards, never here ("An approved standard is given guidance to meet it", "The approved text is published by Standards, not here"; steward survey, Architecture & Standards 5).
8. Advice for a proposal Standards returns is marked "returned" with the reason, is not withdrawn, and binds no team ("Advice for a returned proposal is marked \"returned\" with the reason"; steward survey, Architecture & Standards 5).

Not promised, because nothing recorded supports it: that a team's question is answered by a set time; that guidance is given for a superseded version.

## Error behaviour

New codes are reported in the run notes; the others exist in a team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Guidance is asked for a standard Standards has not approved | `mgmt.not-ready.standard-not-approved` (existing, Management) | No guidance is published for it as a standard (guarantee 4) | Takes it through Standards; a proposal may be shown only as advice |
| Guidance is asked for a standard that is not published | `mgmt.not-found.standard-not-published` (existing, Management) | Nothing is published | Checks which standard is meant |
| A proposal is to be shown as binding, or without the advice marking | `tech.declined.standard-proposal-binds-no-team` (existing, Technical) | It is not shown that way (guarantee 3) | Shows it as advice, or waits for Standards' decision |
| Guidance is asked to require more than the approved standard, or to approve or gate a team's choice | `tech.declined.standard-guidance-adds-no-requirement` | Nothing is required or approved (guarantees 2 and 6) | The team decides within the approved standard; for an exception, asks Standards |
| *Proposed.* Guidance or an answer is asked for and none exists | `tech.not-found.standard-guidance-not-found` | Nothing is returned | Checks which standard is meant, or asks for guidance |
| The approved text is asked to be published here | `tech.declined.standard-guidance-adds-no-requirement` (existing, Technical; a closer code is listed in the survey knock-on notes) | Nothing is published here as the approved text (guarantee 7) | Reads the approved text from Standards' publication |
| Advice is to be marked "returned" and no returned proposal exists | `tech.not-found.standard-proposal-not-found` (existing, Technical) | Nothing is marked (precondition 5) | Checks which proposal is meant |
| *Proposed.* A team's question is to be taken in and no row carries it to Technical standards | `tech.undecided.standards-question-route-not-defined` | Nothing is answered on an assumed route | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The review afterwards finds guidance or an answer wrong and no rule says what follows | `tech.undecided.standard-guidance-found-wrong-at-review` | The guidance stays as given; nothing is withdrawn on an assumption | Stops and raises the open question (entry, open question 4) |
| *Proposed.* Guidance is needed for a new version, or for how long teams have to move to it | `mgmt.undecided.standard-version-and-transition-rules` (existing, Management) | No transition is stated on an assumed rule | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map; no catalog entry): guarantees 3 and 4, `mgmt.not-ready.standard-not-approved`, `tech.declined.standard-proposal-binds-no-team`.
- "Proposals that aren't approved stay advice" (Technical context map, section 2; a row, not a catalog rule): guarantee 3.
- Context-map design rule, interfaces to Product Teams are never routine approval gates (`CLAUDE.md`): guarantees 2 and 6, `tech.declined.standard-guidance-adds-no-requirement`.
- No catalog policy or invariant. Guarantee 5 rests on the graph's candidate mode.

## Related capabilities

Edges to other capabilities of `tech:journey/technical-standard-proposal`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Standards publication and guidance | requires | Technical standards approval (`mgmt:capability/technical-standards-approval`) | Precondition 1: guidance is given only for a standard Standards has approved (stage 5 before stages 6 and 8; Technical domain map, Decisions from review "Who approves technical standards?") |
| Standards publication and versioning (`mgmt:capability/standards-publication-and-versioning`) | precedes | Standards publication and guidance | Standards publishes the approved text; guidance follows it (steward survey, Architecture & Standards 5). Stage 6 before stage 8 |
| Standards check definition (`tech:capability/standards-check-definition`) | precedes | Standards publication and guidance | Guidance names the testable checks (precondition 1; steward survey, Architecture & Standards 5). Stage 7 before stage 8. Not `requires`: whether every standard has a testable check is not recorded |

Not reported: an edge with Architecture and framework selection (stage 8), because the team's choice starts from its own need, not from guidance (`pt:catalog/contract/architecture-and-framework-selection`, Inputs, "when they exist").

## Links

- Capability entry: [`../capabilities/standards-publication-and-guidance.md`](../capabilities/standards-publication-and-guidance.md)
- Specification: [`../specifications/standards-publication-and-guidance.feature`](../specifications/standards-publication-and-guidance.feature)
- Rules: none in a catalog.
- Decisions: Technical domain map, Decisions from review, "Who approves technical standards?" and "Who proposes retiring an approved standard, and who decides an exception to one?"; steward survey, Architecture & Standards 5.
- Cross-domain contracts it relies on: [`technical-standards-to-product-engineering-technical-standards`](technical-standards-to-product-engineering-technical-standards.md) (written with this contract); [`technical-standards-to-standards-proposed-and-approved-standards`](technical-standards-to-standards-proposed-and-approved-standards.md) (the approved standard comes back on it); Management's [`standards-to-product-engineering-approved-standards`](../../../management/knowledge-catalog/contracts/standards-to-product-engineering-approved-standards.md) (the approved text on Standards' own row).

## Open questions

1. The boundary with Standards' publication: decided (Architecture & Standards 5); stage 6 of the journey and the graph description to follow (entry, open question 1).
2. How a team's question reaches Technical standards (entry, open question 2): precondition 3.
3. When a proposal is shown to teams (entry, open question 3): precondition 2. Narrowed (Q-004, second confirmation cycle, 10 December 2026): whether the teams a standard would bind are heard before submission is settled, in `tech:capability/standards-proposal-drafting` (precondition 6, guarantee 8, `tech.not-ready.binding-teams-not-heard`; tech2-034), and a proposal shown here is already marked as advice (guarantee 3); `tech.undecided.standards-consultation-before-submission` is removed from this contract with no replacement. Closed (third open register, tech3-047, 10 December 2026): a proposal may be shown, marked "proposed, not approved", from its submission to Standards until Standards decides (precondition 2).
4. What follows a review that finds guidance wrong (entry, open question 4).
5. Guidance on a new version (entry, open question 5).
6. What the row "technical standards" carries (entry, open question 6).
7. Guarantee 5 rests on a @proposed scenario and the candidate mode; the other guarantees rest on decided scenarios and Architecture & Standards 5.

---
id: mgmt:catalog/contract/obligations-register-publication
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/obligations-register-publication
graph_nodes: [mgmt:capability/obligations-register-publication]
sources:
  - mgmt:catalog/capability/obligations-register-publication
  - mgmt:catalog/specification/obligations-register-publication
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 3)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-089)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-044)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-049)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-015, mgmt5-016)
  - bss:catalog/contract/compliant-path-design
---

# Obligations register publication: capability contract

Promises every domain that the legal and regulatory obligations binding the corporation are published once, each with its required controls, in a stable versioned form that a role holder has approved, and that nothing unapproved is ever shown as published. It promises no advice on how to meet an obligation, and it states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A new or changed law, regulation or binding obligation | That something may bind the corporation, and where it comes from | Compliance (regulators' notices; Regulator relationship management); Regulatory & compliance advisory (Business Support, "Legal obligations"), which watches the law and passes each change to Compliance (steward survey, Business Support, Legal 14). Privacy & data protection reads the register and is not a source of changes in the law (same decision) | no | always |
| An obligation or control a risk treatment creates | A requirement and the risk it answers | Enterprise risk ("Obligations; control status", both ways) | no | when a risk treatment creates one |
| A reserved matter a team refers | A constraint that only the Management Team's Compliance can settle, which Business Support's compliant-path design has named reserved and the team refers itself (referred, not escalated; Q-046). Every such matter comes here; a sanctions or export-control matter is passed on inside Compliance to `mgmt:capability/trade-compliance-programme` (fourth open register, bss4-049; guarantee 11) | The referring team, on the team-level row "Any team (the subdomain that refers, named in the message) to Compliance" (fifth open register, mgmt5-015); taken in by its own intake step, not by the hand-over to counsel | no | when a team refers one |
| Sanctions and export-control obligations | Obligations of the trade-compliance programme | Compliance (Trade compliance officer, contributing role) | no | when the programme has one for the register |
| Outside counsel's identification | Which obligations bind the corporation (regulatory advice) | External legal counsel (external party; through Compliance's anti-corruption layer) | no | always (graph mode reason, candidate) |
| The required controls | The controls that meet an obligation. *Proposed:* Open: who defines them and their owners (entry, open question 7) | Compliance | no | always |
| *Proposed.* Where the corporation's people and customers are | Which US states, and Canadian provinces, are involved | Open: not listed anywhere (entry, open question 4) | no | when an obligation depends on the place |

No fact about a person is an input. Human Resources sends Risk & Compliance aggregates only (context map, section 2).

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The published version of the obligations register | Obligations and their required controls, in one stable versioned form | Every domain (context map, section 2, "Risk & Compliance → all domains") | no |
| Regulatory requirements | The part of the version that becomes working standards | Standards | no |
| Employment rules | The part that makes hiring lawful | Talent acquisition | no |
| Payroll tax and employment rules | The part that makes pay lawful (Management glossary) | Payroll & benefits | no |
| Securities and offering rules | The part that governs raising capital | New investor relations | no |
| Tax rules | The part filings follow | Tax & statutory filings | no |
| Health and safety obligations | The part Organizational well-being runs day to day | Organizational well-being | no |
| Obligations | Obligations as they bear on the risk picture | Enterprise risk | no |
| Legal obligations | The published version, which Regulatory & compliance advisory explains and never keeps a version of | Regulatory & compliance advisory (Business Support) | no |
| Privacy obligations | The part that concerns privacy, read directly from the register (steward survey, Business Support, Legal 14) | Privacy & data protection (Business Support) | no |
| Employment obligations | The part that bears on hiring and onboarding materials, read directly from the register; explanation is asked of Regulatory & compliance advisory only when needed (steward survey, Business Support, People Enablement 3) | People-practice training & materials (Business Support; `bss:capability/hiring-and-interviewing-training`, `bss:capability/onboarding-and-feedback-materials`) | no |
| Marketing obligations | The obligations that apply to marketing, advertising, consent and privacy, read directly from the register for marketing methods and training; explanation is asked of Regulatory & compliance advisory only on request, with no second channel (second confirmation cycle, Q-097, option a; Legal 6 and 14; People Enablement 3) | Marketing methods & training (Business Support; `bss:capability/marketing-compliance-guidance`), on the row Compliance to Marketing methods & training | no |
| Declaration of a mandatory change | A change that comes from a legal obligation, declared mandatory with its date | Shared services management (publishes it to the teams, tracks progress, takes requests for a later date; conflict 13) | no |
| A legally required condition of employment | The register entry of a condition of employment the law requires, which Talent acquisition cites when it publishes the condition (open register, mgmt-089) | Talent acquisition (`mgmt:capability/conditions-of-employment-publication`) | no |

The named parts follow the context-map rows and the graph's `relates_to` edges; they are parts of one version, not separate publications (guarantee 2).

## Preconditions

1. Something that may bind the corporation has been identified or has changed (entry, "Starts when"; `mgmt:journey/obligation-adoption`, stage 1).
2. Outside counsel has identified whether and how it binds the corporation (graph mode reason, candidate; context map, External legal counsel and Compliance, "Regulatory advice"; scenario "A binding obligation is published with its required controls").
3. The controls that meet the obligation are defined (graph description, "with their required controls"; scenario "An obligation without required controls is not published").

## Guarantees

1. Every obligation in a published version stands with its required controls ("A binding obligation is published with its required controls"; "An obligation without required controls is not published").
2. Obligations are published once: there is one register, every domain reads the same published version and none keeps its own ("Every domain uses the same published version"; policy, points 1 and 2).
3. A change is published as a new version, and versions can be told apart ("A changed obligation is published as a new version"; policy, point 3).
4. Nothing is published until the accountable role has approved the version; until then the last published version stands ("Nothing is published without approval"; graph mode, candidate).
5. The publication never advises a team on how to meet an obligation and never approves or stops a team's work: explanation and help sit in Business Support (entry; policy, point 4; graph edge to Regulatory & compliance advisory, "advice to Product Teams on them").
6. A published version holds no personal data (Inputs; context map, section 2, "HR sends aggregates only").
7. Translation of an obligation into working standards starts only after the obligation is published: Standards takes the published version, never a draft ("Translation into standards starts only after publication"; steward survey Risk & Compliance 12). In `mgmt:journey/obligation-adoption`, publication (stage 5) comes before translation (stage 4 today).
8. The published register is the single source of the obligations that bind the corporation: no Business Support view stands beside it, Regulatory & compliance advisory's obligation tracking only feeds it, and Privacy & data protection, People-practice training & materials and Marketing methods & training (second confirmation cycle, Q-097) read it directly ("The register is the single source and is read directly"; steward survey, Business Support, Legal 14 and People Enablement 3).
9. Compliance declares a mandatory change that comes from a legal obligation and fixes its date; it does not publish to the teams or track delivery, which Shared services management does, with requests for a later date ("Compliance declares a legal change and Shared services management carries it to the teams"; conflicts outcome, conflict 13).

10. The register is the single source of any condition of employment that the law requires; the legal text is held only in the register entry, and the published condition cites that entry without restating it. A condition Durion sets itself is not in the register ("A condition of employment required by law is held once, in the register"; open register, mgmt-089).
11. Every reserved matter a team refers to Compliance is received here, in one place; a sanctions or export-control matter is passed on inside Compliance to the trade-compliance programme. Receiving a matter approves or stops nothing the team does ("A reserved matter a team refers is received in one place"; fourth open register, bss4-049).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A version is to be read or passed on as published and it is not approved | `mgmt.not-ready.obligations-version-not-approved` | The last published version stands (guarantee 4) | Take the draft to approval |
| A draft version is declined at approval | `mgmt.declined.obligations-version-not-accepted` | Nothing is published; the last published version stands | Change the draft and propose it again |
| An obligation is put forward with no required control | `mgmt.not-ready.required-controls-not-defined` | The obligation is not published in that version (guarantee 1) | Have the controls defined. Open: who defines them |
| *Proposed.* Outside counsel does not deliver its identification, or cannot say whether the obligation binds | `mgmt.provider-unavailable.counsel-identification-not-delivered` | Nothing rests on a missing identification; no version is drafted from it. Open: what domains do meanwhile | Ask counsel again; the handling beyond that is open |
| A domain asks for the obligations on a subject and place and none is published | `mgmt.not-found.obligation-not-in-register` | Nothing is returned, and the absence is not a statement that no obligation exists | Ask Compliance to have the subject identified |
| *Proposed.* An obligation depends on a US state or a Canadian province and the places involved are not listed | `mgmt.undecided.jurisdictions-not-listed` | No state or province is assumed | Stop and raise the open question (entry, open question 4) |
| *Proposed.* An obligation has changed and no agreed message tells a domain that relies on it, other than the readers named in guarantee 8 | `mgmt.undecided.obligation-change-notice` | The new version is published; nothing is guaranteed about who has been told beyond the context-map links and the direct readers | Stop and raise the open question (entry, open question 1) |
| *Proposed.* The form an obligation is to be published in is needed and not defined | `mgmt.undecided.published-form-of-obligations` | Open | Stop and raise the open question (entry, open question 2) |

## Rules enforced

- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: guarantees 1 to 3 (points 1 to 3) and guarantee 5 (point 4).

## Related capabilities

Only capabilities of `bss:journey/framework-or-law-change-realignment`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Obligations register publication | precedes | Legal constraint explanation (`bss:capability/legal-constraint-explanation`) | Stage 1 then stage 2 of the journey: the changed obligation is published before Business Support explains what it means for the materials. Whether the explanation *requires* a published version is for Business Support's contract to say |
| Obligations register publication | triggers | Hiring and interviewing training (`bss:capability/hiring-and-interviewing-training`) | A published change to an employment obligation starts the revision, read directly from the register; revision does not wait for an explanation (guarantee 8; steward survey, Business Support, People Enablement 3). Proposed; the graph edge is listed in the knock-on notes |
| Obligations register publication | triggers | Onboarding and feedback materials (`bss:capability/onboarding-and-feedback-materials`) | As above (People Enablement 3). Proposed |
| Obligations register publication | triggers | Mandatory cross-team change coordination (`mgmt:capability/mandatory-cross-team-change-coordination`) | Compliance declares a change whose basis is a legal obligation mandatory for every team; Shared services management then publishes and tracks it (survey knock-on conflict 13, `survey-knock-on/conflicts/OUTCOME.md`; graph edge) |

No edge is reported to Hiring procedures or Role and pay frameworks: in this journey the three are alternative triggers of stage 1, not steps in an order. (In `mgmt:journey/hiring-procedure-maintenance` the register comes before the procedures; that is another journey.)

## Links

- Capability entry: [`../capabilities/obligations-register-publication.md`](../capabilities/obligations-register-publication.md)
- Specification: [`../specifications/obligations-register-publication.feature`](../specifications/obligations-register-publication.feature)
- Rules: [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: none specific to this capability. Neighbouring: Management domain map, Decisions from review, "How do insurers' requirements reach the published conditions of employment?" ("Compliance supplies the conditions the law requires").
- Cross-domain contracts it relies on: [`compliance-to-regulatory-compliance-advisory-legal-obligations`](compliance-to-regulatory-compliance-advisory-legal-obligations.md)

## Open questions

1. *Decided 7 December 2026 (steward survey, Business Support, People Enablement 3):* People-practice training & materials reads the published register directly (guarantee 8). The context-map row for that reading is drawn (Management context map, Business Support Team, "The obligations register (employment obligations), read directly"). *Decided 10 December 2026 (second confirmation cycle, Q-097):* Marketing methods & training reads it directly in the same way, on a new row Compliance to Marketing methods & training. How a changed role and pay framework or hiring procedure reaches People Enablement is not this capability's question.
2. *Decided 7 December 2026 (steward survey, Business Support, Legal 14):* the register is the single source (guarantee 8); `mgmt.undecided.register-and-advisory-view-differ` is no longer raised here.
3. *Settled:* precondition 2 rests on the decided scenario "A binding obligation is published with its required controls" and guarantee 4 on the accepted entry, Exceptions (round 5b).
4. What the approval covers (entry, open question 9), and who defines the required controls (entry, open question 7).
5. Outputs to Organizational well-being and Enterprise risk have a context-map row and no `relates_to` edge from this capability in the graph; the outputs follow the context map.
6. The existing code `mgmt.not-ready.payroll-rules-not-published-for-work-location` (payroll tax withholding) is the payroll-side view of `mgmt.not-found.obligation-not-in-register`; they are not merged here.
7. *Decided 11 December 2026 (fourth open register, bss4-049):* this capability receives every reserved matter a team refers (Inputs; guarantee 11), closing conflict C9. *Decided 11 December 2026 (fifth open register, mgmt5-015, consent):* a team's referral arrives on one team-level row into the Management Team, "Any team (the subdomain that refers, named in the message) to Compliance", and is taken in by its own intake step (`record-reserved-matter-referral` in the tool design, a Proposal), not by the hand-over to counsel; a sanctions or export-control matter goes on to the trade-compliance programme (mgmt5-016). Still open: what this capability does with a recorded matter that is not a new or changed obligation.
8. *Decided 9 December 2026 (open register, mgmt-089):* the register is the single source of a legally required condition of employment (guarantee 10). Closed. The tool design gives Talent acquisition the entry to cite through the query `read-required-condition-entry` (second open register, mgmt2-044).

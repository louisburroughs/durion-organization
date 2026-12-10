---
id: mgmt:catalog/contract/compliance-to-organizational-well-being-health-and-safety-obligations
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/compliance
  to: mgmt:subdomain/organizational-well-being
  carries: "Health and safety obligations; reporting back"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/compliance
  - mgmt:subdomain/organizational-well-being
  - mgmt:capability/health-and-safety-obligation-tracking
  - mgmt:capability/workplace-health-and-safety
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Compliance to Organizational well-being; section 2, All domains to Risk & Compliance and Risk & Compliance to all domains)
  - ontologies/management/domain-models/domain-map.md (Compliance row; Organizational well-being row; Decisions from review, who owns workplace health and safety)
  - mgmt:catalog/capability/health-and-safety-obligation-tracking
  - mgmt:catalog/contract/health-and-safety-obligation-tracking
  - mgmt:catalog/contract/workplace-health-and-safety
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - ontologies/management/knowledge-graph/graph.yaml (candidate capabilities and roles; none agreed)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
---

# Health and safety obligations: cross-domain contract

Compliance makes the workplace health and safety obligations that bind the corporation known to Organizational well-being, as published, so that health and safety is run day to day against them; Organizational well-being reports back the incident facts Compliance needs to track the obligations and make the reporting they require. It promises nothing about how Organizational well-being follows up a report or supports a person.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Compliance | Organizational well-being | Health and safety obligations; reporting back | Well-being runs health and safety day to day; Compliance tracks the obligations |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. Section 2 of the same map sets two patterns that bear on it: "Risk & Compliance → all domains", an open host service with a published language ("Obligations and required controls are published once in a stable form that every domain consumes as is"); and "All domains → Risk & Compliance", with an anti-corruption layer in Risk & Compliance, where "HR sends aggregates only". The row's "reporting back" carries incident facts that identify nobody (steward survey Risk & Compliance 7; open question 1).

## Owner

Compliance subdomain, Risk & Compliance domain, Management Team. It owns the meaning of the obligations it exposes. Organizational well-being (Human Resources domain) consumes them as published and owns the day-to-day running of health and safety, the health and safety record and every decision on following up a report. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/health-and-safety-obligation-tracking` (graph edge to Organizational well-being, "day-to-day running of health and safety; source of the records to report from"). Receiving capability: `mgmt:capability/workplace-health-and-safety` (its contract's Inputs name "The health and safety obligations" from Compliance on this row).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The health and safety obligations | The published workplace health and safety obligations and their required controls, in the obligations register's stable form, for the places where people work | no | Once published (`mgmt:catalog/contract/health-and-safety-obligation-tracking`, guarantee 1). Open: none is published yet, because the places where people work are not listed (open question 3) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The incident facts (reporting back) | The facts of a health and safety incident as recorded in Organizational well-being, for the tracking of obligations and reporting (`mgmt:catalog/contract/workplace-health-and-safety`, guarantee 3) | no: incident facts reach Compliance de-identified; named evidence the law requires is kept and inspected inside Human Resources (steward survey Risk & Compliance 7; Human Resources 16) | For a report or a filing that needs them. Open: whether every incident is reported back, or only those an obligation requires (open question 2) |

## Permitted interactions

Kind of interface: a published constraint (the obligations, consumed as is) with an agreed message coming back (the incident facts). It is not an approval gate on Organizational well-being's work.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Compliance | Publish the health and safety obligations; ask for the incident facts a report or a filing needs | Follow up a report, decide support for a person or run health and safety day to day (Decisions from review) |
| Compliance | | Ask for, or receive, a fact that identifies a person (steward survey Risk & Compliance 7) |
| Organizational well-being | Apply the obligations as published; report back the incident facts it recorded | Keep a version of the obligations of its own, or translate them (policy, point 2) |
| Organizational well-being | | Report to a regulator or government agency: reporting is tracked in Compliance (`mgmt:catalog/contract/workplace-health-and-safety`, guarantee 3) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Obligation | Management | A legal or regulatory requirement that binds the corporation |
| Obligations register | Management | Where the health and safety obligations are published |
| Incident facts | Management | What is reported back; they identify nobody (steward survey Risk & Compliance 7) |
| Health and safety report | Management | The employee's report that the incident facts are drawn from; it stays in Organizational well-being |
| Health and safety obligations | none | The context-map row's words; in no glossary (reported for the Management glossary) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| No health and safety obligation is published for the place where a person works | `mgmt.not-found.obligation-not-in-register` | Organizational well-being asks Compliance to have the subject identified, and applies no other place's obligations (its own code: `mgmt.not-ready.health-and-safety-obligations-not-published-for-work-location`) |
| Compliance needs incident facts for a report or a filing and none have been reported back | `mgmt.not-ready.filing-content-not-supplied` | Organizational well-being reports back what it has recorded; nothing is made up |
| A fact that identifies a person is offered or asked for on this link | `mgmt.not-permitted.fact-identifies-a-person` | Nothing identifying a person is passed; Organizational well-being reports the incident facts de-identified and keeps any named evidence the law requires (steward survey Risk & Compliance 7; confirmations of 10 December 2026, point 16) |
| The follow-up of a report, or support for a person, is asked of Compliance | `mgmt.declined.health-and-safety-follow-up-kept-in-organizational-well-being` | Organizational well-being keeps it |
| An obligation depends on a US state or a Canadian province and the places are not listed | `mgmt.undecided.jurisdictions-not-listed` | Stops and raises the open question |

## Links

- Capability contracts on each side: Compliance: [`health-and-safety-obligation-tracking`](health-and-safety-obligation-tracking.md). Organizational well-being: [`workplace-health-and-safety`](workplace-health-and-safety.md).
- Specifications: [`../specifications/health-and-safety-obligation-tracking.feature`](../specifications/health-and-safety-obligation-tracking.feature), [`../specifications/workplace-health-and-safety.feature`](../specifications/workplace-health-and-safety.feature)
- Rules: [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: Management domain map, Decisions from review, "Who owns workplace health and safety?"

## Open questions

1. *Settled (steward survey Risk & Compliance 7; Human Resources 16):* the incident facts reported back identify nobody; named evidence the law requires is kept and inspected inside Human Resources. `mgmt.undecided.incident-facts-identifying-a-person` is no longer used here (confirmations of 10 December 2026, point 16).
2. Whether every incident is reported back, or only what an obligation requires; nothing recorded.
3. No health and safety obligation is published for any place: the US states (and, later, Canadian provinces) where people work are not listed.
4. Whether `mgmt:capability/workplace-health-and-safety` is the receiving end is taken from its contract; it is for `mgmt-human-resources` to confirm. Needs agreement from `mgmt-human-resources`.
5. How a new version of the obligations is made known to Organizational well-being: the policy records it only for the links the context maps carry, and this row does not say.

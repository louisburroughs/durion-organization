---
id: mgmt:catalog/capability/workplace-health-and-safety
status: accepted
steward: mgmt:role/well-being-and-safety-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/workplace-health-and-safety]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Organizational well-being; Risk & Compliance, Compliance; Decisions from review, "Who owns workplace health and safety?", "Where does a team member's long absence sit?", "Who leads when a government agency opens an inquiry or audit?")
  - ontologies/management/domain-models/context-map.md (Compliance to Organizational well-being, health and safety obligations and reporting back; Organizational well-being to Enterprise risk, aggregate people risk; All domains to Risk & Compliance, "HR sends aggregates only")
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/long-absence; mgmt:journey/health-and-safety-report; mgmt:journey/health-and-safety-reporting; mgmt:journey/people-risk-reporting; mgmt:journey/regulatory-inspection)
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/capability/leave-administration
  - mgmt:catalog/capability/device-provisioning-and-lifecycle
  - mgmt:catalog/capability/well-being-programmes
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:rag/research-note-employee-records-and-benefits
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7)
---

# Workplace health and safety

Runs workplace health and safety day to day for a remote workforce, including receiving and following up reports of hazards, injuries and illness.

**Scope of this draft.** Written for the journey *Supporting an employee through a long absence* (`mgmt:journey/long-absence`), where the capability takes part in the return to work (stage 6). Receiving and following up a report is stated as far as the graph and the recorded decisions go.

No law is stated here. The RAG holds no source on workplace health and safety, on injury and illness records, on workers' compensation or on workplace accommodation, in the US (federal or any state) or in Canada; the research note on employee records lists the first two as not researched. See Open questions.

## Where it sits

Organizational well-being subdomain, Human Resources domain, Management Team (Management domain map: "Also workplace health and safety day to day; Compliance tracks the obligations and reporting"; Decisions from review, "Who owns workplace health and safety?"). A subdomain says where the responsibility lives; it does not act.

From the graph's `relates_to` edges: Compliance tracks the health and safety obligations and the reporting, and is the destination of incident facts; Workplace technology & support is the source of the devices and equipment people work with; Enterprise risk is the destination of health and safety trends as aggregate people risk.

## Roles

- Accountable: Well-being and safety coordinator (`mgmt:role/well-being-and-safety-coordinator`).
- Contributing: none recorded in the graph.
- In the journeys: the Payroll and benefits administrator and the Workplace technology administrator at the return to work (`mgmt:journey/long-absence`, stage 6); the Enterprise risk officer at support for the person after a report (`mgmt:journey/health-and-safety-report`, stage 2); the Compliance officer at preparation for an inspection (`mgmt:journey/regulatory-inspection`, stage 3).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: report intake and tracking are programmable; following up hazards, injuries and illness needs a person's judgement and care.

## Starts when

- An employee reports a hazard, an injury or an illness (`mgmt:journey/health-and-safety-report`, stage 1).
- An employee returns to work after a long absence (`mgmt:journey/long-absence`, stage 6, "Return to work, including any adjustments").

## Ends when

The report is recorded and followed up by a person, the incident facts are with Compliance, and the cause is remedied where it can be, including equipment (`mgmt:journey/health-and-safety-report`, stages 1 to 3). At a return from a long absence: the return has been followed up for health and safety.

## Exceptions

Settled by recorded decisions:

- Organizational well-being runs health and safety day to day; Compliance tracks the obligations and the reporting (Decisions from review). This capability reports nothing to a regulator; Compliance leads every government inquiry as the single point of contact (Decisions from review).
- Outside Human Resources, people-risk signals are aggregate, never individual data (Management domain map, Organizational well-being; context-map row "Aggregate people risk (no individual data)").
- In a long absence the leave is administered in Payroll & benefits and cover is planned in the member's own team (Decisions from review). This capability administers no leave and plans no cover.

Not settled; each is an open question:

- "No capability covers workplace accommodation requests (US federal and state disability rules); Well-being and Workplace technology would both be involved" (gap, `mgmt:journey/long-absence`, stage 6).
- "Workers' compensation is state-specific and no capability names it; it may sit between Well-being and Enterprise risk (insurance)" (gap, `mgmt:journey/health-and-safety-report`, stage 2).
- "The level of aggregation that keeps individuals unidentifiable in a small company is not decided" (gap, `mgmt:journey/people-risk-reporting`, stage 1).
- How far health and safety reaches into the place where a remote employee works.

## Rules it depends on

- [Obligations are published once, for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): the health and safety obligations are taken as Compliance publishes them.
- The decision on workplace health and safety (Management domain map, Decisions from review). Recorded; no catalog rule.
- "Aggregate people-risk signals for enterprise risk (never individual data)" and "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry. A report of an injury or an illness is personal data and may hold facts about a person's health.

## Used by

- `mgmt:journey/long-absence`, stage 6, "Return to work, including any adjustments".
- `mgmt:journey/health-and-safety-report`, stages 1, 2 and 3; `mgmt:journey/health-and-safety-reporting`, stage 1; `mgmt:journey/people-risk-reporting`, stage 1; `mgmt:journey/regulatory-inspection`, stage 3.

This entry was written for the first journey; the others are listed from the graph and the journey map and not covered in detail.

## Specification

[`../specifications/workplace-health-and-safety.feature`](../specifications/workplace-health-and-safety.feature)

## Contract

[`../contracts/workplace-health-and-safety.md`](../contracts/workplace-health-and-safety.md) (draft)

## Evidence

Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it.

- [`mgmt:rag/research-note-employee-records-and-benefits`](../../rag/sources/research-notes/employee-records-benefits.md), "not covered" list: injury and illness recordkeeping and safety information for a new employee were not researched; workers' compensation coverage and notices are state law and were not surveyed.

Still missing: everything on health and safety law itself (US federal and state; Canada federal and provincial), and on how it applies to people who work from home.

## Open questions

1. **Settled** (Risk & Compliance 7): nothing that identifies a person reaches Risk & Compliance by default. Incident facts go to Compliance without it; named health and safety evidence that law requires is kept and inspected inside Human Resources; a group too small to hide a person is merged or withheld, with the reason given to Enterprise risk. The size below which a group is too small is still open (journey gap above).
2. Where a request for a workplace accommodation is received and decided (journey gap). This entry decides none. Needs agreement from `mgmt-shared-operations` for the equipment side.
3. Where a workers' compensation claim sits (journey gap): between Organizational well-being and Enterprise risk (insurance). Needs agreement from `mgmt-risk-compliance`.
4. What this capability does when a person returns from a long absence. The journey lists it at stage 6 and no source says what the follow-up holds, who tells Organizational well-being of the return, or whether the reason for the absence is ever passed.
5. How far health and safety reaches into a remote employee's own workplace, and what Durion may ask about it. No source.
6. How a request for equipment reaches Workplace technology & support: the graph names it as the source of devices and equipment, and no context-map row links it to Organizational well-being.
7. The level of aggregation for health and safety trends in a small company (journey gap).
8. No health and safety obligations are published for any place where a person works; the US states where people work are not listed.
9. Where reports are kept, how long, and apart from which other records. Needs agreement from `bss-data-management-security`.
10. No state model is written: the states of a report (received, followed up, remedied) are not defined.

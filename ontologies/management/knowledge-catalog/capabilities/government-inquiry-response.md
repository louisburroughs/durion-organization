---
id: mgmt:catalog/capability/government-inquiry-response
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/government-inquiry-response]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 11)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 13)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance; Decisions from review, who leads a government inquiry or audit; who may request a legal hold)
  - ontologies/management/domain-models/context-map.md (section 1, Tax & statutory filings and Payroll & benefits to Compliance; section 3, Regulators & government agencies and Compliance; External legal counsel and Compliance; Business Support Team and Compliance)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/government-inquiry-response, stages 1, 2, 3 and 5)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/policy/compliance-leads-every-government-inquiry
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - bss:catalog/policy/who-may-request-a-legal-hold
---

# Government inquiry response

Leads the corporation's response to any government inquiry or audit as its single point of contact, gathering facts and records from the subdomain that knows the subject and requesting a legal hold directly from Records management & retention, also on behalf of Tax & statutory filings.

## Where it sits

Compliance subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Routine filings, inspections and notices are a separate capability in the same subdomain (`mgmt:capability/regulatory-filings-and-inspections`), which passes on a notice that opens an inquiry or audit. The records are kept, preserved and produced elsewhere: by the subdomain that knows the subject, and in Business Support's Records management & retention (`bss:capability/legal-hold-handling`, `bss:capability/records-production`). A lawsuit or claim is handled in Disputes & claims.

## Roles

- Accountable: Compliance officer (`mgmt:role/compliance-officer`).
- Contributing: Disputes and claims coordinator (`mgmt:role/disputes-and-claims-coordinator`), "coordination where an inquiry overlaps a dispute or legal hold already in place".
- The journey also names, at stage 3, the roles of the subject's owner: Financial controller, Employment and separation officer, Payroll and benefits administrator, and Business Support's Privacy officer and Records manager.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted, with a human-only secondary mode. Provider: in-house. Reason given in the graph: the single point of contact must be an accountable person dealing with officials; AI helps gather records and draft responses.

## Starts when

A notice from a government agency opens an inquiry or audit, on any subject (tax, employment, privacy, trade, securities or other) (`mgmt:journey/government-inquiry-response`, trigger), and the notice reaches Compliance (stage 1).

## Ends when

The inquiry is closed and its outcome is passed on to be carried out, recorded and reported (journey outcome; stages 6 and 7 use other capabilities). What closes an inquiry is not recorded; see Open questions, 6.

## Exceptions

Settled by the sources:

- Whatever the subject, the response is led in Compliance and Compliance is the single point of contact; the subdomain that knows the subject supplies facts and records and does not answer the agency itself ([policy](../policies/compliance-leads-every-government-inquiry.md), points 1 and 2).
- A need for a legal hold in Tax & statutory filings is requested through Compliance (policy, point 3; `bss:catalog/policy/who-may-request-a-legal-hold`).
- A hold is placed, and its scope set, in Records management & retention, not here (`bss:catalog/contract/legal-hold-handling`, guarantee 1).
- A response to an agency is something leaving the company ([disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md); journey stage 5 uses the outbound disclosure compliance check).
- A data protection authority's later inquiry into a breach is led here; Privacy & data protection gave the breach notice and supplies the facts (steward survey, Business Support, Data Management & Security 7).
- A securities regulator's inquiry on an offering filing or periodic disclosure is taken over here; New and Existing investor relations supply the facts (steward survey Finance & Investor Relations 14).
- Compliance asks to lift only the holds it requested, through this capability; a hold another requester placed is not lifted at Compliance's request (steward survey, Business Support, Data Management & Security 13).

Not settled; each is an open question:

- Where the line runs between a routine inspection or notice and an inquiry or audit.
- Which operation widens or releases a hold (open question 4).
- When an inquiry has "turned into litigation" and passes to Disputes & claims (journey, "Leads to").
- The subject's owner does not supply, or disputes, the facts.

## Rules it depends on

- [Compliance leads every government inquiry or audit as the single point of contact](../policies/compliance-leads-every-government-inquiry.md) (Management Team, draft; written in this run from the recorded decision).
- [Who may request a legal hold](../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md) (Business Support Team, draft).
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft).
- [People risk is reported in aggregate only](../policies/people-risk-reported-in-aggregate-only.md) (Management Team, draft): it bears on whether employee records may reach Compliance for an inquiry (Open questions, 8).
- No external constraint is linked. What the law requires of a response to an agency, of preservation or of a deadline (US federal law and the law of each US state involved; in Canada, federal and provincial law) is not in the RAG, and no law is stated here.

## Used by

- `mgmt:journey/government-inquiry-response`, stages 1 ("Receipt of the notice and passing to Compliance"), 2 ("Request for a legal hold"), 3 ("Gathering of facts and records from the subject's owner") and 5 ("Responses to the agency").
- Also, in the graph, not taken through phase 5 for this capability: `mgmt:journey/legal-hold` (stages 1 and 2), `mgmt:journey/official-mail-and-service-routing` (2), `mgmt:journey/tax-assessment-or-audit` (1 and 5), and Business Support journeys on breach notification and records production.

## Specification

[`../specifications/government-inquiry-response.feature`](../specifications/government-inquiry-response.feature)

## Contract

[`../contracts/government-inquiry-response.md`](../contracts/government-inquiry-response.md) (draft)

## Open questions

1. The line between a routine inspection or notice and an inquiry or audit (gap in `mgmt:journey/regulatory-inspection`, stage 2). It decides which capability handles a notice.
2. *Decided 7 December 2026 (steward survey Risk & Compliance 14):* Disputes & claims instructs outside counsel for an inquiry, engaged through Corporate purchasing, with Compliance leading the inquiry. Stage 4 of the journey is to use Outside counsel instruction.
3. *Decided 7 December 2026 (steward survey Risk & Compliance 13):* a penalty or settlement with an agency is decided in Disputes & claims within delegated limits; above a limit the CEO decides, once Governance adds it to its list of CEO decisions, and the settlement is signed in Governance; the board decides material matters. Stage 6 of the journey is to use Dispute settlement and resolution. The limits themselves are not set.
4. *Decided 7 December 2026 (steward survey Risk & Compliance 10):* Compliance requests holds, may widen one while gathering, and requests release at closure. No operation yet widens or releases a hold.
5. No context-map row carries a notice from Governance (official mail, registered agent) to Compliance, and none carries facts and records for an inquiry from Employment & separation, Governance or Business Support's Privacy & data protection, or the records Records production hands over. Rows exist from Tax & statutory filings, Payroll & benefits, Capital planning and New and Existing investor relations, and for Business Support's privacy review.
6. What closes an inquiry, and what its record holds.
7. When an inquiry becomes litigation and what passes to Disputes & claims; and how the two work together when an inquiry overlaps a dispute already in hand (the graph gives the Disputes and claims coordinator a contributing role).
8. Whether facts and records about a named employee may reach Compliance for an inquiry, given that Human Resources sends Risk & Compliance aggregates only (context map, section 2) and "personal data stays inside this domain". *Decided in part (steward survey Risk & Compliance 11):* records go to Compliance for an inquiry with a privacy review only when personal data is found in them, and an AI agent may hold time-limited restricted-repository access recorded as a grant on its own identity, with a person accountable for its use. How this sits with Risk & Compliance 7 (nothing identifying a person by default) for an inquiry is not stated; needs agreement from `mgmt-human-resources` and `bss-data-management-security`.
9. How this capability and Privacy & data protection share a privacy inquiry: Business Support's context map connects data protection authorities to Privacy & data protection. Needs agreement from `bss-data-management-security`.
10. *Decided 7 December 2026 (steward survey Risk & Compliance 10):* routine questions on a filed tax return stay in Tax & statutory filings; an assessment, enquiry or audit runs this journey, of which `mgmt:journey/tax-assessment-or-audit` is a concrete case. The Tax authorities row in the context map ("Filings, assessments") is to be read accordingly.
11. Whether the disclosure gate applies to every response, and how its two halves combine (the gate's scope is open).
12. Outside evidence is missing; see the notes of this run (`evidence_needed`). No law is stated here.

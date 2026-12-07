---
id: mgmt:catalog/capability/health-and-safety-obligation-tracking
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/health-and-safety-obligation-tracking]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 10)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance row; Human Resources, Organizational well-being row; Decisions from review, who owns workplace health and safety)
  - ontologies/management/domain-models/context-map.md (section 1, Compliance to Organizational well-being; section 2, All domains to Risk & Compliance and Risk & Compliance to all domains; section 3, Regulators & government agencies and Compliance)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/regulatory-filing, stage 2; mgmt:journey/health-and-safety-reporting, stages 2 and 3; mgmt:journey/health-and-safety-report, stage 4)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, role and journeys; none agreed)
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/contract/workplace-health-and-safety
  - mgmt:catalog/contract/regulatory-filings-and-inspections
---

# Health and safety obligation tracking

Tracks the workplace health and safety obligations that apply to the corporation and makes the reporting they require, from what is recorded day to day in Organizational well-being.

## Where it sits

Compliance subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Health and safety is run day to day in Organizational well-being (Human Resources), which is "the source of the records to report from" (graph edge); Compliance tracks the obligations and the reporting (Decisions from review, "Who owns workplace health and safety?"). The context-map row "Compliance → Organizational well-being: Health and safety obligations; reporting back" carries the link. The obligations themselves are published once in the obligations register (`mgmt:capability/obligations-register-publication`); a routine compliance filing is submitted in `mgmt:capability/regulatory-filings-and-inspections`; regulators and government agencies are an external party that connects through Compliance's anti-corruption layer ("Filings, inspections, notices").

## Roles

Candidates from the graph; none is agreed.

- Accountable: Compliance officer (`mgmt:role/compliance-officer`).
- Contributing: none in the graph.
- The journeys also name, beside it, the Employment and separation officer (stage 2 of `mgmt:journey/regulatory-filing` and of `mgmt:journey/health-and-safety-reporting`, for employee records) and the Well-being and safety coordinator (day-to-day recording).

## How it is done

Candidate. Mode: AI-led, human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: tracking is rule-based and AI can prepare reports from recorded data; a role holder approves each report made to an authority.

## Starts when

A health and safety report or filing falls due, a reportable injury or illness is recorded in Organizational well-being (`mgmt:journey/health-and-safety-reporting`, trigger), or a routine compliance filing that needs health and safety content is being prepared (`mgmt:journey/regulatory-filing`, stage 2).

## Ends when

The health and safety content is supplied for the filing, or the report to an authority has been approved and recorded, and the tracking of the obligation is up to date.

## Exceptions

Settled by the sources:

- The obligations are those Compliance has published, taken as published; no other version is kept ([policy](../policies/obligations-published-once-for-every-domain.md), points 1 and 2).
- Health and safety is run day to day in Organizational well-being; this capability follows up no report and decides no support for a person (Decisions from review; `mgmt:catalog/contract/workplace-health-and-safety`, guarantees 1 to 3).
- Nothing is reported to an authority until a role holder has approved it (graph mode reason, candidate).
- No content is made up: what Organizational well-being has not recorded and supplied is not stated (`mgmt:catalog/contract/regulatory-filings-and-inspections`, guarantee 7).

Not settled; each is an open question:

- Which US states' rules apply depends on where people work, and those places are not listed (gap, `mgmt:journey/health-and-safety-reporting`, stage 2).
- Whether the incident facts Organizational well-being passes may identify a person. The row says "reporting back"; section 2 of the same context map says Human Resources sends Risk & Compliance aggregates only.
- Whether a report to an authority is submitted from here or through Regulatory filings and inspections (`mgmt:journey/health-and-safety-reporting`, stage 3, names both).
- Who signs a report or filing for the corporation (gap, `mgmt:journey/regulatory-filing`, stage 4).
- Where a workers' compensation claim sits (gap, `mgmt:journey/health-and-safety-report`, stage 2).

## Rules it depends on

- [Obligations are published once, for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft).
- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft): applies through Regulatory filings and inspections; whether it reaches a health and safety report made directly is open.
- [The list of who may bind the company is kept in Governance](../policies/signing-authority-kept-in-governance.md) (Management Team, draft): who signs is open.
- The decision on workplace health and safety (Management domain map, Decisions from review); and "HR sends aggregates only" (Management context map, section 2). Recorded; no catalog rule.
- No external constraint is linked. Injury and illness recordkeeping and reporting (US federal law and the law of each US state involved, including any state plan; in Canada, federal law for federally regulated work and provincial law otherwise) are not in the RAG, and no law is stated here.

## Used by

- `mgmt:journey/regulatory-filing`, stage 2, "Gathering of content from the owning domains".
- Also, in the graph, not taken through phase 5 for this capability: `mgmt:journey/health-and-safety-reporting` (stages 2 and 3) and `mgmt:journey/health-and-safety-report` (stage 4).

## Specification

[`../specifications/health-and-safety-obligation-tracking.feature`](../specifications/health-and-safety-obligation-tracking.feature)

## Contract

[`../contracts/health-and-safety-obligation-tracking.md`](../contracts/health-and-safety-obligation-tracking.md) (draft). Cross-domain contract for the context-map row, written from Compliance's side: [`../contracts/compliance-to-organizational-well-being-health-and-safety-obligations.md`](../contracts/compliance-to-organizational-well-being-health-and-safety-obligations.md) (draft).

## Open questions

1. *Decided 7 December 2026 (steward survey Risk & Compliance 7):* nothing identifying a person reaches Risk & Compliance by default; named health and safety records that law requires are kept and inspected inside Human Resources.
2. *Decided 7 December 2026 (steward survey Risk & Compliance 10):* health and safety reports go through Regulatory filings and inspections with one approval of the whole filing. Stage 3 of `mgmt:journey/health-and-safety-reporting` is to use that capability (steward-survey knock-on notes).
3. Which US states (and, later, Canadian provinces) people work in; no health and safety obligation is published for any place (CLAUDE.md, known gaps; `mgmt.undecided.jurisdictions-not-listed`).
4. How where people work reaches Compliance from Employment & separation: the journeys name Employee record keeping at stage 2 and no context-map row carries it. Needs agreement from `mgmt-human-resources`.
5. Who signs a report or filing for the corporation (journey gap, stage 4).
6. Where a workers' compensation claim sits (journey gap); this capability tracks no claim.
7. What the deterministic secondary mode covers: the graph gives it without saying which part of the tracking is rule-based beyond "tracking".
8. How the "reporting back" half of the context-map row is defined: it is described here from Compliance's side only (the cross-domain contract's Required table).

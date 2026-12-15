---
id: mgmt:catalog/capability/regulatory-filings-and-inspections
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/regulatory-filings-and-inspections]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 10)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance; New investor relations; Tax & statutory filings; Decisions from review, who leads a government inquiry or audit)
  - "ontologies/management/domain-models/context-map.md (section 1, Compliance to New investor relations; section 3, External parties: Regulators & government agencies and Compliance; Securities regulators and New investor relations)"
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/capital-raise, stage 6; mgmt:journey/regulatory-filing; mgmt:journey/regulatory-inspection; mgmt:journey/government-inquiry-response, stage 1)
  - ontologies/management/knowledge-graph/graph.yaml (capability, role and journeys)
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/policy/signing-authority-kept-in-governance
---

# Regulatory filings and inspections

Handles the corporation's routine compliance filings, inspections and notices with regulators and government agencies, passing a notice that opens an inquiry or audit to the government inquiry response.

## Where it sits

Compliance subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Three kinds of filing sit elsewhere and are not made here: tax returns and statutory financial filings in Tax & statutory filings, and offering filings in New investor relations (`mgmt:journey/regulatory-filing`, "Leads to"; Management domain map). The response to a government inquiry or audit is its own capability in the same subdomain (`mgmt:capability/government-inquiry-response`).

## Roles

- Accountable: Compliance officer (`mgmt:role/compliance-officer`).
- Contributing: none recorded in the graph.
- In `mgmt:journey/capital-raise`, stage 6, the journey names the Investor relations officer (Offering filings) beside the Compliance officer.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with an AI-assisted secondary mode. Provider: in-house. Reason given in the graph: AI can prepare routine filings; a person approves each and may have to sign, which may be required by law (jurisdiction to check).

## Starts when

- A compliance filing or notice falls due (`mgmt:journey/regulatory-filing`, trigger); or
- a regulator or government agency announces an inspection or sends a routine notice (`mgmt:journey/regulatory-inspection`, trigger).
- In `mgmt:journey/capital-raise`, stage 6, "Offering filing with securities regulators": the capability is used beside Offering filings, and prepares and submits nothing for the offering filing (second confirmation cycle, Q-047, 10 December 2026); see Open questions, 1.

## Ends when

- The filing is submitted on time with accurate content and recorded in the history of dealings with the regulator (`mgmt:journey/regulatory-filing`, outcome); or
- the inspection is closed, its findings fixed or answered, and the regulator history updated (`mgmt:journey/regulatory-inspection`, outcome); or
- a notice that opens an inquiry or audit has been passed to the government inquiry response.

## Exceptions

Settled by the sources:

- A notice that opens an inquiry or audit is passed to the government inquiry response and is not handled here (graph description; Management domain map, Decisions from review, "Who leads when a government agency opens an inquiry or audit?": Compliance always leads and is the single point of contact).
- A tax return, a statutory financial filing or an offering filing is not made here (above).
- Nothing is submitted until a role holder has approved it (graph, mode; candidate).
- A filing is something leaving the company and passes the disclosure gate in Governance and Compliance ([policy](../policies/disclosure-gate-for-what-leaves-the-company.md), point 2; `mgmt:journey/regulatory-filing`, stage 3).

Not settled; each is an open question:

- Where the line runs between a routine inspection or notice and an inquiry or audit (journey gap).
- Who signs a filing for the corporation (journey gap).
- A filing is late, or the regulator rejects it or asks for more.
- The content an owning domain supplies is missing or is disputed.

## Rules it depends on

- [Obligations are published once, for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): the filings that fall due are identified from the published obligations (`mgmt:journey/regulatory-filing`, stage 1).
- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft).
- [The list of who may bind the company is kept in Governance](../policies/signing-authority-kept-in-governance.md) (Management Team, draft): whoever signs a filing is on that list. Who signs is not recorded.
- "Compliance always leads [a government inquiry or audit] and is the single point of contact" (Management domain map, Decisions from review). Stated in [Compliance leads every government inquiry or audit as the single point of contact](../policies/compliance-leads-every-government-inquiry.md).
- No external constraint is linked. Which filings bind the corporation (Delaware and US federal law, and the law of each US state involved; in Canada, federal and provincial law) is not in the RAG, and no law is stated here.

## Used by

- `mgmt:journey/capital-raise`, stage 6, "Offering filing with securities regulators".
- Also, in the graph, not taken through phase 5 for this capability: `mgmt:journey/regulatory-filing` (stages 1, 2 and 4), `mgmt:journey/regulatory-inspection` (1 to 4), `mgmt:journey/government-inquiry-response` (1), `mgmt:journey/health-and-safety-reporting` (3), `mgmt:journey/cross-team-emergency` (5), `mgmt:journey/official-mail-and-service-routing` (2).

## Specification

[`../specifications/regulatory-filings-and-inspections.feature`](../specifications/regulatory-filings-and-inspections.feature)

## Contract

[`../contracts/regulatory-filings-and-inspections.md`](../contracts/regulatory-filings-and-inspections.md) (draft)

## Open questions

1. *Decided (second confirmation cycle, Q-047, 10 December 2026; Finance & Investor Relations 14):* Compliance's part in an offering is the securities and offering rules on the row "Compliance to New investor relations" and the compliance gate; it does not take part in the submission, which is Offering filings'. `mgmt.undecided.compliance-part-in-offering-filing` is retired; the gate clearance and the takeover of a regulator inquiry stay. Still for the steward: whether this capability's use at stage 6 of `mgmt:journey/capital-raise` should stay, since it does nothing for the offering filing there.
2. The line between a routine inspection or notice and an inquiry or audit (gap in `mgmt:journey/regulatory-inspection`, stage 2). For the steward: it decides which capability handles a notice. *Decided for tax (steward survey Risk & Compliance 10, 7 December 2026):* routine questions on a filed tax return stay in Tax & statutory filings; an assessment, enquiry or audit runs the inquiry journey. Also decided: routine filings and health and safety reports go through this capability with one approval of the whole filing, and Regulator relationship management keeps the record only.
3. Who signs a filing for the corporation (gap in `mgmt:journey/regulatory-filing`, stage 4), and whether the law requires a named person's signature for a given filing.
4. Which filings fall due: none is published in the obligations register, and the US states (and Canadian provinces) where people and customers are located are not listed.
5. What "on time" rests on: the journey's outcome says it; no rule says what happens when a filing is late or is rejected.
6. How a regulator's notice reaches Compliance. The journeys start with Corporate records keeping (the registered agent and official mail sit in Governance); no context-map row carries official mail from Governance to Compliance.
7. How the owning domains supply the content of a filing. Only Organizational well-being ("Health and safety obligations; reporting back") has a context-map row for it; the rows from Tax & statutory filings and Payroll & benefits carry facts and records for a government inquiry, not for a routine filing.
8. Whether a filing may hold personal data (employee records are named in `mgmt:journey/regulatory-filing`, stage 2), given that Human Resources sends Risk & Compliance aggregates only (context map, section 2).
9. Whether filings, inspections and notices are one capability or three: the graph has one, and the journeys use it for each.
10. Outside evidence is missing; see the notes of this run (`evidence_needed`). No law is stated here.

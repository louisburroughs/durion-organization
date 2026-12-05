---
id: mgmt:catalog/policy/compliance-leads-every-government-inquiry
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:subdomain/compliance, mgmt:capability/government-inquiry-response]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
---

# Compliance leads every government inquiry or audit as the single point of contact

Draft. Not agreed until the steward approves it.

When a government agency opens an inquiry or audit, on any subject, the response is led in Compliance, which is the corporation's single point of contact; the subdomain that knows the subject supplies the facts and records.

1. **Compliance always leads.** Whatever the subject (the journey names tax, employment, privacy, trade and securities), the response is led in Compliance (Risk & Compliance, Management Team), and Compliance is the single point of contact with the agency.[^1]
2. **The subject's owner supplies facts and records.** The subdomain that knows the subject supplies the facts and records; it does not lead the response and is not the contact.[^2]
3. **Legal hold.** Compliance may request a legal hold directly from Business Support's Records management & retention, and requests one on behalf of Tax & statutory filings, which does not request a hold itself.[^3]

This entry states where the lead sits. It does not state what an inquiry or audit is as against a routine inspection or notice, who instructs outside counsel for an inquiry, who agrees a penalty or settlement with an agency, or what the law requires of a response (see Open questions).

## Classification

`application-policy`: a choice recorded in the domain map's "Decisions from review" table, which a later decision could change.

## Related rules

- [Who may request a legal hold](../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md) (Business Support Team, draft): point 3 from the side that receives the request.
- [What leaves the company passes the disclosure gate](disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft): a response to an agency leaves the company.
- [Obligations are published once, for every domain](obligations-published-once-for-every-domain.md) (Management Team, draft).

## Open questions

- The line between a routine inspection or notice and an inquiry or audit is not defined (gap in `mgmt:journey/regulatory-inspection`, stage 2).
- Whether outside counsel for an inquiry is instructed from Compliance or from Disputes & claims is not recorded (gap in `mgmt:journey/government-inquiry-response`, stage 4). The context map has "External legal counsel, Compliance, Regulatory advice" and "External legal counsel, Disputes & claims, Instructions on disputes and litigation".
- Who agrees a penalty or settlement with an agency is not recorded (same journey, stage 6).
- Context-map rows carry "Facts and records for a government inquiry" to Compliance from Tax & statutory filings and from Payroll & benefits only. No row carries them from Employment & separation, Governance or Business Support's Privacy & data protection, which the graph also names as sources.
- How point 1 fits a privacy inquiry: Business Support's context map connects data protection authorities to Privacy & data protection ("notifications, inquiries"). Needs agreement from `bss-data-management-security`.
- Whether an outside auditor's audit (arranged in Governance) is an "audit" in the sense of this rule. The decision speaks of a government agency.

[^1]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who leads when a government agency opens an inquiry or audit?": "**Compliance always leads** and is the single point of contact. The subdomain that knows the subject supplies the facts and records."; Risk & Compliance, Compliance row.
[^2]: Same decision; `ontologies/management/domain-models/context-map.md`, section 1, rows Tax & statutory filings to Compliance and Payroll & benefits to Compliance ("Facts and records for a government inquiry"; "Compliance leads every inquiry as the single contact").
[^3]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who may request a legal hold?"; Compliance row ("It may request a legal hold directly, also on behalf of Tax & statutory filings"); context map, section 1, row Tax & statutory filings to Compliance ("The need for a legal hold"), and section 3, Business Support Team, Compliance ("Legal hold requests, also on behalf of Tax & statutory filings").

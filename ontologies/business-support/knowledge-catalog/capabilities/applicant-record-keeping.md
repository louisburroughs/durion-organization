---
id: bss:catalog/capability/applicant-record-keeping
status: accepted
steward: bss:role/candidate-screener
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/applicant-record-keeping]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:rag/research-note-selection-and-applicant-records, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 1), ontologies/product-team/domain-models/decisions-steward-survey.md (Management 3)]
---

# Applicant record keeping

Keeps, for each role a team asks to have screened, the record of the applications received, the screening steps taken and their outcomes, outside this repository.

This capability is `basis: proposal` in the graph: no domain map names it.

## Where it sits

Candidate screening support, in the People Enablement domain of the Business Support Team. Candidate screening support holds the applicant record during screening, not a restricted repository with Records management & retention as its holder, and carries out Records management & retention's rules on it, disposal of a non-hire record included (decided 7 December 2026, steward survey People Enablement 2). The privacy requirements the record must meet come from Privacy & data protection; control of who can see applicant records sits in Identity & access management; the retention schedule and legal holds sit in Records management & retention (all three in Data Management & Security). (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/candidate-screener`.
- Contributing: `bss:role/recruiting-partner-liaison` ("Record of partner-sourced applications and their origin").
- In `bss:journey/member-hiring` stage 8 the journey also lists `bss:role/records-manager`; on the requesting team's side, `bss:role/bss-membership-coordinator`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **deterministic**, **in-house**. "Applications, screening steps and outcomes are logged by the system as they happen, under rules a role owns." The rules, and the system, are not decided (see Open questions).

## Starts when

Applications for a role a team has asked to have screened are received ([application intake](application-intake.md); `bss:journey/applicant-record-lifecycle`, trigger). For every open role of the Business Support Team the record starts at the first application, whether or not the team has asked for screening (decided 7 December 2026, steward survey Team Management 1).

## Ends when

The hiring for the role has ended and the record has passed on: the records of candidates who were not hired to retention and disposal ([non-hire record disposal](non-hire-record-disposal.md)), and the selected person's applicant record directly to Human Resources (Management Team), transferred from Candidate screening support when the team's notice of its hand-over arrives. The team's hand-over carries no applicant record (decided 7 December 2026, Product Team steward survey Management 3).

## Exceptions

- Applicant records are never stored in this repository.
- Records the team keeps itself (for example its own interview notes) are not kept here: "whoever holds the record carries out the rule" (domain map, Decisions from review, on retention and legal holds).
- A legal hold that reaches applicant records suspends their disposal; the record is still kept and can be produced (`bss:journey/applicant-record-legal-hold`). Holds sit in Records management & retention.
- The result of a background check is never in this record: screening never includes one (decision of 4 December 2026); it sits in Human Resources.
- The selected person's applicant record goes from Candidate screening support straight to Human Resources on the team's hand-over notice, not through the team (Management 3). Which Human Resources subdomain receives it (Talent acquisition is the graph's destination) is still to be confirmed.
- Not decided, so not specified: a candidate's request for a copy, a correction or deletion; who may see the record besides the requesting team for its own role.

## Rules it depends on

No rule entry of People Enablement's own. The rules belong to the Data Management & Security domain and are recorded in the domain map but not yet written as catalog entries:

- "The retention schedule and legal holds reach everything Durion holds ...; whoever holds the record carries out the rule." (domain map, Records management & retention; Decisions from review). For applicant records the holder is Candidate screening support (steward survey People Enablement 2).
- "Restricted records need controlled access" (context map, section 1, Identity & access management → Records management & retention)
- [`../policies/access-follows-access-policy.md`](../policies/access-follows-access-policy.md) (bss, draft): access to the record is granted under the access policy, whose content is not yet written.
- [`../policies/screening-is-advisory.md`](../policies/screening-is-advisory.md) (bss, draft): the record evidences a filter, not a decision.

## Used by

- `bss:journey/member-hiring`, stage 4, "Sourcing of candidates and application intake", and stage 8, "Closing of the applicant record and disposal of records of candidates not hired"
- `pt:journey/member-hiring`, stages 4 and 8
- `tech:journey/member-hiring`, stages 4 and 8
- `mgmt:journey/mgmt-member-hiring`, stages 4 and 8
- `bss:journey/candidate-screening-request`, stage 3
- `bss:journey/applicant-record-lifecycle`, stages 1 to 4
- `bss:journey/applicant-record-legal-hold`, stage 3
- `bss:journey/screening-challenge-review`, stage 2
- `bss:journey/privacy-request-handling`, stage 3
- `bss:journey/recruiting-partner-performance-cycle`, stage 1
- `bss:journey/recruiting-partner-exit`, stage 3

## Specification

[`../specifications/applicant-record-keeping.feature`](../specifications/applicant-record-keeping.feature)

## Contract

[`../contracts/applicant-record-keeping.md`](../contracts/applicant-record-keeping.md) (draft)

## Evidence

Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it. US federal and Canadian federal level only; whether the US federal rules apply depends on headcount, which the repository does not record (research note, finding 14).

- [`bss:rag/research-note-selection-and-applicant-records`](../../rag/sources/research-notes/selection-and-applicant-records.md), US federal: finding 15 (personnel or employment records an employer makes or keeps, including application forms and hiring records, are preserved for one year from the making of the record or the personnel action, whichever is later; no general duty to create records); finding 16 (once a charge is filed, records relevant to it are kept until final disposition); finding 17 (ADEA rules: applications, resumes, job orders to agencies and test papers kept one year from the personnel action); finding 10 (the Uniform Guidelines say users should keep records showing the impact of selection procedures by group); finding 5 (medical information is kept confidential in separate files).
- Same note, Canada federal: findings 20 and 21 (PIPEDA applies to employee information only in federally regulated businesses and the page does not address applicants; the Privacy Commissioner's guidance sets no fixed period, and says information used to make a decision about a person should be kept long enough for the person to understand and challenge it, then destroyed).

Still missing: the US states and Canadian provinces involved; the detail of the Uniform Guidelines' record-keeping (29 CFR § 1607.15, not checked).

## Open questions

1. Is a record kept only for a role the team asked to have screened (the graph's description), so that a team running its own hiring keeps its own? *Decided for the Business Support Team's own roles (Team Management 1):* the record starts at the first application for every open role. For other teams' roles it follows application intake, open question 1; the graph's description now trails the decision for the Business Support Team.
2. *Decided 7 December 2026 (Product Team steward survey Management 3):* the team's hand-over triggers a direct transfer of the selected person's applicant record from Candidate screening support to Human Resources, on a new context-map link. Still open: which Human Resources subdomain receives it (the graph names Talent acquisition; to confirm with `mgmt-human-resources`), and how it fits the Management domain map, open question 8, second point.
3. Which system holds applicant records is not decided (gap in `bss:journey/applicant-record-lifecycle`, stage 1). Which subdomain holds them is decided: Candidate screening support, not a restricted repository held by Records management & retention (People Enablement 2).
4. What the record contains: the criteria, the reasons each candidate passed, reasons a candidate did not pass, a partner's shortlist. The evidence (finding 15) covers what is made or kept; what Durion chooses to make is not decided.
5. Whether records of the impact of screening by group are kept (evidence, finding 10; US federal), which would mean holding protected characteristics apart from the screening itself. Not decided; for `bss-legal` and `bss-data-management-security`.
6. The privacy requirements the record must meet are not written (Privacy & data protection); a candidate's request for a copy, a correction or deletion goes to `bss:journey/privacy-request-handling`. US federal and the states involved, which are not listed; Canada after.
7. Who may see the record besides the requesting team for its own role, and the access rules: Identity & access management and the access policy, not yet written.
8. No state model is written for an applicant record.

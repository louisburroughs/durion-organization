---
id: bss:catalog/capability/retention-schedule-management
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/retention-schedule-management]
sources:
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-039)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-090)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-061)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-047)
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Records management & retention; Decisions from review, who may request a legal hold, and how far legal holds and the retention schedule reach)
  - ontologies/business-support/domain-models/context-map.md (Privacy & data protection to Records management & retention, retention rules)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, how far legal holds and the retention schedule reach)
  - ontologies/management/domain-models/journey-map.md (Closing out a resignation or retirement, stage 7)
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - mgmt:catalog/policy/employment-and-payroll-records-kept
  - mgmt:catalog/capability/employee-record-keeping
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 15)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 19)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 24)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 25)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-014)
---

# Retention schedule management

Sets and publishes how long each kind of record Durion holds is kept and when it is disposed of, covering company records, customer data inside a product, workplace mail and chat, AI agent logs and the records each team keeps itself.

This entry is written for one journey only: the close-out of a resignation or retirement (`mgmt:journey/voluntary-separation`, stage 7, "Closing and retention of the employee record"). There the kind of record is the employee record of a person whose employment has ended, held in the Management Team's Employment & separation. The other kinds of record and the other journeys that use the capability are not covered here.

## Where it sits

Records management & retention subdomain, Data Management & Security domain, Business Support Team: "Retention rules and restricted repositories for company records. The retention schedule and legal holds reach everything Durion holds ...; whoever holds the record carries out the rule" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

The employee record is not held here. It is kept inside the Human Resources domain, in Employment & separation ([Employee record keeping](../../../management/knowledge-catalog/capabilities/employee-record-keeping.md), Management Team). Under the decision "How far do legal holds and the retention schedule reach?", Records management & retention sets the rule and Employment & separation, which holds the record, carries it out.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Records manager (`bss:role/records-manager`).
- Contributing: Privacy officer (`bss:role/privacy-officer`), for "retention rules for personal data".
- The journey's stage 7 also names the Employment and separation officer (Management Team), who is accountable for Employee record keeping at the same stage.

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can draft and maintain the schedule from legal and business needs; a role approves periods because they bind everything Durion holds.

## Starts when

Open for this journey. The journey places the capability at its last stage, when the employee record is closed. Nothing says whether stage 7 uses a period already published for employee records, or sets one because a record is being closed (Open question 1). In general the schedule is set or changed when a kind of record has no period, or when the legal requirements or the retention rules for personal data behind a period change (graph mode reason: "from legal and business needs"; context map: "Retention follows privacy rules").

## Ends when

A retention period for the kind of record is approved by the Records manager and published, so that whoever holds the record can carry it out. For this journey: Employment & separation can read the period that applies to the closed employee record.

## Exceptions

Settled by a recorded decision, a context map or a catalog rule:

- No period is published until the Records manager has approved it (graph mode and reason, candidate).
- The schedule is carried out by whoever holds the record. This capability closes, keeps and disposes of no employee record (Decisions from review; [policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)).
- A period for records the law sets a minimum for is not shorter than that minimum. The repository holds minimums for employment and payroll records at US federal and Canada federal level only ([Employment and payroll records an employer must keep](../../../management/knowledge-catalog/policies/employment-and-payroll-records-kept.md), an external constraint, draft). That entry gives no figure; the periods are in its research notes, per rule.
- A period for records that hold personal data follows the retention rules from Privacy & data protection (context map: "retention rules", "Retention follows privacy rules").
- The schedule lifts no legal hold. A hold is a requested suspension of disposal (glossary, "Legal hold") and is handled in Legal hold handling (`bss:capability/legal-hold-handling`).
- **How the schedule and holds reach each holder's disposal** (decided 7 December 2026, Business Support decisions from the steward survey, Data Management & Security 14): Legal hold handling notifies every holder; each disposal checks for holds again when it takes effect; wiping workplace equipment is disposal of copies, started by the retirement schedule once the records are preserved; every disposal stage (account closure, licence release, device wipe) re-checks holds when it takes effect, and none comes before the hold check or before the records are preserved (conflict 25); records inside a product are disposed of by `pt:capability/backup-and-restore-operation` in DevOps (a closed customer's data by `pt:capability/customer-environment-closure`), after a fresh check for legal holds ([Records disposal](records-disposal.md); open register bss-039, decided 9 December 2026).
- **Restricted stores kept under the schedule** (open register mgmt-090, bss-061, tech-047, decided 9 December 2026): every restricted store has a named holder. The Management Team's eligibility and background-check documents and reports stay in a restricted store inside Human Resources, held by Employment & separation, and are not copied into the employee record, which holds only the outcome (verified, when, and whether each published condition was met); the Technical Team's retired-sandbox records sit in Tools-development sandboxes; Technical assessment, development-plan and readiness stores sit in Onboarding & capability assessment, Mentoring & skill growth and Advancement & transfer pathways. In the Product Team there are two restricted stores, each with one named holder under the schedule (open register-2 bss2-014, decided 10 December 2026): the restricted research store for practitioner-research personal data, held in Knowledge acquisition & practitioner research (`pt:subdomain/knowledge-acquisition-practitioner-research`), and the product research repository for usability and research session material, held by Product design & UX (below); `pt:capability/research-privacy-safeguards` names each store once with its holder. Whether a federal or state rule requires separate keeping or sets a retention length for check records is not recorded (evidence needed).
- **Holders that keep their own records under the schedule**, each carrying the rules out itself: Candidate screening support for applicant records, disposal of a non-hire record included (Business Support steward survey, People Enablement 2); the Technical Team's own record of assessments, plans, readiness findings and course records (Technical steward survey, Talent Development 5); and a Technical Team record store for records still to be kept from a retired tools-development sandbox (Technical steward survey, Experimentation & Innovation 1). Usability material, being personal data, is kept in one place: the Product Team's product research repository, held by Product design & UX, with consent, restricted access and only aggregates leaving it; its retention is set under this schedule and carried out by the team (Product steward survey, Product Development 15; Go-to-Market 19; conflict 24, confirmed 9 December 2026). It is never kept in a shared, central, sandbox or Technical Team store. None of these records is held in Records management & retention. The length of the research repository's retention is not recorded.

Not settled; each is an open question:

- The period for the employee record of a former employee: none is written.
- Which US states' and Canadian provinces' rules apply: the states where people work are not listed.
- A retention rule for personal data that points to a shorter period than a legal minimum.
- The parts of the record held in Payroll & benefits and in the HR/payroll system, and copies held elsewhere (workplace mail and chat, the team's own records).

## Rules it depends on

- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft; written with this entry from the domain maps' Decisions from review).
- [Employment and payroll records an employer must keep](../../../management/knowledge-catalog/policies/employment-and-payroll-records-kept.md) (Management Team, draft; external constraint; US federal and Canada federal only, no state or provincial law). It states that each rule sets its own minimum, that no US federal source fetched sets a maximum, that the Canada Revenue Agency's period for payroll records is longer than the US period for tax records, and that in Canada (federal) records are to be kept in Canada unless the agency permits otherwise.
- [Privacy requirements are published once, for every team](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): the retention rules for personal data come from the same subdomain.

## Used by

- `mgmt:journey/voluntary-separation`, stage 7, "Closing and retention of the employee record", beside Employee record keeping (`mgmt:capability/employee-record-keeping`, Management Team).
- Also, per the graph and not covered by this entry: `bss:journey/retention-and-disposal-cycle` (stages 1 and 2), `bss:journey/privacy-requirements-lifecycle`, `bss:journey/privacy-request-handling`, `bss:journey/legal-hold`, `bss:journey/subscription-end-data-disposition`, `bss:journey/business-data-asset-onboarding`, and any other journey the graphs list.

## Specification

[`../specifications/retention-schedule-management.feature`](../specifications/retention-schedule-management.feature)

## Contract

[`../contracts/retention-schedule-management.md`](../contracts/retention-schedule-management.md) (draft)

## Open questions

1. **What stage 7 uses this capability for.** Setting the period for employee records (done once, ahead of any departure), or telling Employment & separation which published period applies to the record being closed. The first makes the stage wait on an approval; the second is a look-up. Not recorded.
2. **No retention period is written** for the employee record of a former employee, or for any other kind of record.
3. **No context-map row carries the retention schedule to Employment & separation.** The Management catalog records the same gap (Employee record keeping, open question 6, "needs agreement from `bss-data-management-security`"). So no cross-domain contract can be written, and how the holder learns the period is not recorded.
4. **Where the legal requirements come from.** The graph says the schedule is drafted "from legal and business needs". The only context-map row from Regulatory & compliance advisory to this subdomain carries "Legal hold requests"; none carries the legal requirements for retention. The Management policy on employment records is the only source held.
5. **Jurisdiction.** US federal and Canada federal minimums are in the Management RAG. State and provincial law is not, and the US states where people work are not listed. For Canada (federal), the rule on keeping records in Canada bears on where a Canadian employee's record is hosted; no decision covers it.
6. **Minimum and maximum.** The law recorded sets minimums. Whether privacy rules set an upper limit for a former employee's personal data (US states involved; Canada) is not in the repository; what happens when the two point different ways is not decided.
7. **When the period starts** (the end of employment, the last payment, the close of the record) is given per rule in the research notes, not in a catalog entry; no schedule states it.
8. **Which records the period covers.** The Management catalog records that the record sits in Employment & separation while the HR/payroll system's data sits in Payroll & benefits; exit feedback (stage 6) and the team's own TMLU record are other records. Whether one period or several apply is not decided.
9. **How Records management & retention learns that the holder carried the rule out** is not recorded.
10. **How the schedule is published and a change announced** is not recorded.
11. **Whether more than the Records manager's approval is needed** for a period that binds every team (for example Compliance, or Governance for the corporation's own records) is not recorded.

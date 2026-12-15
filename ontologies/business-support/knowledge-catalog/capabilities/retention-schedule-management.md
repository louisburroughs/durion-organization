---
id: bss:catalog/capability/retention-schedule-management
status: accepted
steward: bss:role/records-manager
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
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
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-04, P-12, P-18, P-29, P-43, P-44, P-52, P-71, P-72, P-74; bss3-027, mgmt3-059)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-18, P-20, P-24, P-27, P-28, P-29, C-03)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-15, P-17, P-20, P-24)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-036, bss5-053, pt5-061, pt5-062, pt5-064)
  - "ontologies/management/domain-models/reviews/open-register-5/README.md (W: bss5-030)"
---

# Retention schedule management

Sets and publishes how long each kind of record Durion holds is kept and when it is disposed of, covering company records, customer data inside a product, workplace mail and chat, AI agent logs and the records each team keeps itself.

This entry is written for one journey only: the close-out of a resignation or retirement (`mgmt:journey/voluntary-separation`, stage 7, "Closing and retention of the employee record"). There the kind of record is the employee record of a person whose employment has ended, held in the Management Team's Employment & separation. The other kinds of record and the other journeys that use the capability are not covered here.

## Where it sits

Records management & retention subdomain, Data Management & Security domain, Business Support Team: "Retention rules and restricted repositories for company records. The retention schedule and legal holds reach everything Durion holds ...; whoever holds the record carries out the rule" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

The employee record is not held here. It is kept inside the Human Resources domain, in Employment & separation ([Employee record keeping](../../../management/knowledge-catalog/capabilities/employee-record-keeping.md), Management Team). Under the decision "How far do legal holds and the retention schedule reach?", Records management & retention sets the rule and Employment & separation, which holds the record, carries it out.

## Roles

- Accountable: Records manager (`bss:role/records-manager`).
- Contributing: Privacy officer (`bss:role/privacy-officer`), for "retention rules for personal data".
- The journey's stage 7 also names the Employment and separation officer (Management Team), who is accountable for Employee record keeping at the same stage.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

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
- **Restricted stores kept under the schedule** (open register mgmt-090, bss-061, tech-047, decided 9 December 2026): every restricted store has a named holder. The Management Team's eligibility and background-check documents and reports stay in a restricted store inside Human Resources, held by Employment & separation, and are not copied into the employee record, which holds only the outcome (verified, when, and whether each published condition was met); the Technical Team's retired-sandbox records sit in Tools-development sandboxes; Technical assessment, development-plan and readiness stores sit in Onboarding & capability assessment, Mentoring & skill growth and Advancement & transfer pathways. In the Product Team there are two restricted stores, each with one named holder under the schedule (open register-2 bss2-014, decided 10 December 2026): the restricted research store for practitioner-research personal data, held in Knowledge acquisition & practitioner research (`pt:subdomain/knowledge-acquisition-practitioner-research`), and the product research repository for usability and research session material, held by Product design & UX (below); `pt:capability/research-privacy-safeguards` names each store once with its holder. The US federal retention periods for check records are in P-43 below. No US federal rule was found that requires I-9 and background-check records to be kept apart from each other; medical information must sit in separate confidential files (`bss:rag/research-note-hiring-and-eligibility-record-keeping`, finding 4, carried). State rules are not checked (evidence needed).
- **Holders that keep their own records under the schedule**, each carrying the rules out itself: Candidate screening support for applicant records, disposal of a non-hire record included (Business Support steward survey, People Enablement 2); the Technical Team's own record of assessments, plans, readiness findings and course records (Technical steward survey, Talent Development 5); and a Technical Team record store for records still to be kept from a retired tools-development sandbox (Technical steward survey, Experimentation & Innovation 1). Usability material, being personal data, is kept in one place: the Product Team's product research repository, held by Product design & UX, with consent, restricted access and only aggregates leaving it; its retention is set under this schedule and carried out by the team (Product steward survey, Product Development 15; Go-to-Market 19; conflict 24, confirmed 9 December 2026). It is never kept in a shared, central, sandbox or Technical Team store. None of these records is held in Records management & retention. The length of the research repository's retention is set by P-12 and P-52 as K-20 reads them (below, "Research records").
- **Periods The Board set** (third open register, 10 December 2026, `open-register-3/FINAL-SET.md` section 4; policy content, `status: draft`). The figures are agents' Proposals The Board accepted; where marked "needs evidence", the research behind the figure is not in the repository, and no state or provincial law is checked (E-01 parked). Each holder carries its period out, and every disposal re-checks legal holds when it takes effect.
  - Applicant records of candidates not hired (P-18, bss3-065): kept 2 years from when the hiring ended, never before the decision not to hire, then disposed of unless a legal hold applies. The period starts when `pt:event/member-selection-and-hiring/hiring-ended` arrives with its reason, whatever the reason, once the team's consensus to end the hiring is in its decision record (bss3-027). US federal law keeps these records at least 1 year and sets no maximum, so 2 years meets it (`bss:rag/research-note-selection-and-applicant-records`, findings 15 and 17; `bss:rag/research-note-hiring-and-eligibility-record-keeping`, finding 2). California requires the period to be disclosed and kept no longer than reasonably necessary (same note, finding 5). Still needs evidence: why 2 years is needed, and other states.
  - Hiring check and work-eligibility records (P-43, mgmt3-083): each kept for the longest US federal period for it: Form I-9 until three years after hire or one year after employment ends, whichever is later; background-check and other hiring records one year from the record or action. Holds suspend disposal. Only Employment & separation reads the restricted store. US federal only; these are the federal periods (`mgmt:rag/research-note-employment-eligibility`, finding 12; `mgmt:rag/research-note-background-checks`, finding 10; `bss:rag/research-note-hiring-and-eligibility-record-keeping`, finding 1). A started agreement or eligibility record of a person who withdraws is closed "withdrawn, not used", kept in the restricted store, and disposed of when this period ends and the legal-hold check clears; never used for another hire (mgmt3-059).
  - A Management TMLU record (P-29, mgmt3-073): kept 3 years after the member leaves or a new TMLU replaces it, then disposed of with a person's approval, unless a legal hold applies. Needs evidence.
  - A team's marked copy of a TMLU original, in every team (P-44): kept exactly as long as the team's TMLU record it belongs to, under the same schedule and hold check, and disposed of with it.
  - Raw material from product research sessions (P-12, bss3-059): deleted 12 months after the study ends; consent records kept as long as the material plus 12 months; de-identified findings kept while the product exists. No US federal rule sets or limits how long this material is kept; the federal research rule (the Common Rule) covers only research with a federal link (`bss:rag/research-note-using-customer-data-in-analysis`, finding 6). California requires the period to be disclosed at collection and kept no longer than reasonably necessary (same note, finding 1). Findings count as de-identified only if they pass the tests in `bss:rag/research-note-de-identification-standards` (findings 1 to 3). Still needs evidence: Canada (finding 4 is a search summary only), other states, and why 12 months.
  - Usability and research session material (P-52, pt3-057): recordings deleted 90 days after the findings are written; masked notes and transcripts kept 2 years; consent records as long as the material (replaced for consent records by C-03, 11 December 2026: material plus 12 months, below). Masked means names, contacts, ids, faces and voices removed or pseudonymised. No US federal rule sets a period for research recordings (`pt:rag/research-note-retention-and-disposal-of-product-and-customer-records`, finding 6). California requires the period to be disclosed and kept no longer than reasonably necessary (same note, finding 3). In Canada, removing names does not by itself make data anonymous (`bss:rag/research-note-de-identification-standards`, finding 1), so masked material is still personal data there. Still needs evidence: other states, Canada's retention rule, and why 90 days and 2 years.
  - Feedback on people-practice materials (P-04, bss3-052): each piece kept 2 years, then deleted; grouped summaries kept as long as the materials version they changed. A legal hold pauses the deletion (fifth open register, bss5-053).
  - Member feedback on Technical talent practices (P-72, tech3-055): raw feedback deleted within 12 months; read only by the Talent pathway steward and Capability assessor roles, kept apart from progress records. Needs evidence.
  - A record of a declined placement (P-74, tech3-057): 2 years from the decline, or until 1 year after employment ends if later. A US federal rule (29 CFR 1602.14) covers this record and sets a 1-year minimum, which the period meets (`tech:rag/research-note-sharing-employee-and-graduate-information`, finding 1; the rule is read in `bss:rag/research-note-selection-and-applicant-records`, finding 15). Still needs evidence: states, Canada, and why 2 years.
  - Retired tools-development sandbox records (P-71, tech3-054): read-only, readable only by the Sandbox steward and the role that made the record, every read logged; write-ups kept while their item is in the register plus 1 year; agent logs 90 days; a legal hold overrides. No US federal or Canadian rule sets a period for these records; if they hold personal data, California's and Canada's rules on keeping data no longer than needed apply (`tech:rag/research-note-sandbox-records-retention`, findings 1 and 2, carried). Still needs evidence: state law, why these periods, and the access and logging rules, which no note covers.
- **Periods and hold rules The Board set** (fourth open register, 11 December 2026, `open-register-4/BOARD-ANSWERS.md`; policy content, `status: draft`). As above, the figures are agents' Proposals The Board accepted, and "needs evidence" is kept where the agent flagged it.
  - An unaccepted customer environment after a failed or declined migration (P-18, bss4-072, pt3-047, `failed-migration-or-unaccepted-setup`): disposed of 30 days after the failure or decline is recorded, with the P-53 method and a fresh legal-hold check. If the customer asks in writing to retry, it may be kept until the retry, for no more than 90 days in all. Carried out by the holder (`pt:capability/customer-environment-and-data-migration`: an environment that was never accepted is never closed; The Board, 11 December 2026, L4-24). Needs evidence.
  - A Business Support TMLU record (P-20, bss4-074): the same as P-29 for the Management Team: kept 3 years after the member leaves or a new TMLU replaces it, then disposed of with the approval of the TMLU record keeper's role, unless a legal hold applies. The marked copy follows it (P-44). Carried out by the holder (`bss:capability/tmlu-record-keeping`). Needs evidence.
  - Research consent records (C-03, C44, pt4-065): kept as long as the research material they cover plus 12 months (P-12 governs; P-52 follows P-12). This replaces P-52's "as long as the material" for consent records.
  - Member feedback on Technical talent practices (P-27 and P-28, tech4-079): the 12 months of P-72 run from the day each piece of raw feedback is collected, so every item has its own deletion date. A legal hold placed through Records management & retention pauses deletion of the feedback it covers; the feedback stays restricted to the Talent pathway steward and the Capability assessor. Needs evidence.
  - A record of a declined placement (P-29, tech4-080): a legal hold overrides P-74's disposal; the record is kept, unchanged, until the hold is lifted, then disposed of at the later of the hold's end and the P-74 date. Needs evidence.
  - Retired tools-development sandbox records (P-24, tech4-076): P-71 also covers the sandbox's recorded definition and change history; records of upkeep and isolation, including the person's later review (P-76); the access and read logs P-71 requires; and spending records. Synthetic test data and build outputs are deleted at retirement, not kept. Needs evidence for any period (E-01).
- **Entries, periods and hold rules settled in the fifth open register** (11 December 2026, `open-register-5/BOARD-ANSWERS.md` and `FINAL-SET.md`; policy content, `status: draft`). Figures are as the answers give them; none is added here.
  - **Research records** (pt5-064 A, with X4): this is the one schedule entry for research raw material and research consent records, in both the restricted research store and the Product Team's product research repository. It states P-12 (raw material deleted 12 months after the study ends), P-52 as K-20 reads it (recordings deleted 90 days after the findings are written; masked notes and transcripts kept 2 years) and C-03 (consent records kept as long as the material they cover plus 12 months). The Product Team's contracts cite this entry by id (`bss:catalog/capability/retention-schedule-management`, "Research records") and state no period of their own; no `pt:catalog/policy/...` entry states the periods. The Product Team holds the records and carries the rule out; disposal is `pt:operation/usability-testing/dispose-research-material`, with a legal-hold check before each disposal and a disposal record with no content (pt5-061).
  - **Feedback on people-practice materials** (W bss5-030; bss5-053 A): each piece kept 2 years, then deleted (P-04, bss4-036). A legal hold that covers a piece pauses its deletion: `bss:operation/people-practice-materials-feedback/delete-expired-feedback` skips each held piece and declines with `bss.declined.records-under-legal-hold`; the piece is deleted once the hold is lifted.
  - **Retired reference material** (P-15 A, bss5-036 A): one retention period for retired methods, templates, training offers and reporting standards, counted from the date each is withdrawn. The schedule covers the archive; the owning subdomains keep the archive and carry the rule out; only the retention note of their archive operations changes, to cite this entry. The figure is for The Board to set; none is given here.
  - **A revised TMLU** (P-17 A): a revision starts the TMLU keeping period for the version it replaces; the current version's period starts only when it is itself replaced or the member leaves; a revision never restarts the period of versions already replaced. The length of the period is listed among the figures The Board still sets (research item bss5-091).
  - **A Technical TMLU record** (P-24 A, tech5-070): the same rule as Business Support and the Management Team: kept 3 years after the member leaves or a new TMLU replaces it, then disposed of with the approval of the TMLU steward, unless a legal hold applies; the marked copy follows it (P-44). The 3 years names no jurisdiction.
  - **Retired tools-development sandbox records** (P-20 A, tech5-066): nothing in the record kinds the fourth open register's P-24 added is disposed of until the research on spending records (tech5-077, E-01) returns; The Board then sets one period for each kind. A legal hold overrides every period.
  - **A restore from backup** (pt5-062 A): records disposed of after a backup was taken are disposed of again before a restore is recorded as taken effect (guarantee 9 of `pt:catalog/contract/backup-and-restore-operation`, the Product Team's). A restore never brings a disposed record back.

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
2. **No retention period is written** for the employee record of a former employee. Periods for some other kinds of record were set by The Board on 10 December 2026 (Exceptions, "Periods The Board set"); none of them is yet published as a schedule entry approved by the Records manager.
3. **No context-map row carries the retention schedule to Employment & separation.** The Management catalog records the same gap (Employee record keeping, open question 6, "needs agreement from `bss-data-management-security`"). So no cross-domain contract can be written, and how the holder learns the period is not recorded.
4. **Where the legal requirements come from.** The graph says the schedule is drafted "from legal and business needs". The only context-map row from Regulatory & compliance advisory to this subdomain carries "Legal hold requests"; none carries the legal requirements for retention. The Management policy on employment records is the only source held.
5. **Jurisdiction.** US federal and Canada federal minimums are in the Management RAG. State and provincial law is not, and the US states where people work are not listed. For Canada (federal), the rule on keeping records in Canada bears on where a Canadian employee's record is hosted; no decision covers it.
6. **Minimum and maximum.** The law recorded sets minimums. Whether privacy rules set an upper limit for a former employee's personal data (US states involved; Canada) is not in the repository; what happens when the two point different ways is not decided.
7. **When the period starts** (the end of employment, the last payment, the close of the record) is given per rule in the research notes, not in a catalog entry; no schedule states it.
8. **Which records the period covers.** The Management catalog records that the record sits in Employment & separation while the HR/payroll system's data sits in Payroll & benefits; exit feedback (stage 6) and the team's own TMLU record are other records. Whether one period or several apply is not decided.
9. **How Records management & retention learns that the holder carried the rule out** is not recorded.
10. **How the schedule is published and a change announced** is not recorded.
11. **Whether more than the Records manager's approval is needed** for a period that binds every team (for example Compliance, or Governance for the corporation's own records) is not recorded.
12. **P-12 and P-52 for the same repository. Settled (The Board, K-20, 10 December 2026): P-52 governs recordings (90 days) and masked notes (2 years); P-12's 12 months governs other raw material.** Conflict 24 and bss2-014 put usability and research session material in one place, the Product Team's product research repository. P-12 (asked as Business Support's question) deletes raw session material 12 months after the study ends; P-52 (asked as the Product Team's) deletes recordings 90 days after the findings are written and keeps masked notes and transcripts 2 years. Read together, recordings would go at 90 days and other raw material at 12 months, but neither answer says so, and the consent-record periods differ (material plus 12 months; as long as the material). The consent-record periods are settled too (The Board, C-03, 11 December 2026): material plus 12 months (P-12); P-52 follows P-12.

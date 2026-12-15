---
id: mgmt:catalog/policy/benefits-notices-to-a-new-employee
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/benefits-administration]
rule_kind: external-constraint
sources:
  - mgmt:rag/research-note-employee-records-and-benefits
  - mgmt:rag/law-29-218b
  - mgmt:rag/dol-for-employers-and-advisers-coverage-options-notice
  - mgmt:rag/dol-faqs-notice-of-coverage-options
  - mgmt:rag/law-29-2590-715-2708
  - mgmt:rag/law-29-2590-701-6
  - mgmt:rag/law-29-2590-715-2715
  - mgmt:rag/law-29-1166
  - mgmt:rag/dol-health-plans-cobra
  - mgmt:rag/law-29-1024
  - mgmt:rag/law-29-1027
  - mgmt:rag/dol-health-plans-planinformation
  - mgmt:rag/dol-health-plans-erisa
  - mgmt:rag/dol-workhours-vacation-leave
  - mgmt:rag/dol-topic-benefits-other
  - mgmt:rag/sba-manage-your-business-hire-manage-employees
  - mgmt:rag/irs-employers-employer-shared-responsibility-provisions
  - mgmt:rag/dol-whd-fmla
  - mgmt:rag/law-29-825-300
  - mgmt:rag/canada-t4001-employers-guide-payroll-deductions-remittances
---

# Benefits notices and enrolment limits for a new employee (US federal; Canada federal)

US federal law requires few benefits, but it requires one notice to every new employee and, once a plan is offered, sets notices and time limits that start at hire or enrolment. This entry states only what the research note `mgmt:rag/research-note-employee-records-and-benefits` records. The note paraphrases its sources as read through a fetch summary: check the wording against the source before anything is built on a point. **State and provincial law is not covered.** No headcount threshold, number of days or amount is given here: the note holds them.

## US federal

1. **What is and is not required.** The Fair Labor Standards Act does not require pay for time not worked, and most other benefits are matters of agreement, not law; individual states may require some (finding 8). The Small Business Administration lists as required of employers: social security taxes, workers' compensation coverage, unemployment insurance and leave under the Family and Medical Leave Act; it describes health and retirement plans as optional but subject to federal law once offered (finding 9).
2. **Marketplace notice, plan or no plan.** An employer covered by the Fair Labor Standards Act must give each employee, at the time of hiring, a written notice that a health insurance Exchange (Marketplace) exists and how to contact it, with the further statements the statute lists. The Department of Labor publishes model notices for employers that do and do not offer a plan, and says there is no fine or penalty under the law for not giving it (finding 16).
3. **If a group health plan is offered: waiting period.** The plan may not apply a waiting period longer than the limit the rule sets before coverage of an otherwise eligible person can start; a bona fide orientation period may come first. The rule does not require coverage to be offered to any particular person or class (finding 13).
4. **If a group health plan is offered: notices at enrolment.** A notice of special enrolment rights is given at or before the time the employee is first offered the chance to enrol. A summary of benefits and coverage is included with any written enrolment materials or, where there are none, given no later than the first date the person is eligible to enrol (finding 14). Where continuation coverage (COBRA) applies, which depends on headcount, each covered employee and spouse gets written notice of those rights when coverage starts (finding 15).
5. **If a plan under the Employee Retirement Income Security Act exists.** The Act sets minimum standards for plans that employers establish voluntarily (finding 10). The plan administrator gives each participant the summary plan description, free of charge, within the time the statute sets after the person becomes a participant (finding 11). Records supporting the plan's reports are kept for at least the period the statute sets (finding 12).
6. **Duties that depend on headcount.** Above a full-time headcount threshold an employer either offers affordable, minimum-value health coverage to full-time employees and their dependents or may owe a payment (finding 17). An employer covered by the Family and Medical Leave Act must post the general notice and, if it has eligible employees, give it to each new employee on hiring or in a handbook; electronic delivery is sufficient (finding 18).

## Canada (federal), where it differs

The statutory programmes an employer contributes to for a new employee, on the pages fetched, are the Canada Pension Plan and Employment Insurance. No federal page fetched states a duty to offer health, retirement or other benefits, or a notice about them to a new employee; this is read from absence on the pages fetched, not stated (finding 23).

## Classification

`external-constraint`: law that binds Durion as an employer whatever it decides. Points 3 to 5 bind only if a plan of that kind exists; which plans are on offer is designed in Organizational well-being and is not recorded.

## Open questions

- Durion's headcount, and how employees are counted across teams, are not recorded, so whether points 4 (COBRA) and 6 apply is open.
- Which benefit plans Durion has or intends is not recorded.
- The exact timing of the Marketplace notice beyond "at the time of hiring" was not found on the pages fetched.
- State paid leave, disability insurance, continuation-coverage and notice rules are not covered; the US states where people work are not listed. Canadian provincial law is not covered.
- Whether these notices are given in benefits administration or at the hand-over for onboarding is not decided; the note says they bear on both.
- Retirement-plan rules that begin at hire were not researched.

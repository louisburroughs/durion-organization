---
id: mgmt:catalog/policy/benefit-plans-under-federal-law
status: accepted
steward: mgmt:role/well-being-and-safety-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/benefits-programme-design]
rule_kind: external-constraint
sources:
  - mgmt:rag/research-note-benefit-programme-federal-frame
  - mgmt:rag/law-29-1002
  - mgmt:rag/law-29-1003
  - mgmt:rag/law-29-1102
  - mgmt:rag/law-29-1104
  - mgmt:rag/law-29-2510-3-1
  - mgmt:rag/law-29-2510-3-2
  - mgmt:rag/irs-employers-determining-if-an-employer-is-an-applicable-la
  - mgmt:rag/irs-employers-information-reporting-by-applicable-large-empl
---

# What federal law requires of a benefit plan an employer sets up (US federal; Canada federal)

US federal law does not require most benefits, but a benefit plan an employer chooses to set up comes under the Employee Retirement Income Security Act (ERISA), and an employer above a headcount threshold has duties about health coverage. This entry states only what the research note `mgmt:rag/research-note-benefit-programme-federal-frame` records. That note adds to `mgmt:rag/research-note-employee-records-and-benefits`, which stands behind [Benefits notices and enrolment limits for a new employee](benefits-notices-to-a-new-employee.md); what that entry states is not repeated. The note paraphrases its sources as read through a fetch summary: check the wording against the source before anything is built on a point. **State and provincial law is not covered.** No headcount threshold, number of hours, date or amount is given here: the note holds them.

**Which points apply to Durion is not known.** Durion's headcount, any related entities and the plans it intends are not recorded.

## US federal: plans under ERISA

1. **Which plans are covered.** Employee benefit plans set up by employers in or affecting interstate commerce. Excluded, among others: plans kept solely to comply with workers' compensation, unemployment or disability insurance laws, and plans kept outside the US mainly for nonresident aliens (finding 1).
2. **Welfare plans and pension plans.** A welfare plan provides, among other things, medical, sickness, accident, disability, death, unemployment, vacation, training, day-care, scholarship or prepaid legal benefits. A pension plan provides retirement income or defers income to the end of employment or later (findings 2 and 3).
3. **A written plan.** Every plan needs a written instrument that names fiduciaries and sets out a funding policy, the allocation of responsibilities, a procedure for amending the plan and the basis on which payments are made (finding 4).
4. **Fiduciary duties.** Fiduciaries act solely in the participants' interest, prudently, diversifying investments and following the plan documents (finding 5).
5. **What is not a welfare plan.** Ordinary pay, overtime premiums included; pay from the employer's general assets for sickness or time off; and voluntary group insurance to which the employer contributes nothing and which it does not endorse (finding 6).
6. **Bonuses and severance are not, as a rule, a pension plan.** A bonus for work performed is not a pension plan unless it is systematically deferred to the end of employment or designed as retirement income. Severance is not a pension plan if it is not contingent on retirement and stays within the limits on amount and time the regulation sets (findings 7 and 8).

## US federal: the large-employer count (Affordable Care Act)

7. **Who counts.** Full-time equivalents count toward the headcount threshold, worked out from the monthly hours of employees who are not full-time by the formula the IRS states (finding 9). Companies related under section 414 of the Internal Revenue Code are counted together (finding 10).
8. **A new employer.** An employer that did not exist in the prior year is an applicable large employer if it reasonably expects to have, and has, an average at or above the threshold in the current year (finding 11).
9. **Reporting.** An applicable large employer files Forms 1094-C and 1095-C with the IRS and gives Form 1095-C to each full-time employee by the date the IRS sets (finding 12). The threshold for filing electronically was not relied on by the note, which believes the figure in its fetch summary is out of date.

## Canada (federal), where it differs

No new source was fetched. The note behind the earlier entry found only the Canada Pension Plan and Employment Insurance as statutory programmes (that note's finding 23).

## Classification

`external-constraint`: law that binds Durion once it sets up a plan of the kind described (points 1 to 6) or reaches the headcount (points 7 to 9), whatever is decided in benefits programme design. The choice of plans is Durion's; these points follow from it.

## Open questions

- Durion's headcount, whether it has entities related under the section named in point 7, and the plans it intends are not recorded (note, Gaps). Durion Software Solutions is a Delaware entity from 1 January 2027, so point 8 may bear on its first year; no source in the repository says how its people are counted before that date.
- Who is the plan administrator and who the named fiduciaries would be is a role question, not answered here; when a benefits adviser is engaged, whether the adviser is a fiduciary was not researched.
- Not researched: Form 5500 reporting, retirement-plan qualification and non-discrimination rules, cafeteria plans, the payment amounts and the affordability percentage (note, Gaps). The benefits programme design entry asked for the rules on designing a plan and on what may be shared with an adviser; the note covers only part of the first and none of the second.
- State and provincial benefit mandates are not covered; the US states where people work are not listed.
- Point 6 bears on two things outside benefits design: a team's bonus (bonus payout) and any severance in a collective separation measure. No severance is recorded for Durion; nothing here says one is owed.
- Whether a well-being programme that is not insurance is a welfare plan under point 2 was not read.
- Plans are offered only with a plan document and named fiduciaries (Human Resources 18); the benefits programme design contract does not yet state this as a precondition.

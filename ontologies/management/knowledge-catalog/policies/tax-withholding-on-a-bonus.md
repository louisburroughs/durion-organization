---
id: mgmt:catalog/policy/tax-withholding-on-a-bonus
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/bonus-payout]
rule_kind: external-constraint
sources:
  - mgmt:rag/research-note-bonus-pay-overtime-and-withholding
  - mgmt:rag/irs-publications-p15
  - mgmt:rag/law-26-31-3402-g-1
  - mgmt:rag/canada-special-payments-special-payments-chart-html
---

# Tax withholding on a bonus (US federal; Canada federal)

A bonus paid through payroll is wages from which the employer withholds tax, by rules of its own. This entry states only what the research note `mgmt:rag/research-note-bonus-pay-overtime-and-withholding` records (findings 8 to 13). The note paraphrases its sources as read through a fetch summary: check the wording against the source before anything is built on a point. **State, provincial and local law is not covered.** No rate or amount is given here: they change by year, and the note holds the figures it found.

## US federal

1. **A bonus is supplemental wages** (finding 8).
2. **Up to the yearly limit the IRS sets on a person's supplemental wages.** If the bonus is identified separately from regular wages, and income tax was withheld from the employee's regular wages in the current or the preceding year, the employer may withhold income tax at the flat rate the IRS publishes. Otherwise it uses the aggregate method (finding 9).
3. **Above that limit.** The excess is withheld at the higher rate the IRS publishes (finding 10).
4. **Other payroll taxes.** Social security, Medicare and federal unemployment (FUTA) taxes apply whichever method is used (finding 11).

The rates are those of IRS Publication 15 for 2026. The copy of the regulation the note fetched shows older rates, and the rates for 2027 were not checked (note, Gaps).

## Canada (federal), where it differs

1. The Canada Revenue Agency's chart marks a bonus as subject to Canada Pension Plan contributions, Employment Insurance premiums and income tax deductions (finding 12).
2. The method for deducting income tax from a bonus: **not verified**. The agency's detail page could not be fetched (finding 13). Nothing is stated here about it.

## Classification

`external-constraint`: law that binds Durion as an employer whatever a team allocates. US federal law applies first; the Canadian points apply only if Durion employs a person in Canada. See also [Payroll tax withholding for a new employee](payroll-tax-withholding-for-a-new-employee.md) for the general duty to withhold, the deposits and the returns.

## Open questions

- Which of the two US methods in point 2 Durion uses is a choice the law leaves to the employer where the conditions are met; no decision is recorded, and where it would be decided (Payroll & benefits, or with Tax & statutory filings) is not recorded either. Needs agreement from `mgmt-finance-investor-relations`.
- Whether bonuses are paid in the ordinary pay run or in a payment of their own is with the steward (bonus payout entry, open question 4). It bears on whether a bonus is "identified separately" in point 2; the note does not say more.
- The rates for 2027 were not checked. No `stale_after` date is set on this entry.
- State and local income tax withholding on a bonus is not covered; the US states where people work are not listed. Canadian provincial rules, Quebec included, are not covered.
- The Canadian income tax method (point 2) needs a source before any pay to a person in Canada relies on it.
- The bonus payout contract's guarantee 1 ("the amount the team allocated before withholding") and its open question 6 were written when no source was in the RAG; they have not been brought into line with this entry.

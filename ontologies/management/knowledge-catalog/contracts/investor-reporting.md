---
id: mgmt:catalog/contract/investor-reporting
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/investor-reporting
graph_nodes: [mgmt:capability/investor-reporting]
sources:
  - mgmt:catalog/capability/investor-reporting
  - mgmt:catalog/specification/investor-reporting
  - mgmt:catalog/contract/funding-envelope-accounting
  - mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/contract/governance-to-existing-investor-relations-disclosure-policy
---

# Investor reporting: capability contract

Promises investors and shareholders a report on the use of capital, portfolio progress and the financial statements, and promises the corporation that nothing is delivered until the accountable role holder has approved it and that only information approved under the disclosure policy is reported. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Use of capital and returns | The use of capital (Management glossary) and returns (context map: "Use of capital, returns") | Capital planning (same domain). Open: the graph also names Accounting & financial reporting (entry, open question 5) | no | for a periodic report |
| Financial statements | The company's statements (context map: "Financial statements") | Accounting & financial reporting (same domain) | no | for a periodic report |
| Portfolio progress | Progress of the product portfolio (context map: "Portfolio progress") | Product portfolio management (Strategy & Governance) | no | for a periodic report |
| The disclosure policy | What may be said to investors (context map: "Disclosure policy") | Governance | no | always |
| That the report has passed the disclosure gate | That its content is approved under the disclosure policy | Governance and Compliance. *Proposed:* Open: by which link (entry, open question 6) | no | always, before delivery |
| The recorded outcome of a vote | The outcome as recorded in the corporate records | Shareholder vote administration (same subdomain) certifies it; Governance records it. *Proposed:* Open: no row carries the record back (entry, open question 2) | no. Open: whether an outcome shows how a named investor voted | when a vote's outcome is reported |
| *Proposed.* A company-level transaction to report on | Open (entry, open questions 1 and 2) | Strategy | no | Open |
| Who the report goes to | The investors and shareholders | Existing investor relations (the investor record; context map: "One investor record from first contact to reporting") | yes: identity and holdings of investors and shareholders; held in Existing investor relations | always |
| The approval of the report | That the accountable role holder has approved the drafted report | Investor relations officer | no | always, before delivery |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The investor report | The report as approved (context map: "Reports, votes, feedback") | Existing investors & shareholders (external party, through an anti-corruption layer) | no in the report. Open: whether a report may name a person |
| The drafted report, for approval | The report as drafted from the inputs | Investor relations officer | no |
| The report of a vote's outcome | The outcome as recorded | Existing investors & shareholders (external party) | Open, as the input |

## Preconditions

1. A reporting date arrives, or there is a recorded outcome of a vote to report (triggers of `mgmt:journey/investor-reporting-cycle` and stage 5 of `mgmt:journey/shareholder-vote`; entry, Starts when). Open: which dates.
2. For a periodic report: the use of capital, the portfolio progress and the financial statements have been supplied (context map, the three rows into Existing investor relations; specification, first scenario, first Given).
3. The report has passed the disclosure gate (first scenario, second Given; context map, sections 2 and 3).
4. For the report of a vote's outcome: the vote has been held and its outcome recorded (specification, "The outcome of a shareholder vote is reported to investors as recorded", Givens; made true by `mgmt:capability/shareholder-vote-administration` and Governance's Corporate records keeping).

## Guarantees

1. Investors and shareholders are reported the use of capital, the portfolio progress and the financial statements ("Investors and shareholders are reported the use of capital, portfolio progress and the financial statements").
2. *Proposed.* Nothing is delivered until the accountable role holder has approved the report; a drafted report reports nothing by itself ("A report is not delivered until a role holder has approved it"; rests on the capability's candidate mode).
3. Only information approved under the disclosure policy is reported, and neither an internal plan nor the portfolio model is handed over as it stands ("Only information approved under the disclosure policy is reported").
4. The outcome of a vote is reported as it was recorded, never otherwise ("The outcome of a shareholder vote is reported to investors as recorded"; `mgmt:journey/shareholder-vote`, stage 5).
5. Reporting changes neither the books nor the capital plan, and takes no decision on the portfolio or on a transaction ("Reporting changes nothing it reports on"; context map, section 2: "Investor relations reads the capital plan").

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A report is to be approved or delivered and it has not passed the disclosure gate | `mgmt.not-ready.disclosure-gate-not-passed` | Nothing is delivered (guarantee 3) | Take it through the disclosure gate |
| *Proposed.* A report is to be delivered and the accountable role holder has not approved it | `mgmt.not-ready.investor-report-not-approved` (*new*) | Nothing is delivered (guarantee 2) | Take the drafted report to approval |
| *Proposed.* The accountable role holder declines the drafted report | `mgmt.declined.investor-report-not-approved` (*new*) | The draft does not stand and nothing is delivered | Change the report and propose it again |
| The use of capital, the portfolio progress or the financial statements have not been supplied | `mgmt.not-ready.investor-report-inputs-missing` (*new*) | No report is drafted with a part made up | Obtain the missing input, then start again |
| The outcome of a vote is to be reported and it is not recorded | `mgmt.not-ready.vote-outcome-not-recorded` (*new*) | Nothing is reported as the outcome (guarantee 4) | Wait for the outcome to be certified and recorded |
| *Proposed.* The figures are for a period that is not closed | `mgmt.undecided.open-period-figures-in-investor-report` (*new*) | Open: no rule says whether they may be reported | Stops and raises the open question (entry, open question 4) |
| *Proposed.* What the report must contain, or when it is due, is needed and not recorded | `mgmt.undecided.investor-report-content-and-dates` (*new*) | Open | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A company-level transaction is to be reported to investors | `mgmt.undecided.transaction-reporting-to-investors` (*new*) | Nothing about the transaction is reported on an assumption | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A report is asked for and none has been approved for that date or matter | `mgmt.not-found.investor-report-not-found` (*new*) | Nothing is returned as a report | Checks the date or the matter |

## Rules enforced

- Management domain map, Existing investor relations ("under the disclosure policy"), and Management context map, sections 1 to 3 (no catalog entry yet; the disclosure policy sits in Governance): precondition 3 and guarantee 3.
- `mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending`: the use of capital in guarantee 1 is that of the funding envelopes; the corporation's own capital spending has none.

## Related capabilities

Edges to other capabilities of the journey *Company-level restructuring, merger, acquisition or exit* (`mgmt:journey/company-restructuring-or-transaction`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Investor reporting | requires | Shareholder vote administration (`mgmt:capability/shareholder-vote-administration`) | For the report of a vote's outcome, precondition 4 holds only because the vote was held and its outcome certified (both in stage 5; order from `mgmt:journey/shareholder-vote`, stages 3 to 5) |

No edge is reported to the capabilities of stage 6 (workforce consequences): no source makes them wait for the report.

## Links

- Capability entry: [`../capabilities/investor-reporting.md`](../capabilities/investor-reporting.md)
- Specification: [`../specifications/investor-reporting.feature`](../specifications/investor-reporting.feature)
- Rules: [`../policies/portfolio-capital-apart-from-corporate-own-spending.md`](../policies/portfolio-capital-apart-from-corporate-own-spending.md)
- Decisions: Management domain map, Decisions from review, "Is investor relations its own domain?"
- Cross-domain contracts it relies on: [`governance-to-existing-investor-relations-disclosure-policy`](governance-to-existing-investor-relations-disclosure-policy.md) (Governance's). "Portfolio progress" (Product portfolio management) is for the Strategy & Governance domain to write, as the owner of what is exposed. Existing investors & shareholders are an external party, not a domain.

## Open questions

1. What is reported to investors about a company-level transaction and when (entry, open question 1). `mgmt.undecided.transaction-reporting-to-investors` marks it.
2. Precondition 4 names a record kept in Governance; no context-map row carries a certified outcome to Governance or the record back (entry, open question 2).
3. Precondition 1 has no recorded dates (entry, open question 3).
4. How the report reaches the disclosure gate, and what the gate tests (entry, open question 6).
5. `mgmt.not-ready.disclosure-gate-not-passed` is defined in `errors.md` for a covenant report; it is reused here with the same meaning for an investor report, and its wording there needs widening.
6. Whether an outcome reported to investors may show how a named investor voted. The personal-data cells follow from the answer.

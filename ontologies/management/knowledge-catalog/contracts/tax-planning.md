---
id: mgmt:catalog/contract/tax-planning
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/tax-planning
graph_nodes: [mgmt:capability/tax-planning]
sources:
  - mgmt:catalog/capability/tax-planning
  - mgmt:catalog/specification/tax-planning
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/contract/obligations-register-publication
  - mgmt:catalog/contract/tax-return-preparation
  - mgmt:catalog/contract/sales-tax-oversight
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 11)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 12)
---

# Tax planning: capability contract

Promises the corporation that its tax position is planned ahead of filing on the tax rules Compliance publishes, never on an assumption about the law; that the Financial controller decides the plan, with the outside adviser and AI assisting; and that expected tax payments reach Capital planning for the cash plan without anything being paid, filed or booked here. The grouping of inputs and outputs and the name "tax plan" are *Proposed*; what a plan holds is open (entry, open question 1).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That a filing obligation has fallen due | The trigger of the filing cycle | Financial controller; Compliance ("Tax rules") | no | in the filing cycle |
| The tax rules for each jurisdiction | The published obligations for the corporation's jurisdictions | Compliance (obligations register; context map, "Tax rules") | no | always |
| *Proposed.* Where employees work and are paid | The jurisdictions (places) where the corporation employs and pays people | Payroll & benefits (graph). Open: no context-map row (entry, open question 3) | Open: *Proposed* places only (entry, open question 7) | always. Open |
| Where customers are billed | The jurisdictions where customers are billed, from the billing service | Revenue collection & billing operations (same domain); Billing operations specialist | no | always |
| A new location | That a team hires in a new state, or customers or revenue arrive from a new state or from Canada | *Proposed:* Payroll & benefits or Employment & separation (open), Revenue collection & billing operations (new-jurisdiction journey, stage 1) | no | in the new-jurisdiction journey |
| The outside adviser's advice | What the outside tax firm hands back on a position | The one outside tax firm (third-party expert service; Finance & Investor Relations 11). *Proposed:* Open: how engaged (entry, open question 2) | *Proposed:* Open | always, for a planning position |
| *Proposed.* The Financial controller's decision on the plan | That the plan stands | Financial controller | no | always, before a plan stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The tax plan | The obligations due, by jurisdiction, and the expected tax payments (*Proposed* shape; entry, open question 1) | Tax & statutory filings (kept) | no |
| A jurisdiction put to Compliance | A place where people, customers or revenue are located and nothing is published | Compliance (*Proposed:* open: by which agreed message; entry, Exceptions) | no |
| *Proposed.* The request to the outside adviser | Which position is asked about, with the facts for it | Outside adviser (external party; no context-map row) | Open |
| Expected tax payments | Amounts and timing for the cash plan | Capital planning (same domain); Treasurer. *Proposed:* Open: what and when (entry, open question 4) | no |

## Preconditions

1. The tax rules for the jurisdictions concerned are published in the obligations register ([policy](../policies/obligations-published-once-for-every-domain.md); context map, "Filings follow the law"; scenario "The obligations due rest on the tax rules Compliance publishes").
2. Where people, customers and revenue are located is known for the period planned (graph `relates_to` Payroll & benefits and Revenue collection & billing operations; scenario "A new location is taken into the plan"). *Proposed:* Open: the states are not listed, and no row carries the employees' places (entry, open questions 3 and 5).
3. *Proposed.* For a request to the outside adviser: how the one outside tax firm (Finance & Investor Relations 11) is engaged is recorded. Open (entry, open question 2).
4. *Proposed.* For a plan to stand: the Financial controller has decided it (candidate mode; scenario "The plan is decided by the Financial controller, not by the adviser or the AI").

## Guarantees

1. The obligations due in a plan are those the published tax rules give; no tax rule is decided here ("The obligations due rest on the tax rules Compliance publishes").
2. A jurisdiction with nothing published is never recorded as creating no obligation; it is put to Compliance ("No obligation is assumed absent because the register is silent"; [Obligations register publication](../capabilities/obligations-register-publication.md), Exceptions).
3. A new location is assessed against the published tax rules ("A new location is taken into the plan").
4. *Proposed.* No plan stands until the Financial controller has decided it; neither the outside adviser nor an AI agent decides it ("The plan is decided by the Financial controller, not by the adviser or the AI").
5. Expected tax payments are passed to Capital planning for the cash plan, and nothing is paid, filed or booked here ("Expected tax payments go to Capital planning, and nothing is paid here"; entry, Exceptions; books policy).
6. Nothing is answered to a tax authority's assessment, enquiry or audit from here (domain map, Decisions from review; no scenario, covered by [Tax assessment handling](../capabilities/tax-assessment-handling.md)).

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers the `undecided` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A jurisdiction depends on a US state or Canadian province and the places are not listed | `mgmt.undecided.jurisdictions-not-listed` | No state or province is assumed (guarantee 2) | Stops and raises the open question |
| Nothing is published in the obligations register for a jurisdiction | `mgmt.not-found.obligation-not-in-register` | The plan does not treat the absence as no obligation (guarantee 2) | Asks Compliance to have the subject identified |
| The register version needed is not approved | `mgmt.not-ready.obligations-version-not-approved` | The last published version stands | Uses the last published version; waits for approval |
| *Proposed.* Where employees work and are paid has not reached Tax & statutory filings | `mgmt.undecided.employee-work-places-for-tax-not-carried` (*new*) | No plan states employee-based obligations on an assumption | Stops and raises the open question (no context-map row) |
| *Proposed.* The outside tax firm is to be asked and how it is engaged is not recorded | `mgmt.undecided.outside-tax-firm-engagement` | Nothing is handed over on an unrecorded link | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The outside adviser does not hand back its advice, or cannot say | `mgmt.provider-unavailable.tax-planning-advice-not-delivered` (*new*) | No position stands on missing advice. Open: what follows when a date is at risk | Asks the adviser again |
| *Proposed.* A plan is read, decided or passed on and none exists | `mgmt.not-found.tax-plan-not-found` (*new*) | Nothing is returned as a plan | Starts with a plan |
| *Proposed.* Expected tax payments are to be passed on and the plan is not decided | `mgmt.not-ready.tax-plan-not-decided` (*new*) | Nothing reaches the cash plan (guarantees 4 and 5) | Takes the plan to the Financial controller |
| *Proposed.* What is passed to Capital planning, or when, is not recorded | `mgmt.undecided.expected-tax-payments-handover` (*new*) | Nothing is paid from here (guarantee 5) | Stops and raises the open question (entry, open question 4) |
| A new obligation requires registration with a tax authority | *Proposed:* Open: no code (`mgmt.undecided.tax-registration-capability-missing` is retired here) | No registration is made or promised from here | Takes it to Statutory financial filing (Finance & Investor Relations 12) |
| *Proposed.* What a tax plan holds, or how often it is made, must be settled | `mgmt.undecided.tax-plan-content-and-cycle` (*new*) | Nothing beyond the obligations due and expected payments is planned on an assumption | Stops and raises the open question (entry, open question 1) |

## Rules enforced

- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: precondition 1, guarantees 1 to 3.
- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: guarantee 5.
- Management domain map, Decisions from review, "Who leads when a government agency opens an inquiry or audit?" (no Management catalog entry): guarantee 6.
- Management domain map, Decisions from review, "How is a capability's degree of automation recorded?": guarantee 4 (Durion's part in a third-party capability).

## Related capabilities

Edges to other capabilities of the journey *Filing tax returns and statutory financial filings* (`mgmt:journey/tax-and-statutory-filing-cycle`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Tax planning | requires | Obligations register publication (`mgmt:capability/obligations-register-publication`) | Precondition 1 holds only because the register has published the tax rules |
| Tax planning | precedes | Sales tax oversight (`mgmt:capability/sales-tax-oversight`) | Order only: stage 1 before stage 2 |
| Tax planning | precedes | Tax return preparation (`mgmt:capability/tax-return-preparation`) | Order only: stage 1 before stage 3. Not `requires`: no source says a return rests on the plan |

Outside this journey, the graph links the plan to Capital planning's cash plan (`mgmt:capability/cash-flow-and-treasury-management` is the likely receiver; not confirmed, entry open question 4). In `mgmt:journey/tax-obligation-in-new-jurisdiction`, stage 1 also uses Employee record keeping and Central revenue collection; those edges belong to that journey's run.

## Links

- Capability entry: [`../capabilities/tax-planning.md`](../capabilities/tax-planning.md)
- Specification: [`../specifications/tax-planning.feature`](../specifications/tax-planning.feature)
- Rules: [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md), [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md)
- Decisions: Management domain map, Decisions from review, "How is a capability's degree of automation recorded?"; "Who leads when a government agency opens an inquiry or audit?"
- Cross-domain contracts it relies on: none written. The row "Compliance to Tax & statutory filings, Tax rules" is Compliance's to write. No row carries where employees work from Payroll & benefits. No row links an outside adviser.

## Open questions

1. What a tax plan holds and how often it is made (entry, open question 1).
2. Settled: the adviser is the one outside tax firm and a Finance role approves (Finance & Investor Relations 11). Still open: how it is engaged (entry, open question 2).
3. How where employees work reaches Tax & statutory filings (entry, open question 3).
4. What is passed to Capital planning, and when (entry, open question 4).
5. Which states and provinces are involved (entry, open question 5).
6. What follows a newly found obligation (entry, open question 6). Registration is Statutory financial filing (Finance & Investor Relations 12).
7. Whether a plan goes beyond the Financial controller (entry, open question 8).

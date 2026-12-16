---
id: mgmt:catalog/contract/accounting-policy-maintenance
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/accounting-policy-maintenance
graph_nodes: [mgmt:capability/accounting-policy-maintenance]
sources:
  - mgmt:catalog/capability/accounting-policy-maintenance
  - mgmt:catalog/specification/accounting-policy-maintenance
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 10)
---

# Accounting policy maintenance: capability contract

Promises those who keep, close and read the books that each published accounting policy was set by the accountable role holder, is documented, is the one the per-team and consolidated books follow, and comes with a statement of what the finance system must do to apply it; and that publishing a policy changes nothing in the finance system. Written for `mgmt:journey/period-close`, stage 3; which standards the policies follow is not decided, so the contract promises a form and no content.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter that needs a policy, or the policy that needs to change | Which matter the books must treat (for example provisions, accruals, asset entries, revenue), and why the present treatment does not serve | Accounting & financial reporting (same subdomain); for the cost allocation method, Product economics & profit participation (Business Support Team); Business Support's advice comes in on the context-map row Business Support Team – Accounting & financial reporting | no | always |
| The financial reporting obligations the policy must meet | Obligations as Compliance publishes them (graph edge: "source of the financial reporting obligations the policies must meet") | Compliance (Risk & Compliance). *Proposed:* Open: no context-map row carries them to Accounting & financial reporting (entry, open question 6) | no | when an obligation bears on the matter |
| *Proposed.* The accounting standards the books follow | Open: not chosen (entry, open question 1) | Open | no | Open |
| *Proposed.* The draft of the policy | The proposed wording, with what was researched | Financial controller, assisted by AI (candidate mode) | no | always, before a policy is set |
| Business Support's advice on the cost allocation method | Advice on the method, which Business Support then applies (Finance & Investor Relations 10) | Product economics & profit participation (Business Support Team) | no | when the method is set or changed |
| The Management Team's consensus on a material policy | That the Management Team has agreed the policy (Finance & Investor Relations 10) | Consensus decisions & escalation (Team Management) | no | for a material policy, before it is set |
| The wish to read a published policy | Which matter; an input fact, not a request that is approved | Subdomains of Finance & Investor Relations. *Proposed:* Open: who else (entry, open question 7) | no | when a policy is read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The published accounting policy | The treatment the books follow for the matter, and from when. *Proposed:* Open: from when a changed policy applies (entry, open question 4) | Accounting & financial reporting (held there). *Proposed:* Open: to whom else it is published (entry, open question 7) | no |
| What the finance system must do to apply the policy | The change needed, as finance system configuration takes it (`mgmt:journey/finance-system-change`, stage 1, "Statement of the change") | Accounting & financial reporting (finance system configuration; same subdomain) | no |
| A material policy, for the outside auditor | The policy as set (Finance & Investor Relations 10) | Outside auditor (external party), on the context-map row External auditors – Accounting & financial reporting | no |
| The cost allocation method | The method as set, for Business Support to apply (Finance & Investor Relations 10) | Product economics & profit participation (Business Support Team) | no |

No input or output is a fact about a person.

## Preconditions

1. A matter the books must treat is named (entry, Starts when; specification, "A published accounting policy is what the books follow", Given).
2. *Proposed.* The Financial controller, as accountable role holder, has set the policy before it is published (specification, "A drafted policy is not followed until the accountable role holder has set it"; rests on the capability's candidate mode).
3. For reading: a policy is published for the matter asked about.
4. For a material policy: the Management Team has agreed it by consensus before the Financial controller sets it ("A material policy needs the Management Team's consensus"; Finance & Investor Relations 10). What makes a policy material is not stated.

## Guarantees

1. Once a policy is published, the per-team books and the consolidated books follow it for the matter, and it is documented where those who keep and read the books can find it ("A published accounting policy is what the books follow").
2. *Proposed.* A draft is never treated as the policy the books follow ("A drafted policy is not followed until the accountable role holder has set it").
3. A published policy that the finance system does not yet apply comes with a statement of what the system must do to apply it, available to finance system configuration ("A policy states what the finance system must do to apply it").
4. Publishing a policy changes nothing in the finance system's configuration, data or platform ("Maintaining a policy does not change the finance system"; domain map, Decisions from review, "Who runs the corporation's HR/payroll and finance systems?").
5. *Proposed.* No policy states an accounting standard as the one the books follow until that choice is decided: the request stops (entry, open question 1; no scenario).
6. The cost allocation method is an accounting policy set here; Business Support advises on it and applies it ("The cost allocation method is set here and applied by Business Support"; Finance & Investor Relations 10). It is applied the same way to every team; `pt-finance` and `bss-financial-advisory` draft the options with this subdomain (fifth open register, X6). The method chosen is direct costs only; corporate costs are not allocated to products (The Board, P-29, fifth open register, 11 December 2026, draft).
7. A material policy is set only after the Management Team's consensus and is passed to the outside auditor; an entry in the books requires a policy in force for its matter (Finance & Investor Relations 10).

## Error behaviour

No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A policy is asked for on a matter and none is published | `mgmt.not-found.accounting-policy-not-published` | Nothing is given as the policy; no treatment is assumed | Names the matter as one that needs a policy |
| *Proposed.* A policy is to be published or relied on and the accountable role holder has not set it | `mgmt.not-ready.accounting-policy-not-set` | The draft is not followed (guarantee 2); the policy published before, if any, stands | Takes the draft to the Financial controller |
| *Proposed.* A policy must name the accounting standards the books follow | `mgmt.undecided.accounting-standards-not-chosen` | No standard is stated by guess (guarantee 5) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The revenue recognition policy is asked for or is to be set | `mgmt.undecided.revenue-recognition-policy-not-defined` | Nothing is stated about when revenue counts as earned | Stops and raises the open question (entry, open question 2) |
| *Proposed.* A material policy is to be set and the Management Team has not agreed it by consensus | `mgmt.not-ready.accounting-policy-not-set` | The draft is not followed (guarantee 7) | Takes the draft to the Management Team for consensus. A code of its own is to be added (see the knock-on notes for this domain) |
| *Proposed.* A policy changes and a closed period was kept under the earlier one | `mgmt.undecided.accounting-policy-change-and-closed-periods` | The closed period's actuals are unchanged | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A policy must meet a financial reporting obligation and none is published for the matter | `mgmt.not-ready.financial-reporting-obligations-not-published` | No obligation is assumed | Asks Compliance for the published obligation. Open: over which link (entry, open question 6) |
| A change to the finance system is asked for here | `mgmt.not-permitted.finance-system-change-by-policy-statement` | Nothing is changed in the finance system (guarantee 4) | Takes the statement to finance system configuration |

## Rules enforced

- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: guarantee 1 (the books the policies govern are the per-team and consolidated books kept in Accounting & financial reporting).
- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: the obligations input comes from Compliance's published register and is not restated here.
- Management domain map, Decisions from review, "Who runs the corporation's HR/payroll and finance systems?" (no catalog entry): guarantee 4.
- The capability's candidate mode (graph: "Choosing accounting policies is professional judgement with accountability"): precondition 2 and guarantee 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Closing the books for a period* (`mgmt:journey/period-close`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Provision and liability accounting (`mgmt:capability/provision-and-liability-accounting`) | requires | Accounting policy maintenance | Decided (Finance & Investor Relations 10): an entry requires a policy in force |
| Fixed-asset accounting (`mgmt:capability/fixed-asset-accounting`) | requires | Accounting policy maintenance | Decided (Finance & Investor Relations 10): an entry requires a policy in force |
| Accounting policy maintenance | requires | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | Decided (Finance & Investor Relations 10): for a material policy only (precondition 4) |
| Accounting policy maintenance | precedes | Period close (`mgmt:capability/period-close`) | Order only: stage 3 comes before stage 5 in the journey map |

## Links

- Capability entry: [`../capabilities/accounting-policy-maintenance.md`](../capabilities/accounting-policy-maintenance.md)
- Specification: [`../specifications/accounting-policy-maintenance.feature`](../specifications/accounting-policy-maintenance.feature)
- Rules: [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md), [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: Management domain map, Decisions from review, "Who runs the corporation's HR/payroll and finance systems?"; Responsibilities confirmed in review, "The books: per-team and consolidated accounts, the period close and financial statements"
- Cross-domain contracts it relies on: none. No context-map row carries the accounting policies out of Accounting & financial reporting, or the financial reporting obligations into it, so none was written (run notes, hand-overs without a row).

## Open questions

1. Which accounting standards the books follow (entry, open question 1): the contract promises the form of a policy and none of its content.
2. The revenue recognition policy (entry, open question 2); central revenue collection waits on it for what "revenue by team" contains.
3. Settled: material policies need the Management Team's consensus and go to the outside auditor (Finance & Investor Relations 10). Not settled: what makes a policy material.
4. From when a changed policy applies and what it does to closed periods (entry, open question 4).
5. Settled: the cost allocation method is set here (Finance & Investor Relations 10). The context-map row Business Support Team – Accounting & financial reporting carries the advice in and the method out.
6. To whom the policies are published and over which link (entry, open questions 6 and 7).
7. The statement of what the finance system must do passes inside Accounting & financial reporting; the finance system configuration contract covers only funding envelopes so far (its open question 6) and does not yet take a policy change as its input.

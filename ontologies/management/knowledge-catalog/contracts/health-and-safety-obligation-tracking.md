---
id: mgmt:catalog/contract/health-and-safety-obligation-tracking
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/health-and-safety-obligation-tracking
graph_nodes: [mgmt:capability/health-and-safety-obligation-tracking]
sources:
  - mgmt:catalog/capability/health-and-safety-obligation-tracking
  - mgmt:catalog/specification/health-and-safety-obligation-tracking
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - mgmt:catalog/contract/workplace-health-and-safety
  - mgmt:catalog/contract/regulatory-filings-and-inspections
  - mgmt:catalog/contract/obligations-register-publication
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 10)
---

# Health and safety obligation tracking: capability contract

Promises the corporation that its workplace health and safety obligations are tracked in Compliance exactly as published, that Organizational well-being knows them, that the health and safety content of a filing or report comes only from what Organizational well-being recorded and reported back, and that nothing is reported to an authority from here: every report goes through Regulatory filings and inspections with one approval of the whole filing (steward survey Risk & Compliance 10). It runs no day-to-day health and safety and states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The health and safety obligations | The published obligations and their required controls | Compliance (`mgmt:capability/obligations-register-publication`; the obligations register) | no | always |
| The incident facts | The facts of a health and safety incident, as recorded in Organizational well-being | Organizational well-being (context-map row "Health and safety obligations; reporting back"; `mgmt:catalog/contract/workplace-health-and-safety`, Outputs) | no: trends and facts that identify no person; named records that law requires are kept and inspected inside Human Resources (steward survey Risk & Compliance 7) | for a report or for filing content |
| That a filing needs health and safety content | Which routine compliance filing falls due and what it must state on health and safety | Compliance (`mgmt:capability/regulatory-filings-and-inspections`); same subdomain | no | for a routine filing |
| *Proposed.* Where people work | The places whose rules apply | Employment & separation (`mgmt:capability/employee-record-keeping`; journey stage 2). Open: no context-map row carries it to Compliance (entry, open question 4) | Open: the work location of a person is personal data; whether only places cross is not recorded | when an obligation depends on the place |
| The approval | That the accountable role holder has approved the whole filing the health and safety content goes in, or not accepted it: one approval, given in Regulatory filings and inspections (steward survey Risk & Compliance 10) | Compliance officer | no | before the content is supplied as part of a filing |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The health and safety obligations, as tracked | The published obligations, made known as published | Organizational well-being (context-map row; cross-domain contract `mgmt:catalog/contract/compliance-to-organizational-well-being-health-and-safety-obligations`) | no |
| The tracking of the obligations | Which obligations apply, what reporting each requires and where it stands | Held in Compliance | no |
| The health and safety content of a filing | What the filing or report states on health and safety, prepared from the incident facts | Compliance (`mgmt:capability/regulatory-filings-and-inspections`, Inputs "A health and safety report due" and "The content of the filing"); same subdomain | no |
| The prepared report, for approval | A health and safety report as drafted, for the one approval of the whole filing; never the report as made | Compliance officer, in Regulatory filings and inspections | no |

## Preconditions

1. The health and safety obligations are published in the obligations register (`mgmt:capability/obligations-register-publication`; policy, point 1; scenario "Health and safety obligations are tracked as Compliance has published them", Given).
2. For filing content or a report: Organizational well-being has reported back the incident facts it recorded (`mgmt:catalog/contract/workplace-health-and-safety`, guarantee 3; scenario "The health and safety content of a routine filing comes only from what Organizational well-being has recorded", second Given).
3. For a report made to an authority: it goes as a filing through Regulatory filings and inspections, where the Compliance officer approves the whole filing once (scenario "Nothing is reported to an authority until a role holder has approved it"; steward survey Risk & Compliance 10).

## Guarantees

1. The health and safety obligations are tracked as published, with no version of their own, and are made known to Organizational well-being ("Health and safety obligations are tracked as Compliance has published them"; policy, points 1 and 2; context-map row).
2. The health and safety content of a filing is prepared only from the incident facts Organizational well-being reported back and is supplied for the filing in Compliance; nothing it did not record is stated ("The health and safety content of a routine filing comes only from what Organizational well-being has recorded"; `mgmt:catalog/contract/regulatory-filings-and-inspections`, precondition 2 and guarantee 7).
3. Nothing is reported to an authority from here. A prepared report goes as a filing through Regulatory filings and inspections, which submits it after one approval of the whole filing; no separate approval is given here, and the approval is recorded with the tracking ("Nothing is reported to an authority until a role holder has approved it"; "A health and safety report goes through Regulatory filings and inspections"; steward survey Risk & Compliance 10; `mgmt:catalog/contract/regulatory-filings-and-inspections`, guarantee 8).
4. The follow-up of a report and the support for a person stay in Organizational well-being; this capability follows up no report ("The day-to-day running of health and safety stays in Organizational well-being"; Decisions from review, "Who owns workplace health and safety?").
5. *Proposed.* No obligation is applied to a place that has not been identified; no state or province is assumed (entry, open question 3). No scenario.
6. No incident fact that identifies a person is asked for or used; named health and safety records that law requires stay inside Human Resources ("Incident facts that reach Compliance identify no person"; steward survey Risk & Compliance 7).

## Error behaviour

Codes are *existing* unless marked *new*; new ones are proposed in this run's notes and are not yet in the Management Team's [`errors.md`](errors.md). No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No health and safety obligation is published for the subject and place asked about | `mgmt.not-found.obligation-not-in-register` | Nothing is tracked or reported, and the absence is not a statement that no obligation exists | Asks Compliance to have the subject identified |
| Filing content or a report is to be prepared and Organizational well-being has not reported back the facts it needs | `mgmt.not-ready.filing-content-not-supplied` | Nothing is made up to fill the gap (guarantee 2) | Asks Organizational well-being, on the context-map row |
| A report is to be made to an authority and the whole filing has not been approved in Regulatory filings and inspections | `mgmt.not-ready.filing-not-approved` | Nothing is reported (guarantee 3) | Takes the filing to the Compliance officer's one approval |
| A report is to be made to an authority from here, not through Regulatory filings and inspections | `mgmt.declined.filing-kept-in-another-subdomain` | Nothing is reported from here (guarantee 3) | Takes the report to Regulatory filings and inspections |
| The follow-up of a report, or support for a person, is asked of this capability | `mgmt.declined.health-and-safety-follow-up-kept-in-organizational-well-being` (*new*) | Nothing is followed up here (guarantee 4) | Takes it to Organizational well-being |
| *Proposed.* An obligation depends on a US state or a Canadian province and the places where people work are not listed | `mgmt.undecided.jurisdictions-not-listed` | No state or province is assumed (guarantee 5) | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A report or filing must be signed and nobody is named to sign for the corporation | `mgmt.undecided.filing-signatory-not-named` | Nothing is made unsigned where a signature is needed | Stops and raises the open question with Governance, which keeps the list (entry, open question 5) |
| *Proposed.* A workers' compensation claim arises from what is reported back | `mgmt.undecided.workers-compensation-claim` | No claim is tracked, made or decided here | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: precondition 1 and guarantee 1 (points 1 and 2).
- `mgmt:catalog/policy/signing-authority-kept-in-governance`: the `undecided` error on a signature; who signs is open.
- The decision on workplace health and safety (Management domain map, Decisions from review; no catalog rule): guarantee 4.
- Guarantee 3 rests on the steward survey decision (Risk & Compliance 10) and its decided scenarios, not on a catalog rule.
- No external constraint is enforced: no law on injury and illness recordkeeping or reporting is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/regulatory-filing`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Health and safety obligation tracking | requires | Obligations register publication (`mgmt:capability/obligations-register-publication`) | Precondition 1 holds only because the obligations are published (stage 1 before stage 2) |
| Health and safety obligation tracking | parallel_with | Employee record keeping (`mgmt:capability/employee-record-keeping`) | Both at stage 2; where people work bears on the obligations, and no context-map row carries it to Compliance |
| Health and safety obligation tracking | parallel_with | Corporate records keeping (`mgmt:capability/corporate-records-keeping`) | Both at stage 2; each supplies its own content, and no source orders them |
| Health and safety obligation tracking | precedes | Regulatory filings and inspections (`mgmt:capability/regulatory-filings-and-inspections`) | The content is supplied at stage 2 for the submission at stage 4 (guarantee 2; that contract, precondition 2). Not `requires`: only a filing with health and safety content needs it |
| Health and safety obligation tracking | precedes | Outbound disclosure compliance check (`mgmt:capability/outbound-disclosure-compliance-check`) | Order only: stage 2 before stage 3 |

## Links

- Capability entry: [`../capabilities/health-and-safety-obligation-tracking.md`](../capabilities/health-and-safety-obligation-tracking.md)
- Specification: [`../specifications/health-and-safety-obligation-tracking.feature`](../specifications/health-and-safety-obligation-tracking.feature)
- Rules: [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md), [`../policies/signing-authority-kept-in-governance.md`](../policies/signing-authority-kept-in-governance.md)
- Decisions: Management domain map, Decisions from review, "Who owns workplace health and safety?"
- Cross-domain contracts it relies on: [`compliance-to-organizational-well-being-health-and-safety-obligations`](compliance-to-organizational-well-being-health-and-safety-obligations.md) (written in this run; Compliance owns what is exposed). Regulators and government agencies are an external party, not a domain. No context-map row carries where people work from Employment & separation to Compliance.

## Open questions

1. *Decided (steward survey Risk & Compliance 7):* incident facts reaching Compliance identify no person; named records stay inside Human Resources (guarantee 6). The refusal of a fact that identifies a person has no error code of its own yet (steward-survey knock-on notes).
2. *Decided (steward survey Risk & Compliance 10):* every report goes through Regulatory filings and inspections with one approval of the whole filing (guarantee 3). The operation that approved content here is to be removed (tool design).
3. The places where people work (entry, open question 3).
4. No context-map row for where people work (entry, open question 4).
5. Who signs (entry, open question 5).
6. *Settled by guarantee 3:* no report is made directly to an authority; each goes as a filing, which passes the disclosure gate as a routine filing does.
7. Guarantee 5 has no scenario.

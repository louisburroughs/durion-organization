---
id: mgmt:catalog/contract/conditions-of-employment-publication
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/conditions-of-employment-publication
graph_nodes: [mgmt:capability/conditions-of-employment-publication]
sources:
  - mgmt:catalog/capability/conditions-of-employment-publication
  - mgmt:catalog/specification/conditions-of-employment-publication
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-089)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-027, mgmt3-064)
---

# Conditions of employment publication: capability contract

Promises the teams and new-hire intake one published set of conditions of employment, each with its source, and that nothing outside it can be used to decline a hire. It publishes; it does not decide a hire.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A condition insurers require | The requirement and its source | Insurance programme management (Enterprise risk), the single insurer-facing capability, through its command `hand-over-condition-required` (context map: "Conditions insurers and the risk position require"; Risk & Compliance 3; Q-031, Board answer C-06, second confirmation cycle, 10 December 2026) | no | when an insurer calls for or changes a condition |
| A condition the risk position requires | The requirement and its source | Risk assessment and treatment (Enterprise risk), from `record-agreed-treatment` when the agreed treatment is a condition of employment (Q-031, second confirmation cycle, 10 December 2026) | no | when the risk position calls for or changes a condition |
| A condition the law requires | The requirement, its source and its jurisdiction | Compliance (context map: "Employment rules") | no | when a law calls for or changes a condition |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The published conditions of employment, each with its source | Published conditions of employment (Management glossary). The list itself is Open (entry, open question 1) | Every team's Membership & hiring, with the hiring procedures | no |
| The same conditions, as the only test for approval | Same | New-hire intake (Talent acquisition); the two checks (Employment & separation, candidate placement) | no |

## Preconditions

1. A source calls for a condition or changes one: an insurer, the risk position or a law (entry, "Starts when"; decision "How do insurers' requirements reach the published conditions of employment?").
2. An insurer's requirement has come through Enterprise risk, never directly (same decision); it is passed on by Insurance programme management (Risk & Compliance 3).
3. *Proposed.* Open: which role approves a condition (entry, open question 9).

## Guarantees

1. The published conditions reach a team with the hiring procedures ("The published conditions reach the teams with the hiring procedures").
2. A requirement that is not published is not tested at intake and no hire is declined on it ("Only a published condition can be tested at intake").
3. Publishing a condition never moves the choice of person from the team ("Publishing a condition does not move the choice of person").
4. *Proposed.* A condition names no person and holds no result of a check: it is a rule, and personal data never appears in it.
5. Compliance's obligations register is the single source for any condition required by law: this capability publishes such a condition citing its register entry (`mgmt:capability/obligations-register-publication`) without restating the legal text; a condition Durion sets itself is published here alone (open register mgmt-089).
6. No hire is approved until the conditions of employment are published; conditions the law requires, such as eligibility verification, apply in any case (third open register, mgmt3-064 option A; Human Resources 6 and mgmt-094 rest on it).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The list of conditions is not defined yet | `mgmt.undecided.conditions-not-defined` | No hire is declined on a requirement that is not published (guarantee 2), and no hire is approved while no condition is published (guarantee 6; mgmt3-064 option A) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A condition changes while a hire is between selection and approval | `mgmt.undecided.condition-changed-mid-hire` | Open | Stops and raises the open question |
| *Proposed.* A condition applies only in some places or to some roles | `mgmt.undecided.condition-scope` | Open. The US states involved are not listed; Canada to follow | Stops and raises the open question |

## Rules enforced

- `mgmt:catalog/policy/hire-approval-on-published-conditions`: guarantee 2 (points 2 and 3) and guarantee 3 (point 6).
- `mgmt:catalog/policy/hiring-within-corporate-procedures`: guarantee 1 (point 3).

## Related capabilities

| Capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Conditions of employment publication | relates_to | Obligations register publication (`mgmt:capability/obligations-register-publication`), role "source of a legally required condition" | Guarantee 5: the register is the single source for a condition the law requires (open register mgmt-089) |
| Insurance programme management (`mgmt:capability/insurance-programme-management`) | precedes | Conditions of employment publication | Condition "only where an insurer or the risk position requires a condition of employment": a condition has to exist before it can be published (third open register, mgmt3-027 (a)); the `relates_to` edge stays |
| Risk assessment and treatment (`mgmt:capability/risk-assessment-and-treatment`) | precedes | Conditions of employment publication | Same condition; same source (mgmt3-027 (a)); the `relates_to` edge stays |
| New-hire intake (`mgmt:capability/new-hire-intake`) | requires | Conditions of employment publication | The approval tests the hire against published conditions only, and no hire is approved until they are published (guarantee 6) |
| Pre-employment background check (`mgmt:capability/pre-employment-background-check`) | requires | Conditions of employment publication | The check starts only where a published condition calls for one |
| Employment eligibility verification (`mgmt:capability/employment-eligibility-verification`) | requires | Conditions of employment publication | The verification starts only where a published condition calls for it |

## Links

- Capability entry: [`../capabilities/conditions-of-employment-publication.md`](../capabilities/conditions-of-employment-publication.md)
- Specification: [`../specifications/conditions-of-employment-publication.feature`](../specifications/conditions-of-employment-publication.feature)
- Rules: [`../policies/hire-approval-on-published-conditions.md`](../policies/hire-approval-on-published-conditions.md), [`../policies/hiring-within-corporate-procedures.md`](../policies/hiring-within-corporate-procedures.md)
- Decisions: Management domain map, Decisions from review (4 December 2026), "Does new-hire intake approve the hire a team has selected?" and "How do insurers' requirements reach the published conditions of employment?"; steward survey Risk & Compliance 3; open register mgmt-089 and mgmt-093; second confirmation cycle Q-031 (C-06); third open register mgmt3-027 and mgmt3-064.
- Cross-domain contracts it relies on: [`enterprise-risk-to-talent-acquisition-conditions-required`](enterprise-risk-to-talent-acquisition-conditions-required.md); [`talent-acquisition-to-membership-hiring-procedures-and-hires`](talent-acquisition-to-membership-hiring-procedures-and-hires.md). No contract is written for the Compliance to Talent acquisition row ("Employment rules").

## Open questions

1. Guarantee 4 is *Proposed:* as the shape of the output; it follows the repository rule that personal data is never recorded, not a scenario.
2. Settled (open register mgmt-089; `mgmt-risk-compliance` agreed): Compliance's obligations register is the single source for a condition required by law; this capability publishes it citing the register entry (guarantee 5). Which retention and privacy rules cover the check records stays open (policy content).
3. Whether teams know the conditions before they select or only meet them at intake (entry, open question 7); the context map sends them out with the procedures.
4. Whether the conditions are one list or part of the hiring procedures, and where they are published (entry, open question 2).

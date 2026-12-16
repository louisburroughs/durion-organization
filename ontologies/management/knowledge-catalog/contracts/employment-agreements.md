---
id: mgmt:catalog/contract/employment-agreements
status: accepted
steward: mgmt:role/employment-and-separation-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/employment-agreements
graph_nodes: [mgmt:capability/employment-agreements]
sources:
  - mgmt:catalog/capability/employment-agreements
  - mgmt:catalog/specification/employment-agreements
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-045)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-094, mgmt-095)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-031)
---

# Employment agreements: capability contract

Promises that an approved hire, and only an approved hire, receives an employment agreement with the corporation carrying the published role and its base pay rate, and that the agreement is kept current while the employment lasts.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved hire | The selected person's identity, and that the hire is approved at intake | New-hire intake (Talent acquisition); held in Employment & separation | yes | for a new hire |
| The published role and its base pay rate | Published role; published pay rate | Role and pay frameworks (Talent acquisition) | no | always |
| A change to an employee's role, pay or *Proposed:* other agreed terms | Which terms changed for an employee | *Proposed:* Open: the source of each change is outside this journey (Management journey map) | yes | when an existing agreement is updated |
| The person's acceptance | That the person has signed | The selected person | yes | for a new hire |
| *Proposed.* Signature for the corporation | Open: who signs is not decided; the signing-authority list sits with Governance (Management journey, stage 4 gap) | Open | no | for a new hire |
| Any employment agreement or eligibility record already started for the person, to be closed "withdrawn, not used" | A fact about the person's withdrawal, from `record-withdrawal` | New-hire intake (Talent acquisition) | yes | when the selected person withdraws (guarantee 7) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| That an employment agreement is in force | A fact about the hire; the agreement itself stays in Employment & separation | New-hire intake (Talent acquisition) | yes |
| The agreement, to the person | The terms between the corporation and the person | The selected person | yes |

## Preconditions

1. The hire has been approved at intake against the published conditions of employment (`mgmt:capability/new-hire-intake`; "An employment agreement is prepared only for an approved hire").
2. The person was selected for a published role with a published rate (`mgmt:capability/role-and-pay-frameworks`).
3. Where a published condition calls for a background check, its outcome was reported before the approval (`mgmt:capability/pre-employment-background-check`; decision on the order of checks).

## Guarantees

1. The agreement is between the corporation and the person, not between the team and the person, and carries the published role and its published base pay rate ("A selected hire receives an employment agreement with the corporation").
2. An agreement is prepared only for an approved hire ("An employment agreement is prepared only for an approved hire").
3. No agreement is prepared for a hire that has been declined ("No employment agreement is prepared for a hire that has been declined").
4. The agreement stays in force when a team removes the member; only the Management Team can decide to terminate the employment ("The employment agreement continues when a team removes a member").
5. *Proposed.* A TMLU supplements the agreement and does not replace it ("The TMLU supplements the employment agreement and does not replace it"; rests on the operating model only, a working draft).
6. When an employee moves to a different published role, the agreement is updated to carry the new role and its published rate ("The agreement is kept current when the employee's role changes").
7. When the selected person withdraws before employment starts, any draft or proposed employment agreement for the person is closed "withdrawn, not used", and any eligibility record started for the person in Employment eligibility verification is marked the same way. A closed record is kept in the restricted store, never used for another hire, and disposed of on the P-43 schedule when its retention period ends and the legal-hold check clears; it is never deleted at once. This mirrors guarantee 13 of the [new-hire intake contract](new-hire-intake.md) and is carried out by `record-withdrawn-hire-closure` (fourth open register, mgmt4-045 (b), settled by consent; renamed from `close-withdrawn-hire-records` because "close" is not an allowed command verb, fifth open register, mgmt5-031; P-43, US federal only, state and Canadian law not checked).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The hire is not approved yet, or has been declined | `mgmt.not-ready.hire-not-approved` | No agreement is prepared (guarantees 2 and 3) | Waits for the approval at intake; for a declined hire, see the intake contract |
| The selected person *Proposed:* does not accept the agreement, or withdraws before employment starts | `mgmt.withdrawn.selected-person-withdrew` | Any agreement or eligibility record already started is closed "withdrawn, not used" and kept on the P-43 schedule (guarantee 7; mgmt4-045) | New-hire intake tells the handing-over team only that the person withdrew (new-hire intake contract, guarantee 12) |
| *Proposed.* Nobody is named to sign for the corporation | `mgmt.undecided.signing-authority-not-named` | No agreement is in force | Stops and raises the open question with Governance |
| Employment eligibility is not verified | `mgmt.declined.published-condition-not-met` (raised by intake) | No agreement is prepared: eligibility is verified before the hire approval and the agreement, and the conditional offer lapses (open register mgmt-094, mgmt-095) | Waits for the hiring journey to return to selection |

## Rules enforced

- `mgmt:catalog/policy/hire-approval-on-published-conditions` (point 4): precondition 1, guarantees 2 and 3.
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 2, guarantees 1 and 6.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 4.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Employment agreements | requires | New-hire intake (`mgmt:capability/new-hire-intake`) | An agreement is prepared only for a hire approved at intake |
| Employment agreements | requires | Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | The agreement carries the published role and rate |

Employment eligibility verification `precedes` this capability (open register FINAL-SET mgmt-094: the checks and the approval come before the agreement); that edge is in the verification contract.

## Links

- Capability entry: [`../capabilities/employment-agreements.md`](../capabilities/employment-agreements.md)
- Specification: [`../specifications/employment-agreements.feature`](../specifications/employment-agreements.feature)
- Rules: [`../policies/hire-approval-on-published-conditions.md`](../policies/hire-approval-on-published-conditions.md), [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md), [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review (4 December 2026), "Do the checks and the approval of a hire come before or after the employment agreement?", "When is employment eligibility verified ...?" and "Who makes the offer to the person a team has selected: the team or the Management Team?"; open register mgmt-094 and mgmt-095; fourth open register mgmt4-045 and P-43; fifth open register mgmt5-031.
- Cross-domain contracts it relies on: none (Talent acquisition and Employment & separation are in one domain).

## Open questions

2. *Decided (4 December 2026):* the Management Team, in Talent acquisition, makes the offer on the team's selection (Management domain map, Decisions from review, "Who makes the offer to the person a team has selected: the team or the Management Team?"). *Proposed:* the offer is a separate capability that `precedes` this one ([offer-of-employment](offer-of-employment.md), where the edge is listed); this contract's preconditions do not change, because the agreement still requires the approval. The order is decided (open register mgmt-094: conditional offer first). Still open: whether an accepted conditional offer is in law an agreement that might have to be undone (entry, open question 2).
3. Which terms the agreement carries beyond role and base pay, and its legal form outside the US (entry, open questions 4 and 8). US federal and state requirements, and where Canada differs, are not in the RAG.
4. Who signs for the corporation is a role question (Management domain map, open question 7; Governance keeps the list of who may bind the corporation).
